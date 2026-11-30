import 'dart:convert';
import 'dart:io';

import 'package:Kelivo/core/database/chat_database_repository.dart';
import 'package:Kelivo/core/providers/settings_provider.dart';
import 'package:Kelivo/core/services/chat/chat_service.dart';
import 'package:Kelivo/features/home/services/app_assistant_actions.dart';
import 'package:Kelivo/l10n/app_localizations_en.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/business_test_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('direct navigation only matches explicit app commands', () {
    expect(
      appAssistantNavigationCommand('新建'),
      AppAssistantDestination.newChat,
    );
    expect(appAssistantNavigationCommand('搜索'), AppAssistantDestination.search);
    expect(
      appAssistantNavigationCommand('创作台'),
      AppAssistantDestination.creation,
    );
    expect(
      appAssistantNavigationCommand('帮我打开个新对话框'),
      AppAssistantDestination.newChat,
    );
    expect(
      appAssistantNavigationCommand('Please start a new conversation.'),
      AppAssistantDestination.newChat,
    );
    expect(
      appAssistantNavigationCommand('打开创作台'),
      AppAssistantDestination.creation,
    );
    expect(
      appAssistantNavigationCommand('打开聊天搜索'),
      AppAssistantDestination.search,
    );
    expect(appAssistantNavigationCommand('怎么打开新对话？'), isNull);
    expect(appAssistantNavigationCommand('别打开新对话'), isNull);
  });

  test(
    'application actions require a review and delete only one matching chat',
    () async {
      final temporary = await Directory.systemTemp.createTemp(
        'ryan_app_assistant_',
      );
      const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(
        pathProvider,
        (_) async => temporary.path,
      );
      addTearDown(() async {
        messenger.setMockMethodCallHandler(pathProvider, null);
        await temporary.delete(recursive: true);
      });
      final harness = await createBusinessTestHarness();
      final settings = SettingsProvider(harness.preferences);
      await settings.loaded;
      final chats = ChatService(
        existingRepository: ChatDatabaseRepository(harness.database),
      );
      addTearDown(() async {
        await chats.close();
        chats.dispose();
      });
      addTearDown(settings.dispose);
      final first = await chats.createConversation(title: 'Trip');
      final second = await chats.createConversation(title: 'Trip');
      String? deleted;

      AppAssistantResponse propose(Map<String, Object> data) =>
          parseAppAssistantResponse(
            jsonEncode({'reply': 'Review the action.', ...data}),
            l10n: AppLocalizationsEn(),
            settings: settings,
            chats: chats,
            currentConversationId: first.id,
            onConversationDeleted: (id) async => deleted = id,
          );

      final theme = propose({
        'action': 'set',
        'target': 'theme',
        'value': 'dark',
      });
      expect(settings.themeMode, isNot(ThemeMode.dark));
      await theme.proposal!.apply!();
      expect(settings.themeMode, ThemeMode.dark);
      await appAssistantSettingCommand(
        '浅色',
        l10n: AppLocalizationsEn(),
        settings: settings,
      )!.apply!();
      expect(settings.themeMode, ThemeMode.light);
      await settings.setMessageTimestamps(true);
      await appAssistantSettingCommand(
        '关时间',
        l10n: AppLocalizationsEn(),
        settings: settings,
      )!.apply!();
      expect(settings.showMessageTimestamps, isFalse);

      expect(
        propose({'action': 'open', 'target': 'new_chat'}).proposal?.destination,
        AppAssistantDestination.newChat,
      );
      expect(
        propose({'action': 'open', 'target': 'creation'}).proposal?.destination,
        AppAssistantDestination.creation,
      );
      expect(
        propose({'action': 'open', 'target': 'search'}).proposal?.destination,
        AppAssistantDestination.search,
      );

      expect(
        propose({'action': 'delete_chat', 'target': 'Trip'}).proposal,
        isNull,
      );
      expect(
        propose({'action': 'delete_file', 'target': 'Trip'}).proposal,
        isNull,
      );
      final removal = propose({
        'action': 'delete_chat',
        'target': 'current',
      }).proposal!;
      expect(removal.destructive, isTrue);
      expect(chats.getConversation(first.id), isNotNull);

      await removal.apply!();
      expect(deleted, first.id);
      expect(chats.getConversation(first.id), isNull);
      expect(chats.getConversation(second.id), isNotNull);
    },
  );
}
