import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/data/content_repository.dart';
import '../../core/models/course.dart';
import '../../shared/widgets/course_tint.dart';
import '../../core/data/progress_store.dart';
import '../../core/premium/premium.dart';
import '../../core/reading/reading_settings.dart';
import 'blocks/block_view.dart';
import 'quiz_view.dart';
import 'reading_settings_sheet.dart';

class LessonScreen extends ConsumerStatefulWidget {
  const LessonScreen({super.key, required this.courseId, required this.lessonId});

  final String courseId;
  final String lessonId;

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  @override
  void initState() {
    super.initState();
    // Providers must not change during build, so record "last opened" after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(progressProvider.notifier).setLastOpened(widget.courseId, widget.lessonId);
    });
  }

  @override
  void didUpdateWidget(LessonScreen old) {
    super.didUpdateWidget(old);
    if (old.lessonId != widget.lessonId) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(progressProvider.notifier).setLastOpened(widget.courseId, widget.lessonId);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final courseId = widget.courseId;
    final lessonId = widget.lessonId;
    final course = ref.watch(courseProvider(courseId));
    final progress = ref.watch(progressProvider);
    final reading = ref.watch(readingSettingsProvider);
    final store = ref.read(progressProvider.notifier);
    final done = progress.isLessonDone(courseId, lessonId);
    final marked = progress.isBookmarked(courseId, lessonId);

    return course.when(
      loading: () => Scaffold(appBar: AppBar(), body: const Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(appBar: AppBar(), body: Center(child: Text('$e'))),
      data: (c) {
        final lesson = c.lesson(lessonId);
        if (lesson == null) return Scaffold(appBar: AppBar(), body: const Center(child: Text('Lesson not found')));
        final next = c.lessonAfter(lessonId);
        final index = c.allLessons.indexWhere((l) => l.id == lessonId);
        final courseFree = ref.watch(courseSummaryProvider(courseId))?.free ?? false;
        if (!lessonUnlocked(premium: ref.watch(premiumProvider), courseFree: courseFree, lessonIndex: index)) {
          WidgetsBinding.instance.addPostFrameCallback((_) => context.pushReplacement('/premium'));
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(c.title, style: const TextStyle(fontSize: 16)),
            actions: [
              IconButton(
                tooltip: marked ? 'Remove bookmark' : 'Bookmark',
                icon: Icon(marked ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () => store.toggleBookmark(courseId, lessonId),
              ),
              IconButton(
                tooltip: 'Reading settings',
                icon: const Icon(Icons.text_fields),
                onPressed: () => showReadingSettings(context),
              ),
            ],
          ),
          body: MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(reading.textScale)),
            child: MasteryReading(
              lineHeight: reading.lineSpacing.height,
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: reading.width.maxWidth),
                  child: ListView(
                    padding: const EdgeInsets.all(MasterySpace.lg),
                    children: [
                      _LessonHeader(course: c, lesson: lesson, done: done),
                      for (final b in lesson.blocks)
                        Padding(padding: const EdgeInsets.only(top: MasterySpace.md), child: BlockView(b)),
                      if (lesson.quiz.isNotEmpty) ...[
                        const SizedBox(height: MasterySpace.xl),
                        MasteryRichText('Quick quiz', size: MasteryFontSize.title, bold: true),
                        const SizedBox(height: MasterySpace.sm),
                        QuizView(
                          questions: lesson.quiz,
                          previousScore: progress.quizResult(courseId, lessonId)?.score,
                          previousTotal: progress.quizResult(courseId, lessonId)?.total,
                          onFinish: (score, total) => store.setQuizResult(courseId, lessonId, score: score, total: total),
                        ),
                      ],
                      const SizedBox(height: MasterySpace.xl),
                      MasteryButton(
                        label: done ? 'Completed' : 'Mark complete',
                        icon: done ? Icons.check_circle : Icons.check_circle_outline,
                        variant: done ? MasteryButtonVariant.secondary : MasteryButtonVariant.primary,
                        onPressed: () => store.setLessonDone(courseId, lessonId, !done),
                      ),
                      if (next != null) ...[
                        const SizedBox(height: MasterySpace.sm),
                        MasteryButton(
                          label: 'Next: ${next.title}',
                          icon: Icons.arrow_forward,
                          variant: MasteryButtonVariant.ghost,
                          onPressed: () => context.pushReplacement('/course/$courseId/lesson/${next.id}'),
                        ),
                      ],
                      const SizedBox(height: MasterySpace.xxl),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LessonHeader extends ConsumerWidget {
  const _LessonHeader({required this.course, required this.lesson, required this.done});

  final Course course;
  final Lesson lesson;
  final bool done;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final summary = ref.watch(catalogProvider).value?.courses.where((x) => x.id == course.id).firstOrNull;
    final tint = summary?.color ?? t.accent;
    final all = course.allLessons;
    final position = all.indexWhere((l) => l.id == lesson.id) + 1;
    return Container(
      padding: const EdgeInsets.all(MasterySpace.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [tint.withValues(alpha: 0.20), tint.withValues(alpha: 0.05)]),
        borderRadius: BorderRadius.circular(MasteryRadius.lg + 4),
        border: Border.all(color: tint.withValues(alpha: 0.35)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Wrap(spacing: MasterySpace.sm, runSpacing: MasterySpace.xs, children: [
          MasteryTag(label: 'Lesson $position of ${all.length}', color: tint),
          MasteryTag(label: '${lesson.minutes} min', color: t.textSecondary),
          if (done) MasteryTag(label: 'Completed', color: t.success),
        ]),
        const SizedBox(height: MasterySpace.md),
        MasteryRichText(lesson.title, size: 26, bold: true),
      ]),
    );
  }
}
