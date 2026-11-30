import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../../core/app_brand.dart';
import '../../../core/models/reasoning_request.dart';
import '../../../core/providers/assistant_provider.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/services/api/chat_api_service.dart';
import '../../../core/services/api/model_error_guidance.dart';
import '../../../core/services/chat/chat_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/ios_tactile.dart';
import '../../../shared/widgets/section_card.dart';
import '../../backup/pages/backup_page.dart';
import '../../provider/pages/providers_page.dart';
import '../../settings/pages/display_settings_page.dart';
import '../../settings/pages/settings_page.dart';
import '../../settings/pages/tts_services_page.dart';
import '../services/app_assistant_actions.dart';
import '../utils/model_display_helper.dart';
import '../widgets/assistant_entry_actions.dart';

class AppAssistantOverlay extends StatelessWidget {
  const AppAssistantOverlay({
    super.key,
    required this.topInset,
    required this.child,
    required this.visible,
    required this.conversationId,
    required this.expanded,
    required this.onToggle,
    required this.onConversationDeleted,
  });

  final double topInset;
  final Widget child;
  final bool visible;
  final String? conversationId;
  final bool? expanded;
  final VoidCallback onToggle;
  final Future<void> Function(String id) onConversationDeleted;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      final available = bounds.maxHeight - topInset - 14;
      final showCard = visible && expanded == true && available >= 160;
      final height = math.min(286.0, math.max(160.0, available * .44));
      final width = math.max(0.0, math.min(336.0, bounds.maxWidth - 24));
      return Stack(
        fit: StackFit.expand,
        children: [
          Padding(
            padding: EdgeInsets.only(top: showCard ? height + 12 : 0),
            child: child,
          ),
          if (expanded != null)
            PositionedDirectional(
              top: topInset + 6,
              end: 12,
              child: Offstage(
                offstage: !visible,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: width),
                  child: SizedBox(
                    width: showCard ? width : null,
                    height: showCard ? height : null,
                    child: _AppAssistantPanel(
                      conversationId: conversationId,
                      expanded: showCard,
                      onToggle: onToggle,
                      onConversationDeleted: onConversationDeleted,
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}

class _AppAssistantPanel extends StatefulWidget {
  const _AppAssistantPanel({
    required this.conversationId,
    required this.expanded,
    required this.onToggle,
    required this.onConversationDeleted,
  });

  final String? conversationId;
  final bool expanded;
  final VoidCallback onToggle;
  final Future<void> Function(String id) onConversationDeleted;

  @override
  State<_AppAssistantPanel> createState() => _AppAssistantPanelState();
}

class _AppAssistantPanelState extends State<_AppAssistantPanel> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _focus = FocusNode();
  final _messages = <({String text, bool user, bool sendToModel})>[];
  AppAssistantProposal? _proposal;
  bool _busy = false;
  bool _applying = false;

  @override
  void didUpdateWidget(covariant _AppAssistantPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.expanded && !widget.expanded) _focus.unfocus();
    if (!oldWidget.expanded && widget.expanded) _revealLatest();
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _revealLatest() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      unawaited(
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
        ),
      );
    });
  }

  Future<void> _send() async {
    final request = _input.text.trim();
    if (_busy || request.isEmpty) return;
    final settings = context.read<SettingsProvider>();
    final chats = context.read<ChatService>();
    final conversationId = widget.conversationId;
    final assistant = context.read<AssistantProvider>().defaultAssistant;
    final l10n = AppLocalizations.of(context)!;
    final model = resolveChatModel(settings, assistant: assistant);
    final providerKey = model.providerKey;
    final modelId = model.modelId;
    if (providerKey == null || modelId == null) {
      setState(
        () => _messages.add((
          text: l10n.ryanAssistantSelectModel,
          user: false,
          sendToModel: false,
        )),
      );
      _revealLatest();
      if (assistant != null) {
        AssistantEntryActions.openAssistantSettings(context, assistant.id);
      }
      return;
    }

    setState(() {
      _busy = true;
      _proposal = null;
      _messages.add((text: request, user: true, sendToModel: true));
      _input.clear();
    });
    _revealLatest();
    try {
      final history = _messages.where((line) => line.sendToModel).toList();
      final result = await ChatApiService.generateMessage(
        config: settings.getProviderConfig(providerKey),
        modelId: modelId,
        messages: [
          {'role': 'system', 'content': appAssistantInstructions},
          for (final line in history.skip(
            history.length > 11 ? history.length - 11 : 0,
          ))
            {'role': line.user ? 'user' : 'assistant', 'content': line.text},
        ],
        reasoning: ReasoningRequest.off,
        temperature: assistant?.temperature,
        topP: assistant?.topP,
        maxTokens: 500,
        requestTimeout: const Duration(seconds: 45),
        builtInToolMode: BuiltInToolMode.none,
        textOnly: true,
        skipImageParsing: true,
      );
      if (!mounted) return;
      final response = parseAppAssistantResponse(
        result.text,
        l10n: AppLocalizations.of(context)!,
        settings: settings,
        chats: chats,
        currentConversationId: conversationId,
        onConversationDeleted: widget.onConversationDeleted,
      );
      setState(() {
        _proposal = response.proposal;
        if (response.reply.isNotEmpty || _proposal == null) {
          _messages.add((
            text: response.reply.isEmpty
                ? l10n.ryanAssistantRequestFailed
                : response.reply,
            user: false,
            sendToModel: true,
          ));
        }
      });
    } catch (error) {
      if (!mounted) return;
      setState(
        () => _messages.add((
          text: modelErrorGuidance(error, l10n),
          user: false,
          sendToModel: false,
        )),
      );
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        _revealLatest();
      }
    }
  }

  Future<void> _apply(AppAssistantProposal proposal) async {
    if (_busy || !identical(_proposal, proposal)) return;
    final page = switch (proposal.destination) {
      AppAssistantDestination.settings => const SettingsPage(),
      AppAssistantDestination.display => const DisplaySettingsPage(),
      AppAssistantDestination.providers => const ProvidersPage(),
      AppAssistantDestination.voice => const TtsServicesPage(),
      AppAssistantDestination.backup => const BackupPage(),
      null => null,
    };
    if (page != null) {
      setState(() => _proposal = null);
      await Navigator.of(
        context,
      ).push<void>(MaterialPageRoute(builder: (_) => page));
      return;
    }

    setState(() {
      _busy = true;
      _applying = true;
      _proposal = null;
    });
    final showWorkingStatus = Future<void>.delayed(
      const Duration(milliseconds: 330),
    );
    var succeeded = false;
    try {
      await proposal.apply!.call();
      succeeded = true;
    } catch (_) {
      // Report failure without exposing request details or provider credentials.
    }
    await showWorkingStatus;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _busy = false;
      _applying = false;
      _messages.add((
        text: succeeded
            ? l10n.ryanAssistantApplied
            : l10n.ryanAssistantActionFailed,
        user: false,
        sendToModel: true,
      ));
    });
    _revealLatest();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final assistantName = context.select<AssistantProvider, String>(
      (provider) => provider.defaultAssistant?.name ?? AppBrand.name,
    );
    final proposal = _proposal;
    final status = _busy
        ? _applying
              ? l10n.ryanAssistantWorking
              : l10n.ryanAssistantUnderstanding
        : proposal == null
        ? null
        : l10n.ryanAssistantConfirming;
    final avatar = Stack(
      alignment: Alignment.center,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: colors.secondaryContainer,
          foregroundColor: colors.onSecondaryContainer,
          child: const Icon(LucideIcons.botMessageSquare400, size: 21),
        ),
        if (_busy && !MediaQuery.disableAnimationsOf(context))
          Positioned.fill(child: CircularProgressIndicator(strokeWidth: 2)),
        if (proposal != null)
          PositionedDirectional(
            end: 0,
            bottom: 0,
            child: Badge(backgroundColor: colors.primary),
          ),
      ],
    );
    if (!widget.expanded) {
      return Material(
        color: colors.surface,
        elevation: 3,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onToggle,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Tooltip(message: l10n.ryanAppAssistant, child: avatar),
                if (status != null)
                  Flexible(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(8, 0, 8, 0),
                      child: Text(status, style: theme.textTheme.labelMedium),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }
    return Material(
      color: colors.surface,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 6, 0),
            child: Row(
              spacing: 10,
              children: [
                avatar,
                Expanded(
                  child: Text(
                    status ?? assistantName,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                IosIconButton(
                  icon: LucideIcons.minus400,
                  minSize: 44,
                  tooltip: l10n.chatInputBarCollapse,
                  onTap: () {
                    _focus.unfocus();
                    widget.onToggle();
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              controller: _scroll,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              children: [
                if (_messages.isEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 20, 12, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 12,
                      children: [
                        Text(
                          l10n.ryanAssistantIntro,
                          style: theme.textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                for (final message in _messages)
                  Align(
                    alignment: message.user
                        ? AlignmentDirectional.centerEnd
                        : AlignmentDirectional.centerStart,
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 470),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color: message.user
                            ? colors.secondaryContainer
                            : colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: SelectableText(message.text),
                    ),
                  ),
                if (proposal != null)
                  SectionCard(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 12, 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              proposal.label,
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(proposal.detail),
                            Wrap(
                              alignment: WrapAlignment.end,
                              spacing: 6,
                              children: [
                                TextButton(
                                  onPressed: () =>
                                      setState(() => _proposal = null),
                                  child: Text(l10n.sideDrawerCancel),
                                ),
                                FilledButton(
                                  style: proposal.destructive
                                      ? FilledButton.styleFrom(
                                          backgroundColor: colors.error,
                                          foregroundColor: colors.onError,
                                        )
                                      : null,
                                  onPressed: () => _apply(proposal),
                                  child: Text(
                                    proposal.destructive
                                        ? l10n.sideDrawerMenuDelete
                                        : proposal.destination != null
                                        ? l10n.ryanAssistantOpen
                                        : l10n.ryanAssistantApply,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: _input,
                    focusNode: _focus,
                    enabled: !_busy,
                    minLines: 1,
                    maxLines: 2,
                    maxLength: 1800,
                    decoration: InputDecoration(
                      counterText: '',
                      filled: true,
                      fillColor: colors.surfaceContainerHigh,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _send(),
                  ),
                ),
                IosIconButton(
                  icon: LucideIcons.arrowUp400,
                  minSize: 48,
                  tooltip: l10n.chatComposerSend,
                  onTap: _busy ? null : () => unawaited(_send()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
