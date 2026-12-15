import 'package:flutter/material.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/models/course.dart';
import 'diagram_geometry.dart';

/// Draws a diagram at its design size inside a horizontal scroller so labels stay readable on a phone.
/// Diagrams with steps get a step player; nodes with detail text can be tapped.
/// Mirrors ios/.../Features/Lesson/DiagramView.swift.
class DiagramView extends StatefulWidget {
  const DiagramView(this.diagram, {super.key});

  final Diagram diagram;

  @override
  State<DiagramView> createState() => _DiagramViewState();
}

class _DiagramViewState extends State<DiagramView> {
  int? step;
  String? selected;

  Diagram get d => widget.diagram;
  late final Map<String, DiagramNode> byId = {for (final n in d.nodes) n.id: n};

  DiagramStep? get activeStep => (step != null && step! < d.steps.length) ? d.steps[step!] : null;

  bool _nodeActive(DiagramNode n) => activeStep != null ? (activeStep!.from == n.id || activeStep!.to == n.id) : n.hot;

  bool _edgeActive(DiagramEdge e) {
    final s = activeStep;
    if (s != null && e.from != null && e.to != null) {
      return (e.from == s.from && e.to == s.to) || (e.from == s.to && e.to == s.from);
    }
    return s == null && e.hot;
  }

  Color _kindColor(String kind, MasterySemantics t) => switch (kind) {
        'client' => const Color(0xFF3B82F6),
        'edge' || 'gateway' => const Color(0xFF9333EA),
        'service' || 'worker' => const Color(0xFF0D9488),
        'db' => const Color(0xFFEA8A0C),
        'cache' => const Color(0xFFDB2777),
        'queue' => const Color(0xFF4F46E5),
        'external' => const Color(0xFF6B7280),
        _ => t.textSecondary,
      };

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final selNode = selected == null ? null : byId[selected];
    return MasteryCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(d.title, style: TextStyle(color: t.textPrimary, fontWeight: FontWeight.w600)),
        const SizedBox(height: MasterySpace.sm),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: d.width,
            height: d.height,
            child: Stack(children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _EdgePainter(d, byId, t, _edgeActive),
                ),
              ),
              for (final n in d.nodes)
                Positioned(
                  left: n.x,
                  top: n.y,
                  width: n.w,
                  height: n.h,
                  child: _NodeBox(
                    node: n,
                    color: _nodeActive(n) ? t.accent : _kindColor(n.kind, t),
                    active: _nodeActive(n) || selected == n.id,
                    onTap: n.detail.isEmpty ? null : () => setState(() => selected = selected == n.id ? null : n.id),
                  ),
                ),
            ]),
          ),
        ),
        if (selNode != null && selNode.detail.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: MasterySpace.sm),
            padding: const EdgeInsets.all(MasterySpace.md),
            width: double.infinity,
            decoration: BoxDecoration(color: t.accent.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(MasteryRadius.sm)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(selNode.label, style: TextStyle(color: t.textPrimary, fontWeight: FontWeight.w600, fontSize: 12)),
              MasteryRichText(selNode.detail, size: 12),
            ]),
          ),
        if (d.steps.isNotEmpty) _stepPlayer(t),
        if (d.caption.isNotEmpty) Padding(padding: const EdgeInsets.only(top: MasterySpace.sm), child: MasteryRichText(d.caption, size: 12, secondary: true)),
      ]),
    );
  }

  Widget _stepPlayer(MasterySemantics t) {
    final s = activeStep;
    return Padding(
      padding: const EdgeInsets.only(top: MasterySpace.sm),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          IconButton(
            tooltip: 'Previous step',
            onPressed: (step == null || step == 0) ? null : () => setState(() => step = step! - 1),
            icon: const Icon(Icons.chevron_left),
          ),
          Text(step == null ? '${d.steps.length} steps' : 'Step ${step! + 1} of ${d.steps.length}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          IconButton(
            tooltip: 'Next step',
            onPressed: step == d.steps.length - 1 ? null : () => setState(() => step = (step ?? -1) + 1),
            icon: const Icon(Icons.chevron_right),
          ),
          const Spacer(),
          if (step != null) TextButton(onPressed: () => setState(() => step = null), child: const Text('Reset')),
        ]),
        if (s != null) ...[
          Text('${byId[s.from]?.label ?? s.from} → ${byId[s.to]?.label ?? s.to}', style: TextStyle(color: t.accent, fontWeight: FontWeight.w600, fontSize: 12)),
          const SizedBox(height: MasterySpace.xs),
          MasteryRichText(s.text, size: 14),
        ] else
          Text('Step through the request to see which parts talk to each other.', style: TextStyle(color: t.textSecondary, fontSize: 12)),
      ]),
    );
  }
}

class _NodeBox extends StatelessWidget {
  const _NodeBox({required this.node, required this.color, required this.active, required this.onTap});

  final DiagramNode node;
  final Color color;
  final bool active;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final text = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(node.label, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: t.textPrimary, fontSize: 12, fontWeight: FontWeight.w600)),
        if (node.sub.isNotEmpty) Text(node.sub, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: t.textSecondary, fontSize: 10)),
      ]),
    );
    final box = node.kind == 'decision'
        ? CustomPaint(painter: _DiamondPainter(color, active), child: Center(child: text))
        : DecoratedBox(
            decoration: BoxDecoration(
              color: color.withValues(alpha: active ? 0.22 : 0.10),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color, width: active ? 2 : 1.2),
            ),
            child: Center(child: text),
          );
    return Semantics(
      label: node.sub.isEmpty ? node.label : '${node.label}, ${node.sub}',
      hint: node.detail,
      child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: onTap, child: box),
    );
  }
}

class _DiamondPainter extends CustomPainter {
  _DiamondPainter(this.color, this.active);

  final Color color;
  final bool active;

  @override
  void paint(Canvas canvas, Size s) {
    final path = Path()
      ..moveTo(s.width / 2, 0)
      ..lineTo(s.width, s.height / 2)
      ..lineTo(s.width / 2, s.height)
      ..lineTo(0, s.height / 2)
      ..close();
    canvas.drawPath(path, Paint()..color = color.withValues(alpha: active ? 0.22 : 0.10));
    canvas.drawPath(path, Paint()..style = PaintingStyle.stroke..strokeWidth = active ? 2 : 1.2..color = color);
  }

  @override
  bool shouldRepaint(_DiamondPainter old) => old.color != color || old.active != active;
}

class _EdgePainter extends CustomPainter {
  _EdgePainter(this.d, this.byId, this.t, this.isActive);

  final Diagram d;
  final Map<String, DiagramNode> byId;
  final MasterySemantics t;
  final bool Function(DiagramEdge) isActive;

  @override
  void paint(Canvas canvas, Size size) {
    for (final lane in d.lanes) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(0, lane.y, d.width, lane.h), const Radius.circular(6)),
        Paint()..color = t.textSecondary.withValues(alpha: 0.07),
      );
      _text(canvas, lane.label, Offset(8, lane.y + 10), 10, t.textSecondary, anchorLeft: true);
    }
    for (final e in d.edges) {
      final pts = DiagramGeometry.points(e, byId);
      if (pts.length < 2) continue;
      final active = isActive(e);
      final color = active ? t.accent : t.textSecondary;
      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = active ? 2.2 : 1.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      final path = Path()..moveTo(pts.first.dx, pts.first.dy);
      for (final p in pts.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(e.dashed ? _dashed(path) : path, paint);

      final (l, r) = DiagramGeometry.arrowHead(pts.last, pts[pts.length - 2]);
      canvas.drawPath(Path()..moveTo(pts.last.dx, pts.last.dy)..lineTo(l.dx, l.dy)..lineTo(r.dx, r.dy)..close(), Paint()..color = color);

      final mid = DiagramGeometry.labelPoint(pts);
      if (e.label.isNotEmpty && mid != null) {
        final tp = TextPainter(text: TextSpan(text: e.label, style: TextStyle(fontSize: 10, color: color)), textDirection: TextDirection.ltr)..layout(maxWidth: 160);
        final box = Rect.fromCenter(center: mid, width: tp.width + 6, height: tp.height + 2);
        canvas.drawRRect(RRect.fromRectAndRadius(box, const Radius.circular(3)), Paint()..color = t.surface);
        tp.paint(canvas, box.topLeft + const Offset(3, 1));
      }
    }
  }

  Path _dashed(Path source) {
    final out = Path();
    for (final m in source.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        out.addPath(m.extractPath(d, (d + 5).clamp(0, m.length)), Offset.zero);
        d += 9;
      }
    }
    return out;
  }

  void _text(Canvas canvas, String s, Offset at, double size, Color color, {bool anchorLeft = false}) {
    final tp = TextPainter(text: TextSpan(text: s, style: TextStyle(fontSize: size, color: color, fontWeight: FontWeight.w500)), textDirection: TextDirection.ltr)..layout();
    tp.paint(canvas, anchorLeft ? Offset(at.dx, at.dy - tp.height / 2) : at - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_EdgePainter old) => true;
}
