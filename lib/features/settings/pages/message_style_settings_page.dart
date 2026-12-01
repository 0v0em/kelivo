import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../../core/app_brand.dart';
import '../../../core/models/image_edit_document.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/services/storage/attachment_file_lock.dart';
import '../../../icons/lucide_adapter.dart';
import '../../../icons/reasoning_icons.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/services/haptics.dart';
import '../../../shared/widgets/ios_settings_rows.dart';
import '../../../shared/widgets/ios_switch.dart';
import '../../../shared/widgets/ios_tactile.dart';
import '../../../shared/widgets/ios_tile_button.dart';
import '../../../shared/widgets/snackbar.dart';
import '../../../theme/app_font_weights.dart';
import '../../../theme/app_semantic_colors.dart';
import '../../../theme/chat_bubble_style.dart';
import '../../../theme/custom_theme.dart';
import '../../../theme/palettes.dart';
import '../../../theme/theme_factory.dart';
import '../../../utils/app_directories.dart';
import '../../../utils/image_compressor.dart';
import '../../../utils/platform_utils.dart';
import '../../../utils/sandbox_path_resolver.dart';
import '../../chat/pages/image_editor_page.dart';
import '../../chat/utils/image_edit_renderer.dart';
import '../../chat/widgets/chat_surface.dart';
import '../../chat/widgets/frosted/chat_frosted_backdrop.dart';
import '../../chat/widgets/frosted/frosted_surface.dart';
import '../../home/pages/home_mobile_layout.dart';
import '../widgets/custom_theme_widgets.dart';
import 'package:Kelivo/shared/widgets/section_card.dart';

class MessageStyleSettingsPage extends StatelessWidget {
  const MessageStyleSettingsPage({super.key, this.backgroundOnly = false});

  final bool backgroundOnly;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(
        leading: Tooltip(
          message: l10n.settingsPageBackButton,
          child: IosIconButton(
            icon: Lucide.ArrowLeft,
            color: cs.onSurface,
            size: 22,
            minSize: 44,
            semanticLabel: l10n.settingsPageBackButton,
            onTap: () => Navigator.of(context).maybePop(),
          ),
        ),
        title: Text(
          backgroundOnly
              ? l10n.ryanBubbleBackground
              : l10n.messageStyleSettingsPageTitle,
        ),
        actions: [
          Tooltip(
            message: l10n.messageStyleSettingsPageReset,
            child: IosIconButton(
              icon: Lucide.RotateCcw,
              color: cs.onSurface,
              size: 20,
              minSize: 44,
              semanticLabel: l10n.messageStyleSettingsPageReset,
              onTap: () => resetMessageStyleSettings(
                context,
                backgroundOnly: backgroundOnly,
              ),
            ),
          ),
        ],
      ),
      body: MessageStyleSettingsBody(backgroundOnly: backgroundOnly),
    );
  }
}

Future<void> resetMessageStyleSettings(
  BuildContext context, {
  bool backgroundOnly = false,
}) async {
  final ok = await _confirmReset(context, backgroundOnly: backgroundOnly);
  if (!ok || !context.mounted) return;
  final settings = context.read<SettingsProvider>();
  if (backgroundOnly) {
    for (final target in [
      ChatBubbleStyleTarget.user,
      ChatBubbleStyleTarget.assistant,
    ]) {
      final style = settings.chatBubbleStyleOverridesFor(target);
      await settings.setChatBubbleStyleOverridesFor(
        target,
        style.copyWith(
          customBackground: () => null,
          backgroundArgbLight: () => null,
          backgroundArgbDark: () => null,
          frostedOpacity: () => null,
          solidOpacity: () => null,
          blurSigma: () => null,
        ),
      );
    }
    await settings.setChatMessageBackgroundStyle(
      ChatMessageBackgroundStyle.defaultStyle,
    );
    return;
  }
  await Future.wait([
    settings.setChatBubbleStyleOverrides(const ChatBubbleStyleOverrides()),
    settings.resetThinkingToolCardStyle(),
    settings.setShowAssistantBodyBubble(true),
  ]);
}

Future<void> showMessageStyleSettingsDialog(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  final cs = Theme.of(context).colorScheme;
  return showAppDialog<void>(
    context,
    maxWidth: 520,
    child: SizedBox(
      height: MediaQuery.of(context).size.height * 0.82,
      child: Column(
        children: [
          AppDialogHeader(
            title: l10n.messageStyleSettingsPageTitle,
            actions: [
              IosIconButton(
                icon: Lucide.RotateCcw,
                size: 18,
                color: cs.onSurface.withValues(alpha: 0.62),
                semanticLabel: l10n.messageStyleSettingsPageReset,
                onTap: () => resetMessageStyleSettings(context),
              ),
            ],
          ),
          const Expanded(child: MessageStyleSettingsBody()),
        ],
      ),
    ),
  );
}

class MessageStyleSettingsBody extends StatefulWidget {
  const MessageStyleSettingsBody({super.key, this.backgroundOnly = false});

  final bool backgroundOnly;

  @override
  State<MessageStyleSettingsBody> createState() =>
      _MessageStyleSettingsBodyState();
}

class _BubbleBackgroundEditor extends StatefulWidget {
  const _BubbleBackgroundEditor();

  @override
  State<_BubbleBackgroundEditor> createState() =>
      _BubbleBackgroundEditorState();
}

class _BubbleBackgroundEditorState extends State<_BubbleBackgroundEditor> {
  ChatBubbleStyleTarget _target = ChatBubbleStyleTarget.assistant;
  bool _choosingPhoto = false;

  Future<void> _pickPhoto(
    Future<void> Function(ChatBubbleBackground) save,
  ) async {
    if (_choosingPhoto) return;
    setState(() => _choosingPhoto = true);
    try {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1440,
        maxHeight: 1440,
        imageQuality: 90,
      );
      if (photo == null || !mounted) return;
      final image = EditorImage(id: 0, path: photo.path);
      await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) => ImageEditorPage(
            images: [image],
            startInCropMode: true,
            onRetry: (_) async => image,
            onRemove: (_) {},
            onSave: (edits) => AttachmentFileLock.synchronized(() async {
              final directory = await AppDirectories.getImagesDirectory();
              final stored = await ImageEditRenderer.export(
                sourcePath: photo.path,
                document: edits[image.id] ?? const ImageEditDocument(),
                directory: Directory('${directory.path}/bubble_backgrounds'),
                config: const ImageCompressConfig(
                  enabled: true,
                  quality: 85,
                  maxLongEdge: 1440,
                  includeTransparent: true,
                ),
              );
              await save(
                ChatBubbleBackground(
                  ChatBubbleBackgroundKind.image,
                  imagePath: SandboxPathResolver.canonicalize(stored.path),
                ),
              );
            }),
          ),
        ),
      );
    } catch (_) {
      if (mounted) {
        showAppSnackBar(
          context,
          message: AppLocalizations.of(context)!.backgroundIconError,
          type: NotificationType.error,
        );
      }
    } finally {
      if (mounted) setState(() => _choosingPhoto = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final settings = context.watch<SettingsProvider>();
    final target = _target;
    final overrides = settings.chatBubbleStyleOverridesFor(target);
    final isDark = theme.brightness == Brightness.dark;
    final oldColor = isDark
        ? overrides.backgroundArgbDark ?? overrides.backgroundArgbLight
        : overrides.backgroundArgbLight ?? overrides.backgroundArgbDark;
    final current =
        overrides.customBackground ??
        ChatBubbleBackground(switch (settings.chatMessageBackgroundStyle) {
          ChatMessageBackgroundStyle.defaultStyle =>
            ChatBubbleBackgroundKind.defaultStyle,
          ChatMessageBackgroundStyle.frosted =>
            ChatBubbleBackgroundKind.frosted,
          ChatMessageBackgroundStyle.solid => ChatBubbleBackgroundKind.solid,
        }, colorArgb: oldColor);
    final gradient = current.kind == ChatBubbleBackgroundKind.gradient;
    final start = Color(
      current.colorArgb ??
          (gradient ? cs.primaryContainer : cs.surfaceContainerHigh).toARGB32(),
    );
    final end = Color(current.endArgb ?? cs.tertiaryContainer.toARGB32());

    Future<void> save(ChatBubbleBackground background) {
      final latest = settings.chatBubbleStyleOverridesFor(target);
      return settings.setChatBubbleStyleOverridesFor(
        target,
        latest.copyWith(customBackground: () => background),
      );
    }

    Future<void> pickColor(
      String label,
      Color initial, {
      bool last = false,
    }) async {
      final color = await showAppColorPicker(
        context,
        title: label,
        initial: initial,
      );
      if (color == null || !mounted) return;
      await save(
        ChatBubbleBackground(
          current.kind,
          colorArgb: last ? start.toARGB32() : _opaqueArgb(color),
          endArgb: gradient
              ? (last ? _opaqueArgb(color) : end.toARGB32())
              : null,
          direction: current.direction,
        ),
      );
    }

    Widget option(ChatBubbleBackgroundKind kind, String label, IconData icon) =>
        IosNavRow(
          icon: icon,
          label: label,
          subtitle: kind == ChatBubbleBackgroundKind.image
              ? l10n.backgroundIconImage
              : null,
          trailing: current.kind == kind
              ? Icon(Lucide.Check, size: 18, color: cs.primary)
              : const SizedBox(width: 18),
          onTap: () {
            if (kind == ChatBubbleBackgroundKind.image) {
              _pickPhoto(save);
            } else if (current.kind != kind) {
              final color = switch (kind) {
                ChatBubbleBackgroundKind.gradient =>
                  cs.primaryContainer.toARGB32(),
                ChatBubbleBackgroundKind.solid =>
                  cs.surfaceContainerHigh.toARGB32(),
                _ => null,
              };
              save(
                ChatBubbleBackground(
                  kind,
                  colorArgb: kind == ChatBubbleBackgroundKind.defaultStyle
                      ? null
                      : current.colorArgb ?? color,
                  endArgb: kind == ChatBubbleBackgroundKind.gradient
                      ? cs.tertiaryContainer.toARGB32()
                      : null,
                ),
              );
            }
          },
        );

    return SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _SegmentedToggle(
            segments: [
              (label: l10n.messageStyleSettingsPageRoleUser, icon: Lucide.User),
              (
                label: l10n.messageStyleSettingsPageRoleAssistant,
                icon: Lucide.Bot,
              ),
            ],
            index: target.index,
            onChanged: (index) =>
                setState(() => _target = ChatBubbleStyleTarget.values[index]),
          ),
          const SizedBox(height: 12),
          SectionCard(
            children: [
              option(
                ChatBubbleBackgroundKind.defaultStyle,
                l10n.displaySettingsPageChatMessageBackgroundDefault,
                Lucide.Square,
              ),
              const IosRowDivider(),
              option(
                ChatBubbleBackgroundKind.frosted,
                l10n.displaySettingsPageChatMessageBackgroundFrosted,
                Lucide.Droplets,
              ),
              const IosRowDivider(),
              option(
                ChatBubbleBackgroundKind.solid,
                l10n.displaySettingsPageChatMessageBackgroundSolid,
                Lucide.Palette,
              ),
              const IosRowDivider(),
              option(
                ChatBubbleBackgroundKind.gradient,
                l10n.ryanBubbleGradient,
                Lucide.SunMoon,
              ),
              const IosRowDivider(),
              option(
                ChatBubbleBackgroundKind.image,
                l10n.creationImage,
                Lucide.Image,
              ),
            ],
          ),
          if (current.kind == ChatBubbleBackgroundKind.frosted ||
              current.kind == ChatBubbleBackgroundKind.solid ||
              gradient) ...[
            const SizedBox(height: 12),
            SectionCard(
              children: [
                _ColorRow(
                  label: gradient
                      ? l10n.ryanBubbleGradientStart
                      : l10n.messageStyleSettingsPageBackgroundColor,
                  color: start,
                  onTap: () => pickColor(
                    gradient
                        ? l10n.ryanBubbleGradientStart
                        : l10n.messageStyleSettingsPageBackgroundColor,
                    start,
                  ),
                ),
                if (gradient) ...[
                  const IosRowDivider(),
                  _ColorRow(
                    label: l10n.ryanBubbleGradientEnd,
                    color: end,
                    onTap: () =>
                        pickColor(l10n.ryanBubbleGradientEnd, end, last: true),
                  ),
                ],
              ],
            ),
          ],
          if (gradient) ...[
            const SizedBox(height: 8),
            _SegmentedToggle(
              segments: [
                (label: l10n.ryanBubbleGradientHorizontal, icon: null),
                (label: l10n.ryanBubbleGradientVertical, icon: null),
                (label: l10n.ryanBubbleGradientDiagonal, icon: null),
              ],
              index: current.direction.index,
              onChanged: (index) => save(
                ChatBubbleBackground(
                  current.kind,
                  colorArgb: start.toARGB32(),
                  endArgb: end.toARGB32(),
                  direction: ChatBubbleGradientDirection.values[index],
                ),
              ),
            ),
          ],
          if (settings.chatMessageBackgroundStyleFor(
                ChatBubbleStyleTarget.assistant,
              ) !=
              ChatMessageBackgroundStyle.defaultStyle) ...[
            const SizedBox(height: 12),
            SectionCard(
              child: _SwitchRow(
                label: l10n.messageStyleSettingsPageShowAssistantBodyBubble,
                subtitle: l10n
                    .messageStyleSettingsPageShowAssistantBodyBubbleSubtitle,
                value: settings.showAssistantBodyBubble,
                onChanged: settings.setShowAssistantBodyBubble,
              ),
            ),
          ],
          const SizedBox(height: 12),
          _preview(context, l10n),
        ],
      ),
    );
  }

  Widget _preview(BuildContext context, AppLocalizations l10n) {
    final cs = Theme.of(context).colorScheme;
    Widget bubble(bool user) => Align(
      alignment: user
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: buildSharedChatSurface(
        context,
        target: user
            ? ChatBubbleStyleTarget.user
            : ChatBubbleStyleTarget.assistant,
        borderRadius: BorderRadius.circular(16),
        padding: const EdgeInsets.all(12),
        defaultColor: user ? chatUserDefaultBubbleFill(cs) : null,
        bare: !chatMessageShowsBubble(context, isUser: user),
        child: Text(
          user
              ? l10n.messageStyleSettingsPagePreviewUser
              : l10n.messageStyleSettingsPagePreviewAssistant,
          style: chatPersonalizedTextStyle(context, isUser: user),
        ),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Positioned.fill(child: ColoredBox(color: cs.surfaceContainerLow)),
          const Positioned.fill(child: MobileBackgroundLayer()),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                bubble(true),
                const SizedBox(height: 12),
                bubble(false),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageStyleSettingsBodyState extends State<MessageStyleSettingsBody> {
  bool? _editingDark;
  ChatBubbleStyleTarget _editingTarget = ChatBubbleStyleTarget.assistant;
  ThemeData? _cachedLightTheme;
  ThemeData? _cachedDarkTheme;
  String? _previewThemeKey;

  bool get _isEditingDark =>
      _editingDark ?? Theme.of(context).brightness == Brightness.dark;

  @override
  Widget build(BuildContext context) {
    if (widget.backgroundOnly) return const _BubbleBackgroundEditor();
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsProvider>();
    final style = settings.chatMessageBackgroundStyle;
    final customCards =
        settings.canCustomizeThinkingToolCards &&
        settings.customizeThinkingToolCards;
    final editingTarget =
        !customCards && _editingTarget == ChatBubbleStyleTarget.thinkingToolCard
        ? ChatBubbleStyleTarget.assistant
        : _editingTarget;
    final overrides = settings.chatBubbleStyleOverridesFor(editingTarget);
    Future<void> updateOverrides(ChatBubbleStyleOverrides value) =>
        settings.setChatBubbleStyleOverridesFor(editingTarget, value);
    final editingDark = _isEditingDark;
    final isDefault = style == ChatMessageBackgroundStyle.defaultStyle;
    final previewThemes = _previewThemes(context);
    final lightTheme = previewThemes.$1;
    final darkTheme = previewThemes.$2;
    final previewTheme = editingDark ? darkTheme : lightTheme;
    final resolved = resolveBubbleStyle(
      previewTheme.colorScheme,
      previewTheme.brightness,
      style,
      overrides,
    );

    final stylePicker = SectionCard(
      children: [
        _StyleRow(
          style: ChatMessageBackgroundStyle.defaultStyle,
          label: l10n.displaySettingsPageChatMessageBackgroundDefault,
          subtitle: l10n.messageStyleSettingsPageStyleDefaultSubtitle,
          selected: isDefault,
          onTap: () => settings.setChatMessageBackgroundStyle(
            ChatMessageBackgroundStyle.defaultStyle,
          ),
        ),
        _iosDivider(context),
        _StyleRow(
          style: ChatMessageBackgroundStyle.frosted,
          label: l10n.displaySettingsPageChatMessageBackgroundFrosted,
          subtitle: l10n.messageStyleSettingsPageStyleFrostedSubtitle,
          selected: style == ChatMessageBackgroundStyle.frosted,
          onTap: () => settings.setChatMessageBackgroundStyle(
            ChatMessageBackgroundStyle.frosted,
          ),
        ),
        _iosDivider(context),
        _StyleRow(
          style: ChatMessageBackgroundStyle.solid,
          label: l10n.displaySettingsPageChatMessageBackgroundSolid,
          subtitle: l10n.messageStyleSettingsPageStyleSolidSubtitle,
          selected: style == ChatMessageBackgroundStyle.solid,
          onTap: () => settings.setChatMessageBackgroundStyle(
            ChatMessageBackgroundStyle.solid,
          ),
        ),
      ],
    );

    final layoutCard = SectionCard(
      children: [
        if (!isDefault)
          _SwitchRow(
            label: l10n.messageStyleSettingsPageShowAssistantBodyBubble,
            subtitle:
                l10n.messageStyleSettingsPageShowAssistantBodyBubbleSubtitle,
            value: settings.assistantBodyBubbleVisible,
            onChanged: settings.setShowAssistantBodyBubble,
          ),
        if (settings.assistantBubbleLayoutEnabled) ...[
          if (!isDefault) _iosDivider(context),
          _SwitchRow(
            label: l10n.messageStyleSettingsPageAssistantFitContent,
            subtitle: l10n.messageStyleSettingsPageAssistantFitContentSubtitle,
            value: settings.assistantBubbleFitContent,
            onChanged: settings.setAssistantBubbleFitContent,
          ),
          _iosDivider(context),
          _SwitchRow(
            label: l10n.messageStyleSettingsPageAssistantSplitParagraphs,
            subtitle:
                l10n.messageStyleSettingsPageAssistantSplitParagraphsSubtitle,
            value: settings.assistantBubbleSplitParagraphs,
            onChanged: settings.setAssistantBubbleSplitParagraphs,
          ),
        ],
        if (settings.canCustomizeThinkingToolCards) ...[
          _iosDivider(context),
          _SwitchRow(
            label: l10n.messageStyleSettingsPageCustomizeThinkingToolCards,
            subtitle:
                l10n.messageStyleSettingsPageCustomizeThinkingToolCardsSubtitle,
            value: customCards,
            onChanged: (enabled) async {
              if (enabled) {
                setState(
                  () => _editingTarget = ChatBubbleStyleTarget.thinkingToolCard,
                );
              }
              await settings.setCustomizeThinkingToolCards(enabled);
            },
          ),
        ],
      ],
    );

    final preview = _PreviewPanel(
      theme: previewTheme,
      editingDark: editingDark,
      editingTarget: editingTarget,
      style: style,
      userOverrides: settings.userChatBubbleStyleOverrides,
      assistantOverrides: settings.assistantChatBubbleStyleOverrides,
      thinkingToolOverrides: customCards
          ? settings.chatBubbleStyleOverridesFor(
              ChatBubbleStyleTarget.thinkingToolCard,
            )
          : null,
    );

    final params = SectionCard(
      children: [
        if (style == ChatMessageBackgroundStyle.frosted) ...[
          _SliderRow(
            label: l10n.messageStyleSettingsPageBlur,
            valueText: resolved.blurSigma.round().toString(),
            child: _ThemedSlider(
              value: resolved.blurSigma,
              min: 0,
              max: 30,
              stepSize: 1,
              onChanged: (v) =>
                  updateOverrides(overrides.copyWith(blurSigma: () => v)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: Text(
              l10n.messageStyleSettingsPageBlurHint,
              style: TextStyle(
                fontSize: 12,
                height: 1.35,
                color: cs.onSurface.withValues(alpha: 0.58),
              ),
            ),
          ),
          _iosDivider(context, indent: 14),
        ],
        _ColorRow(
          label: l10n.messageStyleSettingsPageBackgroundColor,
          color: resolved.background.withValues(alpha: 1),
          onTap: () => _pickColor(
            context,
            title: l10n.messageStyleSettingsPageBackgroundColor,
            initial: resolved.background.withValues(alpha: 1),
            onPicked: (color) {
              final argb = _opaqueArgb(color);
              updateOverrides(
                editingDark
                    ? overrides.copyWith(backgroundArgbDark: () => argb)
                    : overrides.copyWith(backgroundArgbLight: () => argb),
              );
            },
          ),
        ),
        _iosDivider(context, indent: 14),
        _SliderRow(
          label: l10n.messageStyleSettingsPageBackgroundOpacity,
          valueText: '${((_styleOpacity(style, overrides) * 100).round())}%',
          child: _ThemedSlider(
            value: _styleOpacity(style, overrides) * 100,
            min: 0,
            max: 100,
            stepSize: 1,
            onChanged: (v) {
              final opacity = (v / 100).clamp(0.0, 1.0);
              updateOverrides(
                style == ChatMessageBackgroundStyle.frosted
                    ? overrides.copyWith(frostedOpacity: () => opacity)
                    : overrides.copyWith(solidOpacity: () => opacity),
              );
            },
          ),
        ),
        _iosDivider(context, indent: 14),
        _ColorRow(
          label: l10n.messageStyleSettingsPageBorderColor,
          color: resolved.border.withValues(alpha: 1),
          onTap: () => _pickColor(
            context,
            title: l10n.messageStyleSettingsPageBorderColor,
            initial: resolved.border.withValues(alpha: 1),
            onPicked: (color) {
              final argb = _opaqueArgb(color);
              updateOverrides(
                editingDark
                    ? overrides.copyWith(borderArgbDark: () => argb)
                    : overrides.copyWith(borderArgbLight: () => argb),
              );
            },
          ),
        ),
        _iosDivider(context, indent: 14),
        _SliderRow(
          label: l10n.messageStyleSettingsPageBorderOpacity,
          valueText: '${((resolved.border.a * 100).round())}%',
          child: _ThemedSlider(
            value: resolved.border.a * 100,
            min: 0,
            max: 100,
            stepSize: 1,
            onChanged: (v) => updateOverrides(
              overrides.copyWith(
                borderOpacity: () => (v / 100).clamp(0.0, 1.0),
              ),
            ),
          ),
        ),
        _iosDivider(context, indent: 14),
        _SliderRow(
          label: l10n.messageStyleSettingsPageBorderWidth,
          valueText: resolved.borderWidth.toStringAsFixed(1),
          child: _ThemedSlider(
            value: resolved.borderWidth,
            min: 0,
            max: 3,
            stepSize: 0.1,
            onChanged: (v) =>
                updateOverrides(overrides.copyWith(borderWidth: () => v)),
          ),
        ),
        _iosDivider(context, indent: 14),
        _ColorRow(
          label: l10n.messageStyleSettingsPageTextColor,
          color: resolved.text.withValues(alpha: 1),
          onTap: () => _pickColor(
            context,
            title: l10n.messageStyleSettingsPageTextColor,
            initial: resolved.text.withValues(alpha: 1),
            onPicked: (color) {
              final argb = _opaqueArgb(color);
              updateOverrides(
                editingDark
                    ? overrides.copyWith(textArgbDark: () => argb)
                    : overrides.copyWith(textArgbLight: () => argb),
              );
            },
          ),
        ),
        _iosDivider(context, indent: 14),
        _SliderRow(
          label: l10n.messageStyleSettingsPageCornerRadius,
          valueText: resolved.radius.round().toString(),
          child: _ThemedSlider(
            value: resolved.radius,
            min: 0,
            max: 28,
            stepSize: 1,
            onChanged: (v) =>
                updateOverrides(overrides.copyWith(cornerRadius: () => v)),
          ),
        ),
      ],
    );

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          children: [
            if (AppBrand.isVio && PlatformUtils.isMobileTarget) ...[
              SectionCard(
                children: [
                  _SwitchRow(
                    label: l10n.ryanBubbleChatLayout,
                    subtitle: l10n.ryanBubbleChatDescription,
                    value: settings.ryanBubbleChat,
                    onChanged: settings.setRyanBubbleChat,
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            stylePicker,
            const SizedBox(height: 12),
            layoutCard,
            const SizedBox(height: 12),
            _SegmentedToggle(
              segments: [
                (label: l10n.messageStyleSettingsPageLight, icon: Lucide.Sun),
                (label: l10n.messageStyleSettingsPageDark, icon: Lucide.Moon),
              ],
              index: editingDark ? 1 : 0,
              onChanged: (index) => setState(() => _editingDark = index == 1),
            ),
            if (!isDefault) ...[
              const SizedBox(height: 12),
              _SegmentedToggle(
                segments: [
                  (
                    label: l10n.messageStyleSettingsPageRoleUser,
                    icon: customCards ? null : Lucide.User,
                  ),
                  (
                    label: l10n.messageStyleSettingsPageRoleAssistant,
                    icon: customCards ? null : Lucide.Bot,
                  ),
                  if (customCards)
                    (
                      label: l10n.messageStyleSettingsPageRoleThinkingTool,
                      icon: null,
                    ),
                ],
                index: editingTarget.index,
                onChanged: (index) => setState(
                  () => _editingTarget = ChatBubbleStyleTarget.values[index],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                child: Text(
                  l10n.messageStyleSettingsPageRoleAssistantHint,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.35,
                    color: cs.onSurface.withValues(alpha: 0.56),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
            preview,
            if (isDefault)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                child: Text(
                  l10n.messageStyleSettingsPageDefaultHint,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: cs.onSurface.withValues(alpha: 0.56),
                  ),
                ),
              )
            else ...[
              const SizedBox(height: 12),
              params,
            ],
          ],
        ),
      ),
    );
  }

  (ThemeData, ThemeData) _previewThemes(BuildContext context) {
    final current = Theme.of(context);
    final settings = context.read<SettingsProvider>();
    final custom = settings.selectedCustomTheme;
    final key =
        '${current.brightness.name}|${settings.themePaletteId}|${custom?.id}|${settings.usePureBackground}|${settings.useLayeredSurfaces}';
    if (_cachedLightTheme != null &&
        _cachedDarkTheme != null &&
        _previewThemeKey == key) {
      return (_cachedLightTheme!, _cachedDarkTheme!);
    }

    final palette =
        settings.themePaletteId == ThemePalettes.customPaletteId &&
            custom != null
        ? buildCustomThemePalette(custom)
        : ThemePalettes.byId(settings.themePaletteId);
    final light = current.brightness == Brightness.light
        ? current
        : buildLightThemeForScheme(
            palette.light,
            pureBackground: settings.usePureBackground,
            layeredSurfaces: settings.useLayeredSurfaces,
          );
    final dark = current.brightness == Brightness.dark
        ? current
        : buildDarkThemeForScheme(
            palette.dark,
            pureBackground: settings.usePureBackground,
            layeredSurfaces: settings.useLayeredSurfaces,
          );
    _cachedLightTheme = light;
    _cachedDarkTheme = dark;
    _previewThemeKey = key;
    return (light, dark);
  }

  Future<void> _pickColor(
    BuildContext context, {
    required String title,
    required Color initial,
    required ValueChanged<Color> onPicked,
  }) async {
    final result = await showAppColorPicker(
      context,
      title: title,
      initial: initial,
    );
    if (!mounted || result == null) return;
    onPicked(result);
  }
}

double _styleOpacity(
  ChatMessageBackgroundStyle style,
  ChatBubbleStyleOverrides overrides,
) {
  return switch (style) {
    ChatMessageBackgroundStyle.frosted => overrides.frostedOpacity ?? 0.66,
    ChatMessageBackgroundStyle.solid => overrides.solidOpacity ?? 1.0,
    ChatMessageBackgroundStyle.defaultStyle => overrides.solidOpacity ?? 1.0,
  };
}

int _opaqueArgb(Color color) => color.withValues(alpha: 1).toARGB32();

Future<bool> _confirmReset(
  BuildContext context, {
  bool backgroundOnly = false,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final cs = Theme.of(context).colorScheme;
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final ok = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: cs.scrim.withValues(alpha: 0.25),
    pageBuilder: (ctx, _, __) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.of(ctx).maybePop(false),
        child: Material(
          type: MaterialType.transparency,
          child: Center(
            child: GestureDetector(
              onTap: () {},
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    color: cs.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: isDark
                            ? cs.onSurface.withValues(alpha: 0.08)
                            : cs.outlineVariant.withValues(alpha: 0.25),
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          backgroundOnly
                              ? l10n.ryanBubbleBackgroundReset
                              : l10n.messageStyleSettingsPageResetConfirm,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: AppFontWeights.medium,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: IosTileButton(
                                icon: Lucide.X,
                                label: l10n.messageStyleSettingsPageCancel,
                                onTap: () => Navigator.of(ctx).maybePop(false),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: IosTileButton(
                                icon: Lucide.RotateCcw,
                                label: l10n.messageStyleSettingsPageReset,
                                backgroundColor: cs.primary,
                                foregroundColor: cs.primary,
                                onTap: () => Navigator.of(ctx).maybePop(true),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
  return ok ?? false;
}

class _StyleRow extends StatelessWidget {
  const _StyleRow({
    required this.style,
    required this.label,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final ChatMessageBackgroundStyle style;
  final String label;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return IosCardPress(
      onTap: onTap,
      borderRadius: BorderRadius.zero,
      padding: EdgeInsets.zero,
      baseColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            _StyleSwatch(style: style),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 15,
                      color: cs.onSurface.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.25,
                      color: cs.onSurface.withValues(alpha: 0.52),
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              Icon(Lucide.Check, size: 18, color: cs.primary)
            else
              const SizedBox(width: 18, height: 18),
          ],
        ),
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.label,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    color: cs.onSurface.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.25,
                    color: cs.onSurface.withValues(alpha: 0.52),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          IosSwitch(value: value, onChanged: onChanged, semanticLabel: label),
        ],
      ),
    );
  }
}

class _StyleSwatch extends StatelessWidget {
  const _StyleSwatch({required this.style});

  final ChatMessageBackgroundStyle style;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color fill;
    final Color border;
    switch (style) {
      case ChatMessageBackgroundStyle.defaultStyle:
        fill = cs.primary.withValues(alpha: isDark ? 0.22 : 0.14);
        border = cs.primary.withValues(alpha: 0.18);
      case ChatMessageBackgroundStyle.frosted:
        fill = cs.surfaceContainerHigh.withValues(alpha: 0.62);
        border = cs.outlineVariant.withValues(alpha: 0.42);
      case ChatMessageBackgroundStyle.solid:
        fill = cs.surfaceContainerHigh;
        border = cs.outlineVariant.withValues(alpha: 0.55);
    }
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border, width: 0.8),
      ),
    );
  }
}

class _SegmentedToggle extends StatelessWidget {
  const _SegmentedToggle({
    required this.segments,
    required this.index,
    required this.onChanged,
  });

  final List<({String label, IconData? icon})> segments;
  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.appColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.appColors.hairline, width: 0.6),
      ),
      child: SizedBox(
        height: 40,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Stack(
            children: [
              AnimatedAlign(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                alignment: AlignmentDirectional(
                  2 * index / (segments.length - 1) - 1,
                  0,
                ),
                child: FractionallySizedBox(
                  widthFactor: 1 / segments.length,
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.appColors.surfaceCard,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: isDark
                          ? const []
                          : [
                              BoxShadow(
                                color: cs.shadow.withValues(alpha: 0.08),
                                blurRadius: 6,
                                offset: const Offset(0, 1),
                              ),
                            ],
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < segments.length; i++)
                    Expanded(
                      child: _SegmentedToggleHit(
                        label: segments[i].label,
                        icon: segments[i].icon,
                        selected: i == index,
                        onTap: () {
                          if (i == index) return;
                          Haptics.soft();
                          onChanged(i);
                        },
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SegmentedToggleHit extends StatelessWidget {
  const _SegmentedToggleHit({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon case final icon?) ...[
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Icon(
                  icon,
                  size: 16,
                  color: selected
                      ? cs.primary
                      : cs.onSurface.withValues(alpha: 0.52),
                ),
              ),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.1,
                  fontWeight: selected
                      ? AppFontWeights.semibold
                      : AppFontWeights.regular,
                  color: selected
                      ? cs.onSurface
                      : cs.onSurface.withValues(alpha: 0.55),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorRow extends StatelessWidget {
  const _ColorRow({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return IosCardPress(
      onTap: onTap,
      borderRadius: BorderRadius.zero,
      padding: EdgeInsets.zero,
      baseColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 11, 12, 11),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  color: cs.onSurface.withValues(alpha: 0.9),
                ),
              ),
            ),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: cs.outlineVariant.withValues(alpha: 0.4),
                  width: 0.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.label,
    required this.valueText,
    required this.child,
  });

  final String label;
  final String valueText;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 8, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    color: cs.onSurface.withValues(alpha: 0.9),
                  ),
                ),
              ),
              Text(
                valueText,
                style: TextStyle(
                  fontSize: 13,
                  color: cs.onSurface.withValues(alpha: 0.68),
                ),
              ),
            ],
          ),
          child,
        ],
      ),
    );
  }
}

class _ThemedSlider extends StatelessWidget {
  const _ThemedSlider({
    required this.value,
    required this.min,
    required this.max,
    required this.stepSize,
    required this.onChanged,
  });

  final double value;
  final double min;
  final double max;
  final double stepSize;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    return SfSliderTheme(
      data: SfSliderThemeData(
        activeTrackHeight: 8,
        inactiveTrackHeight: 8,
        overlayRadius: 14,
        activeTrackColor: cs.primary,
        inactiveTrackColor: cs.onSurface.withValues(
          alpha: isDark ? 0.25 : 0.20,
        ),
        tooltipBackgroundColor: cs.primary,
        tooltipTextStyle: TextStyle(
          color: cs.onPrimary,
          fontWeight: AppFontWeights.semibold,
        ),
        activeTickColor: cs.onSurface.withValues(alpha: isDark ? 0.45 : 0.35),
        inactiveTickColor: cs.onSurface.withValues(alpha: isDark ? 0.30 : 0.25),
        activeMinorTickColor: cs.onSurface.withValues(
          alpha: isDark ? 0.34 : 0.28,
        ),
        inactiveMinorTickColor: cs.onSurface.withValues(
          alpha: isDark ? 0.24 : 0.20,
        ),
      ),
      child: SfSlider(
        value: value.clamp(min, max),
        min: min,
        max: max,
        stepSize: stepSize,
        enableTooltip: true,
        shouldAlwaysShowTooltip: false,
        tooltipShape: const SfPaddleTooltipShape(),
        thumbIcon: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: cs.primary,
            shape: BoxShape.circle,
            boxShadow: isDark
                ? []
                : [
                    BoxShadow(
                      color: cs.shadow.withValues(alpha: 0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
        ),
        onChanged: (v) => onChanged((v as double).clamp(min, max)),
      ),
    );
  }
}

class _PreviewPanel extends StatelessWidget {
  const _PreviewPanel({
    required this.theme,
    required this.editingDark,
    required this.editingTarget,
    required this.style,
    required this.userOverrides,
    required this.assistantOverrides,
    required this.thinkingToolOverrides,
  });

  final ThemeData theme;
  final bool editingDark;
  final ChatBubbleStyleTarget editingTarget;
  final ChatMessageBackgroundStyle style;
  final ChatBubbleStyleOverrides userOverrides;
  final ChatBubbleStyleOverrides assistantOverrides;
  final ChatBubbleStyleOverrides? thinkingToolOverrides;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: cs.outlineVariant.withValues(alpha: isDark ? 0.12 : 0.10),
          width: 0.6,
        ),
      ),
      child: SizedBox(
        height: 220,
        child: Theme(
          key: ValueKey<bool>(editingDark),
          data: theme,
          child: _PreviewScene(
            style: style,
            userOverrides: userOverrides,
            assistantOverrides: assistantOverrides,
            thinkingToolOverrides: thinkingToolOverrides,
            editingTarget: editingTarget,
          ),
        ),
      ),
    );
  }
}

class _PreviewScene extends StatelessWidget {
  const _PreviewScene({
    required this.style,
    required this.userOverrides,
    required this.assistantOverrides,
    required this.thinkingToolOverrides,
    required this.editingTarget,
  });

  final ChatMessageBackgroundStyle style;
  final ChatBubbleStyleOverrides userOverrides;
  final ChatBubbleStyleOverrides assistantOverrides;
  final ChatBubbleStyleOverrides? thinkingToolOverrides;
  final ChatBubbleStyleTarget editingTarget;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final brightness = Theme.of(context).brightness;
    final userResolved = resolveBubbleStyle(
      cs,
      brightness,
      style,
      userOverrides,
    );
    final assistantResolved = resolveBubbleStyle(
      cs,
      brightness,
      style,
      assistantOverrides,
    );
    final cardOverrides = thinkingToolOverrides;
    final cardResolved = cardOverrides == null
        ? assistantResolved
        : resolveBubbleStyle(cs, brightness, style, cardOverrides);
    final cardStrong = _previewStrong(context, cardResolved);
    final dimInactive = style != ChatMessageBackgroundStyle.defaultStyle;
    Widget maybeDim({required bool active, required Widget child}) {
      if (!dimInactive || active) return child;
      return Opacity(opacity: 0.45, child: child);
    }

    return ChatFrostedBackdrop(
      backdrop: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: cs.surface),
          const MobileBackgroundLayer(),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 240),
                    child: maybeDim(
                      active: editingTarget == ChatBubbleStyleTarget.user,
                      child: _PreviewSurface(
                        style: style,
                        resolved: userResolved,
                        defaultColor: brightness == Brightness.dark
                            ? cs.primary.withValues(alpha: 0.15)
                            : cs.primary.withValues(alpha: 0.08),
                        padding: const EdgeInsets.all(11),
                        child: Text(
                          l10n.messageStyleSettingsPagePreviewUser,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.35,
                            color:
                                style == ChatMessageBackgroundStyle.defaultStyle
                                ? cs.onSurface
                                : userResolved.text,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                maybeDim(
                  active:
                      editingTarget ==
                      (cardOverrides == null
                          ? ChatBubbleStyleTarget.assistant
                          : ChatBubbleStyleTarget.thinkingToolCard),
                  child: _PreviewSurface(
                    style: style,
                    resolved: cardResolved,
                    defaultColor: cs.primaryContainer.withValues(
                      alpha: brightness == Brightness.dark ? 0.25 : 0.30,
                    ),
                    padding: const EdgeInsets.fromLTRB(12, 9, 12, 9),
                    child: Row(
                      children: [
                        ReasoningIcons.thinkingCardIcon(
                          size: 16,
                          color: cardStrong,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.messageStyleSettingsPagePreviewThinking,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: AppFontWeights.emphasis,
                              color: cardStrong,
                            ),
                          ),
                        ),
                        Icon(Lucide.ChevronRight, size: 16, color: cardStrong),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 260),
                    child: maybeDim(
                      active: editingTarget == ChatBubbleStyleTarget.assistant,
                      child: _PreviewSurface(
                        style: style,
                        resolved: assistantResolved,
                        bare: !context.select<SettingsProvider, bool>(
                          (s) => s.assistantBodyBubbleVisible,
                        ),
                        padding: const EdgeInsets.all(11),
                        child: Text(
                          l10n.messageStyleSettingsPagePreviewAssistant,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.45,
                            color:
                                style == ChatMessageBackgroundStyle.defaultStyle
                                ? cs.onSurface
                                : assistantResolved.text,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Color _previewStrong(BuildContext context, ResolvedBubbleStyle resolved) {
  final theme = Theme.of(context);
  final cs = theme.colorScheme;
  final style = context.read<SettingsProvider>().chatMessageBackgroundStyle;
  if (style == ChatMessageBackgroundStyle.defaultStyle) {
    return cs.secondary;
  }
  final isDark = theme.brightness == Brightness.dark;
  return resolved.text.withValues(alpha: isDark ? 0.88 : 0.78);
}

class _PreviewSurface extends StatelessWidget {
  const _PreviewSurface({
    required this.style,
    required this.resolved,
    required this.padding,
    required this.child,
    this.defaultColor,
    this.bare = false,
  });

  final ChatMessageBackgroundStyle style;
  final ResolvedBubbleStyle resolved;
  final EdgeInsetsGeometry padding;
  final Widget child;
  final Color? defaultColor;
  final bool bare;

  @override
  Widget build(BuildContext context) {
    if (bare) return child;
    final padded = Padding(padding: padding, child: child);
    switch (style) {
      case ChatMessageBackgroundStyle.frosted:
        return FrostedSurface(
          style: resolved,
          borderRadius: BorderRadius.circular(resolved.radius),
          child: padded,
        );
      case ChatMessageBackgroundStyle.solid:
        final radius = BorderRadius.circular(resolved.radius);
        return DecoratedBox(
          decoration: BoxDecoration(
            color: resolved.background,
            borderRadius: radius,
            border: Border.all(
              color: resolved.border,
              width: resolved.borderWidth,
            ),
          ),
          child: padded,
        );
      case ChatMessageBackgroundStyle.defaultStyle:
        if (defaultColor == null) return padded;
        return DecoratedBox(
          decoration: BoxDecoration(
            color: defaultColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: padded,
        );
    }
  }
}

Widget _iosDivider(BuildContext context, {double indent = 14}) {
  final cs = Theme.of(context).colorScheme;
  return Divider(
    height: 6,
    thickness: 0.6,
    indent: indent,
    endIndent: 12,
    color: cs.outlineVariant.withValues(alpha: 0.18),
  );
}
