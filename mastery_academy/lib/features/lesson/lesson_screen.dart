import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mastery_ui/mastery_ui.dart';

import 'dart:async';

import '../../core/data/content_repository.dart';
import '../../core/data/preferences.dart';
import '../../core/models/course.dart';
import '../../shared/widgets/course_tint.dart';
import '../../core/data/progress_store.dart';
import '../../core/premium/premium.dart';
import '../../core/reading/reading_settings.dart';
import 'annotated_block.dart';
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
  final _scroll = ScrollController();
  final _headingKeys = <int, GlobalKey>{};
  Timer? _saveTimer;
  bool _restored = false;

  String get _positionKey => 'reading.position.${widget.courseId}.${widget.lessonId}';

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
    // Providers must not change during build, so record "last opened" after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(progressProvider.notifier).setLastOpened(widget.courseId, widget.lessonId);
    });
  }

  @override
  void didUpdateWidget(LessonScreen old) {
    super.didUpdateWidget(old);
    if (old.lessonId != widget.lessonId) {
      _restored = false;
      _headingKeys.clear();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(progressProvider.notifier).setLastOpened(widget.courseId, widget.lessonId);
      });
    }
  }

  @override
  void dispose() {
    _saveTimer?.cancel();
    if (_restored && _scroll.hasClients) _savePosition();
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_restored) return;
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 400), _savePosition);
  }

  void _savePosition() {
    if (!_scroll.hasClients) return;
    ref.read(sharedPreferencesProvider).setDouble(_positionKey, _scroll.offset);
  }

  /// Reopen where the reader stopped, once the lesson has laid out.
  void _restorePosition() {
    if (_restored) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _restored || !_scroll.hasClients) return;
      final saved = ref.read(sharedPreferencesProvider).getDouble(_positionKey) ?? 0;
      if (saved > 0) _scroll.jumpTo(saved.clamp(0, _scroll.position.maxScrollExtent));
      _restored = true;
    });
  }

  void _showOutline(List<(int, String)> headings) => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (sheet) => SafeArea(
          child: ListView(shrinkWrap: true, children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(MasterySpace.lg, 0, MasterySpace.lg, MasterySpace.sm),
              child: Text('Outline', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
            ),
            for (final (index, text) in headings)
              ListTile(
                title: MasteryRichText(text),
                onTap: () {
                  Navigator.pop(sheet);
                  final target = _headingKeys[index]?.currentContext;
                  if (target != null) Scrollable.ensureVisible(target, duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic);
                },
              ),
          ]),
        ),
      );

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
        final headings = [
          for (var i = 0; i < lesson.blocks.length; i++)
            if (lesson.blocks[i] case HeadingBlock(:final text)) (i, text),
        ];
        _restorePosition();
        final index = c.allLessons.indexWhere((l) => l.id == lessonId);
        final courseFree = ref.watch(courseSummaryProvider(courseId))?.free ?? false;
        if (!lessonUnlocked(premium: ref.watch(premiumProvider), courseFree: courseFree, lessonIndex: index)) {
          WidgetsBinding.instance.addPostFrameCallback((_) => context.pushReplacement('/premium'));
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(c.title, style: const TextStyle(fontSize: 16)),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(3),
              child: AnimatedBuilder(
                animation: _scroll,
                builder: (_, _) {
                  final max = _scroll.hasClients ? _scroll.position.maxScrollExtent : 0.0;
                  final value = max <= 0 ? 0.0 : (_scroll.offset / max).clamp(0.0, 1.0);
                  return LinearProgressIndicator(
                    value: value,
                    minHeight: 3,
                    backgroundColor: Colors.transparent,
                    semanticsLabel: 'Reading progress',
                  );
                },
              ),
            ),
            actions: [
              if (headings.isNotEmpty)
                IconButton(
                  tooltip: 'Outline',
                  icon: const Icon(Icons.format_list_bulleted),
                  onPressed: () => _showOutline(headings),
                ),
              IconButton(
                tooltip: marked ? 'Remove bookmark' : 'Bookmark',
                icon: Icon(marked ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () => store.toggleBookmark(courseId, lessonId),
              ),
              IconButton(
                tooltip: 'Notes and highlights',
                icon: const Icon(Icons.sticky_note_2_outlined),
                onPressed: () => context.push('/course/$courseId/notes'),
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
                  child: SingleChildScrollView(
                    controller: _scroll,
                    padding: const EdgeInsets.all(MasterySpace.lg),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      _LessonHeader(course: c, lesson: lesson, done: done),
                      for (var i = 0; i < lesson.blocks.length; i++)
                        Padding(
                          key: lesson.blocks[i] is HeadingBlock ? _headingKeys.putIfAbsent(i, GlobalKey.new) : null,
                          padding: const EdgeInsets.only(top: MasterySpace.md),
                          child: AnnotatedBlock(courseId: courseId, lessonId: lessonId, index: i, block: lesson.blocks[i]),
                        ),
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
                      ] else if (c.questions.isNotEmpty) ...[
                        const SizedBox(height: MasterySpace.md),
                        MasteryCard(
                          onTap: () => context.push('/course/$courseId/flashcards'),
                          child: Row(children: [
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                MasteryRichText('Course finished', secondary: true),
                                const SizedBox(height: 2),
                                MasteryRichText('Practise with flashcards', bold: true),
                              ]),
                            ),
                            const Icon(Icons.chevron_right),
                          ]),
                        ),
                      ],
                      const SizedBox(height: MasterySpace.xxl),
                    ]),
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
