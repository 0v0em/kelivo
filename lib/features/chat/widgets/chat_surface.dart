import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:Kelivo/core/models/conversation_appearance.dart';
import 'package:Kelivo/core/providers/settings_provider.dart';
import 'package:Kelivo/theme/chat_bubble_style.dart';
import 'package:Kelivo/utils/sandbox_path_resolver.dart';

import 'frosted/chat_frosted_backdrop.dart';
import 'frosted/frosted_surface.dart';
import 'package:Kelivo/shared/markdown/markdown_surface_scope.dart';

const _bubbleImageScrim = Color(0x8F000000);

Color chatUserDefaultBubbleFill(ColorScheme scheme) => scheme.primary
    .withValues(alpha: scheme.brightness == Brightness.dark ? 0.15 : 0.08);

bool chatMessageShowsBubble(BuildContext context, {required bool isUser}) =>
    isUser ||
    context.watch<ConversationAppearance?>()?.assistantBubble != null ||
    context.select<SettingsProvider, bool>(
      (settings) =>
          settings.assistantBodyBubbleVisible ||
          (settings.ryanBubbleChat &&
              settings.assistantChatBubbleStyleOverrides.customBackground ==
                  null),
    );

/// Apply a separate foreground choice to message bodies. The saved color
/// stays intact when the current bubble needs a lighter or darker rendition.
TextStyle? chatPersonalizedTextStyle(
  BuildContext context, {
  required bool isUser,
}) {
  final localColor = context.select<ConversationAppearance?, int?>(
    (appearance) => appearance?.textColor,
  );
  final color =
      localColor ??
      context.select<SettingsProvider?, int?>(
        (settings) => settings?.ryanChatTextColor,
      );
  if (color == null) return null;

  final theme = Theme.of(context);
  final scheme = theme.colorScheme;
  final selection = _chatSurfaceStyleSelection(
    context,
    isUser ? ChatBubbleStyleTarget.user : ChatBubbleStyleTarget.assistant,
  );
  final showsBubble = chatMessageShowsBubble(context, isUser: isUser);
  final wallpaper =
      ChatFrostedBackdropScope.maybeOf(context)?.backgroundActive ?? false;
  final resolved = resolveBubbleStyle(
    scheme,
    theme.brightness,
    selection.style,
    selection.overrides,
  );
  final fill = !showsBubble
      ? Colors.transparent
      : selection.style == ChatMessageBackgroundStyle.defaultStyle
      ? (isUser ? chatUserDefaultBubbleFill(scheme) : Colors.transparent)
      : resolved.background;
  final gradient = showsBubble ? resolved.gradient : null;
  final hasImage = showsBubble && resolved.imagePath != null;
  final surfaces = [
    if (hasImage) ...[
      Colors.black,
      Color.alphaBlend(_bubbleImageScrim, Colors.white),
    ] else if (gradient != null) ...[
      for (var step = 0; step <= 8; step++)
        Color.lerp(gradient.colors.first, gradient.colors.last, step / 8)!,
    ] else if (wallpaper && fill.a < 1) ...[
      Color.alphaBlend(fill, Colors.black),
      Color.alphaBlend(fill, Colors.white),
    ] else
      Color.alphaBlend(fill, scheme.surface),
  ];
  return _readableTextStyle(Color(color).withValues(alpha: 1), surfaces);
}

TextStyle _readableTextStyle(Color color, List<Color> surfaces) {
  final luminances = surfaces.map((surface) => surface.computeLuminance());
  final darkest = luminances.reduce(math.min);
  final lightest = luminances.reduce(math.max);

  double contrast(Color text) {
    final luminance = text.computeLuminance();
    if (luminance <= darkest) return (darkest + .05) / (luminance + .05);
    if (luminance >= lightest) return (luminance + .05) / (lightest + .05);
    return 1;
  }

  const minimumRatio = 4.5;
  if (contrast(color) >= minimumRatio) return TextStyle(color: color);

  final edge = contrast(Colors.black) >= contrast(Colors.white)
      ? Colors.black
      : Colors.white;
  if (contrast(edge) < minimumRatio) {
    // Translucent bubbles over artwork can span both light and dark pixels.
    // Give the glyphs an edge without painting another layer over the image.
    final halo = color.computeLuminance() < .18 ? Colors.white : Colors.black;
    return TextStyle(
      color: color,
      shadows: [
        Shadow(color: halo, blurRadius: 3),
        Shadow(color: halo, blurRadius: 1),
      ],
    );
  }

  var low = 0.0;
  var high = 1.0;
  for (var step = 0; step < 8; step++) {
    final midpoint = (low + high) / 2;
    if (contrast(Color.lerp(color, edge, midpoint)!) >= minimumRatio) {
      high = midpoint;
    } else {
      low = midpoint;
    }
  }
  return TextStyle(color: Color.lerp(color, edge, high));
}

({ChatMessageBackgroundStyle style, ChatBubbleStyleOverrides overrides})
_chatSurfaceStyleSelection(BuildContext context, ChatBubbleStyleTarget target) {
  final appearance = context.watch<ConversationAppearance?>();
  final bubble = switch (target) {
    ChatBubbleStyleTarget.user => appearance?.userBubble,
    ChatBubbleStyleTarget.assistant => appearance?.assistantBubble,
    ChatBubbleStyleTarget.thinkingToolCard => null,
  };
  if (bubble != null) {
    final background = Color(bubble);
    final foreground =
        ThemeData.estimateBrightnessForColor(background) == Brightness.dark
        ? Colors.white
        : Colors.black;
    return (
      style: ChatMessageBackgroundStyle.solid,
      overrides: ChatBubbleStyleOverrides(
        backgroundArgbLight: bubble,
        backgroundArgbDark: bubble,
        textArgbLight: foreground.toARGB32(),
        textArgbDark: foreground.toARGB32(),
      ),
    );
  }
  try {
    return context.select<
      SettingsProvider,
      ({ChatMessageBackgroundStyle style, ChatBubbleStyleOverrides overrides})
    >((s) {
      final overrides = s.chatBubbleStyleOverridesFor(target);
      if (target == ChatBubbleStyleTarget.thinkingToolCard) {
        return (
          style: s.chatMessageBackgroundStyle,
          overrides: overrides.copyWith(customBackground: () => null),
        );
      }
      if (s.ryanBubbleChat && overrides.customBackground == null) {
        return (
          style: ChatMessageBackgroundStyle.solid,
          overrides: const ChatBubbleStyleOverrides(),
        );
      }
      return (
        style: s.chatMessageBackgroundStyleFor(target),
        overrides: overrides,
      );
    });
  } on ProviderNotFoundException {
    return (
      style: ChatMessageBackgroundStyle.defaultStyle,
      overrides: const ChatBubbleStyleOverrides(),
    );
  }
}

Color chatSurfacePlainTextColor(BuildContext context, {bool isUser = false}) {
  final theme = Theme.of(context);
  final cs = theme.colorScheme;
  final selection = _chatSurfaceStyleSelection(
    context,
    isUser ? ChatBubbleStyleTarget.user : ChatBubbleStyleTarget.assistant,
  );
  if (selection.style == ChatMessageBackgroundStyle.defaultStyle) {
    return cs.onSurface;
  }
  if (!isUser &&
      selection.overrides.customBackground != null &&
      !context.select<SettingsProvider, bool>(
        (s) => s.assistantBodyBubbleVisible,
      )) {
    return cs.onSurface;
  }
  return resolveBubbleStyle(
    cs,
    theme.brightness,
    selection.style,
    selection.overrides,
  ).text;
}

Widget buildSharedChatSurface(
  BuildContext context, {
  required Widget child,
  required BorderRadius borderRadius,
  required EdgeInsetsGeometry padding,
  Color? defaultColor,
  bool bare = false,
  ChatBubbleStyleTarget target = ChatBubbleStyleTarget.assistant,
}) {
  final theme = Theme.of(context);
  final cs = theme.colorScheme;
  final selection = _chatSurfaceStyleSelection(context, target);
  final style = selection.style;
  final overrides = selection.overrides;
  final resolved = resolveBubbleStyle(cs, theme.brightness, style, overrides);
  Widget content = bare ? child : Padding(padding: padding, child: child);
  if (style != ChatMessageBackgroundStyle.defaultStyle &&
      (overrides.hasTextOverride(theme.brightness) ||
          (!bare && overrides.customBackground != null))) {
    content = DefaultTextStyle.merge(
      style: TextStyle(color: resolved.text),
      child: content,
    );
  }
  if (bare) return content;

  final hasCustomBackground =
      overrides.customBackground != null ||
      (theme.brightness == Brightness.dark
              ? overrides.backgroundArgbDark
              : overrides.backgroundArgbLight) !=
          null;
  // A lightly tinted bubble does not provide the .66 veil assumed by the
  // frosted block tokens. A translucent solid bubble needs the same treatment.
  final surfaceKind = resolved.background.a < .66
      ? MarkdownSurfaceKind.tinted
      : style == ChatMessageBackgroundStyle.solid && resolved.background.a == 1
      ? MarkdownSurfaceKind.solid
      : MarkdownSurfaceKind.frosted;
  switch (style) {
    case ChatMessageBackgroundStyle.frosted:
      final radius = BorderRadius.circular(resolved.radius);
      return FrostedSurface(
        style: resolved,
        borderRadius: radius,
        isUser: target == ChatBubbleStyleTarget.user,
        child: MarkdownSurfaceScope(
          kind: surfaceKind,
          backgroundColor: resolved.background,
          hasCustomBackground: hasCustomBackground,
          child: content,
        ),
      );
    case ChatMessageBackgroundStyle.solid:
      final radius = BorderRadius.circular(resolved.radius);
      final imagePath = resolved.imagePath;
      final localPath = imagePath == null
          ? null
          : SandboxPathResolver.resolveForIo(imagePath);
      return DecoratedBox(
        decoration: BoxDecoration(
          color: resolved.background,
          gradient: resolved.gradient,
          image: localPath == null
              ? null
              : DecorationImage(
                  image: FileImage(File(localPath)),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    _bubbleImageScrim,
                    BlendMode.srcATop,
                  ),
                  onError: (_, _) {},
                ),
          borderRadius: radius,
          border: Border.all(
            color: resolved.border,
            width: resolved.borderWidth,
          ),
        ),
        child: MarkdownSurfaceScope(
          kind: surfaceKind,
          backgroundColor: resolved.background,
          hasCustomBackground: hasCustomBackground,
          child: content,
        ),
      );
    case ChatMessageBackgroundStyle.defaultStyle:
      if (defaultColor == null) {
        return content;
      }
      return DecoratedBox(
        decoration: BoxDecoration(
          color: defaultColor,
          borderRadius: borderRadius,
        ),
        child: MarkdownSurfaceScope(
          kind: MarkdownSurfaceKind.tinted,
          backgroundColor: defaultColor,
          child: content,
        ),
      );
  }
}

/// Quiet fill used by compact cards and chips inside the chat timeline.
Color chatQuietFill(BuildContext context) {
  final theme = Theme.of(context);
  return theme.colorScheme.onSurface.withValues(
    alpha: theme.brightness == Brightness.dark ? 0.06 : 0.04,
  );
}

class ChatSurfaceForegroundPalette {
  const ChatSurfaceForegroundPalette({
    required this.strong,
    required this.medium,
    required this.muted,
    required this.body,
    required this.divider,
    required this.accent,
  });

  final Color strong;
  final Color medium;
  final Color muted;
  final Color body;
  final Color divider;
  final Color accent;

  @override
  bool operator ==(Object other) =>
      other is ChatSurfaceForegroundPalette &&
      other.strong == strong &&
      other.medium == medium &&
      other.muted == muted &&
      other.body == body &&
      other.divider == divider &&
      other.accent == accent;

  @override
  int get hashCode => Object.hash(strong, medium, muted, body, divider, accent);
}

class ChatSurfaceTheme extends InheritedWidget {
  const ChatSurfaceTheme({
    super.key,
    required this.palette,
    required super.child,
  });

  final ChatSurfaceForegroundPalette palette;

  static ChatSurfaceForegroundPalette? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ChatSurfaceTheme>()
        ?.palette;
  }

  @override
  bool updateShouldNotify(ChatSurfaceTheme oldWidget) =>
      palette != oldWidget.palette;
}

ChatSurfaceForegroundPalette chatSurfaceForegroundPalette(
  BuildContext context, {
  bool isUser = false,
}) {
  if (!isUser) {
    final inherited = ChatSurfaceTheme.maybeOf(context);
    if (inherited != null) return inherited;
  }
  return computeChatSurfaceForegroundPalette(
    context,
    target: isUser
        ? ChatBubbleStyleTarget.user
        : ChatBubbleStyleTarget.assistant,
  );
}

ChatSurfaceForegroundPalette computeChatSurfaceForegroundPalette(
  BuildContext context, {
  ChatBubbleStyleTarget target = ChatBubbleStyleTarget.assistant,
}) {
  final theme = Theme.of(context);
  final cs = theme.colorScheme;
  final selection = _chatSurfaceStyleSelection(context, target);
  if (selection.style == ChatMessageBackgroundStyle.defaultStyle) {
    return ChatSurfaceForegroundPalette(
      strong: cs.secondary,
      medium: cs.secondary.withValues(alpha: 0.9),
      muted: cs.onSurface.withValues(alpha: 0.5),
      body: cs.onSurface.withValues(alpha: 0.7),
      divider: theme.brightness == Brightness.dark
          ? cs.onSurface.withValues(alpha: 0.24)
          : cs.outline.withValues(alpha: 0.15),
      accent: cs.primary,
    );
  }

  final base = resolveBubbleStyle(
    cs,
    theme.brightness,
    selection.style,
    selection.overrides,
  ).text;
  final bool isDark = theme.brightness == Brightness.dark;
  return ChatSurfaceForegroundPalette(
    strong: base.withValues(alpha: isDark ? 0.88 : 0.78),
    medium: base.withValues(alpha: isDark ? 0.76 : 0.66),
    muted: base.withValues(alpha: isDark ? 0.56 : 0.46),
    body: base.withValues(alpha: isDark ? 0.72 : 0.6),
    divider: base.withValues(alpha: isDark ? 0.16 : 0.14),
    accent: base.withValues(alpha: isDark ? 0.84 : 0.74),
  );
}
