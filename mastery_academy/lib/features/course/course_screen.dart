import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mastery_ui/mastery_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/data/content_repository.dart';
import '../../core/data/level_filter.dart';
import '../../core/data/annotation_store.dart';
import '../../core/data/progress_store.dart';
import '../../core/models/level.dart';
import '../../core/premium/premium.dart';
import '../../shared/widgets/level_chips.dart';
import '../../core/models/catalog.dart';
import '../../core/models/course.dart';
import '../../shared/format.dart';
import '../../shared/widgets/course_tint.dart';
import '../../shared/widgets/motion.dart';

class CourseScreen extends ConsumerWidget {
  const CourseScreen({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final course = ref.watch(courseProvider(courseId));
    final summary = ref
        .watch(catalogProvider)
        .value
        ?.courses
        .where((c) => c.id == courseId)
        .firstOrNull;
    return Scaffold(
      body: course.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text(
            'Could not load course: $e',
            style: TextStyle(color: t.danger),
          ),
        ),
        data: (c) {
          final levels =
              ref.watch(levelsProvider).value ?? const <String, Level>{};
          final selected = ref.watch(levelFilterProvider);
          Level levelOf(Lesson l) =>
              levels['${c.id}|${l.id}'] ?? Level.beginner;
          final counts = {
            for (final lv in Level.values)
              lv: c.allLessons.where((l) => levelOf(l) == lv).length,
          };
          // A module keeps only the lessons of the chosen level; empty modules disappear.
          final modules = <CourseModule>[
            for (final m in c.modules)
              if (m.lessons.any(
                (l) => selected == null || levelOf(l) == selected,
              ))
                CourseModule(
                  id: m.id,
                  title: m.title,
                  summary: m.summary,
                  lessons: [
                    for (final l in m.lessons)
                      if (selected == null || levelOf(l) == selected) l,
                  ],
                ),
          ];
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _Header(course: c, summary: summary),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    MasterySpace.lg,
                    MasterySpace.lg,
                    MasterySpace.lg,
                    0,
                  ),
                  child: LevelChips(counts: counts),
                ),
              ),
              SliverToBoxAdapter(
                child: Entrance(index: 0, child: _Bookmarks(course: c)),
              ),
              SliverToBoxAdapter(
                child: Entrance(
                  index: 1,
                  child: _OriginalPageLink(summary: summary),
                ),
              ),
              SliverToBoxAdapter(
                child: Entrance(index: 2, child: _NotesLink(course: c)),
              ),
              if (modules.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(MasterySpace.xl),
                    child: Text(
                      'No ${selected?.label.toLowerCase() ?? ''} lessons in this course yet.',
                      style: TextStyle(color: t.textSecondary),
                    ),
                  ),
                ),
              SliverPadding(
                padding: const EdgeInsets.all(MasterySpace.lg),
                sliver: SliverList.separated(
                  itemCount: modules.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: MasterySpace.md),
                  itemBuilder: (_, i) => Entrance(
                    index: 3 + i,
                    child: _ModuleTile(
                      course: c,
                      module: modules[i],
                      index: i,
                      tint: summary?.color ?? t.accent,
                    ),
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: MasterySpace.xxl),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.course, required this.summary});

  final Course course;
  final CourseSummary? summary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    final total = course.allLessons.length;
    final done = course.allLessons
        .where((l) => progress.isLessonDone(course.id, l.id))
        .length;
    final marked = progress.bookmarks(course.id).length;
    final minutesLeft = course.allLessons
        .where((l) => !progress.isLessonDone(course.id, l.id))
        .fold<int>(0, (a, l) => a + l.minutes);
    final hasQuiz = course.allLessons.any((l) => l.quiz.isNotEmpty);
    final pct = total == 0 ? 0.0 : done / total;
    final colors = summary == null
        ? null
        : [summary!.color, summary!.deepColor];
    return MasteryHero(
      colors: colors,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.18),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.arrow_back),
                onPressed: () =>
                    context.canPop() ? context.pop() : context.go('/'),
              ),
            ],
          ),
          const SizedBox(height: MasterySpace.md),
          Text(
            course.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              height: 1.1,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          if (course.subtitle.isNotEmpty) ...[
            const SizedBox(height: MasterySpace.sm),
            Text(
              course.subtitle,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
                height: 1.35,
              ),
            ),
          ],
          const SizedBox(height: MasterySpace.lg),
          Row(
            children: [
              MasteryProgressRing(
                value: pct,
                size: 60,
                strokeWidth: 6,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: pct),
                  duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 900),
                  curve: Curves.easeOutCubic,
                  builder: (_, v, _) => Text(
                    '${(v * 100).round()}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: MasterySpace.md),
              Expanded(
                child: Text(
                  '$done of $total lessons · ${minutesLeft == 0 ? 'all done' : '${formatMinutes(minutesLeft)} left'}${marked == 0 ? '' : '\n$marked bookmarked'}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
          if (course.questions.isNotEmpty || hasQuiz) ...[
            const SizedBox(height: MasterySpace.lg),
            Row(
              children: [
                for (final (i, (icon, label, path)) in [
                  if (course.questions.isNotEmpty)
                    (Icons.style_outlined, 'Flashcards', 'flashcards'),
                  if (course.questions.isNotEmpty)
                    (Icons.quiz_outlined, 'Questions', 'questions'),
                  if (hasQuiz) (Icons.bolt_outlined, 'Quiz', 'quiz'),
                ].indexed) ...[
                  if (i > 0) const SizedBox(width: MasterySpace.sm),
                  Expanded(
                    child: _HeroButton(
                      icon: icon,
                      label: label,
                      onTap: () => context.push('/course/${course.id}/$path'),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Bookmarked lessons, in course order, above the modules.
class _Bookmarks extends ConsumerWidget {
  const _Bookmarks({required this.course});

  final Course course;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final marked = ref.watch(progressProvider).bookmarks(course.id).toSet();
    final lessons = course.allLessons
        .where((l) => marked.contains(l.id))
        .toList();
    if (lessons.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        MasterySpace.lg,
        MasterySpace.lg,
        MasterySpace.lg,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bookmarks',
            style: TextStyle(
              color: t.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: MasterySpace.sm),
          MasteryCard(
            child: Column(
              children: [
                for (final l in lessons)
                  MasteryListRow(
                    title: l.title,
                    leading: Icon(Icons.bookmark, size: 20, color: t.accent),
                    trailing: MasteryTag(
                      label: '${l.minutes} min',
                      color: t.textSecondary,
                    ),
                    onTap: () =>
                        context.push('/course/${course.id}/lesson/${l.id}'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotesLink extends ConsumerWidget {
  const _NotesLink({required this.course});

  final Course course;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final count = ref.watch(annotationProvider).countFor(course.id);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        MasterySpace.lg,
        MasterySpace.lg,
        MasterySpace.lg,
        0,
      ),
      child: MasteryCard(
        child: MasteryListRow(
          title: 'Notes and highlights',
          leading: Icon(
            Icons.sticky_note_2_outlined,
            size: 20,
            color: t.accent,
          ),
          trailing: count > 0
              ? MasteryTag(label: '$count', color: t.accent)
              : null,
          onTap: () => context.push('/course/${course.id}/notes'),
        ),
      ),
    );
  }
}

/// iOS shows "Open the original course page" only when the course has no in-app
/// playground (`web`). Mirrors CourseView.swift gating.
class _OriginalPageLink extends StatelessWidget {
  const _OriginalPageLink({required this.summary});

  final CourseSummary? summary;

  @override
  Widget build(BuildContext context) {
    final s = summary;
    final url = s?.artifactURL;
    if (s == null || s.web != null || url == null || url.isEmpty) {
      return const SizedBox.shrink();
    }
    final t = MasteryTheme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        MasterySpace.lg,
        MasterySpace.lg,
        MasterySpace.lg,
        0,
      ),
      child: MasteryCard(
        child: MasteryListRow(
          title: 'Open the original course page',
          leading: Icon(Icons.open_in_new, size: 20, color: t.accent),
          onTap: () async {
            try {
              final ok = await launchUrl(
                Uri.parse(url),
                mode: LaunchMode.externalApplication,
              );
              if (!ok && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Could not open the page')),
                );
              }
            } catch (_) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Could not open the page')),
                );
              }
            }
          },
        ),
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  const _HeroButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.2),
      borderRadius: BorderRadius.circular(MasteryRadius.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(MasteryRadius.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: MasterySpace.md),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModuleTile extends ConsumerWidget {
  const _ModuleTile({
    required this.course,
    required this.module,
    required this.index,
    required this.tint,
  });

  final Course course;
  final CourseModule module;
  final int index;
  final Color tint;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final progress = ref.watch(progressProvider);
    final premium = ref.watch(premiumProvider);
    final courseFree =
        ref.watch(courseSummaryProvider(course.id))?.free ?? false;
    final order = course.allLessons.map((l) => l.id).toList();
    bool open(Lesson l) => lessonUnlocked(
      premium: premium,
      courseFree: courseFree,
      lessonIndex: order.indexOf(l.id),
    );
    final doneCount = module.lessons
        .where((l) => progress.isLessonDone(course.id, l.id))
        .length;
    final complete = doneCount == module.lessons.length && doneCount > 0;
    return Container(
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(MasteryRadius.lg),
        border: Border.all(color: t.border),
        boxShadow: [
          BoxShadow(
            color: tint.withValues(alpha: t.isDark ? 0 : 0.10),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: MasterySpace.lg,
            vertical: MasterySpace.xs,
          ),
          childrenPadding: const EdgeInsets.fromLTRB(
            MasterySpace.lg,
            0,
            MasterySpace.lg,
            MasterySpace.sm,
          ),
          shape: const Border(),
          collapsedShape: const Border(),
          leading: Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: complete
                  ? t.success.withValues(alpha: 0.18)
                  : tint.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: complete
                ? Icon(Icons.check, size: 20, color: t.success)
                : Text(
                    '${index + 1}',
                    style: TextStyle(color: tint, fontWeight: FontWeight.w800),
                  ),
          ),
          title: Text(
            module.title,
            style: TextStyle(
              color: t.textPrimary,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              '$doneCount of ${module.lessons.length} done',
              style: TextStyle(color: t.textSecondary, fontSize: 12),
            ),
          ),
          children: [
            for (final l in module.lessons)
              MasteryListRow(
                title: l.title,
                leading: Icon(
                  progress.isLessonDone(course.id, l.id)
                      ? Icons.check_circle
                      : Icons.circle_outlined,
                  size: 22,
                  color: progress.isLessonDone(course.id, l.id)
                      ? t.success
                      : t.textSecondary,
                ),
                trailing: !open(l)
                    ? Icon(Icons.lock_outline, size: 18, color: t.textSecondary)
                    : progress.isBookmarked(course.id, l.id)
                    ? Icon(Icons.bookmark, size: 18, color: t.accent)
                    : MasteryTag(
                        label: '${l.minutes} min',
                        color: t.textSecondary,
                      ),
                onTap: () => context.push(
                  open(l) ? '/course/${course.id}/lesson/${l.id}' : '/premium',
                ),
              ),
          ],
        ),
      ),
    );
  }
}
