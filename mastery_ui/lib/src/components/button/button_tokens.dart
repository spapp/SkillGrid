import 'package:flutter/painting.dart';

import '../../tokens/foundations/scale.dart';
import '../../tokens/semantics/semantics.dart';
import 'button_enums.dart';

class MasteryButtonTokens {
  const MasteryButtonTokens({required this.background, required this.foreground, required this.border});

  final Color background;
  final Color foreground;
  final Color border;

  static const double height = 48;
  static const double radius = MasteryRadius.md;

  factory MasteryButtonTokens.resolve(MasterySemantics t, MasteryButtonVariant variant) => switch (variant) {
        MasteryButtonVariant.primary =>
          MasteryButtonTokens(background: t.accent, foreground: t.onAccent, border: t.accent),
        MasteryButtonVariant.secondary =>
          MasteryButtonTokens(background: t.surface, foreground: t.textPrimary, border: t.border),
        MasteryButtonVariant.ghost =>
          MasteryButtonTokens(background: const Color(0x00000000), foreground: t.accent, border: const Color(0x00000000)),
      };
}
