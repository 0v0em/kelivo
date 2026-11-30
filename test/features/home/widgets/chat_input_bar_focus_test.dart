import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:image/image.dart' as img;
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:re_editor/re_editor.dart';

import 'package:Kelivo/core/models/chat_input_data.dart';
import 'package:Kelivo/core/app_brand.dart';
import 'package:Kelivo/core/providers/assistant_provider.dart';
import 'package:Kelivo/core/providers/settings_provider.dart';
import 'package:Kelivo/features/home/widgets/chat_input_bar.dart';
import 'package:Kelivo/l10n/app_localizations.dart';
import 'package:Kelivo/shared/widgets/app_text_selection_toolbar.dart';
import 'package:Kelivo/shared/widgets/ios_tactile.dart';
import 'package:Kelivo/shared/widgets/long_message_editor.dart';
import 'package:Kelivo/theme/design_tokens.dart';

import '../../../support/business_test_harness.dart';

void main() {
  const desktopPlatforms = TargetPlatformVariant({
    TargetPlatform.windows,
    TargetPlatform.macOS,
    TargetPlatform.linux,
  });

  TestWidgetsFlutterBinding.ensureInitialized();
  const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Directory appData;

  setUpAll(() async {
    appData = await Directory.systemTemp.createTemp('chat_input_bar_focus_');
    messenger.setMockMethodCallHandler(pathProvider, (_) async => appData.path);
  });

  tearDownAll(() async {
    messenger.setMockMethodCallHandler(pathProvider, null);
    await appData.delete(recursive: true);
  });

  Future<SettingsProvider> pumpBar(
    WidgetTester tester,
    TextEditingController controller,
    FocusNode focusNode, {
    FocusNode? otherFocusNode,
    double? backgroundOpacity,
    VoidCallback? onMore,
    VoidCallback? onSelectModel,
    String? sendButtonTooltip,
    ChatInputBarController? mediaController,
    VoidCallback? onOpenTools,
    VoidCallback? onConfigureReasoning,
    bool supportsReasoning = false,
    Future<String?> Function(String path)? onExtractImageText,
    Future<ChatInputSubmissionResult> Function(ChatInputData)? onSend,
  }) async {
    final settings = (await tester.runAsync(() async {
      final provider = SettingsProvider(createBusinessTestPreferences());
      await provider.loaded;
      return provider;
    }))!;

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider.value(
            value: AssistantProvider(
              preferences: createBusinessTestPreferences(),
            ),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Column(
              children: [
                if (otherFocusNode != null)
                  TextField(focusNode: otherFocusNode),
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: ChatInputBar(
                      controller: controller,
                      focusNode: focusNode,
                      onMore: onMore,
                      onSelectModel: onSelectModel,
                      sendButtonTooltip: sendButtonTooltip,
                      mediaController: mediaController,
                      onOpenTools: onOpenTools,
                      onConfigureReasoning: onConfigureReasoning,
                      supportsReasoning: supportsReasoning,
                      onExtractImageText: onExtractImageText,
                      inputBackgroundOpacityLight:
                          backgroundOpacity ??
                          SettingsProvider
                              .defaultChatInputBackgroundOpacityLight,
                      onSend:
                          onSend ??
                          (_) async => ChatInputSubmissionResult.rejected,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return settings;
  }

  testWidgets(
    'the welcome composer expands around the same editor when typing',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final controller = TextEditingController();
      final focusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);
      var attachments = 0;
      var modelPicks = 0;
      await pumpBar(
        tester,
        controller,
        focusNode,
        onMore: () => attachments++,
        onSelectModel: () => modelPicks++,
      );
      expect(
        tester
            .widget<LongMessageEditor>(find.byType(LongMessageEditor))
            .decoration
            .hintText,
        isNull,
      );
      expect(find.text('Send'), findsNothing);
      final send = find.byWidgetPredicate(
        (widget) => widget is IosIconButton && widget.tooltip == 'Send',
      );
      expect(tester.widget<IosIconButton>(send).enabled, isFalse);
      final sendX = tester.getCenter(send).dx;
      expect(320 - tester.getRect(send).right, inInclusiveRange(10, 24));
      await tester.tap(find.byTooltip('Add an attachment'));
      expect(attachments, 1);
      expect(find.byTooltip('Select Model'), findsNothing);
      expect(find.byIcon(LucideIcons.globe400), findsNothing);

      final create = find.byTooltip('Create');
      final upload = find.byIcon(LucideIcons.plus400);
      final createX = tester.getCenter(create).dx;
      final uploadX = tester.getCenter(upload).dx;
      expect(uploadX, lessThan(createX));

      final editor = find.byType(LongMessageEditor);
      final original = tester.state(editor);
      await tester.tap(editor);
      tester.view.viewInsets = const FakeViewPadding(bottom: 240);
      addTearDown(tester.view.resetViewInsets);
      await tester.enterText(find.byType(EditableText), 'Hello Ryan');
      await tester.pumpAndSettle();
      expect(controller.text, 'Hello Ryan');
      expect(tester.state(editor), same(original));
      expect(focusNode.hasFocus, isTrue);
      expect(find.text('Send'), findsNothing);
      expect(find.byTooltip('Send'), findsOneWidget);
      expect(tester.widget<IosIconButton>(send).enabled, isTrue);
      expect(tester.getCenter(send).dx, closeTo(sendX, 1));
      expect(find.byTooltip('Select Model'), findsNothing);
      expect(find.byIcon(LucideIcons.globe400), findsNothing);
      expect(tester.getCenter(create).dx, closeTo(createX, 1));
      expect(tester.getCenter(upload).dx, closeTo(uploadX, 1));
      expect(
        tester.getTopLeft(create).dy,
        greaterThanOrEqualTo(tester.getBottomLeft(editor).dy),
      );
      expect(
        tester.getTopLeft(upload).dy,
        greaterThanOrEqualTo(tester.getBottomLeft(editor).dy),
      );
      await tester.tap(find.byTooltip('Add an attachment'));
      expect(attachments, 2);
      expect(modelPicks, 0);

      await tester.enterText(find.byType(EditableText), '');
      await tester.pumpAndSettle();
      expect(
        tester.widget<LongMessageEditor>(editor).decoration.hintText,
        isNull,
      );
      expect(find.text('Send'), findsNothing);
      expect(tester.widget<IosIconButton>(send).enabled, isFalse);
      expect(tester.getCenter(send).dx, closeTo(sendX, 1));
      expect(tester.takeException(), isNull);
    },
    variant: const TargetPlatformVariant({TargetPlatform.android}),
    skip: !AppBrand.isVio,
  );

  testWidgets(
    'a narrow phone groups creation modes and keeps the draft when switching',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final controller = TextEditingController();
      final focusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);
      var attachments = 0;

      String? sentText;
      await pumpBar(
        tester,
        controller,
        focusNode,
        onMore: () => attachments++,
        onSend: (input) async {
          sentText = input.text;
          return ChatInputSubmissionResult.sent;
        },
      );
      expect(find.text('Model'), findsNothing);
      expect(find.text('Send'), findsNothing);
      expect(find.byTooltip('Send'), findsOneWidget);
      final bar = find.byType(ChatInputBar);
      final idleHeight = tester.getSize(bar).height;
      final capsule = find.descendant(
        of: bar,
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is ClipRRect &&
              widget.borderRadius ==
                  const BorderRadius.all(Radius.circular(32)),
        ),
      );
      expect(capsule, findsOneWidget);
      await tester.tap(find.byTooltip('Add an attachment'));
      await tester.tap(find.byTooltip('Create'));
      await tester.pumpAndSettle();
      Finder inSheet(Finder target) =>
          find.descendant(of: find.byType(BottomSheet), matching: target);
      final imageIcon = inSheet(find.byIcon(LucideIcons.imagePlus400));
      final videoIcon = inSheet(find.byIcon(LucideIcons.video400));
      expect(find.text('Default Model'), findsNothing);
      expect(find.text('Image'), findsNothing);
      expect(find.text('Video'), findsNothing);
      expect(find.text('Text'), findsNothing);
      expect(tester.getCenter(imageIcon).dy, tester.getCenter(videoIcon).dy);
      expect(
        tester.getCenter(imageIcon).dx,
        lessThan(tester.getCenter(videoIcon).dx),
      );
      expect(find.byIcon(LucideIcons.circleAlert), findsNothing);
      await tester.tap(videoIcon);
      await tester.pumpAndSettle();
      expect(attachments, 1);
      expect(controller.text, isEmpty);
      expect(find.byIcon(LucideIcons.sparkles400), findsNothing);
      expect(find.byIcon(LucideIcons.video400), findsOneWidget);
      expect(focusNode.hasFocus, isFalse);
      expect(tester.getSize(bar).height, idleHeight);
      expect(capsule, findsOneWidget);
      await tester.tap(find.byTooltip('Video'));
      await tester.pumpAndSettle();
      await tester.tap(imageIcon);
      await tester.pumpAndSettle();
      expect(find.byIcon(LucideIcons.imagePlus400), findsOneWidget);
      expect(tester.getSize(bar).height, idleHeight);
      expect(capsule, findsOneWidget);
      controller.text = 'Ocean at sunset';
      await tester.pump();
      expect(tester.getSize(bar).height, greaterThan(idleHeight));
      await tester.tap(find.byTooltip('Image'));
      await tester.pumpAndSettle();
      expect(inSheet(find.byTooltip('Text')), findsNothing);
      await tester.tap(videoIcon);
      await tester.pumpAndSettle();
      expect(controller.text, 'Ocean at sunset');
      expect(find.byIcon(LucideIcons.video400), findsOneWidget);
      expect(find.text('Video'), findsNothing);
      expect(find.byIcon(LucideIcons.x400), findsNothing);
      await tester.tap(find.byTooltip('Video'));
      await tester.pumpAndSettle();
      await tester.tap(videoIcon);
      await tester.pumpAndSettle();
      expect(find.byIcon(LucideIcons.sparkles400), findsOneWidget);
      expect(find.byTooltip('Text'), findsNothing);
      expect(controller.text, 'Ocean at sunset');
      await tester.tap(find.byTooltip('Send'));
      await tester.pumpAndSettle();
      expect(sentText, 'Text: Ocean at sunset');
      expect(tester.takeException(), isNull);
    },
    variant: const TargetPlatformVariant({TargetPlatform.android}),
    skip: !AppBrand.isVio,
  );

  testWidgets(
    'Ryan puts short message edits between attachment and send',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final controller = TextEditingController(text: 'Before');
      final focusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);
      var attachments = 0;
      String? sent;
      await pumpBar(
        tester,
        controller,
        focusNode,
        onMore: () => attachments++,
        sendButtonTooltip: 'Save and send',
        onSend: (input) async {
          sent = input.text;
          return ChatInputSubmissionResult.sent;
        },
      );
      final add = find.byTooltip('Add an attachment');
      final editor = find.byType(LongMessageEditor);
      final send = find.byTooltip('Save and send');
      final editorCenter = tester.getCenter(editor);
      expect(tester.getCenter(add).dx, lessThan(editorCenter.dx));
      expect(tester.getCenter(send).dx, greaterThan(editorCenter.dx));
      expect(tester.getCenter(add).dy, closeTo(editorCenter.dy, 2));
      expect(tester.getCenter(send).dy, closeTo(editorCenter.dy, 2));
      expect(find.byTooltip('Create'), findsNothing);

      await tester.tap(add);
      expect(attachments, 1);
      await tester.enterText(find.byType(EditableText), 'After');
      await tester.pumpAndSettle();
      await tester.tap(send);
      await tester.pumpAndSettle();
      expect(sent, 'After');
      expect(tester.takeException(), isNull);
    },
    variant: const TargetPlatformVariant({TargetPlatform.android}),
    skip: !AppBrand.isVio,
  );

  testWidgets(
    'Ryan backspace removes a draft attachment only when text is empty',
    (tester) async {
      final controller = TextEditingController();
      final focusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);
      final media = ChatInputBarController();
      await pumpBar(tester, controller, focusNode, mediaController: media);
      final file = File('${appData.path}/draft.txt')
        ..writeAsStringSync('content');
      media.addFiles([
        DocumentAttachment(
          path: file.path,
          fileName: 'draft.txt',
          mime: 'text/plain',
        ),
      ]);
      await tester.tap(find.byType(LongMessageEditor));
      await tester.enterText(find.byType(EditableText), 'a');
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
      await tester.pump();
      expect(controller.text, isEmpty);
      expect(media.snapshotDraft('').documents, hasLength(1));
      await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
      await tester.pumpAndSettle();
      expect(media.snapshotDraft('').documents, isEmpty);
      expect(file.existsSync(), isTrue);
    },
    variant: const TargetPlatformVariant({TargetPlatform.android}),
    skip: !AppBrand.isVio,
  );

  for (final reasoning in [false, true]) {
    testWidgets(
      'Ryan chat menu has tools and only supported thinking ($reasoning)',
      (tester) async {
        final controller = TextEditingController(text: 'draft');
        final focus = FocusNode();
        addTearDown(controller.dispose);
        addTearDown(focus.dispose);
        var opened = 0;
        await pumpBar(
          tester,
          controller,
          focus,
          onOpenTools: () => opened++,
          onConfigureReasoning: () {},
          supportsReasoning: reasoning,
        );
        final l10n = AppLocalizations.of(
          tester.element(find.byType(ChatInputBar)),
        )!;
        await tester.tap(find.byTooltip(l10n.chatComposerMoreTools));
        await tester.pumpAndSettle();
        expect(
          find.text(l10n.ryanThinkingDepth),
          reasoning ? findsOneWidget : findsNothing,
        );
        expect(find.text(l10n.workspaceEntrySessionSkills), findsNothing);
        expect(find.text(l10n.chatInputBarOcrTooltip), findsNothing);
        expect(find.text(l10n.chatInputBarMcpServersTooltip), findsNothing);
        expect(find.text(l10n.contextManagement), findsNothing);
        await tester.tap(find.text(l10n.chatInputBarToolsTooltip));
        await tester.pumpAndSettle();
        expect(opened, 1);
      },
      variant: const TargetPlatformVariant({TargetPlatform.android}),
      skip: !AppBrand.isVio,
    );
  }

  testWidgets(
    'Ryan extracts text from only the selected image and keeps the draft',
    (tester) async {
      final controller = TextEditingController(text: 'Before');
      final focus = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focus.dispose);
      final media = ChatInputBarController();
      final paths = <String>[];
      await pumpBar(
        tester,
        controller,
        focus,
        mediaController: media,
        onExtractImageText: (path) async {
          paths.add(path);
          return 'Recognized';
        },
      );
      final file = File('${appData.path}/ocr.png')
        ..writeAsBytesSync(img.encodePng(img.Image(width: 1, height: 1)));
      media.addImages([file.path]);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Extract text'));
      await tester.pumpAndSettle();
      expect(paths, [file.path]);
      expect(controller.text, 'Before\n\nRecognized');
      expect(media.snapshotInput(controller.text).imagePaths, [file.path]);
    },
    variant: const TargetPlatformVariant({TargetPlatform.android}),
    skip: !AppBrand.isVio,
  );

  testWidgets('opaque composer shows focus without filtering the backdrop', (
    tester,
  ) async {
    final controller = TextEditingController();
    final focusNode = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focusNode.dispose);
    await pumpBar(tester, controller, focusNode, backgroundOpacity: 1);

    final editor = find.byType(LongMessageEditor);
    final surface = find.ancestor(
      of: editor,
      matching: find.byType(BackdropFilter),
    );
    final colors = Theme.of(tester.element(editor)).colorScheme;
    BackdropFilter filter() => tester.widget<BackdropFilter>(surface);
    Color outline() {
      final decoration = (filter().child! as Container).decoration!;
      return ((decoration as BoxDecoration).border! as Border).top.color;
    }

    expect(filter().enabled, isFalse);
    expect(outline(), colors.outlineVariant);
    focusNode.requestFocus();
    await tester.pumpAndSettle();
    expect(
      outline(),
      AppBrand.isVio ? colors.onSurface.withValues(alpha: .45) : colors.primary,
    );
    focusNode.unfocus();
    await tester.pumpAndSettle();
    expect(outline(), colors.outlineVariant);
  });

  Future<void> switchAwayAndBack(
    WidgetTester tester, {
    required bool minimized,
  }) async {
    final states = [
      AppLifecycleState.inactive,
      if (minimized) ...[AppLifecycleState.hidden, AppLifecycleState.inactive],
      AppLifecycleState.resumed,
    ];
    for (final state in states) {
      tester.binding.handleAppLifecycleStateChanged(state);
      await tester.pump();
    }
    await tester.pump(const Duration(milliseconds: 350));
  }

  for (final longDraft in [false, true]) {
    for (final minimized in [false, true]) {
      testWidgets('desktop restores focus and selection after '
          '${minimized ? 'minimizing' : 'Alt+Tab'} '
          '(${longDraft ? 'long' : 'short'} draft)', (tester) async {
        final source = longDraft ? 'draft text\n' * 500 : 'draft text';
        final controller = TextEditingController(text: source);
        final focusNode = FocusNode();
        addTearDown(controller.dispose);
        addTearDown(focusNode.dispose);
        await pumpBar(tester, controller, focusNode);

        focusNode.requestFocus();
        await tester.pumpAndSettle();
        const selection = TextSelection(baseOffset: 1, extentOffset: 4);
        controller.selection = selection;
        await tester.pump();
        expect(focusNode.hasPrimaryFocus, isTrue);

        // Repeat to catch restoration that only works on the first switch.
        for (var i = 0; i < 2; i++) {
          await switchAwayAndBack(tester, minimized: minimized);
          expect(focusNode.hasPrimaryFocus, isTrue);
          expect(controller.text, source);
          expect(controller.selection, selection);
        }

        // A real key event must edit the existing selection without a tap
        // or WidgetTester.enterText (which would focus the editor for us).
        await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
        await tester.pump();
        expect(controller.text, source.replaceRange(1, 4, ''));
        expect(controller.selection, const TextSelection.collapsed(offset: 1));
        await tester.pumpWidget(const SizedBox.shrink());
      }, variant: desktopPlatforms);
    }

    testWidgets('desktop padding focuses the ${longDraft ? 'long' : 'short'} '
        'draft editor', (tester) async {
      final controller = TextEditingController(
        text: longDraft ? 'draft text\n' * 500 : 'draft text',
      );
      final focusNode = FocusNode();
      final otherFocusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);
      addTearDown(otherFocusNode.dispose);
      await pumpBar(
        tester,
        controller,
        focusNode,
        otherFocusNode: otherFocusNode,
      );

      final editor = find.byType(LongMessageEditor);
      final area = find
          .ancestor(of: editor, matching: find.byType(Stack))
          .first;
      final editorBounds = tester.getRect(editor);
      final areaBounds = tester.getRect(area);
      final paddingPoints = [
        Offset(editorBounds.left - 6, editorBounds.center.dy),
        Offset(editorBounds.center.dx, editorBounds.top - 2),
        Offset(editorBounds.center.dx, editorBounds.bottom + 2),
        if (longDraft) Offset(editorBounds.center.dx, editorBounds.top + 1),
      ];
      final otherField = find.byWidgetPredicate(
        (widget) => widget is TextField && widget.focusNode == otherFocusNode,
      );

      for (final point in paddingPoints) {
        expect(areaBounds.contains(point), isTrue);
        await tester.tap(otherField, kind: PointerDeviceKind.mouse);
        await tester.pumpAndSettle();
        expect(otherFocusNode.hasPrimaryFocus, isTrue);

        await tester.tapAt(point, kind: PointerDeviceKind.mouse);
        await tester.pumpAndSettle();
        expect(focusNode.hasPrimaryFocus, isTrue, reason: 'Tapped $point');
        expect(tester.testTextInput.hasAnyClients, isTrue);

        if (longDraft && point == paddingPoints.first) {
          final codeEditor = tester.widget<CodeEditor>(find.byType(CodeEditor));
          final scroll = codeEditor.scrollController!.verticalScroller;
          expect(controller.selection.extentOffset, controller.text.length);
          expect(scroll.offset, closeTo(scroll.position.maxScrollExtent, 1));
        }
      }

      expect(editorBounds.top - areaBounds.top, AppSpacing.xs);
      expect(areaBounds.bottom - editorBounds.bottom, AppSpacing.sm);

      const selection = TextSelection.collapsed(offset: 0);
      controller.selection = selection;
      await tester.pumpAndSettle();
      await tester.tapAt(paddingPoints.first, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      expect(controller.selection, selection);

      await tester.tapAt(editorBounds.center, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      expect(controller.selection, isNot(selection));

      await tester.tapAt(
        editorBounds.center,
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryMouseButton,
      );
      await tester.pumpAndSettle();
      final toolbar = find.byType(AppTextSelectionToolbar);
      expect(toolbar, findsOneWidget);
      final selectionWithToolbar = controller.selection;
      await tester.tapAt(paddingPoints.first, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      expect(toolbar, findsNothing);
      expect(focusNode.hasPrimaryFocus, isTrue);
      expect(controller.selection, selectionWithToolbar);
      await tester.pumpWidget(const SizedBox.shrink());
    }, variant: desktopPlatforms);
  }

  testWidgets('desktop draft font follows the chat font size in both editors', (
    tester,
  ) async {
    final controller = TextEditingController(text: 'draft text');
    final focusNode = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focusNode.dispose);
    final settings = await pumpBar(tester, controller, focusNode);
    final editable = find.byType(EditableText);
    expect(tester.widget<EditableText>(editable).style.fontSize, 14);

    await tester.runAsync(() => settings.setChatFontScale(1.25));
    await tester.pumpAndSettle();
    expect(tester.widget<EditableText>(editable).style.fontSize, 17.5);

    controller.text = 'draft text\n' * 500;
    await tester.pumpAndSettle();
    final lineEditor = tester.widget<CodeEditor>(find.byType(CodeEditor));
    expect(lineEditor.style?.fontSize, 17.5);
    await tester.pumpWidget(const SizedBox.shrink());
  }, variant: desktopPlatforms);

  testWidgets('desktop resume keeps focus on the other field', (tester) async {
    final controller = TextEditingController(text: 'draft');
    final focusNode = FocusNode();
    final otherFocusNode = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focusNode.dispose);
    addTearDown(otherFocusNode.dispose);
    await pumpBar(
      tester,
      controller,
      focusNode,
      otherFocusNode: otherFocusNode,
    );
    otherFocusNode.requestFocus();
    await tester.pumpAndSettle();

    await switchAwayAndBack(tester, minimized: false);

    expect(otherFocusNode.hasPrimaryFocus, isTrue);
    expect(focusNode.hasFocus, isFalse);
    tester.testTextInput.enterText('search');
    await tester.pump();
    expect(find.text('search'), findsOneWidget);
    expect(controller.text, 'draft');
    await tester.pumpWidget(const SizedBox.shrink());
  }, variant: desktopPlatforms);

  testWidgets('iOS still dismisses input focus during lifecycle transitions', (
    tester,
  ) async {
    final controller = TextEditingController(text: 'draft');
    final focusNode = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focusNode.dispose);
    await pumpBar(tester, controller, focusNode);

    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      if (state != AppLifecycleState.hidden) {
        focusNode.requestFocus();
        await tester.pump();
        expect(focusNode.hasFocus, isTrue);
      }
      tester.binding.handleAppLifecycleStateChanged(state);
      await tester.pump(const Duration(milliseconds: 350));
      expect(focusNode.hasFocus, isFalse, reason: state.name);
      expect(controller.text, 'draft');
    }
    await tester.pumpWidget(const SizedBox.shrink());
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
