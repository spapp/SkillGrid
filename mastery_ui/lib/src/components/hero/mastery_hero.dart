import 'package:flutter/material.dart';

import '../../tokens/foundations/scale.dart';
import '../../tokens/semantics/semantics.dart';
import '../themed_component.dart';

/// Gradient header with soft decorative circles. Content on it should be white.
class MasteryHero extends MasteryThemedComponent {
  const MasteryHero({super.key, required this.child, this.colors, this.rounded = true});

  final Widget child;

  /// Overrides the theme gradient, e.g. with a course colour.
  final List<Color>? colors;
  final bool rounded;

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors ?? [t.heroStart, t.heroEnd]),
        borderRadius: rounded ? const BorderRadius.vertical(bottom: Radius.circular(32)) : null,
      ),
      child: CustomPaint(
        painter: _Circles(),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(MasterySpace.xl, MasterySpace.xl, MasterySpace.xl, MasterySpace.xl),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _Circles extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()..color = Colors.white.withValues(alpha: 0.08);
    canvas.drawCircle(Offset(s.width * 0.92, s.height * 0.05), s.height * 0.55, p);
    canvas.drawCircle(Offset(s.width * 0.05, s.height * 1.0), s.height * 0.38, p);
    canvas.drawCircle(Offset(s.width * 0.62, s.height * 0.95), s.height * 0.16, Paint()..color = Colors.white.withValues(alpha: 0.06));
  }

  @override
  bool shouldRepaint(_Circles old) => false;
}
