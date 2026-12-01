import '../app_brand.dart';
import 'assistant.dart';

/// Prompt overrides owned by a conversation, persisted in its Drift extras.
class ConversationPromptSettings {
  static const systemPromptKey = 'prompt.system';
  static const personaKey = 'prompt.persona';
  static const instructionIdsKey = 'prompt.instructionIds';
  static const worldBookIdsKey = 'prompt.worldBookIds';
  static const worldBookScopeKey = 'prompt.worldBooksThisConversation';

  final String systemPrompt;
  final String persona;
  final List<String> instructionIds;
  final List<String> worldBookIds;
  final bool worldBooksThisConversation;

  const ConversationPromptSettings({
    this.systemPrompt = '',
    this.persona = '',
    this.instructionIds = const [],
    this.worldBookIds = const [],
    this.worldBooksThisConversation = false,
  });

  factory ConversationPromptSettings.fromExtras(Map<String, dynamic> extras) {
    List<String> ids(String key) {
      final raw = extras[key];
      return raw is List ? raw.whereType<String>().toSet().toList() : const [];
    }

    return ConversationPromptSettings(
      systemPrompt: extras[systemPromptKey] is String
          ? extras[systemPromptKey] as String
          : '',
      persona: extras[personaKey] is String ? extras[personaKey] as String : '',
      instructionIds: ids(instructionIdsKey),
      worldBookIds: ids(worldBookIdsKey),
      worldBooksThisConversation: extras[worldBookScopeKey] == true,
    );
  }

  String effectiveSystemPrompt(Assistant? assistant) {
    final base =
        assistant?.allowConversationSystemPrompt == true &&
            systemPrompt.trim().isNotEmpty
        ? systemPrompt
        : assistant?.systemPrompt ?? '';
    if (!AppBrand.isVio || persona.trim().isEmpty) return base;
    return base.trim().isEmpty ? persona : '$base\n\n$persona';
  }

  List<String>? worldBookSelection({required bool assistantUsesLocalBooks}) =>
      assistantUsesLocalBooks || worldBooksThisConversation
      ? worldBookIds
      : null;

  Map<String, dynamic> applyTo(Map<String, dynamic> extras) {
    final next = Map<String, dynamic>.from(extras);
    for (final key in [
      systemPromptKey,
      personaKey,
      instructionIdsKey,
      worldBookIdsKey,
      worldBookScopeKey,
    ]) {
      next.remove(key);
    }
    if (systemPrompt.isNotEmpty) next[systemPromptKey] = systemPrompt;
    if (persona.isNotEmpty) next[personaKey] = persona;
    if (instructionIds.isNotEmpty) {
      next[instructionIdsKey] = List<String>.from(instructionIds);
    }
    if (worldBookIds.isNotEmpty) {
      next[worldBookIdsKey] = List<String>.from(worldBookIds);
    }
    if (worldBooksThisConversation) next[worldBookScopeKey] = true;
    return next;
  }
}
