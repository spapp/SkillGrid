import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../app/app_info.dart';
import '../../core/data/content_repository.dart';
import '../../core/data/progress_store.dart';
import '../../core/models/catalog.dart';
import '../../core/models/progress.dart';
import '../../core/premium/premium.dart';
import '../../shared/widgets/course_tint.dart';
import '../../shared/widgets/level_chips.dart';

class LearnScreen extends ConsumerWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final catalog = ref.watch(catalogProvider);
    return Scaffold(
      body: catalog.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Could not load courses: $e', style: TextStyle(color: t.danger))),
        data: (c) => _Body(catalog: c),
      ),
    );
  }
}

IconData _groupIcon(String group) => switch (group) {
      Catalog.freeStudentsGroup => Icons.school_outlined,
      'Mobile' => Icons.phone_iphone,
      'AI' => Icons.auto_awesome,
      'Backend' => Icons.dns_outlined,
      'Platform' => Icons.hub_outlined,
      'Career' => Icons.work_outline,
      'Data' => Icons.bar_chart,
      'Foundations' => Icons.account_tree_outlined,
      'Web' => Icons.language,
      'Cloud & product' => Icons.cloud_outlined,
      'Tools & workflow' => Icons.account_tree_outlined,
      _ => Icons.menu_book_outlined,
    };

class _Body extends ConsumerWidget {
  const _Body({required this.catalog});

  final Catalog catalog;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final progress = ref.watch(progressProvider);
    final done = progress.records.values.where((r) => r.kind == ProgressKind.lesson && r.done).length;
    final totalLessons = catalog.courses.fold<int>(0, (a, c) => a + c.lessonCount);
    final streak = progress.streak(DateTime.now());
    final premium = ref.watch(premiumProvider);
    final last = progress.lastCourseId == null ? null : catalog.courses.where((c) => c.id == progress.lastCourseId).firstOrNull;

    return CustomScrollView(slivers: [
      SliverToBoxAdapter(
        child: MasteryHero(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text(AppInfo.name, style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 1.2)),
            const SizedBox(height: MasterySpace.sm),
            Text(
              done == 0 ? 'Start learning today' : 'Keep going, $done ${done == 1 ? 'lesson' : 'lessons'} done',
              style: const TextStyle(color: Colors.white, fontSize: 30, height: 1.1, fontWeight: FontWeight.w800, letterSpacing: -0.5),
            ),
            const SizedBox(height: MasterySpace.lg),
            Wrap(spacing: MasterySpace.sm, runSpacing: MasterySpace.sm, children: [
              _Pill(icon: Icons.local_fire_department, text: streak == 0 ? 'No streak yet' : '$streak day streak'),
              _Pill(icon: Icons.menu_book, text: '${catalog.courses.length} courses'),
              _Pill(icon: Icons.layers_outlined, text: '$totalLessons lessons'),
            ]),
            if (!premium) ...[
              const SizedBox(height: MasterySpace.md),
              GestureDetector(
                onTap: () => context.push('/premium'),
                child: const _Pill(icon: Icons.workspace_premium, text: 'Unlock every lesson'),
              ),
            ],
            const SizedBox(height: MasterySpace.lg),
            const Text('YOUR LEVEL', style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
            const SizedBox(height: MasterySpace.sm),
            const LevelChips(onDark: true),
            if (last != null && progress.lastLessonId != null) ...[
              const SizedBox(height: MasterySpace.xl),
              _ContinueCard(course: last, onTap: () => context.push('/course/${last.id}/lesson/${progress.lastLessonId}')),
            ],
          ]),
        ),
      ),
      for (final entry in catalog.byGroup.entries) ...[
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(MasterySpace.xl, MasterySpace.xl, MasterySpace.xl, MasterySpace.sm),
            child: Row(children: [
              Icon(_groupIcon(entry.key), size: 20, color: t.accent),
              const SizedBox(width: MasterySpace.sm),
              Text(entry.key, style: TextStyle(color: t.textPrimary, fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.2)),
              const SizedBox(width: MasterySpace.sm),
              Text('${entry.value.length}', style: TextStyle(color: t.textSecondary, fontWeight: FontWeight.w600)),
            ]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: MasterySpace.lg),
          sliver: SliverList.separated(
            itemCount: entry.value.length,
            separatorBuilder: (_, _) => const SizedBox(height: MasterySpace.md),
            itemBuilder: (_, i) => _CourseCard(course: entry.value[i], group: entry.key),
          ),
        ),
      ],
      const SliverToBoxAdapter(child: SizedBox(height: MasterySpace.xxl)),
    ]);
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: MasterySpace.md, vertical: MasterySpace.sm),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(MasteryRadius.pill)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 16, color: Colors.white),
        const SizedBox(width: 6),
        Flexible(child: Text(text, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700))),
      ]),
    );
  }
}

class _ContinueCard extends StatelessWidget {
  const _ContinueCard({required this.course, required this.onTap});

  final CourseSummary course;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    return Material(
      color: t.surface,
      borderRadius: BorderRadius.circular(MasteryRadius.lg),
      elevation: 6,
      shadowColor: Colors.black38,
      child: InkWell(
        borderRadius: BorderRadius.circular(MasteryRadius.lg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(MasterySpace.lg),
          child: Row(children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: t.accent, shape: BoxShape.circle),
              child: Icon(Icons.play_arrow_rounded, color: t.onAccent, size: 28),
            ),
            const SizedBox(width: MasterySpace.md),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('CONTINUE', style: TextStyle(color: t.textSecondary, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
                Text(course.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: t.textPrimary, fontSize: 17, fontWeight: FontWeight.w800)),
              ]),
            ),
            Icon(Icons.arrow_forward_rounded, color: t.textSecondary),
          ]),
        ),
      ),
    );
  }
}

class _CourseCard extends ConsumerWidget {
  const _CourseCard({required this.course, required this.group});

  final CourseSummary course;
  final String group;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final tint = course.color;
    final done = ref.watch(progressProvider).count(course.id, ProgressKind.lesson);
    final value = course.lessonCount == 0 ? 0.0 : done / course.lessonCount;
    final radius = BorderRadius.circular(MasteryRadius.lg + 4);

    return Container(
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: radius,
        border: Border.all(color: t.border),
        boxShadow: [BoxShadow(color: tint.withValues(alpha: t.isDark ? 0.0 : 0.14), blurRadius: 18, offset: const Offset(0, 8))],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: course.isAvailable ? () => context.push('/course/${course.id}') : null,
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(MasterySpace.lg),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                CourseTile(course: course),
                const SizedBox(width: MasterySpace.md),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(course.title, style: TextStyle(color: t.textPrimary, fontSize: 17, height: 1.2, fontWeight: FontWeight.w800)),
                    const SizedBox(height: MasterySpace.xs),
                    Text(course.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: t.textSecondary, fontSize: 13, height: 1.35)),
                    const SizedBox(height: MasterySpace.md),
                    Wrap(spacing: MasterySpace.sm, runSpacing: MasterySpace.xs, children: [
                      if (course.free) MasteryTag(label: 'Free', color: t.success),
                      MasteryTag(label: '${course.lessonCount} lessons', color: tint),
                      MasteryTag(label: '${(course.minutes / 60).round()} h', color: t.textSecondary),
                    ]),
                  ]),
                ),
              ]),
            ),
            LinearProgressIndicator(value: value, minHeight: 4, backgroundColor: tint.withValues(alpha: 0.12), color: tint),
          ]),
        ),
      ),
    );
  }
}
