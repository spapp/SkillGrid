import 'dart:math' as math;
import 'dart:ui';

import '../../core/models/course.dart';

/// Pure geometry for diagrams, kept apart from the widget so it can be unit tested.
/// Port of ios/.../Features/Lesson/DiagramGeometry.swift.
abstract final class DiagramGeometry {
  static Rect rect(DiagramNode n) => Rect.fromLTWH(n.x, n.y, n.w, n.h);

  /// Where the segment from the centre of [r] towards [target] leaves the rectangle.
  static Offset exitPoint(Rect r, Offset target) {
    final c = r.center;
    final dx = target.dx - c.dx, dy = target.dy - c.dy;
    if (dx == 0 && dy == 0) return c;
    final sx = dx == 0 ? double.infinity : (r.width / 2) / dx.abs();
    final sy = dy == 0 ? double.infinity : (r.height / 2) / dy.abs();
    final s = math.min(sx, sy);
    return Offset(c.dx + dx * s, c.dy + dy * s);
  }

  /// Explicit points when given, otherwise a straight line between the two node borders.
  static List<Offset> points(DiagramEdge e, Map<String, DiagramNode> nodes) {
    final raw = e.points;
    if (raw != null && raw.length >= 2) {
      return [for (final p in raw) if (p.length >= 2) Offset(p[0], p[1])];
    }
    final a = nodes[e.from], b = nodes[e.to];
    if (a == null || b == null) return const [];
    final ra = rect(a), rb = rect(b);
    return [exitPoint(ra, rb.center), exitPoint(rb, ra.center)];
  }

  /// The two base corners of an arrowhead whose tip is [tip], arriving from [previous].
  static (Offset, Offset) arrowHead(Offset tip, Offset previous, {double size = 8}) {
    final angle = math.atan2(tip.dy - previous.dy, tip.dx - previous.dx);
    const spread = math.pi / 7;
    return (
      Offset(tip.dx - size * math.cos(angle - spread), tip.dy - size * math.sin(angle - spread)),
      Offset(tip.dx - size * math.cos(angle + spread), tip.dy - size * math.sin(angle + spread)),
    );
  }

  /// Middle of the longest segment, where the label is drawn.
  static Offset? labelPoint(List<Offset> pts) {
    if (pts.length < 2) return null;
    var bestLen = -1.0;
    var best = pts.first;
    for (var i = 0; i < pts.length - 1; i++) {
      final len = (pts[i + 1] - pts[i]).distance;
      if (len > bestLen) {
        bestLen = len;
        best = Offset((pts[i].dx + pts[i + 1].dx) / 2, (pts[i].dy + pts[i + 1].dy) / 2);
      }
    }
    return best;
  }
}
