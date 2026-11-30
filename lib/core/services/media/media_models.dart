import '../../models/media_creation.dart';
import '../../models/model_spec.dart';
import '../../providers/settings_provider.dart';
import '../model_spec/model_spec_resolver.dart';
import '../model_spec/model_list_metadata_cache.dart';
import 'media_adapter_resolver.dart';
import 'media_request.dart';
import 'openrouter_media_catalog.dart';

class MediaModelChoice {
  const MediaModelChoice(this.provider, this.spec, this.capabilities);

  final ProviderConfig provider;
  final ModelSpec spec;
  final MediaCapabilities capabilities;

  String get key => '${provider.id}::${spec.id}';
}

MediaModelChoice? resolveMediaModel(
  ProviderConfig provider,
  String id,
  MediaMode mode, {
  MediaAdapterResolver resolver = const MediaAdapterResolver(),
  ModelSpec? resolvedSpec,
}) {
  if (!provider.enabled ||
      !provider.enabledModels.contains(id) ||
      provider.isOAuth && provider.oauthCredentials?.requiresLogin != false) {
    return null;
  }
  final spec = resolvedSpec ?? ModelSpecResolver.instance.spec(provider, id);
  final openRouter = OpenRouterMediaModel.isHost(
    Uri.tryParse(provider.baseUrl)?.host,
  );
  final eligible = switch (mode) {
    MediaMode.video =>
      spec.type == ModelType.video ||
          spec.type == ModelType.chat &&
              openRouter &&
              // Video is delivered through the dedicated generation endpoint.
              // The ordinary chat stream has no video output modality.
              ModelListMetadataCache.instance
                      .lookup(provider, spec.upstreamId)
                      ?.openRouterMedia
                      ?.mode ==
                  MediaMode.video,
    MediaMode.image =>
      spec.type == ModelType.image ||
          spec.type == ModelType.chat && spec.output.contains(Modality.image),
  };
  if (!eligible) return null;
  final capabilities = resolver.capabilities(provider, mode, id);
  return capabilities == null
      ? null
      : MediaModelChoice(provider, spec, capabilities);
}

MediaModelChoice? resolveDefaultImageModel(
  SettingsProvider settings, {
  String? onlyProvider,
  int referenceCount = 0,
}) {
  if (referenceCount > 0) {
    final edit = resolveDefaultImageEditModel(
      settings,
      onlyProvider: onlyProvider,
    );
    if (edit != null &&
        chatMediaAcceptsReferences(
          edit.capabilities,
          MediaMode.image,
          referenceCount,
        )) {
      return edit;
    }
  }
  return _configuredImageModel(settings, CreationModelSlot.image, onlyProvider);
}

MediaModelChoice? resolveDefaultImageEditModel(
  SettingsProvider settings, {
  String? onlyProvider,
}) {
  final model = _configuredImageModel(
    settings,
    CreationModelSlot.imageEdit,
    onlyProvider,
  );
  return model != null && supportsImageEditing(model) ? model : null;
}

bool supportsImageEditing(MediaModelChoice model) =>
    chatMediaAcceptsReferences(model.capabilities, MediaMode.image, 1) &&
    !model.capabilities.platformOptions.any((field) => field.required);

MediaModelChoice? _configuredImageModel(
  SettingsProvider settings,
  CreationModelSlot slot,
  String? onlyProvider,
) {
  final selection = settings.creationModel(slot);
  if (selection == null ||
      onlyProvider != null && selection.providerKey != onlyProvider) {
    return null;
  }
  final provider = settings.providerConfigs[selection.providerKey];
  if (provider == null) return null;
  return resolveMediaModel(provider, selection.modelId, MediaMode.image);
}

({ProviderConfig provider, ModelSpec spec})? resolvePromptEnhancementModel(
  SettingsProvider settings,
) {
  final selected = settings.creationModel(CreationModelSlot.promptEnhance);
  if (selected == null) return null;
  final provider = settings.providerConfigs[selected.providerKey];
  if (provider == null ||
      !provider.enabled ||
      !provider.enabledModels.contains(selected.modelId) ||
      provider.isOAuth && provider.oauthCredentials?.requiresLogin != false) {
    return null;
  }
  final spec = ModelSpecResolver.instance.spec(provider, selected.modelId);
  return spec.type == ModelType.chat ? (provider: provider, spec: spec) : null;
}

/// Chat maps attached photos to frames in attachment order for frame-based
/// video models; other adapters receive their usual image references.
bool chatMediaAcceptsReferences(
  MediaCapabilities caps,
  MediaMode mode,
  int count,
) {
  if (!caps.acceptsPrompt) return false;
  if (mode == MediaMode.image || caps.usesReferenceImages) {
    final limits = caps.referenceLimits(const {});
    return count >= limits.min &&
        count <= limits.max &&
        caps.outputLimit(count) >= 1;
  }
  final first = caps.frameRoles.contains(MediaReferenceRole.firstFrame);
  final last = caps.frameRoles.contains(MediaReferenceRole.lastFrame);
  return switch (count) {
    0 => !caps.requiresFirstFrame && !caps.requiresLastFrame,
    1 => first && !caps.requiresLastFrame,
    2 => first && last,
    _ => false,
  };
}
