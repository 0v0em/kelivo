import 'package:Kelivo/core/app_brand.dart';
import 'package:Kelivo/l10n/app_brand_localizations.dart';
import 'package:Kelivo/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'Ryan mobile uses short Chinese headings and its current feature names',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final delegate = brandedLocalizationsDelegates
          .whereType<LocalizationsDelegate<AppLocalizations>>()
          .first;
      final sc = await delegate.load(const Locale('zh'));
      final tc = await delegate.load(
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
      );
      expect(sc.ryanAppAssistant, 'Ryan');
      expect(sc.settingsPageAssistant, '助手');
      expect(tc.settingsPageAssistant, '助手');
      expect(sc.displaySettingsPageShowTokenStatsTitle, '用量统计');
      expect(tc.displaySettingsPageShowTokenStatsTitle, '用量統計');
    },
    skip: !AppBrand.isVio,
  );

  test('the selected app name appears in every supported locale', () async {
    final delegate = brandedLocalizationsDelegates
        .whereType<LocalizationsDelegate<AppLocalizations>>()
        .first;
    for (final locale in AppLocalizations.supportedLocales) {
      final strings = await delegate.load(locale);
      expect(strings.aboutPageAppName, AppBrand.name, reason: '$locale');
      expect(strings.backupPageRestartContentWithSkipped(7), contains('7'));
      if (AppBrand.isVio) {
        expect(strings.backupPageRestartContent, isNot(contains('Kelivo')));
        expect(
          strings.searchServicesPageWebFetchFooter,
          contains('@ryan/fetch'),
        );
      }
    }
  });
}
