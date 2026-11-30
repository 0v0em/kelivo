import '../../../core/models/media_creation.dart';
import '../../../core/providers/settings_provider.dart';
import '../../../core/services/media/media_models.dart';
import '../../../l10n/app_localizations.dart';

enum ChatImageIntent { draw, edit }

final _politeImagePrefix = RegExp(
  r'^(?:请|請|帮我|幫我|给我|給我|麻烦|麻煩|please\s+)+\s*',
  caseSensitive: false,
);

final _drawCommand = RegExp(
  r'^(?:(?:画|畫)(?:一|个|個|张|張|只|幅|出)|绘制|繪製|出图|出圖|生图|生圖|'
  r'(?:画|畫|生成|创作|創作|来|來).{0,30}(?:图片|圖片|图像|圖像|插画|插畫|图(?!表|形|例)|圖(?!表|形|例))|'
  r'(?:draw|paint)\s+(?:a|an|the|me)\b|'
  r'(?:generate|create|make)\s+(?:me\s+)?(?:an?\s+)?(?:image|picture|illustration|painting)\b)',
  caseSensitive: false,
);

final _editCommand = RegExp(
  r'^(?:改图|改圖|修图|修圖|编辑这张图|編輯這張圖|'
  r'(?:换|換|改)(?:一个|一個|个|個|一下)?(?:背景|姿势|姿勢)|'
  r'(?:把|将|將)(?:这|這|那|上面|附上|上传|上傳).{0,24}(?:图|圖|照片).{0,36}'
  r'(?:改|换|換|变|變|去掉|移除|加上)|'
  r'(?:edit|retouch|modify)\s+(?:this|the|my)\s+(?:attached\s+)?(?:image|photo|picture)\b|'
  r'(?:change|replace|remove)\s+(?:the\s+)?(?:background|pose)\b)',
  caseSensitive: false,
);

String drawPromptPrefix(String drawLabel) => '$drawLabel: ';

String? _explicitDrawPrefix(String text, String drawLabel) {
  for (final label in {
    drawLabel,
    '画图',
    '畫圖',
    'Draw',
    'Рисовать',
    '그리기',
    'Çiz',
  }) {
    for (final separator in [':', '：']) {
      final prefix = '$label$separator';
      if (text.toLowerCase().startsWith(prefix.toLowerCase())) return prefix;
    }
  }
  return null;
}

String imagePromptWithoutLabel(String text, String drawLabel) {
  final prompt = text.trim();
  final prefix = _explicitDrawPrefix(prompt, drawLabel);
  return prefix == null ? prompt : prompt.substring(prefix.length).trim();
}

ChatImageIntent? inferChatImageIntent(
  String text, {
  required String drawLabel,
  required bool hasReference,
}) {
  final prompt = text.trim();
  final body = prompt.replaceFirst(_politeImagePrefix, '');
  if (_editCommand.hasMatch(body)) return ChatImageIntent.edit;
  if (_explicitDrawPrefix(prompt, drawLabel) != null ||
      _drawCommand.hasMatch(body)) {
    return hasReference ? ChatImageIntent.edit : ChatImageIntent.draw;
  }
  return null;
}

MediaModelChoice? chooseChatImageModel(
  SettingsProvider settings, {
  required int referenceCount,
}) {
  bool accepts(MediaModelChoice model) {
    final limits = model.capabilities.referenceLimits(const {});
    return referenceCount >= limits.min && referenceCount <= limits.max;
  }

  final preferred = resolveDefaultImageModel(settings);
  if (preferred != null && accepts(preferred)) return preferred;

  final providers = settings.providerConfigs;
  for (final key in {...settings.providersOrder, ...providers.keys}) {
    final provider = providers[key];
    if (provider == null || !provider.enabled) continue;
    for (final modelId in provider.enabledModels) {
      final choice = resolveMediaModel(provider, modelId, MediaMode.image);
      if (choice != null && accepts(choice)) return choice;
    }
  }
  return null;
}

({MediaModelChoice? model, String? error}) routeChatImageTurn(
  SettingsProvider settings,
  AppLocalizations? labels,
  String prompt,
  int referenceCount,
) {
  if (labels == null) return (model: null, error: null);
  final intent = inferChatImageIntent(
    prompt,
    drawLabel: labels.chatComposerImage,
    hasReference: referenceCount > 0,
  );
  if (intent == null) return (model: null, error: null);
  if (intent == ChatImageIntent.edit && referenceCount == 0) {
    return (model: null, error: labels.creationAddReference);
  }
  final model = chooseChatImageModel(settings, referenceCount: referenceCount);
  return (
    model: model,
    error: model == null ? labels.creationConfigureImageProvider : null,
  );
}
