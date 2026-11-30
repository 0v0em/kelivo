import 'package:Kelivo/core/app_brand.dart';
import 'package:Kelivo/l10n/app_brand_localizations.dart';
import 'package:Kelivo/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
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
