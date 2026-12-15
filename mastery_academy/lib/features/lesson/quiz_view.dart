import 'package:flutter/material.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/models/course.dart';

/// One multiple-choice question at a time with the explanation after each answer.
/// Mirrors ios/.../Features/Lesson/QuizView.swift.
class QuizView extends StatefulWidget {
  const QuizView({super.key, required this.questions, required this.onFinish, this.previousScore, this.previousTotal});

  final List<QuizQuestion> questions;
  final void Function(int score, int total) onFinish;
  final int? previousScore;
  final int? previousTotal;

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  int index = 0;
  int? chosen;
  int score = 0;
  bool finished = false;

  void _restart() => setState(() {
        index = 0;
        chosen = null;
        score = 0;
        finished = false;
      });

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final total = widget.questions.length;
    if (finished) {
      return MasteryCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('$score of $total correct', style: TextStyle(color: t.textPrimary, fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: MasterySpace.sm),
          MasteryRichText(score == total ? 'All correct.' : 'Read the explanations for the ones you missed, then try again.', secondary: true),
          const SizedBox(height: MasterySpace.md),
          MasteryButton(label: 'Try again', variant: MasteryButtonVariant.secondary, onPressed: _restart),
        ]),
      );
    }
    final q = widget.questions[index];
    return MasteryCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text('Question ${index + 1} of $total', style: TextStyle(color: t.textSecondary, fontSize: 12)),
          const Spacer(),
          if (widget.previousScore != null && widget.previousTotal != null && index == 0 && chosen == null)
            Text('Last time: ${widget.previousScore}/${widget.previousTotal}', style: TextStyle(color: t.textSecondary, fontSize: 12)),
        ]),
        const SizedBox(height: MasterySpace.sm),
        MasteryRichText(q.q, bold: true),
        const SizedBox(height: MasterySpace.md),
        for (var i = 0; i < q.options.length; i++) _Option(q: q, i: i, chosen: chosen, onTap: () => _pick(q, i)),
        if (chosen != null) ...[
          if (q.why.isNotEmpty) Padding(padding: const EdgeInsets.only(top: MasterySpace.sm), child: MasteryRichText(q.why, secondary: true)),
          const SizedBox(height: MasterySpace.md),
          MasteryButton(
            label: index + 1 < total ? 'Next question' : 'See result',
            onPressed: () {
              if (index + 1 < total) {
                setState(() {
                  index++;
                  chosen = null;
                });
              } else {
                setState(() => finished = true);
                widget.onFinish(score, total);
              }
            },
          ),
        ],
      ]),
    );
  }

  void _pick(QuizQuestion q, int i) {
    if (chosen != null) return;
    setState(() {
      chosen = i;
      if (i == q.answer) score++;
    });
  }
}

class _Option extends StatelessWidget {
  const _Option({required this.q, required this.i, required this.chosen, required this.onTap});

  final QuizQuestion q;
  final int i;
  final int? chosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final answered = chosen != null;
    final correct = i == q.answer;
    final wrongPick = answered && i == chosen && !correct;
    final bg = answered && correct
        ? t.success.withValues(alpha: 0.18)
        : wrongPick
            ? t.danger.withValues(alpha: 0.18)
            : t.border.withValues(alpha: 0.4);
    return Padding(
      padding: const EdgeInsets.only(bottom: MasterySpace.sm),
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(MasteryRadius.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(MasteryRadius.md),
          onTap: answered ? null : onTap,
          child: Padding(
            padding: const EdgeInsets.all(MasterySpace.md),
            child: Row(children: [
              Expanded(child: MasteryRichText(q.options[i])),
              if (answered && correct) Icon(Icons.check_circle, color: t.success, semanticLabel: 'Correct answer'),
              if (wrongPick) Icon(Icons.cancel, color: t.danger, semanticLabel: 'Your answer, incorrect'),
            ]),
          ),
        ),
      ),
    );
  }
}
