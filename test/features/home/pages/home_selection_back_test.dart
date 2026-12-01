import 'package:Kelivo/core/models/conversation_appearance.dart';
import 'package:Kelivo/core/models/ryan_chat_fonts.dart';
import 'package:Kelivo/core/models/conversation_prompt_settings.dart';
import 'package:Kelivo/features/settings/pages/ryan_personalization_page.dart';
import 'package:Kelivo/features/settings/widgets/custom_theme_widgets.dart';
import 'package:Kelivo/utils/sandbox_path_resolver.dart';
import 'package:Kelivo/desktop/hotkeys/hotkey_event_bus.dart';
import 'package:Kelivo/desktop/desktop_settings_page.dart';
import 'package:Kelivo/desktop/desktop_translate_page.dart';
import 'package:Kelivo/features/side_panel/widgets/desktop_side_panel.dart';
import 'dart:io';
import 'package:Kelivo/core/services/workspace/workspace_runtime.dart';
import 'package:Kelivo/core/database/extension_entity_store.dart';
import 'package:Kelivo/core/providers/workspace_provider.dart';
import 'package:Kelivo/desktop/desktop_home_page.dart';
import 'package:Kelivo/desktop/hotkeys/chat_action_bus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

import 'package:Kelivo/core/database/chat_database_repository.dart';
import 'package:Kelivo/core/database/media_repository.dart';
import 'package:Kelivo/core/app_brand.dart';
import 'package:Kelivo/core/models/media_creation.dart';
import 'package:Kelivo/core/models/message_part.dart';
import 'package:Kelivo/core/providers/asr_provider.dart';
import 'package:Kelivo/core/providers/assistant_provider.dart';
import 'package:Kelivo/core/providers/backup_reminder_provider.dart';
import 'package:Kelivo/core/providers/instruction_injection_provider.dart';
import 'package:Kelivo/core/providers/mcp_provider.dart';
import 'package:Kelivo/core/providers/quick_phrase_provider.dart';
import 'package:Kelivo/core/providers/settings_provider.dart';
import 'package:Kelivo/core/providers/tag_provider.dart';
import 'package:Kelivo/core/providers/update_provider.dart';
import 'package:Kelivo/core/providers/user_provider.dart';
import 'package:Kelivo/core/providers/world_book_provider.dart';
import 'package:Kelivo/core/services/chat/chat_service.dart';
import 'package:Kelivo/core/services/media/media_file_store.dart';
import 'package:Kelivo/core/services/media/media_generation_runner.dart';
import 'package:Kelivo/features/assistant/pages/assistant_settings_edit_page.dart';
import 'package:Kelivo/features/chat/widgets/chat_message_widget.dart';
import 'package:Kelivo/features/home/pages/app_assistant_page.dart';
import 'package:Kelivo/features/home/pages/home_desktop_layout.dart';
import 'package:Kelivo/features/home/pages/home_page.dart';
import 'package:Kelivo/features/home/services/tool_approval_service.dart';
import 'package:Kelivo/features/home/widgets/chat_input_bar.dart';
import 'package:Kelivo/features/home/widgets/app_assistant_icon.dart';
import 'package:Kelivo/features/home/widgets/chat_selection_app_bar.dart';
import 'package:Kelivo/features/home/widgets/message_list_view.dart';
import 'package:Kelivo/features/home/widgets/side_drawer.dart';
import 'package:Kelivo/features/home/widgets/scroll_nav_buttons.dart';
import 'package:Kelivo/features/home/widgets/user_message_edit_overlay.dart';
import 'package:Kelivo/features/media/pages/media_creation_page.dart';
import 'package:Kelivo/features/media/providers/media_creation_controller.dart';
import 'package:Kelivo/features/search/controllers/conversation_search_controller.dart';
import 'package:Kelivo/icons/lucide_adapter.dart';
import 'package:Kelivo/l10n/app_localizations.dart';
import 'package:Kelivo/shared/widgets/interactive_drawer.dart';
import 'package:Kelivo/shared/widgets/ios_tactile.dart';
import 'package:flutter/cupertino.dart' show CupertinoTextField;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:provider/provider.dart';

import '../../../support/business_test_harness.dart';
import '../../../support/markdown_render_helpers.dart';

class _CancelSavePicker extends FilePicker {
  final extensions = <String>[];

  @override
  Future<String?> saveFile({
    String? dialogTitle,
    String? fileName,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Uint8List? bytes,
    bool lockParentWindow = false,
  }) async {
    extensions.add(allowedExtensions!.single);
    return null;
  }
}

Future<void> _pumpUntil(WidgetTester tester, bool Function() ready) async {
  for (var i = 0; i < 200 && !ready(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await tester.pump(const Duration(milliseconds: 20));
  }
  expect(ready(), isTrue);
  await tester.pumpAndSettle();
}

class _Paths extends PathProviderPlatform {
  _Paths(this.root);
  final String root;

  @override
  Future<String?> getApplicationDocumentsPath() async => root;
  @override
  Future<String?> getApplicationSupportPath() async => root;
  @override
  Future<String?> getApplicationCachePath() async => '$root/cache';
  @override
  Future<String?> getTemporaryPath() async => '$root/tmp';
}

Future<void> _finishIo(WidgetTester tester, Future<void> operation) async {
  var done = false;
  Object? error;
  operation.then<void>(
    (_) => done = true,
    onError: (Object value) {
      error = value;
      done = true;
    },
  );
  for (var i = 0; i < 500 && !done; i++) {
    await tester.pump(const Duration(milliseconds: 10));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
  }
  expect(done, isTrue, reason: 'draft I/O did not finish');
  if (error != null) throw error!;
}

class _AvatarGallery extends ImagePickerPlatform {
  _AvatarGallery(this.path);

  final String path;
  int selections = 0;

  @override
  Future<XFile?> getImageFromSource({
    required ImageSource source,
    ImagePickerOptions options = const ImagePickerOptions(),
  }) async {
    expect(source, ImageSource.gallery);
    selections++;
    return XFile(path);
  }
}

enum _HomeScenario {
  selection,
  edit,
  mediaModels,
  personalization,
  avatars,
  turnNavigation,
  drawer,
}

void main() {
  for (final (size, scenario) in [
    (const Size(360, 640), _HomeScenario.selection),
    (const Size(390, 844), _HomeScenario.selection),
    (const Size(800, 1100), _HomeScenario.selection),
    (const Size(390, 844), _HomeScenario.edit),
    (const Size(390, 844), _HomeScenario.mediaModels),
    (const Size(390, 844), _HomeScenario.personalization),
    (const Size(390, 844), _HomeScenario.avatars),
    (const Size(390, 844), _HomeScenario.turnNavigation),
    (const Size(390, 844), _HomeScenario.drawer),
  ]) {
    testWidgets(
      switch (scenario) {
        _HomeScenario.selection =>
          'selection survives cancelled exports and deletion at $size, then exits on back',
        _HomeScenario.edit =>
          'Ryan phone right swipe cancels the message edit and restores the chat draft',
        _HomeScenario.mediaModels =>
          'Ryan filters both header media pickers and puts the active model first',
        _HomeScenario.personalization =>
          'Ryan changes this chat’s wallpaper, bubble colors, and persona',
        _HomeScenario.avatars =>
          'Ryan chat avatars open the gallery and assistant settings offer a reset',
        _HomeScenario.turnNavigation =>
          'Ryan phone keeps only the jump to top and bottom arrows',
        _HomeScenario.drawer =>
          'Ryan phone drawer opens over the chat and swipes closed',
      },
      (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final picker = _CancelSavePicker();
        FilePicker.platform = picker;
        final platformCalls = <MethodCall>[];
        final windowCalls = <String>[];
        const windowChannel = MethodChannel('window_manager');
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          windowChannel,
          (call) async {
            windowCalls.add(call.method);
            if (call.method == 'isMaximized') return false;
            return null;
          },
        );
        addTearDown(
          () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
            windowChannel,
            null,
          ),
        );
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          (call) async => platformCalls.add(call),
        );
        addTearDown(() {
          tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
            SystemChannels.platform,
            null,
          );
        });

        late BusinessTestHarness harness;
        late Directory root;
        late SettingsProvider settings;
        late AssistantProvider assistants;
        late ChatService chat;
        MediaCreationController? media;
        String? avatarAssistantId;
        final oldPaths = PathProviderPlatform.instance;
        await tester.runAsync(() async {
          root = await Directory.systemTemp.createTemp('home-selection-back-');
          PathProviderPlatform.instance = _Paths(root.path);
          harness = await BusinessTestHarness.create();
          settings = SettingsProvider(harness.preferences);
          assistants = AssistantProvider(preferences: harness.preferences);
          await Future.wait([settings.loaded, assistants.loaded]);
          await settings.setNewChatOnLaunch(false);
          if (scenario == _HomeScenario.drawer) {
            final runner = MediaGenerationRunner(
              repository: MediaRepository(harness.database),
              files: const MediaFileStore(),
            );
            await runner.initialized;
            media = MediaCreationController(
              runner: runner,
              settings: settings,
              preferences: harness.preferences,
            );
          }
          if (scenario == _HomeScenario.turnNavigation) {
            await settings.setShowMessageNavButtons(true);
            await settings.setMobileMessageNavButtonsMode(
              MobileMessageNavButtonsMode.always,
            );
            await settings.setAutoCollapseThinking(false);
            await settings.setEnableAssistantMarkdown(false);
          }
          if (scenario == _HomeScenario.avatars) {
            avatarAssistantId = await assistants.addAssistant(
              name: 'Avatar test',
            );
            await settings.setShowUserAvatar(true);
          }
          if (scenario == _HomeScenario.personalization) {
            await settings.setEnableUserMarkdown(false);
          }
          if (scenario == _HomeScenario.mediaModels) {
            const provider = 'picker-fixture';
            await settings.setProviderConfig(
              provider,
              ProviderConfig(
                id: provider,
                name: 'Picker fixture',
                enabled: true,
                baseUrl: 'https://models.example.test/v1',
                apiKey: 'fixture',
                models: [
                  'gpt-4o',
                  'gpt-image-1',
                  'gpt-image-2',
                  'sora-2',
                  'sora-2-pro',
                ],
              ),
            );
            await settings.setCurrentModel(provider, 'gpt-4o');
            await settings.setPerChatModelEnabled(true);
            await settings.setCreationModel(CreationModelSlot.image, (
              providerKey: provider,
              modelId: 'gpt-image-2',
            ));
          }
          chat = ChatService(
            existingRepository: ChatDatabaseRepository(harness.database),
          );
          final conversation = await chat.createConversation(
            title: 'Selection test',
            assistantId: avatarAssistantId ?? assistants.currentAssistantId,
          );
          await chat.addMessage(
            conversationId: conversation.id,
            role: 'user',
            content: 'Select this message',
          );
          if (scenario == _HomeScenario.turnNavigation) {
            final answer = [
              'Answer starts here.',
              ...List.generate(45, (i) => 'Answer paragraph ${i + 1}'),
            ].join('\n\n');
            await chat.addMessage(
              conversationId: conversation.id,
              role: 'assistant',
              content: answer,
              parts: [
                ReasoningPart(
                  List.generate(
                    18,
                    (i) => 'Reasoning step ${i + 1}',
                  ).join('\n\n'),
                ),
                TextPart(answer),
              ],
            );
          }
          if (scenario == _HomeScenario.avatars ||
              scenario == _HomeScenario.personalization) {
            await chat.addMessage(
              conversationId: conversation.id,
              role: 'assistant',
              content: 'Assistant reply',
            );
          }
        });
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox.shrink());
          // Composer disposal starts work in the fake-clock zone. Advance it
          // alongside real file/DB I/O until ChatService has flushed the draft.
          await _finishIo(tester, chat.close());
          media?.dispose();
          settings.dispose();
          assistants.dispose();
          await tester.runAsync(() async {
            await media?.runner.shutdown();
            media?.runner.dispose();
            await harness.close();
            await root.delete(recursive: true);
          });
          PathProviderPlatform.instance = oldPaths;
        });

        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider.value(value: settings),
              ChangeNotifierProvider.value(value: assistants),
              ChangeNotifierProvider.value(value: chat),
              if (media case final controller?)
                ChangeNotifierProvider.value(value: controller),
              ChangeNotifierProvider(create: (_) => ToolApprovalService()),
              ChangeNotifierProvider(create: (_) => WorkspaceRuntimeProvider()),
              ChangeNotifierProvider(
                create: (_) => WorkspaceProvider(
                  store: ExtensionEntityStore(harness.database),
                ),
              ),
              ChangeNotifierProvider(create: (_) => AsrProvider()),
              ChangeNotifierProvider(
                create: (_) => UserProvider(preferences: harness.preferences),
              ),
              ChangeNotifierProvider(
                create: (_) => BackupReminderProvider(
                  preferences: harness.preferences,
                  autoLoad: false,
                ),
              ),
              ChangeNotifierProvider(
                create: (_) => TagProvider(preferences: harness.preferences),
              ),
              ChangeNotifierProvider(create: (_) => UpdateProvider()),
              ChangeNotifierProvider(
                create: (_) => McpProvider(preferences: harness.preferences),
              ),
              ChangeNotifierProvider(
                create: (_) => ConversationSearchController(
                  chatService: chat,
                  assistantProvider: assistants,
                  businessPreferences: harness.preferences,
                ),
              ),
              ChangeNotifierProvider(
                create: (_) =>
                    QuickPhraseProvider(preferences: harness.preferences),
              ),
              ChangeNotifierProvider(
                create: (_) => InstructionInjectionProvider(
                  preferences: harness.preferences,
                ),
              ),
              ChangeNotifierProvider(
                create: (_) =>
                    WorldBookProvider(preferences: harness.preferences),
              ),
            ],
            child: MaterialApp(
              locale:
                  scenario == _HomeScenario.avatars ||
                      scenario == _HomeScenario.drawer
                  ? const Locale('zh')
                  : const Locale('en'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: defaultTargetPlatform == TargetPlatform.android
                  ? const HomePage()
                  : const DesktopHomePage(),
            ),
          ),
        );
        for (var i = 0; i < 50; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 10)),
          );
          await tester.pump(const Duration(milliseconds: 50));
          final list = tester.widget<MessageListView>(
            find.byType(MessageListView),
          );
          if (list.messages.isNotEmpty && !list.isLoadingWindow) break;
        }
        await tester.pumpAndSettle();
        expect(
          find.byType(DesktopSettingsPage, skipOffstage: false),
          findsNothing,
        );
        expect(
          find.byType(DesktopTranslatePage, skipOffstage: false),
          findsNothing,
        );
        final list = tester.widget<MessageListView>(
          find.byType(MessageListView),
        );
        if (scenario == _HomeScenario.drawer) {
          final composer = find.descendant(
            of: find.byType(ChatInputBar),
            matching: find.byType(EditableText),
          );
          await tester.enterText(composer, 'Saved draft');
          await _pumpUntil(
            tester,
            () => chat.composerDrafts!.hasDraft(
              list.messages.single.conversationId,
            ),
          );
          tester.widget<EditableText>(composer).focusNode.unfocus();
          await tester.pumpAndSettle();
          final host = find.byType(InteractiveDrawer);
          final sidebar = find.byKey(const ValueKey('ryan-phone-sidebar'));
          final drawer = tester.widget<InteractiveDrawer>(host).controller!;
          final timeline = find.byType(MessageListView);
          final chatLeft = tester.getTopLeft(timeline).dx;
          final backdrop = find.ancestor(
            of: timeline,
            matching: find.byType(ImageFiltered),
          );
          expect(tester.widget<ImageFiltered>(backdrop).enabled, isFalse);
          expect(sidebar, findsNothing);
          await tester.timedDragFrom(
            const Offset(24, 350),
            const Offset(286, 0),
            const Duration(milliseconds: 280),
          );
          await tester.pumpAndSettle();
          expect(drawer.isOpen, isTrue);
          expect(tester.getSize(sidebar).width, size.width);
          expect(tester.getTopLeft(timeline).dx, chatLeft);
          expect(tester.widget<ImageFiltered>(backdrop).enabled, isTrue);
          Finder label(String name) =>
              find.descendant(of: sidebar, matching: find.text(name));
          expect(label('聊天记录'), findsNothing);
          expect(label('草稿'), findsNothing);
          expect(
            find.descendant(
              of: sidebar,
              matching: find.byWidgetPredicate(
                (widget) =>
                    widget is Icon &&
                    widget.icon == Lucide.Pencil &&
                    widget.semanticLabel == '草稿',
              ),
            ),
            findsOneWidget,
          );
          expect(label('首页'), findsNothing);
          expect(label('更多'), findsNothing);
          expect(label('应用助手').hitTestable(), findsOneWidget);
          expect(
            find.descendant(
              of: sidebar,
              matching: find.byType(AppAssistantIcon),
            ),
            findsOneWidget,
          );
          expect(label('创作台').hitTestable(), findsOneWidget);
          expect(
            tester.getTopLeft(label('创作台')).dy,
            greaterThan(tester.getBottomLeft(label('应用助手')).dy),
          );
          expect(
            tester.getTopLeft(label('聊天')).dy,
            greaterThan(tester.getBottomLeft(label('创作台')).dy),
          );
          expect(label('新建聊天'), findsNothing);
          final newChat = find.descendant(
            of: sidebar,
            matching: find.byWidgetPredicate(
              (widget) => widget is IosIconButton && widget.tooltip == '新建聊天',
            ),
          );
          expect(newChat.hitTestable(), findsOneWidget);
          final newChatDecoration =
              tester
                      .widget<AnimatedContainer>(
                        find.descendant(
                          of: newChat,
                          matching: find.byType(AnimatedContainer),
                        ),
                      )
                      .decoration
                  as BoxDecoration;
          expect(newChatDecoration.color, Colors.transparent);
          expect(newChatDecoration.border, isNull);
          await tester.timedDragFrom(
            const Offset(340, 400),
            const Offset(-274, 0),
            const Duration(milliseconds: 280),
          );
          await tester.pumpAndSettle();
          expect(drawer.isClosed, isTrue);
          expect(tester.widget<ImageFiltered>(backdrop).enabled, isFalse);
          expect(sidebar, findsNothing);
          drawer.open();
          await tester.pumpAndSettle();
          await tester.tap(label('应用助手'));
          await _pumpUntil(tester, () => drawer.isClosed);
          expect(
            tester
                .widget<AppAssistantOverlay>(find.byType(AppAssistantOverlay))
                .expanded,
            isTrue,
          );
          await tester.tap(find.text('应用助手'));
          await tester.pumpAndSettle();
          final rename = find.byType(AlertDialog);
          await tester.enterText(
            find.descendant(of: rename, matching: find.byType(TextFormField)),
            '小鲸',
          );
          final l10n = AppLocalizations.of(tester.element(rename))!;
          await tester.tap(find.text(l10n.sideDrawerOK));
          await _pumpUntil(tester, () => settings.ryanAppAssistantName == '小鲸');
          expect(find.text('小鲸'), findsOneWidget);
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          drawer.open();
          await tester.pumpAndSettle();
          expect(label('小鲸'), findsOneWidget);
          await tester.tap(label('创作台'));
          await _pumpUntil(tester, () => drawer.isClosed);
          expect(find.byType(MediaCreationPage), findsOneWidget);
          await tester.tap(find.byTooltip(l10n.creationWorksPage));
          await tester.pumpAndSettle();
          expect(find.text(l10n.creationWorksPage), findsOneWidget);
          await tester.tap(find.byTooltip(l10n.creationSearchGallery));
          await tester.pumpAndSettle();
          expect(find.text(l10n.creationWorksPage), findsNothing);
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          expect(find.text(l10n.creationWorksPage), findsOneWidget);
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          expect(find.text(l10n.creationWorksPage), findsNothing);
          expect(find.byTooltip(l10n.creationWorksPage), findsOneWidget);
          expect(find.byType(MediaCreationPage), findsOneWidget);
          expect(find.byType(ChatInputBar), findsNothing);
          drawer.open();
          await tester.pumpAndSettle();
          await tester.tap(newChat);
          await _pumpUntil(tester, () => drawer.isClosed);
          expect(find.byType(MediaCreationPage), findsNothing);
          expect(find.byType(ChatInputBar), findsOneWidget);
          return;
        }
        if (scenario == _HomeScenario.personalization) {
          final id = list.messages.first.conversationId;
          final path = '${root.path}/wallpaper.png';
          final other = (await tester.runAsync(() async {
            await File(
              path,
            ).writeAsBytes(image.encodePng(image.Image(width: 30, height: 30)));
            return chat.createConversation(title: 'Unchanged chat');
          }))!;
          final previous = ImagePickerPlatform.instance;
          final gallery = _AvatarGallery(path);
          ImagePickerPlatform.instance = gallery;
          addTearDown(() => ImagePickerPlatform.instance = previous);

          await tester.tap(find.text('Selection test'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('Personalization'));
          await tester.pumpAndSettle();
          expect(find.byType(RyanPersonalizationPage), findsOneWidget);
          Map<String, dynamic> extras() => chat.getConversation(id)!.extras;
          await tester.tap(find.text('Chat Background'));
          await _pumpUntil(
            tester,
            () => extras().containsKey(ConversationAppearance.wallpaperKey),
          );
          final stored = ConversationAppearance.fromExtras(extras()).wallpaper!;
          expect(gallery.selections, 1);
          expect(SandboxPathResolver.resolveForIo(stored), isNot(path));

          Future<void> pickColor(
            String title,
            String key,
            String hex,
            int argb,
          ) async {
            await tester.tap(find.text(title));
            await tester.pumpAndSettle();
            final field = find.descendant(
              of: find.byType(HsvColorPicker),
              matching: find.byType(TextField),
            );
            await tester.enterText(field, hex);
            await tester.testTextInput.receiveAction(TextInputAction.done);
            await tester.pumpAndSettle();
            await tester.tap(find.text('Save'));
            await _pumpUntil(tester, () => extras()[key] == argb);
          }

          await pickColor(
            'My bubble',
            ConversationAppearance.userBubbleKey,
            '#112233',
            0xff112233,
          );
          await pickColor(
            'Assistant bubble',
            ConversationAppearance.assistantBubbleKey,
            '#99AABB',
            0xff99aabb,
          );

          await tester.tap(find.text('Assistant persona'));
          await tester.pumpAndSettle();
          final prompt = find.descendant(
            of: find.byKey(const ValueKey('conversation-system-prompt-input')),
            matching: find.byType(EditableText),
          );
          await tester.enterText(prompt, 'Answer as a friendly mentor.');
          await tester.tap(find.text('Save'));
          await _pumpUntil(
            tester,
            () =>
                extras()[ConversationPromptSettings.personaKey] ==
                'Answer as a friendly mentor.',
          );
          expect(
            ConversationPromptSettings.fromExtras(
              extras(),
            ).effectiveSystemPrompt(assistants.currentAssistant),
            contains('Answer as a friendly mentor.'),
          );

          await tester.ensureVisible(find.text('Chat fonts'));
          await tester.tap(find.text('Chat fonts'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('Source Han Serif'));
          await _pumpUntil(
            tester,
            () =>
                ConversationAppearance.fromExtras(extras()).fonts.chinese ==
                'source-han-serif',
          );
          expect(settings.ryanChatFontId(RyanChatFontScript.chinese), isNull);
          expect(chat.getConversation(other.id)!.extras, isEmpty);

          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          final appearance = tester
              .element(find.byType(MessageListView))
              .read<ConversationAppearance>();
          expect(appearance.wallpaper, stored);
          expect(appearance.userBubble, 0xff112233);
          expect(appearance.assistantBubble, 0xff99aabb);
          for (final text in ['Select this message', 'Assistant reply']) {
            final rendered = renderedParagraphsWith(text, exact: true);
            expect(rendered, hasLength(1), reason: text);
            expect(
              rendered.single.text.style?.fontFamily,
              'Ryan Source Han Serif',
            );
          }
          return;
        }
        if (scenario == _HomeScenario.turnNavigation) {
          Finder button(IconData icon) => find.descendant(
            of: find.byType(ScrollNavButtonsPanel),
            matching: find.byIcon(icon),
          );
          final question = find.byKey(
            ValueKey('user-message-text-bubble:${list.messages.first.id}'),
          );
          expect(button(Lucide.ChevronUp), findsNothing);
          expect(button(Lucide.ChevronDown), findsNothing);
          await tester.tap(button(Lucide.ChevronsUp));
          await tester.pumpAndSettle();
          expect(find.text('Deep Thinking'), findsOneWidget);
          expect(tester.getTopLeft(question).dy, lessThan(kToolbarHeight + 90));
          await tester.tap(button(Lucide.ChevronsDown));
          await tester.pumpAndSettle();
          final position = list.scrollController.position;
          expect(position.pixels, closeTo(position.maxScrollExtent, 1));
          return;
        }
        if (scenario == _HomeScenario.avatars) {
          final path = '${root.path}/selected-avatar.png';
          await tester.runAsync(
            () => File(
              path,
            ).writeAsBytes(image.encodePng(image.Image(width: 32, height: 32))),
          );
          final previous = ImagePickerPlatform.instance;
          final gallery = _AvatarGallery(path);
          ImagePickerPlatform.instance = gallery;
          addTearDown(() => ImagePickerPlatform.instance = previous);
          final home = tester.element(find.byType(HomePage));
          final user = home.read<UserProvider>();
          final l10n = AppLocalizations.of(home)!;
          final avatar = find.byTooltip(l10n.sideDrawerChooseImage);
          Finder avatarFor(String role) => find.descendant(
            of: find.byWidgetPredicate(
              (widget) =>
                  widget is ChatMessageWidget && widget.message.role == role,
            ),
            matching: avatar,
          );
          await tester.tap(avatarFor('user'));
          await _pumpUntil(tester, () => user.avatarType == 'file');
          await tester.tap(avatarFor('assistant'));
          await _pumpUntil(
            tester,
            () =>
                assistants.getById(avatarAssistantId!)?.useAssistantAvatar ==
                true,
          );
          expect(gallery.selections, 2);
          expect(assistants.getById(avatarAssistantId!)?.avatar, isNotNull);
          expect(find.byType(BottomSheet), findsNothing);

          Navigator.of(home).push<void>(
            MaterialPageRoute(
              builder: (_) =>
                  AssistantSettingsEditPage(assistantId: avatarAssistantId!),
            ),
          );
          await tester.pumpAndSettle();
          await tester.tap(find.byType(CircleAvatar).first);
          await tester.pumpAndSettle();
          final sheet = find.byType(BottomSheet);
          Finder menuItem(String label) =>
              find.descendant(of: sheet, matching: find.text(label));
          expect(menuItem(l10n.assistantEditAvatarChooseImage), findsOneWidget);
          expect(menuItem(l10n.assistantEditAvatarChooseEmoji), findsNothing);
          expect(menuItem(l10n.assistantEditAvatarEnterLink), findsNothing);
          expect(menuItem(l10n.assistantEditAvatarImportQQ), findsNothing);
          await tester.tap(menuItem(l10n.assistantEditAvatarReset));
          await _pumpUntil(
            tester,
            () => assistants.getById(avatarAssistantId!)?.avatar == null,
          );
          expect(
            assistants.getById(avatarAssistantId!)?.useAssistantAvatar,
            isFalse,
          );
          return;
        }
        expect(list.messages, hasLength(1));
        if (scenario == _HomeScenario.mediaModels) {
          final composer = find.descendant(
            of: find.byType(ChatInputBar),
            matching: find.byType(EditableText),
          );
          final sheet = find.byKey(const ValueKey('model-selector-list'));
          Finder title(String name) => find.descendant(
            of: find.byType(AppBar),
            matching: find.text(name),
          );
          Finder option(String name) =>
              find.descendant(of: sheet, matching: find.text(name));

          Future<void> open(
            String active,
            String other, {
            List<String> excluded = const ['sora-2', 'sora-2-pro'],
          }) async {
            await _pumpUntil(tester, () => title(active).evaluate().isNotEmpty);
            expect(title('picker-fixture'), findsNothing);
            expect(title('·'), findsNothing);
            await tester.tap(title(active));
            await _pumpUntil(
              tester,
              () => option(active).evaluate().isNotEmpty,
            );
            for (final model in ['gpt-4o', ...excluded]) {
              expect(option(model), findsNothing);
            }
            expect(
              tester.getTopLeft(option(active)).dy,
              lessThan(tester.getTopLeft(option(other)).dy),
            );
          }

          expect(title('gpt-4o'), findsOneWidget);
          expect(title('picker-fixture'), findsNothing);
          await tester.enterText(composer, 'Image: A mountain lake');
          await open('gpt-image-2', 'gpt-image-1');
          await tester.tap(option('gpt-image-1'));
          await _pumpUntil(tester, () => sheet.evaluate().isEmpty);
          await open('gpt-image-1', 'gpt-image-2');
          await tester.tap(option('gpt-image-2'));
          await _pumpUntil(tester, () => sheet.evaluate().isEmpty);
          await tester.enterText(composer, '');
          await open('gpt-image-2', 'gpt-image-1');
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          await tester.tap(find.byTooltip('Image'));
          await tester.pumpAndSettle();
          await tester.tap(
            find.descendant(
              of: find.byType(BottomSheet),
              matching: find.byTooltip('Image'),
            ),
          );
          await _pumpUntil(tester, () => title('gpt-4o').evaluate().isNotEmpty);
          expect(find.byTooltip('Create'), findsOneWidget);
          await tester.tap(find.byTooltip('Create'));
          await tester.pumpAndSettle();
          await tester.tap(
            find.descendant(
              of: find.byType(BottomSheet),
              matching: find.byTooltip('Video'),
            ),
          );
          const imageModels = ['gpt-image-1', 'gpt-image-2'];
          await open('sora-2', 'sora-2-pro', excluded: imageModels);
          await tester.tap(option('sora-2-pro'));
          await _pumpUntil(tester, () => sheet.evaluate().isEmpty);
          await open('sora-2-pro', 'sora-2', excluded: imageModels);
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          await tester.tap(find.byTooltip('Video'));
          await tester.pumpAndSettle();
          await tester.tap(
            find.descendant(
              of: find.byType(BottomSheet),
              matching: find.byTooltip('Video'),
            ),
          );
          await _pumpUntil(tester, () => title('gpt-4o').evaluate().isNotEmpty);
          expect(
            chat
                .getConversation(list.messages.single.conversationId)
                ?.chatModelId,
            'gpt-image-2',
          );
          return;
        }
        if (scenario == _HomeScenario.edit) {
          final editOverlay = find.byType(UserMessageEditOverlay);
          final composer = find.descendant(
            of: find.byType(ChatInputBar),
            matching: find.byType(EditableText),
          );
          final drawer = tester
              .widget<InteractiveDrawer>(find.byType(InteractiveDrawer))
              .controller!;
          bool editing() =>
              tester.widget<UserMessageEditOverlay>(editOverlay).visible;
          await tester.enterText(composer, 'Saved chat draft');
          final message = list.messages.single;
          list.onEditMessage!(message);
          await _pumpUntil(tester, editing);
          expect(
            find.descendant(of: editOverlay, matching: find.byIcon(Lucide.X)),
            findsNothing,
          );
          await tester.enterText(composer, 'Discard this edit');
          await tester.timedDragFrom(
            const Offset(24, 200),
            const Offset(176, 0),
            const Duration(milliseconds: 350),
          );
          await _pumpUntil(tester, () => !editing());
          expect(drawer.isClosed, isTrue);
          expect(
            tester.widget<EditableText>(composer).controller.text,
            'Saved chat draft',
          );
          expect(
            tester
                .widget<MessageListView>(find.byType(MessageListView))
                .messages
                .single
                .content,
            message.content,
          );
          list.onEditMessage!(message);
          await _pumpUntil(tester, editing);
          await tester.binding.handlePopRoute();
          await _pumpUntil(tester, () => !editing());
          expect(
            platformCalls.where((c) => c.method == 'SystemNavigator.pop'),
            isEmpty,
          );
          return;
        }
        list.onSelectMessages!(0, list.messages);
        await tester.pumpAndSettle();
        expect(find.byType(ChatSelectionAppBar), findsOneWidget);

        Set<String> selectedIds() => Set.of(
          tester
              .widget<MessageListView>(find.byType(MessageListView))
              .selectedItems,
        );
        final selected = selectedIds();
        expect(selected, {list.messages.single.id});
        expect(find.text('Share'), findsOneWidget);
        expect(find.text('Delete'), findsOneWidget);

        Future<void> openExport() async {
          await tester.tap(find.text('Share'));
          await _pumpUntil(
            tester,
            () => find.text('Export Format').evaluate().isNotEmpty,
          );
        }

        await openExport();
        if (defaultTargetPlatform != TargetPlatform.android) {
          expect(find.byType(Dialog), findsOneWidget);
          expect(find.byType(BottomSheet), findsNothing);
        } else {
          expect(find.byType(BottomSheet), findsOneWidget);
        }
        await tester.tapAt(const Offset(5, 5));
        await tester.pumpAndSettle();
        expect(selectedIds(), selected);
        expect(find.byType(ChatSelectionAppBar), findsOneWidget);

        for (final format in ['Markdown', 'Plain Text']) {
          await openExport();
          final priorSaves = picker.extensions.length;
          await tester.tap(find.text(format));
          await _pumpUntil(tester, () => picker.extensions.length > priorSaves);
          expect(selectedIds(), selected);
          expect(find.byType(ChatSelectionAppBar), findsOneWidget);
        }
        expect(picker.extensions, ['md', 'txt']);
        await tester.pump(const Duration(seconds: 4));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Delete'));
        await tester.pumpAndSettle();
        expect(find.byType(AlertDialog), findsOneWidget);
        await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
        await tester.pumpAndSettle();
        expect(selectedIds(), selected);
        expect(find.byType(ChatSelectionAppBar), findsOneWidget);
        expect(tester.takeException(), isNull);

        final pageState = tester.state(find.byType(HomePage));
        if (defaultTargetPlatform == TargetPlatform.android) {
          final drawer = tester
              .widget<InteractiveDrawer>(find.byType(InteractiveDrawer))
              .controller!;
          await drawer.open();
          await tester.pumpAndSettle();
          final l10n = AppLocalizations.of(
            tester.element(find.byType(HomePage)),
          )!;
          await tester.tap(
            AppBrand.isVio
                ? find.descendant(
                    of: find.byType(SideDrawer),
                    matching: find.byTooltip(l10n.conversationSearchHint),
                  )
                : find.text(l10n.conversationSearchHint),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 100));
          final keyboard = tester.testTextInput;
          expect(keyboard.isVisible, isTrue);
          final afterOpen = keyboard.log.length;
          await tester.pumpAndSettle();
          final field = tester.widget<EditableText>(find.byType(EditableText));
          expect(field.focusNode.hasPrimaryFocus, isTrue);
          expect(keyboard.isVisible, isTrue);
          expect(
            keyboard.log.skip(afterOpen).map((call) => call.method),
            isNot(contains('TextInput.hide')),
          );
          await tester.tap(find.text(l10n.conversationSearchCancel));
          await tester.pumpAndSettle();
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          expect(drawer.isClosed, isTrue);
          expect(find.byType(ChatSelectionAppBar), findsOneWidget);
          await drawer.open();
          await tester.pumpAndSettle();
          tester.view.physicalSize = const Size(1100, 800);
          await tester.pumpAndSettle();
          expect(drawer.isOpen, isTrue);
        } else {
          expect(find.byType(HomeDesktopScaffold), findsOneWidget);
          final panelState = tester.state(find.byType(DesktopSidePanel));
          final l10n = AppLocalizations.of(
            tester.element(find.byType(HomePage)),
          )!;
          await tester.dragFrom(
            Offset(
              defaultTargetPlatform == TargetPlatform.windows ? 170 : 300,
              20,
            ),
            const Offset(30, 0),
          );
          await tester.pumpAndSettle();
          expect(windowCalls, contains('startDragging'));
          HotkeyEventBus.instance.fire(HotkeyAction.openSettings);
          await tester.pumpAndSettle();
          expect(find.byType(DesktopSettingsPage), findsOneWidget);
          final settingsState = tester.state(find.byType(DesktopSettingsPage));
          final chat = find.byType(HomePage, skipOffstage: false);
          expect(TickerMode.valuesOf(tester.element(chat)).enabled, isFalse);
          await tester.tap(
            find.byKey(const ValueKey('desktop-navigation-menu')),
          );
          await tester.pumpAndSettle();
          await tester.tap(find.byTooltip(l10n.desktopNavChatTooltip));
          await tester.pumpAndSettle();
          expect(
            tester.state(find.byType(DesktopSettingsPage, skipOffstage: false)),
            same(settingsState),
          );
          expect(TickerMode.valuesOf(tester.element(chat)).enabled, isTrue);
          ChatActionBus.instance.fire(ChatAction.toggleLeftPanelTopics);
          await tester.pumpAndSettle();
          expect(
            tester
                .widget<HomeDesktopScaffold>(find.byType(HomeDesktopScaffold))
                .tabletSidebarOpen,
            isTrue,
          );
          for (final width in [1100.0, 360.0]) {
            tester.view.physicalSize = Size(width, 640);
            await tester.pumpAndSettle();
            if (width == 1100 &&
                !tester
                    .widget<HomeDesktopScaffold>(
                      find.byType(HomeDesktopScaffold),
                    )
                    .tabletSidebarOpen) {
              ChatActionBus.instance.fire(ChatAction.toggleLeftPanelTopics);
              await tester.pumpAndSettle();
            }
            expect(
              tester.state(find.byType(DesktopSidePanel)),
              same(panelState),
            );
            expect(tester.state(find.byType(HomePage)), same(pageState));
            expect(tester.takeException(), isNull);
          }
        }
        expect(find.byType(HomeDesktopScaffold), findsOneWidget);
        expect(find.byType(InteractiveDrawer), findsNothing);
        if (defaultTargetPlatform != TargetPlatform.android) {
          tester
              .widget<ChatSelectionAppBar>(find.byType(ChatSelectionAppBar))
              .onClose();
          await tester.pumpAndSettle();
          final l10n = AppLocalizations.of(
            tester.element(find.byType(HomePage)),
          )!;
          final wideSidebarPreference = settings.desktopSidebarOpen;
          await tester.tap(
            find.byKey(const ValueKey('desktop-navigation-menu')),
          );
          await tester.pumpAndSettle();
          await tester.tap(find.byTooltip(l10n.desktopNavGlobalSearchTooltip));
          await tester.pumpAndSettle();
          HomeDesktopScaffold scaffold() => tester.widget<HomeDesktopScaffold>(
            find.byType(HomeDesktopScaffold),
          );
          BuildContext sidebarContext() => tester.element(
            find.descendant(
              of: find.byKey(const ValueKey('desktop-chat-sidebar')),
              matching: find.byType(SideDrawer),
            ),
          );
          // Search opens as a panel over the chat and leaves the sidebar be.
          final searchField = find.byWidgetPredicate(
            (widget) =>
                widget is CupertinoTextField &&
                widget.placeholder == l10n.conversationSearchHint,
          );
          expect(searchField, findsOneWidget);
          await tester.enterText(searchField, 'retained search');
          final search = tester
              .element(searchField)
              .read<ConversationSearchController>();
          for (var i = 0; i < 100 && !search.settled; i++) {
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 10)),
            );
            await tester.pump(const Duration(milliseconds: 50));
          }
          expect(search.settled, isTrue);
          for (final width in [1100.0, 360.0]) {
            tester.view.physicalSize = Size(width, 640);
            await tester.pumpAndSettle();
            expect(
              tester.widget<CupertinoTextField>(searchField).controller!.text,
              'retained search',
            );
            expect(tester.takeException(), isNull);
          }
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();
          expect(searchField, findsNothing);
          expect(search.hasQuery, isFalse);
          expect(settings.desktopSidebarOpen, wideSidebarPreference);
          await tester.tap(
            find.byKey(const ValueKey('desktop-navigation-menu')),
          );
          await tester.pumpAndSettle();
          await tester.tap(find.byTooltip(l10n.desktopNavChatTooltip));
          await tester.pumpAndSettle();
          if (scaffold().tabletSidebarOpen) scaffold().onToggleSidebar();
          await tester.pumpAndSettle();
          expect(TickerMode.valuesOf(sidebarContext()).enabled, isFalse);
          final field = find
              .descendant(
                of: find.byType(ChatInputBar),
                matching: find.byType(TextField),
              )
              .first;
          await tester.enterText(field, 'Retained compact draft');
          for (final width in [1100.0, 360.0]) {
            tester.view.physicalSize = Size(width, 640);
            await tester.pumpAndSettle();
            expect(
              tester.widget<TextField>(field).controller!.text,
              'Retained compact draft',
            );
            expect(tester.takeException(), isNull);
          }
          final menu = find.byKey(const ValueKey('desktop-navigation-menu'));
          await tester.tap(menu);
          await tester.pumpAndSettle();
          await tester.tap(find.byTooltip(l10n.desktopNavTranslateTooltip));
          await tester.pumpAndSettle();
          expect(find.byType(DesktopTranslatePage), findsOneWidget);
          expect(find.byType(HomePage), findsNothing);
          await tester.tap(menu);
          await tester.pumpAndSettle();
          await tester.tap(find.byTooltip(l10n.desktopNavChatTooltip));
          await tester.pumpAndSettle();
          expect(tester.state(find.byType(HomePage)), same(pageState));
          expect(
            tester.widget<TextField>(field).controller!.text,
            'Retained compact draft',
          );
          return;
        }

        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.byType(ChatSelectionAppBar), findsNothing);
        expect(find.byType(ChatInputBar), findsOneWidget);
        expect(
          tester
              .widget<MessageListView>(find.byType(MessageListView))
              .selecting,
          isFalse,
        );
        expect(
          platformCalls.where((c) => c.method == 'SystemNavigator.pop'),
          isEmpty,
        );
        await tester.binding.handlePopRoute();
        expect(
          platformCalls.where((c) => c.method == 'SystemNavigator.pop'),
          hasLength(1),
        );
      },
      variant: TargetPlatformVariant({
        TargetPlatform.android,
        if (scenario == _HomeScenario.selection) ...[
          TargetPlatform.macOS,
          TargetPlatform.windows,
        ],
      }),
      skip: scenario != _HomeScenario.selection && !AppBrand.isVio,
    );
  }
}
