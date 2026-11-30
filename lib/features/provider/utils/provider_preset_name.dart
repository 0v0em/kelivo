import '../../../l10n/app_localizations.dart';

String providerPresetName(AppLocalizations l10n, String key) => switch (key) {
  'SiliconFlow' => l10n.providersPageSiliconFlowName,
  'Aliyun' => l10n.providersPageAliyunName,
  'Zhipu AI' => l10n.providersPageZhipuName,
  'ByteDance' => l10n.providersPageByteDanceName,
  'Vercel' => 'Vercel AI Gateway',
  _ => key,
};
