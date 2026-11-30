import 'dart:async';
import 'dart:io';

import 'package:Kelivo/core/app_brand.dart';
import 'package:Kelivo/core/providers/assistant_provider.dart';
import 'package:Kelivo/core/providers/settings_provider.dart';
import 'package:Kelivo/features/settings/pages/ryan_personalization_page.dart';
import 'package:Kelivo/features/settings/pages/settings_page.dart';
import 'package:Kelivo/l10n/app_localizations.dart';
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

void main() {
  testWidgets(
    'Ryan personalizes wallpaper and bubble backgrounds in settings',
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
        settings.chatMessageBackgroundStyle,
        ChatMessageBackgroundStyle.solid,
      );
      expect(
        find.text(l10n.messageStyleSettingsPageBackgroundColor),
        findsOneWidget,
      );
      expect(find.text(l10n.messageStyleSettingsPageBorderColor), findsNothing);
      expect(
        find.text(l10n.messageStyleSettingsPageCustomizeThinkingToolCards),
        findsNothing,
      );
      await tester.pumpWidget(const SizedBox.shrink());
    },
    skip: !AppBrand.isVio,
  );
}
