import 'package:Kelivo/l10n/app_localizations.dart';
import 'package:Kelivo/shared/widgets/feature_help_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('a tap reveals a short localized explanation', (tester) async {
    const explanation = '先加照片或文件，再输入问题，一起发送。';
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('zh'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          appBar: AppBar(
            actions: const [FeatureHelpButton(message: explanation)],
          ),
        ),
      ),
    );
    final text = find.text(explanation, findRichText: true);
    expect(text, findsNothing);
    await tester.tap(find.byType(FeatureHelpButton));
    await tester.pumpAndSettle();
    expect(text, findsOneWidget);
  });
}
