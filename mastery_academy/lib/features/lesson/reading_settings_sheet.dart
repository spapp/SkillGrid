import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/reading/reading_settings.dart';

Future<void> showReadingSettings(BuildContext context) => showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder: (_) => const _SettingsSheet(),
    );

class _SettingsSheet extends ConsumerWidget {
  const _SettingsSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(readingSettingsProvider);
    final store = ref.read(readingSettingsProvider.notifier);
    Widget label(String t) => Padding(
          padding: const EdgeInsets.only(top: MasterySpace.lg, bottom: MasterySpace.sm),
          child: Text(t, style: const TextStyle(fontWeight: FontWeight.w700)),
        );
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(MasterySpace.lg, 0, MasterySpace.lg, MasterySpace.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            label('Text size'),
            Row(children: [
              const Text('A', style: TextStyle(fontSize: 13)),
              Expanded(
                child: Slider(
                  min: ReadingSettings.minScale,
                  max: ReadingSettings.maxScale,
                  divisions: 13,
                  value: s.textScale,
                  onChanged: store.setTextScale,
                ),
              ),
              const Text('A', style: TextStyle(fontSize: 24)),
            ]),
            label('Line spacing'),
            SegmentedButton<ReadingLineSpacing>(
              segments: [for (final v in ReadingLineSpacing.values) ButtonSegment(value: v, label: Text(v.name))],
              selected: {s.lineSpacing},
              onSelectionChanged: (v) => store.setLineSpacing(v.first),
            ),
            label('Reading width'),
            SegmentedButton<ReadingWidth>(
              segments: [for (final v in ReadingWidth.values) ButtonSegment(value: v, label: Text(v.name))],
              selected: {s.width},
              onSelectionChanged: (v) => store.setWidth(v.first),
            ),
            label('Theme'),
            SegmentedButton<ReadingTheme>(
              showSelectedIcon: false,
              segments: [for (final v in ReadingTheme.values) ButtonSegment(value: v, label: Text(v.name))],
              selected: {s.theme},
              onSelectionChanged: (v) => store.setTheme(v.first),
            ),
          ],
        ),
      ),
    );
  }
}
