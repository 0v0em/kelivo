import 'ryan_chat_fonts.dart';

class ConversationAppearance {
  const ConversationAppearance({
    this.wallpaper,
    this.userBubble,
    this.assistantBubble,
    this.textColor,
    this.fonts = (chinese: null, english: null),
  });

  static const wallpaperKey = 'appearance.wallpaper';
  static const userBubbleKey = 'appearance.userBubble';
  static const assistantBubbleKey = 'appearance.assistantBubble';
  static const textColorKey = 'appearance.textColor';

  static String fontKey(RyanChatFontScript script) =>
      'appearance.font.${script.name}';

  final String? wallpaper;
  final int? userBubble;
  final int? assistantBubble;
  final int? textColor;
  final RyanChatTypeface fonts;

  factory ConversationAppearance.fromExtras(Map<String, dynamic> extras) =>
      ConversationAppearance(
        wallpaper: switch (extras[wallpaperKey]) {
          final String path when path.isNotEmpty => path,
          _ => null,
        },
        userBubble: _readColor(extras[userBubbleKey]),
        assistantBubble: _readColor(extras[assistantBubbleKey]),
        textColor: _readColor(extras[textColorKey]),
        fonts: (
          chinese: _readFont(extras[fontKey(RyanChatFontScript.chinese)]),
          english: _readFont(extras[fontKey(RyanChatFontScript.english)]),
        ),
      );

  static String? _readFont(Object? value) => value is String ? value : null;

  static int? _readColor(Object? value) =>
      value is int && value >= 0 && value <= 0xffffffff ? value : null;

  @override
  bool operator ==(Object other) =>
      other is ConversationAppearance &&
      other.wallpaper == wallpaper &&
      other.userBubble == userBubble &&
      other.assistantBubble == assistantBubble &&
      other.textColor == textColor &&
      other.fonts == fonts;

  @override
  int get hashCode =>
      Object.hash(wallpaper, userBubble, assistantBubble, textColor, fonts);
}
