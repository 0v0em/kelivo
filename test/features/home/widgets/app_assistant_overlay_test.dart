import 'package:Kelivo/core/providers/assistant_provider.dart';
import 'package:Kelivo/features/home/pages/app_assistant_page.dart';
import 'package:Kelivo/features/home/services/app_assistant_actions.dart';
import 'package:Kelivo/features/scheduled_tasks/pages/scheduled_tasks_page.dart';
import 'package:Kelivo/l10n/app_localizations.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import '../../../support/business_test_harness.dart';

void main() {
  testWidgets(
    'Ryan floats and hides a compact assistant without losing its draft',
    (tester) async {
      tester.view.physicalSize = const Size(390, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final assistants = AssistantProvider(
        preferences: createBusinessTestPreferences(),
      );
      addTearDown(assistants.dispose);
      final expanded = ValueNotifier<bool?>(true);
      addTearDown(expanded.dispose);
      var chatTaps = 0;
      final navigations = <AppAssistantDestination>[];
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: assistants,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: ValueListenableBuilder<bool?>(
                valueListenable: expanded,
                builder: (context, isExpanded, _) => AppAssistantOverlay(
                  topInset: 56,
                  bottomInset: 84,
                  conversationId: 'chat',
                  visible: true,
                  expanded: isExpanded,
                  onToggle: () => expanded.value = isExpanded != true,
                  onHide: () => expanded.value = null,
                  onNavigate: (destination) async =>
                      navigations.add(destination),
                  onConversationDeleted: (_) async {},
                  child: Padding(
                    padding: const EdgeInsets.only(top: 280),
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
      expect(
        find.widgetWithText(ActionChip, l10n.ryanDrawerNewChat),
        findsOneWidget,
      );
      const taskChannel = MethodChannel('app.scheduled_tasks');
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(taskChannel, (call) async {
        expect(call.method, 'list');
        return {'tasks': <String>[], 'exactAlarms': true};
      });
      addTearDown(() => messenger.setMockMethodCallHandler(taskChannel, null));
      final scheduledTasks = find.byTooltip(l10n.scheduledTasksTitle);
      await tester.tap(scheduledTasks);
      await tester.pumpAndSettle();
      expect(find.byType(ScheduledTasksPage), findsOneWidget);
      await tester.tap(find.bySemanticsLabel(l10n.settingsPageBackButton));
      await tester.pumpAndSettle();
      final chatPosition = tester.getCenter(chat);
      expect(tester.widget<TextField>(input).decoration?.hintText, isNull);
      expect(tester.getBottomLeft(input).dy, lessThan(260));
      final panel = find.ancestor(
        of: input,
        matching: find.byWidgetPredicate(
          (widget) => widget is Material && widget.elevation == 3,
        ),
      );
      expect(tester.widget<Material>(panel).color!.a, lessThan(1));
      expect(
        tester.getBottomLeft(input).dy,
        lessThan(tester.getTopLeft(chat).dy),
      );
      await tester.tap(chat);
      expect(chatTaps, 1);
      await tester.enterText(input, 'Make the text bigger');
      final initialPanelRect = tester.getRect(panel);
      final leftEdge = initialPanelRect.centerLeft + const Offset(5, 0);
      await tester.dragFrom(leftEdge, const Offset(-28, 110));
      await tester.pump();
      expect(tester.getRect(panel), initialPanelRect);

      final hold = await tester.startGesture(leftEdge);
      await tester.pump(kLongPressTimeout);
      const movement = Offset(-28, 110);
      await hold.moveBy(movement);
      await tester.pump();
      final moved = tester.getRect(panel).topLeft;
      expect(moved.dx, closeTo(initialPanelRect.left + movement.dx, .01));
      expect(moved.dy, closeTo(initialPanelRect.top + movement.dy, .01));
      await hold.moveBy(const Offset(-380, 650));
      await tester.pump();
      await hold.up();
      expect(tester.getRect(panel).left, 12);
      expect(tester.getRect(panel).bottom, closeTo(640 - 84 - 8, .01));

      final topEdge = tester.getRect(panel).topCenter + const Offset(0, 5);
      final reposition = await tester.startGesture(topEdge);
      await tester.pump(kLongPressTimeout);
      await reposition.moveBy(const Offset(380, -650));
      await tester.pump();
      await reposition.up();
      expect(tester.getRect(panel), initialPanelRect);
      await tester.tap(find.byTooltip(l10n.chatInputBarCollapse));
      await tester.pump();
      expect(input, findsNothing);
      expect(tester.getCenter(chat), chatPosition);
      final launcher = find.byTooltip(l10n.ryanAppAssistant);
      final start = tester.getCenter(launcher);
      await tester.drag(launcher, const Offset(-170, 135));
      await tester.pump();
      expect(input, findsNothing);
      expect(tester.getCenter(launcher).dx, lessThan(start.dx - 90));
      expect(tester.getCenter(launcher).dy, greaterThan(start.dy + 60));
      await tester.drag(launcher, const Offset(0, 610));
      await tester.pump();
      expect(tester.getBottomLeft(launcher).dy, lessThanOrEqualTo(556));
      final parked = tester.getCenter(launcher);
      await tester.tap(launcher);
      await tester.pumpAndSettle();
      expect(tester.getCenter(chat), chatPosition);
      expect(
        tester.widget<TextField>(input).controller!.text,
        'Make the text bigger',
      );
      await tester.tap(find.byTooltip('Close'));
      await tester.pump();
      expect(input, findsNothing);
      expect(launcher, findsNothing);
      expanded.value = true;
      await tester.pump();
      expect(
        tester.widget<TextField>(input).controller!.text,
        'Make the text bigger',
      );
      await tester.tap(find.byTooltip(l10n.chatInputBarCollapse));
      await tester.pump();
      expect(tester.getCenter(launcher), parked);
      await tester.tap(launcher);
      await tester.pumpAndSettle();
      final beforeResize = tester.getRect(panel);
      Future<void> pinch(double amount) async {
        final center = tester.getCenter(panel);
        final left = await tester.startGesture(center - const Offset(65, 0));
        final right = await tester.startGesture(center + const Offset(65, 0));
        await left.moveBy(Offset(-amount, 0));
        await right.moveBy(Offset(amount, 0));
        await tester.pump();
        await left.up();
        await right.up();
        await tester.pumpAndSettle();
      }

      await pinch(65);
      final enlarged = tester.getRect(panel);
      expect(enlarged.width, greaterThan(beforeResize.width));
      expect(enlarged.height, greaterThan(beforeResize.height + 30));
      expect(enlarged.bottom, lessThanOrEqualTo(548));
      await pinch(-48);
      expect(tester.getRect(panel).height, lessThan(enlarged.height));
      await tester.enterText(input, '帮我打开个新对话框');
      await tester.tap(find.byTooltip(l10n.chatComposerSend));
      await tester.pump();
      expect(navigations, [AppAssistantDestination.newChat]);
      expect(find.text(l10n.ryanAssistantWorking), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}
