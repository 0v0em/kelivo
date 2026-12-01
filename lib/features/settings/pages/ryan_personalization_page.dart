import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:provider/provider.dart';

import '../../../core/models/conversation_appearance.dart';
import '../../../core/models/conversation_prompt_settings.dart';
import '../../../core/providers/assistant_provider.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/services/chat/chat_service.dart';
import '../../../icons/lucide_adapter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/ios_settings_rows.dart';
import '../../../shared/widgets/ios_tactile.dart';
import '../../../shared/widgets/section_card.dart';
import '../../../shared/widgets/snackbar.dart';
import '../../../theme/app_font_weights.dart';
import '../../../theme/app_heading_style.dart';
import '../../../utils/app_directories.dart';
import '../../../utils/file_import_helper.dart';
import '../../../utils/sandbox_path_resolver.dart';
import '../../chat/widgets/chat_assistant_background.dart';
import '../../chat/widgets/chat_wallpaper_image.dart';
import '../../home/widgets/conversation_system_prompt_editor.dart';
import '../widgets/custom_theme_widgets.dart';
import '../widgets/settings_search_target.dart';
import 'message_style_settings_page.dart';
import 'ryan_chat_fonts_page.dart';

Future<XFile?> _chooseWallpaper() => ImagePicker().pickImage(
  source: ImageSource.gallery,
  maxWidth: 1920,
  maxHeight: 1920,
  imageQuality: 85,
);

void _wallpaperError(BuildContext context) {
  showAppSnackBar(
    context,
    message: AppLocalizations.of(context)!.backgroundIconError,
    type: NotificationType.error,
  );
}

Widget _chatFontsRow(BuildContext context, {String? conversationId}) =>
    IosNavRow(
      icon: Lucide.Type,
      label: AppLocalizations.of(context)!.ryanChatFonts,
      labelWeight: AppFontWeights.semibold,
      onTap: () => Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (_) => RyanChatFontsPage(conversationId: conversationId),
        ),
      ),
    );

Widget _chatTextColorRow(
  BuildContext context, {
  required int? color,
  int? inheritedColor,
  required Future<void> Function(int?) onChanged,
}) {
  final l10n = AppLocalizations.of(context)!;
  final label = l10n.messageStyleSettingsPageTextColor;
  final initial = color ?? inheritedColor;
  return IosNavRow(
    icon: Lucide.Palette,
    label: label,
    labelWeight: AppFontWeights.semibold,
    trailing: color == null
        ? null
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(radius: 10, backgroundColor: Color(color)),
              IosIconButton(
                icon: Lucide.RotateCcw,
                size: 18,
                minSize: 44,
                tooltip: l10n.assistantEditClearButton,
                onTap: () => onChanged(null),
              ),
            ],
          ),
    onTap: () async {
      final picked = await showAppColorPicker(
        context,
        title: label,
        initial: initial == null
            ? Theme.of(context).colorScheme.onSurface
            : Color(initial),
      );
      if (context.mounted && picked != null) {
        await onChanged(picked.withValues(alpha: 1).toARGB32());
      }
    },
  );
}

class RyanPersonalizationPage extends StatelessWidget {
  const RyanPersonalizationPage({super.key, this.conversationId});

  final String? conversationId;

  Future<void> _pickWallpaper(BuildContext context, String assistantId) async {
    final assistants = context.read<AssistantProvider>();
    try {
      final image = await _chooseWallpaper();
      if (!context.mounted || image == null) return;
      final assistant = assistants.getById(assistantId);
      if (assistant == null) return;
      await assistants.updateAssistant(
        assistant.copyWith(
          background: image.path,
          useGradientBackground: false,
        ),
      );
    } catch (_) {
      if (context.mounted) _wallpaperError(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final appBar = AppBar(
      title: Text(
        l10n.ryanPersonalization,
        style: appHeadingStyle(const TextStyle()),
      ),
    );
    if (conversationId case final id?) {
      return Scaffold(
        appBar: appBar,
        body: _ConversationPersonalization(conversationId: id),
      );
    }
    final assistants = context.watch<AssistantProvider>();
    final showUserAvatar = context.select<SettingsProvider, bool>(
      (settings) => settings.showUserAvatar,
    );
    final avatarLabel = l10n.displaySettingsPageShowUserAvatarTitle;
    final assistant = assistants.currentAssistant;
    final hasWallpaper =
        (assistant?.background?.trim().isNotEmpty ?? false) ||
        (assistant?.useGradientBackground ?? false);
    return Scaffold(
      appBar: appBar,
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            if (assistant != null) ...[
              SectionCard(
                children: [
                  IosNavRow(
                    icon: Lucide.Image,
                    label: l10n.assistantEditChatBackgroundTitle,
                    labelWeight: AppFontWeights.semibold,
                    subtitle: assistant.name.trim().isEmpty
                        ? null
                        : assistant.name,
                    detailText: l10n.assistantEditChooseImageButton,
                    onTap: () => _pickWallpaper(context, assistant.id),
                  ),
                  if (hasWallpaper) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: const SizedBox(
                          height: 136,
                          child: ChatAssistantBackground(),
                        ),
                      ),
                    ),
                    const IosRowDivider(),
                    IosNavRow(
                      icon: Lucide.RotateCcw,
                      label: l10n.assistantEditClearButton,
                      onTap: () => assistants.updateAssistant(
                        assistant.copyWith(
                          clearBackground: true,
                          useGradientBackground: false,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 12),
            ],
            SectionCard(
              children: [
                IosNavRow(
                  icon: Lucide.MessageSquare,
                  label: l10n.ryanBubbleBackground,
                  labelWeight: AppFontWeights.semibold,
                  onTap: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) =>
                          const MessageStyleSettingsPage(backgroundOnly: true),
                    ),
                  ),
                ),
                const IosRowDivider(),
                _chatFontsRow(context),
                const IosRowDivider(),
                _chatTextColorRow(
                  context,
                  color: context.select<SettingsProvider, int?>(
                    (settings) => settings.ryanChatTextColor,
                  ),
                  onChanged: context
                      .read<SettingsProvider>()
                      .setRyanChatTextColor,
                ),
                const IosRowDivider(),
                SettingsSearchTarget.wrap(
                  context,
                  avatarLabel,
                  IosSwitchRow(
                    icon: Lucide.User,
                    label: avatarLabel,
                    value: showUserAvatar,
                    onChanged: context
                        .read<SettingsProvider>()
                        .setShowUserAvatar,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ConversationPersonalization extends StatelessWidget {
  const _ConversationPersonalization({required this.conversationId});

  final String conversationId;

  Future<void> _update(ChatService chat, String key, Object? value) =>
      chat.updateConversationExtras(conversationId, (extras) {
        if (value == null) {
          extras.remove(key);
        } else {
          extras[key] = value;
        }
        return extras;
      });

  Future<void> _pickWallpaper(BuildContext context, ChatService chat) async {
    try {
      final image = await _chooseWallpaper();
      if (image == null || !context.mounted) return;
      final root = await AppDirectories.getImagesDirectory();
      final path = await FileImportHelper.copyXFile(
        image,
        Directory(p.join(root.path, 'wallpapers')),
      );
      if (path == null) {
        if (context.mounted) _wallpaperError(context);
        return;
      }
      await _update(
        chat,
        ConversationAppearance.wallpaperKey,
        SandboxPathResolver.canonicalize(path),
      );
    } catch (_) {
      if (context.mounted) _wallpaperError(context);
    }
  }

  Future<void> _editPersona(
    BuildContext context,
    ChatService chat,
    String initial,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final text = await showConversationSystemPromptEditor(
      context,
      initial: initial,
      title: l10n.ryanConversationPersona,
      hint: l10n.ryanConversationPersonaHint,
    );
    if (text == null) return;
    await _update(
      chat,
      ConversationPromptSettings.personaKey,
      text.trim().isEmpty ? null : text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final chat = context.read<ChatService>();
    final extras = context.select<ChatService, Map<String, dynamic>>(
      (chat) => chat.getConversation(conversationId)?.extras ?? const {},
    );
    final appearance = ConversationAppearance.fromExtras(extras);
    final persona = ConversationPromptSettings.fromExtras(extras).persona;
    final wallpaper = appearance.wallpaper;
    final path = wallpaper == null
        ? null
        : SandboxPathResolver.resolveForIo(wallpaper);

    Widget reset(String key) => IosIconButton(
      icon: Lucide.RotateCcw,
      minSize: 44,
      size: 18,
      tooltip: l10n.assistantEditClearButton,
      onTap: () => _update(chat, key, null),
    );

    Widget bubble(String label, String key, int? value, Color fallback) {
      final color = value == null ? fallback : Color(value);
      return IosNavRow(
        icon: Lucide.MessageSquare,
        label: label,
        labelWeight: AppFontWeights.semibold,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(radius: 10, backgroundColor: color),
            if (value != null) reset(key),
          ],
        ),
        onTap: () async {
          final picked = await showAppColorPicker(
            context,
            title: label,
            initial: color,
          );
          if (picked == null) return;
          await _update(chat, key, picked.withValues(alpha: 1).toARGB32());
        },
      );
    }

    return SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          SectionCard(
            children: [
              IosNavRow(
                icon: Lucide.Image,
                label: l10n.assistantEditChatBackgroundTitle,
                labelWeight: AppFontWeights.semibold,
                detailText: l10n.assistantEditChooseImageButton,
                trailing: wallpaper == null
                    ? null
                    : reset(ConversationAppearance.wallpaperKey),
                onTap: () => _pickWallpaper(context, chat),
              ),
              if (path != null && File(path).existsSync())
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      height: 136,
                      width: double.infinity,
                      child: ChatWallpaperImage(source: FileImage(File(path))),
                    ),
                  ),
                ),
              const IosRowDivider(),
              bubble(
                l10n.ryanConversationMyBubble,
                ConversationAppearance.userBubbleKey,
                appearance.userBubble,
                colors.primaryContainer,
              ),
              const IosRowDivider(),
              bubble(
                l10n.ryanConversationAssistantBubble,
                ConversationAppearance.assistantBubbleKey,
                appearance.assistantBubble,
                colors.surfaceContainerHighest,
              ),
              const IosRowDivider(),
              _chatFontsRow(context, conversationId: conversationId),
              const IosRowDivider(),
              _chatTextColorRow(
                context,
                color: appearance.textColor,
                inheritedColor: context.select<SettingsProvider, int?>(
                  (settings) => settings.ryanChatTextColor,
                ),
                onChanged: (color) =>
                    _update(chat, ConversationAppearance.textColorKey, color),
              ),
              const IosRowDivider(),
              IosNavRow(
                icon: Lucide.Bot,
                label: l10n.ryanConversationPersona,
                labelWeight: AppFontWeights.semibold,
                subtitle: persona.isEmpty ? null : persona,
                onTap: () => _editPersona(context, chat, persona),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
