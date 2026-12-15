import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/data/level_filter.dart';
import '../../core/models/level.dart';

/// All / Beginner / Intermediate / Advanced. [onDark] draws it for a gradient header.
class LevelChips extends ConsumerWidget {
  const LevelChips({super.key, this.onDark = false, this.counts});

  final bool onDark;

  /// Optional lesson count per level, shown next to each label.
  final Map<Level, int>? counts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final selected = ref.watch(levelFilterProvider);
    final store = ref.read(levelFilterProvider.notifier);

    Widget chip(String label, Level? level) {
      final on = selected == level;
      final bg = onDark ? Colors.white.withValues(alpha: on ? 0.95 : 0.18) : (on ? t.accent : t.accent.withValues(alpha: 0.10));
      final fg = onDark ? (on ? t.heroStart : Colors.white) : (on ? t.onAccent : t.accent);
      final n = level == null ? null : counts?[level];
      return Padding(
        padding: const EdgeInsets.only(right: MasterySpace.sm),
        child: Semantics(
          button: true,
          selected: on,
          label: '$label${n == null ? '' : ', $n lessons'}',
          child: GestureDetector(
            onTap: () => store.select(level),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: MasterySpace.md, vertical: MasterySpace.sm),
              decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(MasteryRadius.pill)),
              child: Text(n == null ? label : '$label · $n', style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 13)),
            ),
          ),
        ),
      );
    }

    return Wrap(runSpacing: MasterySpace.sm, children: [chip('All', null), for (final l in Level.values) chip(l.label, l)]);
  }
}
