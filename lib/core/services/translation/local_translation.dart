import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../app_brand.dart';
import '../../models/translation_language.dart';

abstract final class LocalTranslation {
  static const _channel = MethodChannel('app.ryan_translation');

  static bool get available =>
      AppBrand.isVio &&
      !kIsWeb &&
      defaultTargetPlatform == TargetPlatform.android;

  static bool supports(String code) =>
      available && const {'en', 'ja', 'zh-CN'}.contains(code);

  static List<LanguageOption> prioritize(List<LanguageOption> configured) {
    if (!available) return configured;
    final quick = supportedLanguages.where(
      (language) => supports(language.code),
    );
    return [
      ...quick,
      ...configured.where((language) => !supports(language.code)),
    ];
  }

  static Future<void> download() => _channel.invokeMethod<void>('download');

  static Future<void> openVoiceDownload() =>
      _channel.invokeMethod<void>('installVoiceData');

  static Future<String> translate(String text, String targetCode) async {
    final translated = await _channel.invokeMethod<String>('translate', {
      'text': text,
      'target': targetCode == 'zh-CN' ? 'zh' : targetCode,
    });
    if (translated == null || translated.isEmpty) {
      throw const FormatException('Empty translation');
    }
    return translated;
  }
}
