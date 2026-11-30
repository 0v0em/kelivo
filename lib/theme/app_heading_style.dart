import 'package:flutter/material.dart';

import '../core/app_brand.dart';
import '../utils/platform_utils.dart';

TextStyle appHeadingStyle(TextStyle base) {
  if (!AppBrand.isVio || !PlatformUtils.isMobileTarget) return base;
  return base.copyWith(fontWeight: FontWeight.w600, letterSpacing: .45);
}
