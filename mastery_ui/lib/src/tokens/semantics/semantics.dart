import 'package:flutter/painting.dart';

/// Shelf 2: names that say what a colour is for. Components read only these.
class MasterySemantics {
  const MasterySemantics({
    required this.background,
    required this.surface,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.accent,
    required this.onAccent,
    required this.success,
    required this.warning,
    required this.danger,
    required this.heroStart,
    required this.heroEnd,
    required this.isDark,
  });

  final Color background;
  final Color surface;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color accent;
  final Color onAccent;
  final Color success;
  final Color warning;
  final Color danger;

  /// Gradient for hero headers; text on top of it is always white.
  final Color heroStart;
  final Color heroEnd;
  final bool isDark;
}
