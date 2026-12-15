import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/data/content_repository.dart';
import '../../core/models/course.dart';

/// Interview questions with model answers, filtered by topic and a text search.
class QuestionsScreen extends ConsumerStatefulWidget {
  const QuestionsScreen({super.key, required this.courseId});

  final String courseId;

  @override
  ConsumerState<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends ConsumerState<QuestionsScreen> {
  String topic = '';
  String text = '';

  @override
  Widget build(BuildContext context) {
    final course = ref.watch(courseProvider(widget.courseId));
    return Scaffold(
      appBar: AppBar(title: const Text('Interview questions', style: TextStyle(fontWeight: FontWeight.w800))),
      body: course.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (c) {
          final topics = {for (final q in c.questions) q.topic}.toList();
          final needle = text.toLowerCase();
          final shown = [
            for (final q in c.questions)
              if ((topic.isEmpty || q.topic == topic) &&
                  (needle.isEmpty || q.q.toLowerCase().contains(needle) || q.a.toLowerCase().contains(needle)))
                q,
          ];
          return Column(children: [
            Padding(
              padding: const EdgeInsets.all(MasterySpace.lg),
              child: Column(children: [
                TextField(
                  decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search questions', border: OutlineInputBorder()),
                  onChanged: (v) => setState(() => text = v),
                ),
                const SizedBox(height: MasterySpace.sm),
                DropdownButton<String>(
                  isExpanded: true,
                  value: topic,
                  items: [
                    const DropdownMenuItem(value: '', child: Text('All topics')),
                    for (final tp in topics) DropdownMenuItem(value: tp, child: Text(tp, overflow: TextOverflow.ellipsis)),
                  ],
                  onChanged: (v) => setState(() => topic = v ?? ''),
                ),
              ]),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(MasterySpace.lg, 0, MasterySpace.lg, MasterySpace.xl),
                itemCount: shown.length,
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.only(bottom: MasterySpace.sm),
                  child: _QuestionTile(item: shown[i]),
                ),
              ),
            ),
          ]);
        },
      ),
    );
  }
}

class _QuestionTile extends StatelessWidget {
  const _QuestionTile({required this.item});

  final QAItem item;

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(MasteryRadius.lg),
        border: Border.all(color: t.border),
        boxShadow: [BoxShadow(color: t.accent.withValues(alpha: t.isDark ? 0 : 0.08), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: const Border(),
          collapsedShape: const Border(),
          tilePadding: const EdgeInsets.symmetric(horizontal: MasterySpace.lg, vertical: MasterySpace.xs),
          childrenPadding: const EdgeInsets.fromLTRB(MasterySpace.lg, 0, MasterySpace.lg, MasterySpace.lg),
          expandedAlignment: Alignment.centerLeft,
          title: MasteryRichText(item.q, bold: true),
          subtitle: Padding(padding: const EdgeInsets.only(top: MasterySpace.xs), child: MasteryTag(label: item.topic)),
          children: [Padding(padding: const EdgeInsets.only(top: MasterySpace.sm), child: MasteryRichText(item.a))],
        ),
      ),
    );
  }
}
