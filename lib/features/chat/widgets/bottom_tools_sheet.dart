import '../utils/prompt_injection_selection.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../../core/models/assistant.dart';
import '../../../core/models/skills_binding.dart';
import '../../../core/providers/assistant_provider.dart';
import '../../../core/providers/instruction_injection_provider.dart';
import '../../../core/services/chat/chat_service.dart';
import '../../../core/services/haptics.dart';
import '../../../core/services/skills/skills_service.dart';
import '../../../icons/lucide_adapter.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/providers/world_book_provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/ios_tactile.dart';
import '../../home/widgets/instruction_injection_sheet.dart';
import '../../home/widgets/world_book_sheet.dart';
import '../../instruction_injection/pages/instruction_injection_page.dart';
import '../../world_book/pages/world_book_page.dart';
import '../../model/widgets/ocr_prompt_sheet.dart';
import '../../workspace/pages/skills_page.dart';
import '../../workspace/widgets/skills/conversation_skills_sheet.dart';
import '../utils/ensure_conversation.dart';
import 'package:Kelivo/theme/app_semantic_colors.dart';
import '../../../shared/widgets/feature_help_button.dart';
import '../../../theme/app_font_weights.dart';
import 'tools_sheet_row.dart';
import '../../browser/browser_navigation.dart';

/// Row that opens the session skills picker, and pushes the skills library on
/// a long press.
const Key sessionSkillsKey = ValueKey<String>('bottom-tools-session-skills');

class BottomToolsSheet extends StatelessWidget {
  const BottomToolsSheet({
    super.key,
    this.onCamera,
    this.onPhotos,
    this.onUpload,
    this.onClear,
    this.onTools,
    this.clearLabel,
    this.assistantId,
    this.conversationId,
    this.onClose,
    this.attachmentsOnly = false,
  });

  final VoidCallback? onCamera;
  final VoidCallback? onPhotos;
  final VoidCallback? onUpload;
  final VoidCallback? onClear;
  final VoidCallback? onTools;
  final String? clearLabel;
  final String? assistantId;
  final String? conversationId;
  final VoidCallback? onClose;
  final bool attachmentsOnly;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bg = context.overlaySurface;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.8;

    Widget roundedAction({
      required IconData icon,
      required String label,
      VoidCallback? onTap,
    }) {
      return Expanded(
        child: IosCardPress(
          baseColor: attachmentsOnly
              ? Theme.of(context).colorScheme.surfaceContainerHigh
              : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
          pressedScale: 0.98,
          padding: EdgeInsets.symmetric(
            horizontal: 6,
            vertical: attachmentsOnly ? 18 : 14,
          ),
          onTap: onTap,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 25,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: AppFontWeights.semibold,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Theme.of(
                context,
              ).colorScheme.shadow.withValues(alpha: 0.06),
              blurRadius: 20,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 10),
            Flexible(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ..._attachmentActions(
                      context: context,
                      l10n: l10n,
                      roundedAction: roundedAction,
                    ),
                    if (onTools != null) ...[
                      const SizedBox(height: 8),
                      ToolsSheetRow(
                        icon: Lucide.ToolCase,
                        label: l10n.chatInputBarToolsTooltip,
                        onTap: onTools,
                        trailing: ToolsSheetRow.chevron(context),
                      ),
                    ],
                    if (!attachmentsOnly) ...[
                      ToolsSheetRow(
                        key: const ValueKey('bottom-tools-browser'),
                        icon: Lucide.AppWindow,
                        label: l10n.browserTitle,
                        onTap: () {
                          final navigatorContext = Navigator.of(
                            context,
                          ).context;
                          onClose?.call();
                          unawaited(
                            openBrowserPage(
                              navigatorContext,
                              conversationId: conversationId,
                              assistantId: assistantId,
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      _LearningAndClearSection(
                        clearLabel: clearLabel,
                        onClear: onClear,
                        assistantId: assistantId,
                        conversationId: conversationId,
                        onClose: onClose,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _attachmentActions({
    required BuildContext context,
    required AppLocalizations l10n,
    required Widget Function({
      required IconData icon,
      required String label,
      VoidCallback? onTap,
    })
    roundedAction,
  }) {
    if (attachmentsOnly) {
      return [
        Row(
          spacing: 8,
          children: [
            if (onUpload != null)
              roundedAction(
                icon: LucideIcons.fileUp400,
                label: l10n.ryanAttachmentFiles,
                onTap: onUpload,
              ),
            if (onPhotos != null)
              roundedAction(
                icon: LucideIcons.imagePlus400,
                label: l10n.ryanAttachmentPhotos,
                onTap: onPhotos,
              ),
            if (onCamera != null)
              roundedAction(
                icon: LucideIcons.camera400,
                label: l10n.ryanAttachmentCamera,
                onTap: onCamera,
              ),
          ],
        ),
      ];
    }
    final actions = <Widget>[
      if (onPhotos != null)
        roundedAction(
          icon: LucideIcons.image600,
          label: l10n.bottomToolsSheetPhotos,
          onTap: onPhotos,
        ),
      if (onUpload != null)
        roundedAction(
          icon: LucideIcons.folderOpen600,
          label: l10n.bottomToolsSheetUpload,
          onTap: onUpload,
        ),
      if (onCamera != null)
        roundedAction(
          icon: LucideIcons.camera600,
          label: l10n.bottomToolsSheetCamera,
          onTap: onCamera,
        ),
    ];
    if (actions.isEmpty) return const [];
    return [
      Row(
        children: [
          Expanded(
            child: Text(
              l10n.chatComposerAddAttachment,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          FeatureHelpButton(message: l10n.featureHelpAttachments),
        ],
      ),
      const SizedBox(height: 6),
      DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(children: actions),
      ),
      const SizedBox(height: 12),
    ];
  }
}

class _LearningAndClearSection extends StatefulWidget {
  const _LearningAndClearSection({
    this.onClear,
    this.clearLabel,
    this.assistantId,
    this.conversationId,
    this.onClose,
  });
  final VoidCallback? onClear;
  final String? clearLabel;
  final String? assistantId;
  final String? conversationId;
  final VoidCallback? onClose;

  @override
  State<_LearningAndClearSection> createState() =>
      _LearningAndClearSectionState();
}

class _LearningAndClearSectionState extends State<_LearningAndClearSection> {
  String? _promptConversationId;

  Future<String?> _promptScopeId() async {
    if (_assistant()?.allowConversationPromptInjection != true) return null;
    return _promptConversationId ??= await ensureConversationId(
      context,
      conversationId: widget.conversationId,
      assistantId: widget.assistantId,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await Future.wait([
        context.read<WorldBookProvider>().initialize(),
        context.read<InstructionInjectionProvider>().initialize(),
      ]);
    });
  }

  Assistant? _assistant({bool listen = false}) {
    try {
      final provider = Provider.of<AssistantProvider>(context, listen: listen);
      final id = widget.assistantId;
      if (id != null) return provider.getById(id);
      return provider.currentAssistant;
    } catch (_) {
      return null;
    }
  }

  Future<void> _openSessionSkills() async {
    Haptics.light();
    final id = await ensureConversationId(
      context,
      conversationId: _promptConversationId ?? widget.conversationId,
      assistantId: widget.assistantId,
    );
    if (id == null || !mounted) return;
    _promptConversationId = id;
    await showConversationSkillsSheet(
      context,
      conversationId: id,
      assistant: _assistant(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsProvider>();
    final worldBookProvider = context.watch<WorldBookProvider>();
    final injections = context.watch<InstructionInjectionProvider>();
    final skills = context.watch<SkillsService>();
    final chat = context.watch<ChatService>();
    final assistant = _assistant(listen: true);
    final hasOcrModel =
        settings.ocrModelProvider != null && settings.ocrModelId != null;
    final hasWorldBooks = worldBookProvider.books.isNotEmpty;
    final scoped = assistant?.allowConversationPromptInjection == true;
    final scopeId = _promptConversationId ?? widget.conversationId;
    Set<String> activeIds(PromptSelectionKind kind) => scoped && scopeId == null
        ? <String>{}
        : promptSelectionIds(
            context,
            kind: kind,
            assistantId: widget.assistantId,
            conversationId: scoped ? scopeId : null,
          ).toSet();
    final activeWorldBookIds = activeIds(PromptSelectionKind.worldBook);
    final enabledWorldBookCount = worldBookProvider.books
        .where((book) => book.enabled && activeWorldBookIds.contains(book.id))
        .length;
    final activeInstructionIds = activeIds(PromptSelectionKind.instruction);
    final enabledInstructionCount = injections.items
        .where((item) => activeInstructionIds.contains(item.id))
        .length;
    final skillBinding = SkillsBinding.fromExtras(
      scopeId == null
          ? const {}
          : chat.getConversation(scopeId)?.extras ?? const {},
    );
    final enabledSkillCount = skills
        .resolveForAssistant(
          assistant,
          conversationOverride: skillBinding.skillIds,
        )
        .length;
    final chevron = ToolsSheetRow.chevron(context);
    Widget selectionTrailing(int enabled, int total) => enabled == 0
        ? chevron
        : Text(
            '$enabled/$total',
            style: TextStyle(
              fontSize: 13,
              fontWeight: AppFontWeights.medium,
              color: Theme.of(context).colorScheme.primary,
            ),
          );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ToolsSheetRow(
          key: sessionSkillsKey,
          icon: Lucide.WandSparkles,
          label: l10n.workspaceEntrySessionSkills,
          onTap: () => unawaited(_openSessionSkills()),
          onLongPress: () {
            Haptics.light();
            final rootNav = Navigator.of(context, rootNavigator: true);
            Navigator.of(context).maybePop();
            Future.microtask(() {
              if (!rootNav.mounted) return;
              unawaited(openSkillsPage(rootNav.context));
            });
          },
          trailing: selectionTrailing(enabledSkillCount, skills.skills.length),
        ),
        const SizedBox(height: 8),
        ToolsSheetRow(
          icon: Lucide.Layers,
          label: l10n.instructionInjectionTitle,
          onTap: () async {
            Haptics.light();
            final scoped =
                _assistant()?.allowConversationPromptInjection == true;
            final scopeId = await _promptScopeId();
            if (!context.mounted || (scoped && scopeId == null)) return;
            await showInstructionInjectionSheet(
              context,
              assistantId: widget.assistantId,
              conversationId: scopeId,
            );
          },
          onLongPress: () {
            Haptics.light();
            final rootNav = Navigator.of(context, rootNavigator: true);
            Navigator.of(context).maybePop();
            Future.microtask(() {
              rootNav.push(
                MaterialPageRoute(
                  builder: (_) => const InstructionInjectionPage(),
                ),
              );
            });
          },
          trailing: selectionTrailing(
            enabledInstructionCount,
            injections.items.length,
          ),
        ),
        if (hasWorldBooks) ...[
          const SizedBox(height: 8),
          ToolsSheetRow(
            icon: Lucide.BookOpen,
            label: l10n.worldBookTitle,
            onTap: () async {
              Haptics.light();
              final scoped =
                  _assistant()?.allowConversationPromptInjection == true;
              final scopeId = await _promptScopeId();
              if (!context.mounted || (scoped && scopeId == null)) return;
              await showWorldBookSheet(
                context,
                assistantId: widget.assistantId,
                conversationId: scopeId,
              );
            },
            onLongPress: () {
              Haptics.light();
              final rootNav = Navigator.of(context, rootNavigator: true);
              Navigator.of(context).maybePop();
              Future.microtask(() {
                rootNav.push(
                  MaterialPageRoute(builder: (_) => const WorldBookPage()),
                );
              });
            },
            trailing: selectionTrailing(
              enabledWorldBookCount,
              worldBookProvider.books.length,
            ),
          ),
        ],
        if (hasOcrModel) ...[
          const SizedBox(height: 8),
          ToolsSheetRow(
            icon: Lucide.Eye,
            label: l10n.bottomToolsSheetOcr,
            selected: settings.ocrEnabled,
            onTap: () async {
              Haptics.light();
              final sp = context.read<SettingsProvider>();
              await sp.setOcrEnabled(!sp.ocrEnabled);
              if (!context.mounted) return;
              Navigator.of(context).maybePop();
            },
            onLongPress: () => showOcrPromptSheet(context),
          ),
        ],
        const SizedBox(height: 8),
        ToolsSheetRow(
          icon: Lucide.workflow,
          label: l10n.contextManagement,
          onTap: () {
            Haptics.light();
            widget.onClear?.call();
          },
          trailing: chevron,
        ),
      ],
    );
  }
}
