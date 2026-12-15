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
import '../../core/product/release_config.dart';
import '../../core/data/app_flags.dart';
import '../../core/data/home_layout.dart';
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
        error: (e, _) => Center(
          child: Text('Could not load courses: $e', style: TextStyle(color: t.danger)),
        ),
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

String _duration(int minutes, {bool short = false}) {
  final h = minutes ~/ 60, m = minutes % 60;
  if (short) return h == 0 ? '${m}m' : (m == 0 ? '${h}h' : '${h}h ${m}m');
  return h == 0 ? '$m min' : (m == 0 ? '$h h' : '$h h $m min');
}

String _greeting(DateTime now) => now.hour < 12 ? 'Good morning' : (now.hour < 17 ? 'Good afternoon' : 'Good evening');

class _Body extends ConsumerStatefulWidget {
  const _Body({required this.catalog});

  final Catalog catalog;

  @override
  ConsumerState<_Body> createState() => _BodyState();
}

class _BodyState extends ConsumerState<_Body> with SingleTickerProviderStateMixin {
  late final AnimationController _intro = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_intro.status != AnimationStatus.dismissed) return;
    MediaQuery.disableAnimationsOf(context) ? _intro.value = 1 : _intro.forward();
  }

  @override
  void dispose() {
    _intro.dispose();
    super.dispose();
  }

  Widget _reveal(int slot, Widget child) {
    final start = (slot * 0.06).clamp(0.0, 0.6);
    final a = CurvedAnimation(
      parent: _intro,
      curve: Interval(start, (start + 0.4).clamp(0.0, 1.0), curve: Curves.easeOutCubic),
    );
    return FadeTransition(
      opacity: a,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, 0.12), end: Offset.zero).animate(a),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final catalog = widget.catalog;
    final progress = ref.watch(progressProvider);
    final records = progress.records.values.where((r) => r.done);
    final done = records.where((r) => r.kind == ProgressKind.lesson).length;
    final cards = records.where((r) => r.kind == ProgressKind.card).length;
    final streak = progress.streak(DateTime.now());
    final premium = ref.watch(premiumProvider);
    final layout = ref.watch(homeLayoutProvider);
    final last = progress.lastCourseId == null ? null : catalog.courses.where((c) => c.id == progress.lastCourseId).firstOrNull;
    final first = catalog.byGroup.values.firstOrNull?.firstOrNull;
    final resume = last != null && progress.lastLessonId != null;
    final continueCourse = resume ? last : first;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: MasteryHero(
            child: _reveal(
              0,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _greeting(DateTime.now()),
                    style: const TextStyle(color: Colors.white70, fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    AppInfo.name,
                    style: TextStyle(color: Colors.white, fontSize: 36, height: 1.1, fontWeight: FontWeight.w800, letterSpacing: -0.8),
                  ),
                  const SizedBox(height: MasterySpace.sm),
                  Text(
                    done == 0 ? '${catalog.courses.length} courses. One lesson a day.' : 'Keep going, $done ${done == 1 ? 'lesson' : 'lessons'} done',
                    style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  if (!premium && ReleaseConfig.billingEnabled) ...[
                    const SizedBox(height: MasterySpace.md),
                    GestureDetector(
                      onTap: () => context.push('/premium'),
                      child: const _Pill(icon: Icons.workspace_premium, text: 'Unlock every lesson'),
                    ),
                  ],
                  const SizedBox(height: MasterySpace.lg),
                  const Text(
                    'YOUR LEVEL',
                    style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1),
                  ),
                  const SizedBox(height: MasterySpace.sm),
                  const LevelChips(onDark: true),
                ],
              ),
            ),
          ),
        ),
        if (continueCourse != null)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(MasterySpace.lg, MasterySpace.lg, MasterySpace.lg, 0),
            sliver: SliverToBoxAdapter(
              child: _reveal(
                1,
                _ContinueCard(
                  course: continueCourse,
                  resume: resume,
                  onTap: () => context.push(resume ? '/course/${continueCourse.id}/lesson/${progress.lastLessonId}' : '/course/${continueCourse.id}'),
                ),
              ),
            ),
          ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(MasterySpace.lg, MasterySpace.md, MasterySpace.lg, 0),
          sliver: SliverToBoxAdapter(
            child: _reveal(
              2,
              Row(
                children: [
                  Expanded(
                    child: _StatTile(
                      icon: Icons.local_fire_department_rounded,
                      color: const Color(0xFFF57C00),
                      value: streak,
                      label: streak == 1 ? 'day streak' : 'days streak',
                    ),
                  ),
                  const SizedBox(width: MasterySpace.md),
                  Expanded(
                    child: _StatTile(icon: Icons.check_circle_outline_rounded, color: t.success, value: done, label: 'lessons done'),
                  ),
                  const SizedBox(width: MasterySpace.md),
                  Expanded(
                    child: _StatTile(icon: Icons.style_outlined, color: t.accent, value: cards, label: 'cards known'),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SliverToBoxAdapter(child: _HomeTips()),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(MasterySpace.xl, MasterySpace.xxl, MasterySpace.lg, MasterySpace.xs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'EXPLORE',
                        style: TextStyle(color: t.accent, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.4),
                      ),
                      const SizedBox(height: MasterySpace.xs),
                      Text(
                        'Courses',
                        style: TextStyle(color: t.textPrimary, fontSize: 28, height: 1.1, fontWeight: FontWeight.w800, letterSpacing: -0.6),
                      ),
                      const SizedBox(height: MasterySpace.xs),
                      Text(
                        'Pick a track and learn one lesson a day',
                        style: TextStyle(color: t.textSecondary, fontSize: 13, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                _LayoutMenu(value: layout, onChanged: (l) => ref.read(homeLayoutProvider.notifier).select(l)),
              ],
            ),
          ),
        ),
        for (final entry in catalog.byGroup.entries) ...[
          SliverToBoxAdapter(
            child: _reveal(
              3,
              Padding(
                padding: const EdgeInsets.fromLTRB(MasterySpace.lg, MasterySpace.xl, MasterySpace.xl, MasterySpace.md),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 24,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [t.accent, t.accent.withValues(alpha: 0.3)]),
                        borderRadius: BorderRadius.circular(MasteryRadius.pill),
                      ),
                    ),
                    const SizedBox(width: MasterySpace.md),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: t.accent.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(10)),
                      child: Icon(_groupIcon(entry.key), size: 18, color: t.accent),
                    ),
                    const SizedBox(width: MasterySpace.sm),
                    Flexible(
                      child: Text(
                        entry.key,
                        style: TextStyle(color: t.textPrimary, fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.2),
                      ),
                    ),
                    const SizedBox(width: MasterySpace.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: t.accent.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(MasteryRadius.pill)),
                      child: Text(
                        '${entry.value.length}',
                        style: TextStyle(color: t.accent, fontSize: 12, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: MasterySpace.lg),
            sliver: layout == HomeLayout.grid
                ? SliverGrid.builder(
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 240,
                      mainAxisExtent: 240,
                      mainAxisSpacing: MasterySpace.md,
                      crossAxisSpacing: MasterySpace.md,
                    ),
                    itemCount: entry.value.length,
                    itemBuilder: (_, i) => _reveal(4 + i ~/ 2, _GridCourseCard(course: entry.value[i])),
                  )
                : SliverList.separated(
                    itemCount: entry.value.length,
                    separatorBuilder: (_, _) => const SizedBox(height: MasterySpace.md),
                    itemBuilder: (_, i) => _reveal(4 + i, _CourseCard(course: entry.value[i])),
                  ),
          ),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: MasterySpace.xxl)),
      ],
    );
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
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/// White rounded surface that shrinks slightly while pressed.
class _PressCard extends StatefulWidget {
  const _PressCard({required this.child, this.onTap, this.shadow});

  final Widget child;
  final VoidCallback? onTap;
  final Color? shadow;

  @override
  State<_PressCard> createState() => _PressCardState();
}

class _PressCardState extends State<_PressCard> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final radius = BorderRadius.circular(22);
    return AnimatedScale(
      scale: _down ? 0.97 : 1,
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOut,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: t.surface,
          borderRadius: radius,
          border: Border.all(color: t.border.withValues(alpha: t.isDark ? 1 : 0.6)),
          boxShadow: t.isDark ? null : [BoxShadow(color: (widget.shadow ?? Colors.black).withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, 8))],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(onTap: widget.onTap, onHighlightChanged: (v) => setState(() => _down = v), child: widget.child),
        ),
      ),
    );
  }
}

class _ContinueCard extends StatelessWidget {
  const _ContinueCard({required this.course, required this.resume, required this.onTap});

  final CourseSummary course;
  final bool resume;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    return _PressCard(
      onTap: onTap,
      shadow: course.color,
      child: Padding(
        padding: const EdgeInsets.all(MasterySpace.lg),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [course.color, course.deepColor]),
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: course.color.withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 4))],
              ),
              child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 32),
            ),
            const SizedBox(width: MasterySpace.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    resume ? 'Continue' : 'Start here',
                    style: TextStyle(color: t.textSecondary, fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    course.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: t.textPrimary, fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    resume ? 'Pick up the lesson you opened last' : 'Your first lesson is waiting',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: t.textSecondary, fontSize: 14),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: t.textSecondary),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.icon, required this.color, required this.value, required this.label});

  final IconData icon;
  final Color color;
  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final still = MediaQuery.disableAnimationsOf(context);
    return _PressCard(
      child: Padding(
        padding: const EdgeInsets.all(MasterySpace.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(height: MasterySpace.sm),
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: value),
              duration: still ? Duration.zero : const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (_, v, _) => Text(
                '$v',
                style: TextStyle(color: t.textPrimary, fontSize: 26, height: 1.1, fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: t.textSecondary, fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

class _LayoutMenu extends StatelessWidget {
  const _LayoutMenu({required this.value, required this.onChanged});

  final HomeLayout value;
  final ValueChanged<HomeLayout> onChanged;

  static IconData _icon(HomeLayout l) => l == HomeLayout.grid ? Icons.grid_view_rounded : Icons.view_agenda_outlined;
  static String _label(HomeLayout l) => l == HomeLayout.grid ? 'Grid' : 'List';

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    return PopupMenuButton<HomeLayout>(
      initialValue: value,
      onSelected: onChanged,
      tooltip: 'Layout',
      position: PopupMenuPosition.under,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(MasteryRadius.lg)),
      itemBuilder: (_) => [
        for (final l in HomeLayout.values)
          PopupMenuItem(
            value: l,
            child: Row(
              children: [
                Icon(_icon(l), size: 20, color: l == value ? t.accent : t.textSecondary),
                const SizedBox(width: MasterySpace.md),
                Text(
                  _label(l),
                  style: TextStyle(color: t.textPrimary, fontWeight: l == value ? FontWeight.w800 : FontWeight.w500),
                ),
              ],
            ),
          ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: MasterySpace.md, vertical: MasterySpace.sm),
        decoration: BoxDecoration(color: t.accent.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(MasteryRadius.pill)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(_icon(value), key: ValueKey(value), size: 18, color: t.accent),
            ),
            const SizedBox(width: 6),
            Text(
              _label(value),
              style: TextStyle(color: t.accent, fontSize: 13, fontWeight: FontWeight.w800),
            ),
            Icon(Icons.expand_more_rounded, size: 18, color: t.accent),
          ],
        ),
      ),
    );
  }
}

class _CourseIcon extends StatelessWidget {
  const _CourseIcon({required this.course, this.size = 44});

  final CourseSummary course;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: course.color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(size * 0.3)),
      child: Icon(course.iconData, color: course.color, size: size * 0.56),
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 1000),
      curve: Curves.easeOutCubic,
      builder: (_, v, _) => SizedBox(
        width: 34,
        height: 34,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(value: v, strokeWidth: 4, strokeCap: StrokeCap.round, backgroundColor: color.withValues(alpha: 0.15), color: color),
            if (value > 0)
              Text(
                '${(v * 100).round()}',
                style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w800),
              ),
          ],
        ),
      ),
    );
  }
}

class _GridCourseCard extends ConsumerWidget {
  const _GridCourseCard({required this.course});

  final CourseSummary course;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final done = ref.watch(progressProvider).count(course.id, ProgressKind.lesson);
    final value = course.lessonCount == 0 ? 0.0 : done / course.lessonCount;
    return _PressCard(
      shadow: course.color,
      onTap: course.isAvailable ? () => context.push('/course/${course.id}') : null,
      child: Padding(
        padding: const EdgeInsets.all(MasterySpace.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CourseIcon(course: course),
                const Spacer(),
                _Ring(value: value, color: course.color),
              ],
            ),
            const SizedBox(height: MasterySpace.lg),
            Text(
              course.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: t.textPrimary, fontSize: 16, height: 1.2, fontWeight: FontWeight.w800, letterSpacing: -0.2),
            ),
            const SizedBox(height: 6),
            Text(
              course.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: t.textSecondary, fontSize: 12.5, height: 1.35),
            ),
            const Spacer(),
            ClipRRect(
              borderRadius: BorderRadius.circular(MasteryRadius.pill),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 4,
                color: course.color,
                backgroundColor: course.color.withValues(alpha: 0.12),
              ),
            ),
            const SizedBox(height: MasterySpace.sm),
            Row(
              children: [
                Flexible(
                  child: Text(
                    '$done of ${course.lessonCount} lessons',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: t.textSecondary, fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: MasterySpace.xs),
                Icon(Icons.schedule_rounded, size: 13, color: t.textSecondary),
                const SizedBox(width: 2),
                Text(
                  _duration(course.minutes, short: true),
                  style: TextStyle(color: t.textSecondary, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CourseCard extends ConsumerWidget {
  const _CourseCard({required this.course});

  final CourseSummary course;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final tint = course.color;
    final done = ref.watch(progressProvider).count(course.id, ProgressKind.lesson);
    final value = course.lessonCount == 0 ? 0.0 : done / course.lessonCount;

    return _PressCard(
      shadow: tint,
      onTap: course.isAvailable ? () => context.push('/course/${course.id}') : null,
      child: Padding(
        padding: const EdgeInsets.all(MasterySpace.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CourseIcon(course: course, size: 52),
            const SizedBox(width: MasterySpace.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title,
                    style: TextStyle(color: t.textPrimary, fontSize: 17, height: 1.2, fontWeight: FontWeight.w800, letterSpacing: -0.2),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    course.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: t.textSecondary, fontSize: 13, height: 1.35),
                  ),
                  const SizedBox(height: MasterySpace.md),
                  Wrap(
                    spacing: MasterySpace.sm,
                    runSpacing: MasterySpace.xs,
                    children: [
                      if (course.free && !ReleaseConfig.allCoursesFree) MasteryTag(label: 'Free', color: t.success),
                      MasteryTag(label: '$done of ${course.lessonCount} lessons', color: tint),
                      MasteryTag(label: _duration(course.minutes), color: t.textSecondary),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: MasterySpace.sm),
            _Ring(value: value, color: tint),
          ],
        ),
      ),
    );
  }
}

class _HomeTips extends ConsumerStatefulWidget {
  const _HomeTips();

  @override
  ConsumerState<_HomeTips> createState() => _HomeTipsState();
}

class _HomeTipsState extends ConsumerState<_HomeTips> {
  late bool _show = !ref.read(appFlagsProvider).homeTipsSeen;

  Future<void> _dismiss() async {
    await ref.read(appFlagsProvider).setHomeTipsSeen();
    if (mounted) setState(() => _show = false);
  }

  @override
  Widget build(BuildContext context) {
    if (!_show) return const SizedBox.shrink();
    final t = MasteryTheme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(MasterySpace.lg, MasterySpace.lg, MasterySpace.lg, 0),
      child: Container(
        padding: const EdgeInsets.all(MasterySpace.lg),
        decoration: BoxDecoration(
          color: t.accent.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(MasteryRadius.lg),
          border: Border.all(color: t.accent.withValues(alpha: 0.30)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.tips_and_updates_outlined, color: t.accent, size: 22),
            const SizedBox(width: MasterySpace.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick tour',
                    style: TextStyle(color: t.textPrimary, fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Everything is unlocked and free. Tap any course to start, use Your Level to filter, and the Practice tab for flashcards, interview questions and quizzes.',
                    style: TextStyle(color: t.textSecondary, fontSize: 13, height: 1.4, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: MasterySpace.sm),
                  GestureDetector(
                    onTap: _dismiss,
                    child: Text(
                      'Got it',
                      style: TextStyle(color: t.accent, fontSize: 13, fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: _dismiss,
              child: Icon(Icons.close_rounded, color: t.textSecondary, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
