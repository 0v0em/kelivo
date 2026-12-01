enum AutomaticChatTool { webSearch, selectedFiles, generateImage }

/// A conversation may pause a tool that is allowed by global settings.
abstract final class ConversationAutomaticTools {
  static const _key = 'paused_automatic_tools_v1';

  static bool isPaused(Map<String, dynamic>? extras, AutomaticChatTool tool) {
    final paused = extras?[_key];
    return paused is List && paused.contains(tool.name);
  }

  static Map<String, dynamic> setPaused(
    Map<String, dynamic> extras,
    AutomaticChatTool tool,
    bool paused,
  ) {
    final stored = extras[_key];
    final names = <String>{if (stored is List) ...stored.whereType<String>()};
    if (paused) {
      names.add(tool.name);
    } else {
      names.remove(tool.name);
    }
    return {...extras}
      ..remove(_key)
      ..addAll({if (names.isNotEmpty) _key: names.toList()});
  }
}
