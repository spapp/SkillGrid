import 'package:flutter/material.dart';

import '../../tokens/foundations/scale.dart';
import '../../tokens/semantics/semantics.dart';
import '../themed_component.dart';

/// Small label. `color` defaults to the accent.
class MasteryTag extends MasteryThemedComponent {
  const MasteryTag({super.key, required this.label, this.color});

  final String label;
  final Color? color;

  @override
  Widget buildThemed(BuildContext context, MasterySemantics t) {
    final c = color ?? t.accent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: MasterySpace.sm, vertical: MasterySpace.xs),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(MasteryRadius.pill),
      ),
      child: Text(label,
          style: TextStyle(color: c, fontSize: MasteryFontSize.caption, fontWeight: FontWeight.w600)),
    );
  }
}
