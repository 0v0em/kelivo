import 'package:Kelivo/core/providers/assistant_provider.dart';
import 'package:Kelivo/features/home/pages/app_assistant_page.dart';
import 'package:Kelivo/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import '../../../support/business_test_harness.dart';

void main() {
  testWidgets(
    'Ryan opens a small card above chat and retains the assistant draft',
    (tester) async {
      tester.view.physicalSize = const Size(390, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final assistants = AssistantProvider(
        preferences: createBusinessTestPreferences(),
      );
      addTearDown(assistants.dispose);
      var expanded = true;
      var chatTaps = 0;
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: assistants,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: StatefulBuilder(
                builder: (context, setState) => AppAssistantOverlay(
                  topInset: 56,
                  conversationId: 'chat',
                  visible: true,
                  expanded: expanded,
                  onToggle: () => setState(() => expanded = !expanded),
                  onConversationDeleted: (_) async {},
                  child: Padding(
                    padding: const EdgeInsets.only(top: 64),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: TextButton(
                        onPressed: () => chatTaps++,
                        child: const Text('Current conversation'),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final chat = find.text('Current conversation');
      final input = find.byType(TextField);
      final assistant = find.byType(AppAssistantOverlay);
      final l10n = AppLocalizations.of(tester.element(assistant))!;
      expect(tester.widget<TextField>(input).decoration?.hintText, isNull);
      expect(
        tester.getBottomLeft(input).dy,
        lessThan(tester.getTopLeft(chat).dy),
      );
      await tester.tap(chat);
      expect(chatTaps, 1);
      await tester.enterText(input, 'Make the text bigger');
      await tester.tap(find.byTooltip(l10n.chatInputBarCollapse));
      await tester.pump();
      expect(input, findsNothing);
      await tester.tap(find.byTooltip(l10n.ryanAppAssistant));
      await tester.pumpAndSettle();
      expect(
        tester.widget<TextField>(input).controller!.text,
        'Make the text bigger',
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}
