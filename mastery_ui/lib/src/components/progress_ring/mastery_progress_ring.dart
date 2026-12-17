import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../tokens/semantics/semantics.dart';
import '../themed_component.dart';

/// Circular progress, `value` from 0 to 1, optional child in the middle.
class MasteryProgressRing extends MasteryThemedComponent {
  const MasteryProgressRing({super.key, required this.value, this.size = 48, this.strokeWidth = 5, this.child, this.animate = true});

  final double value;
  final double size;
  final double strokeWidth;
  final Widget? child;

  /// Fill the arc from 0 to [value] on build. Honours reduce-motion.
  final bool animate;

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    final target = value.clamp(0, 1).toDouble();
    final duration = (animate && !MediaQuery.disableAnimationsOf(context)) ? const Duration(milliseconds: 900) : Duration.zero;
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: target),
        duration: duration,
        curve: Curves.easeOutCubic,
        builder: (_, v, child) => CustomPaint(painter: _RingPainter(v, strokeWidth, t.border, t.accent), child: child),
        child: Center(child: child),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value, this.stroke, this.track, this.fill);

  final double value;
  final double stroke;
  final Color track;
  final Color fill;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset(stroke / 2, stroke / 2) & Size(size.width - stroke, size.height - stroke);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, math.pi * 2, false, paint..color = track);
    if (value > 0) {
      canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * value, false, paint..color = fill);
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.stroke != stroke || old.track != track || old.fill != fill;
}
