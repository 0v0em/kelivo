import 'dart:io';
import 'dart:isolate';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:provider/provider.dart';

import '../../../core/models/conversation_appearance.dart';
import '../../../core/models/ryan_chat_fonts.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/services/chat/chat_service.dart';
import '../../../core/services/fonts/font_archive.dart';
import '../../../icons/lucide_adapter.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/ios_settings_rows.dart';
import '../../../shared/widgets/section_card.dart';
import '../../../shared/widgets/segmented_tabs.dart';
import '../../../shared/widgets/snackbar.dart';
import '../../../theme/app_heading_style.dart';

class RyanChatFontsPage extends StatefulWidget {
  const RyanChatFontsPage({super.key, this.conversationId});

  final String? conversationId;

  @override
  State<RyanChatFontsPage> createState() => _RyanChatFontsPageState();
}

class _RyanChatFontsPageState extends State<RyanChatFontsPage> {
  RyanChatFontScript _script = RyanChatFontScript.chinese;
  bool _importing = false;

  Future<void> _select(RyanChatFontScript script, String? id) async {
    if (widget.conversationId case final conversationId?) {
      await context.read<ChatService>().updateConversationExtras(
        conversationId,
        (extras) {
          final key = ConversationAppearance.fontKey(script);
          if (id == null) {
            extras.remove(key);
          } else {
            extras[key] = id;
          }
          return extras;
        },
      );
    } else {
      await context.read<SettingsProvider>().setRyanChatFont(script, id ?? '');
    }
  }

  Future<void> _import() async {
    if (_importing) return;
    final settings = context.read<SettingsProvider>();
    setState(() => _importing = true);
    try {
      final picked = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['ttf', 'otf', 'ttc', 'zip'],
      );
      final file = picked?.files.singleOrNull;
      if (file == null || !mounted) return;
      final path = file.path;
      final font = path == null
          ? null
          : p.extension(file.name).toLowerCase() == '.zip'
          ? await _importArchive(settings, path, file.name)
          : await settings.importRyanChatFont(path, file.name);
      if (font == null) throw const FormatException();
      if (!mounted) return;
      setState(() => _script = RyanChatFontScript.chinese);
      await _select(RyanChatFontScript.chinese, font.id);
    } catch (_) {
      if (mounted) {
        showAppSnackBar(
          context,
          message: AppLocalizations.of(context)!.ryanChatFontImportFailed,
          type: NotificationType.error,
        );
      }
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  Future<RyanChatFont?> _importArchive(
    SettingsProvider settings,
    String path,
    String name,
  ) async {
    final font = await Isolate.run(() => readFontArchive(path));
    final temporary = await Directory.systemTemp.createTemp('ryan-chat-font-');
    try {
      final file = File(p.join(temporary.path, 'font${font.extension}'));
      await file.writeAsBytes(font.bytes);
      return await settings.importRyanChatFont(file.path, name);
    } finally {
      await temporary.delete(recursive: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsProvider>();
    final conversationId = widget.conversationId;
    final overrides = conversationId == null
        ? (chinese: null, english: null)
        : context.select<ChatService, RyanChatTypeface>(
            (chat) => ConversationAppearance.fromExtras(
              chat.getConversation(conversationId)?.extras ?? const {},
            ).fonts,
          );
    final typeface = settings.resolveRyanChatTypeface(overrides);
    final fonts = settings.ryanChatFonts(_script);
    final english = _script == RyanChatFontScript.english;
    final selected = conversationId != null
        ? (english ? overrides.english : overrides.chinese)
        : settings.ryanChatFontId(_script) ?? '';
    final colors = Theme.of(context).colorScheme;

    Widget option(String label, String? id) => IosNavRow(
      label: label,
      trailing: selected == id
          ? Icon(Lucide.Check, size: 18, color: colors.primary)
          : const SizedBox(width: 18),
      onTap: () => _select(_script, id),
    );

    String fontName(RyanChatFont font) => switch (font.id) {
      'wenkai' => l10n.ryanChatFontWenKai,
      'source-han-serif' => l10n.ryanChatFontSerif,
      _ => font.name,
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.ryanChatFonts,
          style: appHeadingStyle(const TextStyle()),
        ),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            SectionCard(
              padding: const EdgeInsets.all(16),
              child: Text(
                '愿每一次聊天，都轻松一点。\nA quieter way to read and write.',
                style: applyRyanChatTypeface(
                  Theme.of(context).textTheme.bodyLarge!.copyWith(height: 1.65),
                  typeface,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SegmentedTabs(
              tabs: [
                SegmentedTab(label: l10n.ryanChatFontChinese),
                SegmentedTab(label: l10n.ryanChatFontEnglish),
              ],
              index: _script.index,
              onChanged: (index) =>
                  setState(() => _script = RyanChatFontScript.values[index]),
            ),
            const SizedBox(height: 12),
            SectionCard(
              children: [
                if (conversationId != null) ...[
                  option(l10n.ryanChatFontFollowDefault, null),
                  const IosRowDivider(),
                ],
                option(
                  english
                      ? l10n.ryanChatFontFollowChinese
                      : l10n.desktopFontFamilySystemDefault,
                  '',
                ),
                for (final font in fonts) ...[
                  const IosRowDivider(),
                  option(fontName(font), font.id),
                ],
                if (!english) ...[
                  const IosRowDivider(),
                  IosNavRow(
                    icon: Lucide.FileUp,
                    label: l10n.ryanChatFontImport,
                    subtitle: 'TTF · OTF · TTC · ZIP',
                    trailing: _importing
                        ? const SizedBox.square(
                            dimension: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : null,
                    onTap: _importing ? null : _import,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
