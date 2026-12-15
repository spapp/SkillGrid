import 'package:flutter/material.dart';

/// Same grid mark as native launch (`assets/images/splash_logo.png`). One asset, no overlap with a second drawn logo.
abstract final class SkillGridSplashLogo {
  static const assetPath = 'assets/images/splash_logo.png';

  static const displaySize = 192.0;

  static Widget image({double size = displaySize}) {
    return Image.asset(
      assetPath,
      width: size,
      height: size,
      filterQuality: FilterQuality.medium,
      gaplessPlayback: true,
    );
  }
}