import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../../core/models/reasoning_request.dart';
import '../../../core/providers/assistant_provider.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/services/api/chat_api_service.dart';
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

class AppAssistantPage extends StatefulWidget {
  const AppAssistantPage({
    super.key,
    required this.conversationId,
    required this.onSelectModel,
    required this.onConversationDeleted,
  });

  final String? conversationId;
  final VoidCallback onSelectModel;
  final Future<void> Function(String id) onConversationDeleted;

  @override
  State<AppAssistantPage> createState() => _AppAssistantPageState();
}

class _AppAssistantPageState extends State<AppAssistantPage> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _messages = <({String text, bool user, bool sendToModel})>[];
  AppAssistantProposal? _proposal;
  bool _busy = false;

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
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
    final assistant = context.read<AssistantProvider>().currentAssistant;
    final l10n = AppLocalizations.of(context)!;
    final model = resolveChatModel(
      settings,
      conversation: chats.getConversation(widget.conversationId ?? ''),
      assistant: assistant,
    );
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
      widget.onSelectModel();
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
        currentConversationId: widget.conversationId,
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
    } catch (_) {
      if (!mounted) return;
      setState(
        () => _messages.add((
          text: l10n.ryanAssistantRequestFailed,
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
      _proposal = null;
    });
    var succeeded = false;
    try {
      await proposal.apply!.call();
      succeeded = true;
    } catch (_) {
      // Report failure without exposing request details or provider credentials.
    }
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _busy = false;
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
    final proposal = _proposal;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.ryanAppAssistant),
        actions: [
          IosIconButton(
            icon: LucideIcons.globe400,
            minSize: 44,
            tooltip: l10n.chatInputBarSelectModelTooltip,
            onTap: _busy ? null : widget.onSelectModel,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 660),
          child: Column(
            children: [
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
                            Icon(
                              LucideIcons.botMessageSquare400,
                              size: 32,
                              color: colors.primary,
                            ),
                            Text(
                              l10n.ryanAssistantIntro,
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              l10n.ryanAssistantExamples,
                              style: theme.textTheme.bodyMedium,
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
                    if (_busy)
                      const Padding(
                        padding: EdgeInsets.all(12),
                        child: LinearProgressIndicator(),
                      ),
                  ],
                ),
              ),
              SafeArea(
                top: false,
                minimum: const EdgeInsets.fromLTRB(14, 8, 14, 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _input,
                        enabled: !_busy,
                        minLines: 1,
                        maxLines: 4,
                        maxLength: 1800,
                        decoration: InputDecoration(
                          counterText: '',
                          hintText: l10n.ryanAssistantInput,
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
        ),
      ),
    );
  }
}
