import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/data/content_repository.dart';
import '../../core/models/course.dart';
import '../lesson/quiz_view.dart';

/// Ten random questions from the course's lesson quizzes. Mirrors the iOS Practice quick quiz.
class QuickQuizScreen extends ConsumerWidget {
  const QuickQuizScreen({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final course = ref.watch(courseProvider(courseId));
    return Scaffold(
      appBar: AppBar(title: const Text('Quick quiz', style: TextStyle(fontWeight: FontWeight.w800))),
      body: course.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (c) {
          final pool = [for (final l in c.allLessons) ...l.quiz];
          return pool.isEmpty ? const Center(child: Text('No quiz questions in this course yet.')) : _Round(pool: pool);
        },
      ),
    );
  }
}

class _Round extends StatefulWidget {
  const _Round({required this.pool});

  final List<QuizQuestion> pool;

  @override
  State<_Round> createState() => _RoundState();
}

class _RoundState extends State<_Round> {
  static const size = 10;
  late List<QuizQuestion> questions = _draw();
  int round = 0;

  List<QuizQuestion> _draw() => ([...widget.pool]..shuffle(Random())).take(size).toList();

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    return ListView(padding: const EdgeInsets.all(MasterySpace.lg), children: [
      Text('${questions.length} questions from ${widget.pool.length} in this course', style: TextStyle(color: t.textSecondary)),
      const SizedBox(height: MasterySpace.md),
      QuizView(key: ValueKey(round), questions: questions, onFinish: (_, _) {}),
      const SizedBox(height: MasterySpace.md),
      MasteryButton(
        label: 'New set of questions',
        icon: Icons.shuffle,
        variant: MasteryButtonVariant.ghost,
        onPressed: () => setState(() {
          questions = _draw();
          round++;
        }),
      ),
    ]);
  }
}
