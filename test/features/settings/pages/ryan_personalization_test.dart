import 'dart:async';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:Kelivo/core/app_brand.dart';
import 'package:Kelivo/core/models/ryan_chat_fonts.dart';
import 'package:Kelivo/core/providers/assistant_provider.dart';
import 'package:Kelivo/core/providers/settings_provider.dart';
import 'package:Kelivo/core/services/storage/storage_usage_service.dart';
import 'package:Kelivo/features/chat/pages/image_editor_page.dart';
import 'package:Kelivo/features/settings/pages/ryan_personalization_page.dart';
import 'package:Kelivo/features/settings/pages/settings_page.dart';
import 'package:Kelivo/l10n/app_localizations.dart';
import 'package:Kelivo/shared/widgets/ios_settings_rows.dart';
import 'package:Kelivo/theme/chat_bubble_style.dart';
import 'package:Kelivo/utils/sandbox_path_resolver.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../support/storage_images_test_fixture.dart';

class _WallpaperPicker extends ImagePickerPlatform {
  _WallpaperPicker(this.path);

  final String path;

  @override
  Future<XFile?> getImageFromSource({
    required ImageSource source,
    ImagePickerOptions options = const ImagePickerOptions(),
  }) async {
    expect(source, ImageSource.gallery);
    return XFile(path);
  }
}

class _ChatFontPicker extends FilePicker {
  _ChatFontPicker(this.file);

  final File file;

  @override
  Future<FilePickerResult?> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    bool allowCompression = false,
    int compressionQuality = 0,
    bool allowMultiple = false,
    bool withData = false,
    bool withReadStream = false,
    bool lockParentWindow = false,
    bool readSequential = false,
  }) async {
    expect(type, FileType.custom);
    expect(allowedExtensions, ['ttf', 'otf', 'ttc', 'zip']);
    return FilePickerResult([
      PlatformFile(
        name: 'My handwriting.zip',
        path: file.path,
        size: file.lengthSync(),
      ),
    ]);
  }
}

void main() {
  testWidgets(
    'Ryan personalizes chat appearance and avatar visibility in settings',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final (
        fixture,
        assistants,
        settings,
        pickedImage,
        otherId,
      ) = (await tester.runAsync(() async {
        final fixture = await StorageImagesFixture.create();
        final assistants = AssistantProvider(preferences: fixture.preferences);
        final settings = SettingsProvider(fixture.preferences);
        await assistants.loaded;
        await settings.loaded;
        await settings.setShowUserAvatar(true);
        await assistants.addAssistant(name: 'Current assistant');
        final otherId = await assistants.addAssistant(name: 'Other assistant');
        final file = await fixture.file(
          'gallery.png',
          image.encodePng(image.Image(width: 24, height: 24)),
        );
        return (fixture, assistants, settings, file, otherId);
      }))!;
      final previousPicker = ImagePickerPlatform.instance;
      ImagePickerPlatform.instance = _WallpaperPicker(pickedImage.path);
      addTearDown(() async {
        ImagePickerPlatform.instance = previousPicker;
        assistants.dispose();
        settings.dispose();
        await fixture.dispose();
      });
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: assistants),
            ChangeNotifierProvider.value(value: settings),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: SettingsPage(),
          ),
        ),
      );
      await tester.tap(find.text('Personalization'));
      await tester.pumpAndSettle();
      expect(find.byType(RyanPersonalizationPage), findsOneWidget);
      final currentId = assistants.currentAssistantId!;
      expect(currentId, isNot(otherId));

      Future<void> tapAndWaitForWallpaper(String label) async {
        await tester.runAsync(() async {
          final updated = Completer<void>();
          void onUpdated() {
            if (!updated.isCompleted) updated.complete();
          }

          assistants.addListener(onUpdated);
          try {
            await tester.tap(find.text(label));
            await updated.future.timeout(const Duration(seconds: 5));
          } finally {
            assistants.removeListener(onUpdated);
          }
        });
        await tester.pumpAndSettle();
      }

      await tapAndWaitForWallpaper('Chat Background');
      final wallpaper = assistants.getById(currentId)?.background;
      expect(wallpaper, isNotNull);
      expect(wallpaper, isNot(pickedImage.path));
      expect(File(wallpaper!).existsSync(), isTrue);
      expect(assistants.getById(otherId)?.background, isNull);

      final l10n = AppLocalizations.of(
        tester.element(find.byType(RyanPersonalizationPage)),
      )!;
      await tapAndWaitForWallpaper(l10n.assistantEditClearButton);
      expect(assistants.getById(currentId)?.background ?? '', isEmpty);

      final avatarLabel = l10n.displaySettingsPageShowUserAvatarTitle;
      final avatarRow = find.byWidgetPredicate(
        (widget) => widget is IosSwitchRow && widget.label == avatarLabel,
      );
      expect(tester.widget<IosSwitchRow>(avatarRow).value, isTrue);
      await tester.runAsync(() async {
        await tester.tap(find.text(avatarLabel));
        await fixture.preferences.flushPendingWrites();
      });
      await tester.pumpAndSettle();
      expect(settings.showUserAvatar, isFalse);
      expect(tester.widget<IosSwitchRow>(avatarRow).value, isFalse);

      await tester.runAsync(
        () => tester.tap(find.text(l10n.messageStyleSettingsPageTextColor)),
      );
      await tester.pumpAndSettle();
      tester.widget<TextField>(find.byType(TextField)).onSubmitted!('#224466');
      await tester.runAsync(() async {
        final saved = Completer<void>();
        void onChanged() {
          if (settings.ryanChatTextColor == 0xFF224466 && !saved.isCompleted) {
            saved.complete();
          }
        }

        settings.addListener(onChanged);
        try {
          await tester.tap(find.text(l10n.customThemeSave));
          await saved.future.timeout(const Duration(seconds: 5));
          await fixture.preferences.flushPendingWrites();
        } finally {
          settings.removeListener(onChanged);
        }
      });
      await tester.pumpAndSettle();
      expect(settings.ryanChatTextColor, 0xFF224466);

      await tester.tap(find.text('Chat bubble background'));
      await tester.pumpAndSettle();
      await tester.runAsync(() async {
        await tester.tap(
          find.text(l10n.displaySettingsPageChatMessageBackgroundSolid),
        );
        await fixture.preferences.flushPendingWrites();
      });
      await tester.pumpAndSettle();
      expect(
        settings.chatMessageBackgroundStyleFor(ChatBubbleStyleTarget.assistant),
        ChatMessageBackgroundStyle.solid,
      );
      expect(settings.ryanChatTextColor, 0xFF224466);
      expect(
        settings.chatMessageBackgroundStyleFor(ChatBubbleStyleTarget.user),
        ChatMessageBackgroundStyle.defaultStyle,
      );
      expect(
        find.text(l10n.messageStyleSettingsPageBackgroundColor),
        findsOneWidget,
      );
      expect(find.text(l10n.messageStyleSettingsPageLight), findsNothing);
      expect(find.text(l10n.messageStyleSettingsPageDark), findsNothing);
      expect(find.text(l10n.messageStyleSettingsPageBorderColor), findsNothing);
      expect(
        find.text(l10n.messageStyleSettingsPageCustomizeThinkingToolCards),
        findsNothing,
      );
      await tester.runAsync(() async {
        await tester.tap(find.text(l10n.ryanBubbleGradient));
        await fixture.preferences.flushPendingWrites();
      });
      await tester.pumpAndSettle();
      expect(find.text(l10n.ryanBubbleGradientStart), findsOneWidget);
      expect(find.text(l10n.ryanBubbleGradientEnd), findsOneWidget);
      expect(
        settings.assistantChatBubbleStyleOverrides.customBackground?.kind,
        ChatBubbleBackgroundKind.gradient,
      );

      await tester.tap(find.text(l10n.creationImage));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      final editor = find.byType(ImageEditorPage);
      for (
        var i = 0;
        i < 200 &&
            (editor.evaluate().isEmpty ||
                find.byType(CircularProgressIndicator).evaluate().isNotEmpty);
        i++
      ) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump(const Duration(milliseconds: 30));
      }
      expect(tester.widget<ImageEditorPage>(editor).startInCropMode, isTrue);
      await tester.tap(find.text(l10n.imageEditorDone));
      for (
        var i = 0;
        i < 200 && find.byType(ImageEditorPage).evaluate().isNotEmpty;
        i++
      ) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump(const Duration(milliseconds: 20));
      }
      await tester.pumpAndSettle();
      final saved =
          settings.assistantChatBubbleStyleOverrides.customBackground!;
      expect(saved.kind, ChatBubbleBackgroundKind.image);
      final localPath = SandboxPathResolver.resolveForIo(saved.imagePath!)!;
      expect(localPath, isNot(pickedImage.path));
      expect(File(localPath).existsSync(), isTrue);
      await tester.runAsync(() async {
        final session = StorageUploadSession();
        await session.refreshDirectory();
        final inventory = await session.inspect();
        final photo = inventory.images.singleWhere(
          (entry) => entry.path == localPath,
        );
        expect(photo.isInUse, isTrue);
      });
      await tester.pumpWidget(const SizedBox.shrink());
    },
    skip: !AppBrand.isVio,
  );

  testWidgets(
    'Ryan selects and imports chat fonts in Personalization and reloads them',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final (fixture, assistants, settings) = (await tester.runAsync(() async {
        final fixture = await StorageImagesFixture.create();
        final assistants = AssistantProvider(preferences: fixture.preferences);
        final settings = SettingsProvider(fixture.preferences);
        await assistants.loaded;
        await settings.loaded;
        return (fixture, assistants, settings);
      }))!;
      FilePicker? previousPicker;
      try {
        previousPicker = FilePicker.platform;
      } on Error catch (_) {
        // The Dart plugin can be unregistered on the widget-test host.
      }
      final archive = Archive()
        ..addFile(
          ArchiveFile.bytes(
            'folder/font.ttf',
            File(
              'test/fixtures/fonts/JetBrainsMono-Regular.ttf',
            ).readAsBytesSync(),
          ),
        );
      final fontArchive = await tester.runAsync(
        () => fixture.file('font.zip', ZipEncoder().encodeBytes(archive)),
      );
      FilePicker.platform = _ChatFontPicker(fontArchive!);
      addTearDown(() async {
        if (previousPicker != null) FilePicker.platform = previousPicker;
        assistants.dispose();
        settings.dispose();
        await fixture.dispose();
      });
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: assistants),
            ChangeNotifierProvider.value(value: settings),
          ],
          child: const MaterialApp(
            locale: Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: RyanPersonalizationPage(),
          ),
        ),
      );
      await tester.tap(find.text('Chat fonts'));
      await tester.pumpAndSettle();
      final preview = find.textContaining('A quieter way');
      const chinese = RyanChatFontScript.chinese;
      const english = RyanChatFontScript.english;

      Future<void> selectFont(String name) async {
        await tester.runAsync(() async {
          await tester.tap(find.text(name));
          await fixture.preferences.flushPendingWrites();
        });
        await tester.pumpAndSettle();
      }

      await selectFont('LXGW WenKai Lite');
      expect(find.text('站酷快乐体'), findsOneWidget);
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.text('DM Sans'), findsOneWidget);
      expect(find.text('Lora'), findsOneWidget);
      await selectFont('Niconne');
      final style = tester.widget<Text>(preview).style!;
      expect(style.fontFamily, 'Ryan Niconne');
      expect(style.fontFamilyFallback, contains('Ryan WenKai'));

      await tester.tap(find.text('Chinese'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('Import font'), 120);
      await tester.runAsync(() async {
        final selected = Completer<void>();
        void onChange() {
          if (settings.ryanChatFontId(chinese)?.endsWith('.ttf') == true &&
              !selected.isCompleted) {
            selected.complete();
          }
        }

        settings.addListener(onChange);
        try {
          await tester.tap(find.text('Import font'));
          await selected.future.timeout(const Duration(seconds: 5));
          await fixture.preferences.flushPendingWrites();
        } finally {
          settings.removeListener(onChange);
        }

        final reloaded = SettingsProvider(fixture.preferences);
        try {
          await reloaded.loaded;
          expect(
            reloaded.ryanChatFontId(chinese),
            settings.ryanChatFontId(chinese),
          );
          expect(reloaded.ryanChatFontId(english), 'niconne');
          expect(reloaded.ryanChatFonts(chinese).last.name, 'My handwriting');
        } finally {
          reloaded.dispose();
        }
      });
      await tester.pumpAndSettle();
      expect(find.text('My handwriting'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    },
    skip: !AppBrand.isVio,
    variant: TargetPlatformVariant.only(TargetPlatform.android),
  );
}
