import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/settings_provider.dart';
import '../../../core/providers/tts_provider.dart';
import '../../../core/services/translation/local_translation.dart';
import '../../../l10n/app_language.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/section_card.dart';
import '../../../shared/widgets/snackbar.dart';
import '../../translate/pages/translate_page.dart';

class RyanLanguagePage extends StatefulWidget {
  const RyanLanguagePage({super.key});

  @override
  State<RyanLanguagePage> createState() => _RyanLanguagePageState();
}

class _RyanLanguagePageState extends State<RyanLanguagePage> {
  bool _downloading = false;

  static const _languages = [
    AppLanguage.simplifiedChinese,
    AppLanguage.english,
    AppLanguage.japanese,
  ];

  Future<void> _download() async {
    setState(() => _downloading = true);
    var success = false;
    try {
      await LocalTranslation.download();
      success = true;
    } catch (_) {
      // Keep native errors out of the interface.
    }
    if (!mounted) return;
    setState(() => _downloading = false);
    final l10n = AppLocalizations.of(context)!;
    showAppSnackBar(
      context,
      message: success ? l10n.ryanOfflineDownloaded : l10n.ryanOfflineFailed,
      type: success ? NotificationType.success : NotificationType.error,
    );
  }

  Future<void> _selectDeviceVoice(AppLanguage language) async {
    final tts = context.read<TtsProvider>();
    final settings = context.read<SettingsProvider>();
    final target = language.locale.toLanguageTag();
    final installed = await tts.listLanguages();
    final available = installed
        .where(
          (tag) =>
              tag.replaceAll('_', '-').toLowerCase().split('-').first ==
              language.locale.languageCode,
        )
        .toList(growable: false);
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    if (available.isEmpty) {
      showAppSnackBar(
        context,
        message: l10n.ryanDeviceVoiceUnavailable,
        type: NotificationType.warning,
      );
      if (LocalTranslation.available) {
        try {
          await LocalTranslation.openVoiceDownload();
        } catch (_) {
          // The message remains visible if the speech engine has no installer.
        }
      }
      return;
    }
    final tag =
        available
            .where(
              (tag) =>
                  tag.replaceAll('_', '-').toLowerCase() ==
                  target.toLowerCase(),
            )
            .firstOrNull ??
        available.first;
    await tts.setLanguageTag(tag.replaceAll('_', '-'));
    await settings.setSelectedTtsServiceId(null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsProvider>();
    final tts = context.watch<TtsProvider>();
    final uiLanguage = settings.appLocaleForMaterialApp?.languageCode;
    final voiceLanguage = tts.languageTag?.split(RegExp('[-_]')).first;
    final theme = Theme.of(context);
    Widget heading(String label) => Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 9),
      child: Text(label, style: theme.textTheme.titleSmall),
    );
    return Scaffold(
      appBar: AppBar(title: Text(l10n.ryanLanguageTools)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          heading(l10n.ryanAppLanguage),
          SectionCard(
            children: [
              for (final language in _languages)
                ListTile(
                  title: Text(language.nativeName),
                  trailing: uiLanguage == language.locale.languageCode
                      ? const Icon(LucideIcons.check400)
                      : null,
                  onTap: () => settings.setAppLocale(language.locale),
                ),
              ListTile(
                title: Text(l10n.ryanAssistantSystem),
                trailing: uiLanguage == null
                    ? const Icon(LucideIcons.check400)
                    : null,
                onTap: settings.setAppLocaleFollowSystem,
              ),
            ],
          ),
          heading(l10n.ryanDeviceVoice),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
            child: Text(l10n.ryanDeviceVoiceHelp),
          ),
          SectionCard(
            children: [
              for (final language in _languages)
                ListTile(
                  title: Text(language.nativeName),
                  leading: const Icon(LucideIcons.audioLines400),
                  trailing:
                      settings.usingSystemTts &&
                          voiceLanguage == language.locale.languageCode
                      ? const Icon(LucideIcons.check400)
                      : null,
                  onTap: () => _selectDeviceVoice(language),
                ),
            ],
          ),
          if (LocalTranslation.available) ...[
            heading(l10n.ryanOfflineTranslation),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
              child: Text(l10n.ryanOfflineTranslationHelp),
            ),
            SectionCard(
              children: [
                ListTile(
                  leading: const Icon(LucideIcons.download400),
                  title: Text(l10n.ryanOfflineDownload),
                  enabled: !_downloading,
                  trailing: _downloading
                      ? const SizedBox.square(
                          dimension: 17,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : null,
                  onTap: _download,
                ),
                ListTile(
                  leading: const Icon(LucideIcons.languages400),
                  title: Text(l10n.selectionTranslate),
                  onTap: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(builder: (_) => const TranslatePage()),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
