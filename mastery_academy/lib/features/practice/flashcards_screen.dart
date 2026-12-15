import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/data/content_repository.dart';
import '../../core/data/progress_store.dart';
import '../../core/premium/premium.dart';
import '../../core/product/release_config.dart';
import '../../core/models/course.dart';

/// Question on the front, answer on the back. Cards not known yet come first.
class FlashcardsScreen extends ConsumerWidget {
  const FlashcardsScreen({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final course = ref.watch(courseProvider(courseId));
    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards', style: TextStyle(fontWeight: FontWeight.w800))),
      body: course.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (c) => c.questions.isEmpty
            ? const Center(child: Text('No cards in this course yet.'))
            : _Deck(course: c),
      ),
    );
  }
}

class _Deck extends ConsumerStatefulWidget {
  const _Deck({required this.course});

  final Course course;

  @override
  ConsumerState<_Deck> createState() => _DeckState();
}

class _DeckState extends ConsumerState<_Deck> {
  String topic = '';
  List<QAItem> deck = [];
  int position = 0;
  bool showAnswer = false;

  List<String> get topics => {for (final q in widget.course.questions) q.topic}.toList();

  @override
  void initState() {
    super.initState();
    _rebuildDeck();
  }

  void _rebuildDeck() {
    final p = ref.read(progressProvider);
    final premium = ref.read(premiumProvider);
    var cards = [for (final q in widget.course.questions) if (topic.isEmpty || q.topic == topic) q];
    final courseFree = ref.read(courseSummaryProvider(widget.course.id))?.free ?? false;
    if (!premium && !courseFree) {
      cards = [
        for (var i = 0; i < cards.length; i++)
          if (cardUnlocked(premium: premium, courseFree: courseFree, cardIndex: i)) cards[i],
      ];
    }
    // Unknown cards first, order inside each group kept.
    deck = [
      ...cards.where((q) => !p.isCardKnown(widget.course.id, q.id)),
      ...cards.where((q) => p.isCardKnown(widget.course.id, q.id)),
    ];
    position = 0;
    showAnswer = false;
  }

  void _answer(QAItem card, bool known) {
    ref.read(progressProvider.notifier).setCardKnown(widget.course.id, card.id, known);
    setState(() {
      showAnswer = false;
      position++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final p = ref.watch(progressProvider);
    return Padding(
      padding: const EdgeInsets.all(MasterySpace.lg),
      child: Column(children: [
        DropdownButton<String>(
          isExpanded: true,
          value: topic,
          items: [
            const DropdownMenuItem(value: '', child: Text('All topics')),
            for (final tp in topics) DropdownMenuItem(value: tp, child: Text(tp, overflow: TextOverflow.ellipsis)),
          ],
          onChanged: (v) => setState(() {
            topic = v ?? '';
            _rebuildDeck();
          }),
        ),
        const SizedBox(height: MasterySpace.md),
        if (position >= deck.length)
          Expanded(
            child: Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text('Deck finished', style: TextStyle(color: t.textPrimary, fontSize: 22, fontWeight: FontWeight.w700)),
                const SizedBox(height: MasterySpace.md),
                if (!ref.read(premiumProvider) && !ReleaseConfig.allCoursesFree)
                  Padding(
                    padding: const EdgeInsets.only(bottom: MasterySpace.md),
                    child: MasteryButton(label: 'Unlock all ${widget.course.questions.length} cards', icon: Icons.lock_open, onPressed: () => context.push('/premium')),
                  ),
                MasteryButton(label: 'Start again', onPressed: () => setState(_rebuildDeck)),
              ]),
            ),
          )
        else ...[
          Text(
            'Card ${position + 1} of ${deck.length}${p.isCardKnown(widget.course.id, deck[position].id) ? ' · known' : ''}',
            style: TextStyle(color: t.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: MasterySpace.sm),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => showAnswer = true),
              child: Container(
                padding: const EdgeInsets.all(MasterySpace.xl),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [t.accent.withValues(alpha: showAnswer ? 0.04 : 0.09), t.surface],
                  ),
                  borderRadius: BorderRadius.circular(MasteryRadius.lg + 8),
                  border: Border.all(color: t.accent.withValues(alpha: 0.35)),
                  boxShadow: [BoxShadow(color: t.accent.withValues(alpha: t.isDark ? 0 : 0.14), blurRadius: 24, offset: const Offset(0, 10))],
                ),
                child: SingleChildScrollView(
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      MasteryTag(label: deck[position].topic),
                      const SizedBox(height: MasterySpace.md),
                      MasteryRichText(deck[position].q, size: MasteryFontSize.title, bold: true),
                      if (showAnswer) ...[
                        const Divider(height: MasterySpace.xl),
                        MasteryRichText(deck[position].a),
                      ] else
                        Padding(
                          padding: const EdgeInsets.only(top: MasterySpace.xl),
                          child: Row(children: [
                            Icon(Icons.touch_app_outlined, size: 18, color: t.accent),
                            const SizedBox(width: 6),
                            Text('Tap to show the answer', style: TextStyle(color: t.accent, fontWeight: FontWeight.w600)),
                          ]),
                        ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: MasterySpace.md),
          if (showAnswer)
            Row(children: [
              Expanded(child: MasteryButton(label: 'Again', icon: Icons.replay, variant: MasteryButtonVariant.secondary, onPressed: () => _answer(deck[position], false))),
              const SizedBox(width: MasterySpace.md),
              Expanded(child: MasteryButton(label: 'Know it', icon: Icons.check, onPressed: () => _answer(deck[position], true))),
            ])
          else
            const SizedBox(height: 48),
        ],
      ]),
    );
  }
}
