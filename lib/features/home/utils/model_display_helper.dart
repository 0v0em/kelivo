import '../../../core/providers/settings_provider.dart';
import '../../../core/app_brand.dart';
import '../../../core/models/assistant.dart';
import '../../../core/services/model_spec/model_spec_resolver.dart';
import '../../../core/models/conversation.dart';
import '../../../core/models/media_creation.dart';
import '../../../core/models/model_spec.dart';
import '../../../core/services/media/media_models.dart';

/// Helper class for extracting model display information.
///
/// This class eliminates repetitive code patterns for getting provider/model
/// information that was duplicated across multiple locations in home_page.dart.
class ModelDisplayInfo {
  const ModelDisplayInfo({
    this.providerName,
    this.modelDisplay,
    this.providerKey,
    this.modelId,
  });

  /// Display name of the provider (e.g., "OpenAI", "Anthropic")
  final String? providerName;

  /// Display name of the model (from override, apiModelId, or raw modelId)
  final String? modelDisplay;

  /// Raw provider key used in settings
  final String? providerKey;

  /// Raw model ID
  final String? modelId;

  /// Check if both provider and model are configured
  bool get isConfigured => providerKey != null && modelId != null;

  /// Get the ProviderConfig for this model (if configured)
  ProviderConfig? getConfig(SettingsProvider settings) {
    if (providerKey == null) return null;
    return settings.getProviderConfig(providerKey!);
  }
}

/// Resolves the model a chat sends with, in priority order:
/// conversation override, then assistant default, then global default.
///
/// The conversation layer is skipped entirely when
/// [SettingsProvider.perChatModelEnabled] is off; pins stay in the database so
/// turning the setting back on restores each conversation's own model.
///
/// This is the only place that chain should be written. Every caller that means
/// "the model this chat uses" goes through here or [getActiveModelIds].
({String? providerKey, String? modelId}) resolveChatModel(
  SettingsProvider settings, {
  Conversation? conversation,
  Assistant? assistant,
  bool allowImageModels = false,
}) {
  final pinned = settings.perChatModelEnabled ? conversation : null;
  for (final (providerKey, modelId) in [
    (pinned?.chatModelProvider, pinned?.chatModelId),
    (assistant?.chatModelProvider, assistant?.chatModelId),
    (settings.currentModelProvider, settings.currentModelId),
  ]) {
    if (providerKey == null || modelId == null) continue;
    final provider = settings.getProviderConfig(providerKey);
    if (AppBrand.isVio &&
        (!provider.enabled ||
            !provider.enabledModels.contains(modelId) ||
            provider.isOAuth &&
                provider.oauthCredentials?.requiresLogin != false)) {
      continue;
    }
    final spec = ModelSpecResolver.instance.spec(provider, modelId);
    if (spec.type.isMedia &&
        (!allowImageModels ||
            spec.type != ModelType.image ||
            resolveMediaModel(
                  provider,
                  modelId,
                  MediaMode.image,
                  resolvedSpec: spec,
                ) ==
                null)) {
      continue;
    }
    return (providerKey: providerKey, modelId: modelId);
  }
  return (AppBrand.isVio ? firstConfiguredChatModel(settings) : null) ??
      (providerKey: null, modelId: null);
}

({String providerKey, String modelId})? firstConfiguredChatModel(
  SettingsProvider settings, {
  bool needsImageInput = false,
  String? onlyProvider,
}) {
  final providers = settings.providerConfigs;
  final order = onlyProvider == null
      ? {...settings.providersOrder, ...providers.keys}
      : {onlyProvider};
  for (final key in order) {
    final provider = providers[key];
    if (provider == null ||
        !provider.enabled ||
        provider.isOAuth && provider.oauthCredentials?.requiresLogin != false) {
      continue;
    }
    for (final modelId in provider.enabledModels) {
      final spec = ModelSpecResolver.instance.spec(provider, modelId);
      if (spec.type == ModelType.chat &&
          (!needsImageInput || spec.supportsImageInput)) {
        return (providerKey: key, modelId: modelId);
      }
    }
  }
  return null;
}

({String? providerKey, String? modelId}) chatModelForImageQuestion(
  SettingsProvider settings,
  ({String? providerKey, String? modelId}) original,
) {
  if (settings.ocrActive) return original;
  final (providerKey: providerKey, modelId: modelId) = original;
  if (providerKey != null && modelId != null) {
    final spec = ModelSpecResolver.instance.spec(
      settings.getProviderConfig(providerKey),
      modelId,
    );
    if (spec.type == ModelType.image || spec.supportsImageInput) {
      return original;
    }
  }
  return firstConfiguredChatModel(
        settings,
        needsImageInput: true,
        onlyProvider: providerKey,
      ) ??
      original;
}

/// Extracts model display information from settings, conversation and assistant.
///
/// This consolidates the repeated pattern of resolving the active model and
/// then applying the provider's per-model display overrides.
ModelDisplayInfo getModelDisplayInfo(
  SettingsProvider settings, {
  Conversation? conversation,
  Assistant? assistant,
}) {
  final resolved = resolveChatModel(
    settings,
    conversation: conversation,
    assistant: assistant,
    allowImageModels: true,
  );
  return describeModel(settings, resolved);
}

ModelDisplayInfo describeModel(
  SettingsProvider settings,
  ({String? providerKey, String? modelId}) model,
) {
  final providerKey = model.providerKey;
  final modelId = model.modelId;

  if (providerKey == null || modelId == null) {
    return const ModelDisplayInfo();
  }

  final cfg = settings.getProviderConfig(providerKey);
  final providerName = cfg.name.isNotEmpty ? cfg.name : providerKey;

  // Extract model display name from overrides or use raw modelId
  String modelDisplay = modelId;
  final ov = cfg.modelOverrides[modelId] as Map?;
  if (ov != null) {
    // Priority: override name > apiModelId > api_model_id > raw modelId
    final overrideName = (ov['name'] as String?)?.trim();
    if (overrideName != null && overrideName.isNotEmpty) {
      modelDisplay = overrideName;
    } else {
      final apiId = (ov['apiModelId'] ?? ov['api_model_id'])?.toString().trim();
      if (apiId != null && apiId.isNotEmpty) {
        modelDisplay = apiId;
      }
    }
  }

  return ModelDisplayInfo(
    providerName: providerName,
    modelDisplay: modelDisplay,
    providerKey: providerKey,
    modelId: modelId,
  );
}

/// Gets just the provider key and model ID without display formatting.
///
/// Use this when you only need the raw identifiers for API calls.
({String? providerKey, String? modelId}) getActiveModelIds(
  SettingsProvider settings, {
  Conversation? conversation,
  Assistant? assistant,
}) => resolveChatModel(
  settings,
  conversation: conversation,
  assistant: assistant,
  allowImageModels: true,
);

/// Gets the ProviderConfig for the active model.
ProviderConfig? getActiveProviderConfig(
  SettingsProvider settings, {
  Conversation? conversation,
  Assistant? assistant,
}) {
  final providerKey = resolveChatModel(
    settings,
    conversation: conversation,
    assistant: assistant,
    allowImageModels: true,
  ).providerKey;
  if (providerKey == null) return null;
  return settings.getProviderConfig(providerKey);
}
