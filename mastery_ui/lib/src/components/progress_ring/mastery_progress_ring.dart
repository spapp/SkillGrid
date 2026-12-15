import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../tokens/semantics/semantics.dart';
import '../themed_component.dart';

/// Circular progress, `value` from 0 to 1, optional child in the middle.
class MasteryProgressRing extends MasteryThemedComponent {
  const MasteryProgressRing({super.key, required this.value, this.size = 48, this.strokeWidth = 5, this.child});

  final double value;
  final double size;
  final double strokeWidth;
  final Widget? child;

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(value.clamp(0, 1).toDouble(), strokeWidth, t.border, t.accent),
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
