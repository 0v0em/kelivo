import '../services/chat_image_routing.dart';
import '../utils/model_display_helper.dart';
import '../../../core/app_brand.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, ValueListenable;
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'dart:ui' as ui;

import '../../../l10n/app_localizations.dart';
import '../../../shared/responsive/breakpoints.dart';
import '../../../shared/widgets/interactive_drawer.dart';
import '../widgets/side_drawer.dart';
import '../widgets/conversation_rename_dialog.dart';
import '../widgets/conversation_title_builder.dart';
import '../../../icons/lucide_adapter.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/providers/assistant_provider.dart';
import '../../../core/services/haptics.dart';
import '../../../shared/animations/widgets.dart';
import '../../../shared/widgets/ios_tactile.dart';
import '../../chat/widgets/frosted/chat_frosted_backdrop.dart';
import '../../chat/widgets/chat_assistant_background.dart';
import '../widgets/assistant_avatar.dart';
import '../widgets/assistant_entry_actions.dart';
import '../../model/widgets/mobile_model_title.dart';
import 'package:Kelivo/theme/app_font_weights.dart';

/// Mobile layout scaffold for the home page
/// This widget handles only the structural layout - AppBar, drawer, body structure
/// All message list rendering and input bar logic remain in home_page.dart
class HomeMobileScaffold extends StatelessWidget {
  const HomeMobileScaffold({
    super.key,
    required this.scaffoldKey,
    required this.drawerController,
    required this.assistantPickerCloseTick,
    required this.loadingConversationIds,
    required this.conversationId,
    required this.providerName,
    required this.modelDisplay,
    this.creationDraft,
    this.previewModel,
    required this.onToggleDrawer,
    required this.onDismissKeyboard,
    required this.onSelectConversation,
    required this.onNewConversation,
    required this.onOpenConversationNavigation,
    required this.onCreateNewConversation,
    required this.onToggleTemporaryConversation,
    required this.onSelectModel,
    required this.canToggleTemporaryConversation,
    required this.temporaryConversationEnabled,
    required this.onOpenSearchResult,
    this.appBarOverride,
    this.onClosedSwipeRight,
    this.onOpenConversationSettings,
    this.onOpenCreation,
    this.onOpenAppAssistant,
    this.onReturnToChat,
    this.creationSelected = false,
    this.welcome = false,
    required this.body,
  });

  final GlobalKey<ScaffoldState> scaffoldKey;
  final InteractiveDrawerController drawerController;
  final ValueNotifier<int> assistantPickerCloseTick;
  final Set<String> loadingConversationIds;
  final String? conversationId;
  final String? providerName;
  final String? modelDisplay;
  final ValueListenable<ChatCreationDraft>? creationDraft;
  final ModelDisplayInfo? Function(ChatCreationDraft)? previewModel;
  final VoidCallback onToggleDrawer;
  final VoidCallback onDismissKeyboard;
  final void Function(String id) onSelectConversation;
  final VoidCallback onNewConversation;
  final VoidCallback onOpenConversationNavigation;
  final Future<void> Function() onCreateNewConversation;
  final Future<void> Function() onToggleTemporaryConversation;
  final VoidCallback onSelectModel;
  final bool canToggleTemporaryConversation;
  final bool temporaryConversationEnabled;
  final Future<void> Function(
    String conversationId,
    String messageId,
    String? surfaceKey,
  )
  onOpenSearchResult;
  final PreferredSizeWidget? appBarOverride;
  final VoidCallback? onClosedSwipeRight;
  final VoidCallback? onOpenConversationSettings;
  final VoidCallback? onOpenCreation;
  final VoidCallback? onOpenAppAssistant;
  final VoidCallback? onReturnToChat;
  final bool creationSelected;
  final bool welcome;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final width = MediaQuery.sizeOf(context).width;
    final frostedPhoneDrawer = AppBrand.isVio && width < AppBreakpoints.tablet;

    return InteractiveDrawer(
      controller: drawerController,
      side: DrawerSide.left,
      onClosedSwipeRight: onClosedSwipeRight,
      drawerWidth: frostedPhoneDrawer
          ? width
          : width * (AppBrand.isVio ? .86 : .75),
      overlaysContent: frostedPhoneDrawer,
      scrimColor: cs.onSurface,
      maxScrimOpacity: frostedPhoneDrawer ? 0 : 0.12,
      barrierDismissible: true,
      drawer: SideDrawer(
        userName: context.watch<UserProvider>().name,
        frostedPhoneDrawer: frostedPhoneDrawer,
        onReturnToChat: onReturnToChat,
        assistantName: _getAssistantName(context),
        onOpenCreation: onOpenCreation,
        onOpenAppAssistant: onOpenAppAssistant,
        creationSelected: creationSelected,
        closePickerTicker: assistantPickerCloseTick,
        loadingConversationIds: loadingConversationIds,
        onOpenSearchResult: (conversationId, messageId, surfaceKey) {
          // The drawer leaves while the search page fades, so the page
          // gives way to the conversation rather than to the sidebar.
          drawerController.close();
          return onOpenSearchResult(conversationId, messageId, surfaceKey);
        },
        onSelectConversation: (id, {closeDrawer = true}) {
          onSelectConversation(id);
          if (closeDrawer) drawerController.close();
        },
        onNewConversation: ({closeDrawer = true}) async {
          await onCreateNewConversation();
          if (closeDrawer) drawerController.close();
        },
      ),
      child: ChatFrostedBackdrop(
        backdrop: const MobileBackgroundLayer(),
        child: Scaffold(
          key: scaffoldKey,
          resizeToAvoidBottomInset: true,
          extendBodyBehindAppBar: true,
          backgroundColor: Colors.transparent,
          appBar: creationSelected
              ? null
              : appBarOverride ?? _buildAppBar(context, cs),
          body: body,
        ),
      ),
    );
  }

  String _getAssistantName(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final a = context.watch<AssistantProvider>().currentAssistant;
    final n = a?.name.trim();
    return (n == null || n.isEmpty) ? l10n.homePageDefaultAssistant : n;
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, ColorScheme cs) {
    final l10n = AppLocalizations.of(context)!;
    final isDesktopPlatform =
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux;
    final useNewAssistantAvatarUx = context
        .watch<SettingsProvider>()
        .useNewAssistantAvatarUx;
    final temporarySelected =
        canToggleTemporaryConversation && temporaryConversationEnabled;
    final conversationTitle = ConversationTitleBuilder(
      conversationId: conversationId,
      isTemporary: temporaryConversationEnabled,
      builder: (context, title) {
        final label = AnimatedTextSwap(
          text: title,
          maxLines: AppBrand.isVio ? 1 : null,
          overflow: AppBrand.isVio ? TextOverflow.ellipsis : null,
          style: TextStyle(
            fontSize: isDesktopPlatform ? 14 : 16,
            fontWeight: AppFontWeights.semibold,
          ),
        );
        final id = conversationId;
        if (!AppBrand.isVio || id == null) return label;
        return Tooltip(
          message: onOpenConversationSettings == null
              ? l10n.sideDrawerMenuRename
              : l10n.ryanConversationSettings,
          child: InkWell(
            borderRadius: BorderRadius.circular(6),
            onTap:
                onOpenConversationSettings ??
                () => showConversationRenameDialog(context, id),
            child: label,
          ),
        );
      },
    );
    Widget modelTitle(ModelDisplayInfo? preview) => AppBrand.isVio
        ? MobileModelTitle(
            model: preview == null ? modelDisplay : preview.modelDisplay,
            providerId: preview == null
                ? providerName
                : preview.providerKey ?? preview.providerName,
            asCaption: true,
            onTap: onSelectModel,
          )
        : _buildModelCaption(
            context,
            preview == null ? modelDisplay : preview.modelDisplay,
            preview == null ? providerName : preview.providerName,
          );

    return AppBar(
      systemOverlayStyle: (Theme.of(context).brightness == Brightness.dark)
          ? const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            )
          : const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppBrand.isVio ? cs.surface : cs.surfaceContainerHigh,
            shape: BoxShape.circle,
          ),
          child: IosIconButton(
            size: 20,
            minSize: 44,
            shape: BoxShape.circle,
            icon: AppBrand.isVio
                ? LucideIcons.menu400
                : LucideIcons.panelLeft600,
            tooltip: AppBrand.isVio
                ? l10n.ryanDrawerChats
                : l10n.sideDrawerHistory,
            onTap: () {
              onDismissKeyboard();
              onToggleDrawer();
            },
          ),
        ),
      ),
      titleSpacing: 6,
      title: Row(
        children: [
          if (!AppBrand.isVio && useNewAssistantAvatarUx && !welcome) ...[
            _buildAssistantTitleAvatar(context),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                conversationTitle,
                if (creationDraft case final draft?)
                  ValueListenableBuilder<ChatCreationDraft>(
                    valueListenable: draft,
                    builder: (context, value, _) =>
                        modelTitle(previewModel?.call(value)),
                  )
                else
                  modelTitle(null),
              ],
            ),
          ),
        ],
      ),
      actions: [
        if (AppBrand.isVio || !welcome)
          IosIconButton(
            size: 20,
            minSize: 44,
            onTap: welcome ? null : onOpenConversationNavigation,
            enabled: !welcome,
            tooltip: AppBrand.isVio
                ? l10n.conversationFindOpenTooltip
                : l10n.miniMapTooltip,
            icon: AppBrand.isVio ? LucideIcons.search400 : LucideIcons.map600,
          ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppBrand.isVio
                ? temporarySelected
                      ? cs.secondaryContainer
                      : cs.surface
                : cs.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: IosIconButton(
            size: 22,
            minSize: 44,
            shape: BoxShape.circle,
            color: AppBrand.isVio ? cs.onSurface : cs.onPrimaryContainer,
            onTap: () async {
              if (canToggleTemporaryConversation) {
                await onToggleTemporaryConversation();
              } else {
                await onCreateNewConversation();
              }
            },
            tooltip: canToggleTemporaryConversation
                ? l10n.temporaryChatToggleTooltip
                : l10n.titleForLocale,
            icon: AppBrand.isVio
                ? (canToggleTemporaryConversation
                      ? Lucide.HatGlasses
                      : LucideIcons.plus400)
                : canToggleTemporaryConversation &&
                      !temporaryConversationEnabled
                ? LucideIcons.messageCircleDashed600
                : LucideIcons.messageCirclePlus600,
            builder:
                !AppBrand.isVio &&
                    canToggleTemporaryConversation &&
                    temporaryConversationEnabled
                ? (color) => SvgPicture.asset(
                    'assets/icons/temporary_chat_checked.svg',
                    width: 22,
                    height: 22,
                    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                  )
                : null,
          ),
        ),

        const SizedBox(width: 4),
      ],
    );
  }

  Widget _buildModelCaption(
    BuildContext context,
    String? modelDisplay,
    String? providerName,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    return Tooltip(
      message: l10n.chatInputBarSelectModelTooltip,
      child: Semantics(
        button: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: onSelectModel,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: AnimatedTextSwap(
                    text: modelDisplay == null
                        ? AppBrand.isVio
                              ? l10n.ryanNoActiveModel
                              : l10n.chatInputBarSelectModelTooltip
                        : providerName == null
                        ? modelDisplay
                        : '$modelDisplay ($providerName)',
                    style: TextStyle(
                      fontSize: 12,
                      color: !AppBrand.isVio && modelDisplay == null
                          ? cs.primary
                          : cs.onSurfaceVariant,
                      fontWeight: AppBrand.isVio ? null : AppFontWeights.medium,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 3),
                Icon(
                  AppBrand.isVio
                      ? LucideIcons.chevronDown400
                      : LucideIcons.chevronDown600,
                  size: 13,
                  color: cs.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAssistantTitleAvatar(BuildContext context) {
    final assistantProvider = context.watch<AssistantProvider>();
    final currentAssistant = assistantProvider.currentAssistant;
    final currentAssistantId = assistantProvider.currentAssistantId;

    return IosCardPress(
      borderRadius: BorderRadius.circular(999),
      baseColor: Colors.transparent,
      padding: const EdgeInsets.all(2),
      longPressTimeout: const Duration(milliseconds: 280),
      onTap: () {
        onDismissKeyboard();
        onToggleDrawer();
      },
      onLongPress: currentAssistantId == null
          ? null
          : () {
              Haptics.light();
              AssistantEntryActions.openAssistantSettings(
                context,
                currentAssistantId,
              );
            },
      child: AssistantAvatar(
        assistant: currentAssistant,
        fallbackName: _getAssistantName(context),
        size: 28,
      ),
    );
  }
}

/// Mobile background widget with assistant-specific image and gradient overlay
class MobileBackgroundLayer extends StatelessWidget {
  const MobileBackgroundLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return const ChatAssistantBackground();
  }
}

/// Scroll navigation buttons (scroll to bottom + scroll to previous message)
class ScrollNavigationButtons extends StatelessWidget {
  const ScrollNavigationButtons({
    super.key,
    required this.showJumpToBottom,
    required this.inputBarHeight,
    required this.hasMessages,
    required this.onScrollToBottom,
    required this.onScrollToPreviousQuestion,
  });

  final bool showJumpToBottom;
  final double inputBarHeight;
  final bool hasMessages;
  final VoidCallback onScrollToBottom;
  final VoidCallback onScrollToPreviousQuestion;

  @override
  Widget build(BuildContext context) {
    final showSetting = context.watch<SettingsProvider>().showMessageNavButtons;
    if (!showSetting || !hasMessages) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomOffset = inputBarHeight + 12;

    return Stack(
      children: [
        // Scroll to bottom button
        Align(
          alignment: Alignment.bottomRight,
          child: SafeArea(
            top: false,
            bottom: false,
            child: IgnorePointer(
              ignoring: !showJumpToBottom,
              child: AnimatedScale(
                scale: showJumpToBottom ? 1.0 : 0.9,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  opacity: showJumpToBottom ? 1 : 0,
                  child: Padding(
                    padding: EdgeInsets.only(right: 16, bottom: bottomOffset),
                    child: _ScrollButton(
                      isDark: isDark,
                      icon: Lucide.ChevronDown,
                      onTap: onScrollToBottom,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        // Scroll to previous message button
        Align(
          alignment: Alignment.bottomRight,
          child: SafeArea(
            top: false,
            bottom: false,
            child: IgnorePointer(
              ignoring: !showJumpToBottom,
              child: AnimatedScale(
                scale: showJumpToBottom ? 1.0 : 0.9,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  opacity: showJumpToBottom ? 1 : 0,
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: 16,
                      bottom: bottomOffset + 52,
                    ),
                    child: _ScrollButton(
                      isDark: isDark,
                      icon: Lucide.ChevronUp,
                      onTap: onScrollToPreviousQuestion,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ScrollButton extends StatelessWidget {
  const _ScrollButton({
    required this.isDark,
    required this.icon,
    required this.onTap,
  });

  final bool isDark;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ClipOval(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          decoration: BoxDecoration(
            color: isDark
                ? cs.onSurface.withValues(alpha: 0.06)
                : cs.surface.withValues(alpha: 0.07),
            shape: BoxShape.circle,
            border: Border.all(
              color: isDark
                  ? cs.onSurface.withValues(alpha: 0.10)
                  : cs.outline.withValues(alpha: 0.20),
              width: 1,
            ),
          ),
          child: Material(
            type: MaterialType.transparency,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Icon(
                  icon,
                  size: 16,
                  color: cs.onSurface.withValues(alpha: isDark ? 1.0 : 0.87),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Selection mode toolbar overlay
class SelectionToolbarOverlay extends StatelessWidget {
  const SelectionToolbarOverlay({
    super.key,
    required this.visible,
    required this.onCancel,
    required this.onConfirm,
  });

  final bool visible;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Align(
      alignment: Alignment.bottomCenter,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 122),
          child: AnimatedSlide(
            offset: visible ? Offset.zero : const Offset(0, 1),
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            child: AnimatedOpacity(
              opacity: visible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              child: IgnorePointer(
                ignoring: !visible,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _GlassCircleButton(
                      icon: Lucide.X,
                      color: cs.onSurface,
                      onTap: onCancel,
                      semanticLabel: l10n.homePageCancel,
                    ),
                    const SizedBox(width: 14),
                    _GlassCircleButton(
                      icon: Lucide.Check,
                      color: cs.primary,
                      onTap: onConfirm,
                      semanticLabel: l10n.homePageDone,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassCircleButton extends StatefulWidget {
  const _GlassCircleButton({
    required this.icon,
    required this.color,
    required this.onTap,
    this.semanticLabel,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final String? semanticLabel;

  @override
  State<_GlassCircleButton> createState() => _GlassCircleButtonState();
}

class _GlassCircleButtonState extends State<_GlassCircleButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final glassBase = cs.surface.withValues(alpha: 0.06);
    final overlay = cs.onSurface.withValues(alpha: isDark ? 0.06 : 0.05);
    final tileColor = _pressed
        ? Color.alphaBlend(overlay, glassBase)
        : glassBase;
    final borderColor = cs.outlineVariant.withValues(alpha: 0.10);

    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 110),
          curve: Curves.easeOutCubic,
          child: ClipOval(
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: tileColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: borderColor, width: 1.0),
                ),
                child: Center(
                  child: Icon(widget.icon, size: 18, color: widget.color),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
