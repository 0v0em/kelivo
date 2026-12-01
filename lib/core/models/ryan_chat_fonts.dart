import 'package:flutter/painting.dart';

enum RyanChatFontScript { chinese, english }

typedef RyanChatTypeface = ({String? chinese, String? english});

class RyanChatFont {
  const RyanChatFont(this.id, this.family, this.name, {this.license});

  final String id;
  final String family;
  final String name;
  final String? license;

  static const chinese = [
    RyanChatFont(
      'wenkai',
      'Ryan WenKai',
      'LXGW WenKai Lite',
      license: 'wenkai-OFL.txt',
    ),
    RyanChatFont(
      'source-han-serif',
      'Ryan Source Han Serif',
      'Source Han Serif',
      license: 'source-han-serif-OFL.txt',
    ),
    RyanChatFont(
      'zcool-kuaile',
      'Ryan ZCOOL KuaiLe',
      '站酷快乐体',
      license: 'zcoolkuaile-OFL.txt',
    ),
    RyanChatFont(
      'long-cang',
      'Ryan Long Cang',
      '龙藏体',
      license: 'longcang-OFL.txt',
    ),
  ];

  static const english = [
    RyanChatFont(
      'niconne',
      'Ryan Niconne',
      'Niconne',
      license: 'niconne-OFL.txt',
    ),
    RyanChatFont(
      'quattrocento',
      'Ryan Quattrocento',
      'Quattrocento',
      license: 'quattrocento-OFL.txt',
    ),
    RyanChatFont(
      'atkinson',
      'Ryan Atkinson',
      'Atkinson Hyperlegible Next',
      license: 'atkinsonhyperlegiblenext-OFL.txt',
    ),
    RyanChatFont(
      'dm-sans',
      'Ryan DM Sans',
      'DM Sans',
      license: 'dmsans-OFL.txt',
    ),
    RyanChatFont('lora', 'Ryan Lora', 'Lora', license: 'lora-OFL.txt'),
  ];
}

TextStyle applyRyanChatTypeface(TextStyle base, RyanChatTypeface fonts) {
  final primary = fonts.english ?? fonts.chinese;
  if (primary == null) return base;
  final fallbacks = {
    if (fonts.chinese case final chinese? when chinese != primary) chinese,
    if (base.fontFamily case final family? when family != primary) family,
    ...?base.fontFamilyFallback,
  };
  return base.copyWith(
    fontFamily: primary,
    fontFamilyFallback: fallbacks.toList(),
  );
}
