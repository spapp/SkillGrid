import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/data/content_repository.dart';
import '../../core/data/progress_store.dart';
import '../../core/models/catalog.dart';
import '../../core/models/progress.dart';
import '../../shared/widgets/course_tint.dart';
import '../../shared/widgets/motion.dart';

/// Pick a course, then go to its flashcards, interview questions or a quick quiz.
class PracticeScreen extends ConsumerWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(catalogProvider);
    final progress = ref.watch(progressProvider);
    final known = progress.records.values
        .where((r) => r.kind == ProgressKind.card && r.done)
        .length;
    return Scaffold(
      body: catalog.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (c) {
          final courses = c.courses
              .where(
                (x) =>
                    x.isAvailable && (x.questionCount > 0 || x.quizCount > 0),
              )
              .toList();
          final cards = courses.fold<int>(0, (a, x) => a + x.questionCount);
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: MasteryHero(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Practice',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: MasterySpace.sm),
                      const Text(
                        'Test what you know',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          height: 1.1,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: MasterySpace.lg),
                      Wrap(
                        spacing: MasterySpace.sm,
                        runSpacing: MasterySpace.sm,
                        children: [
                          _Pill(
                            icon: Icons.style_outlined,
                            text: '$cards cards',
                          ),
                          _Pill(
                            icon: Icons.check_circle_outline,
                            text: '$known known',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(MasterySpace.lg),
                sliver: SliverList.separated(
                  itemCount: courses.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: MasterySpace.md),
                  itemBuilder: (_, i) => Entrance(
                    index: i,
                    child: _PracticeCard(course: courses[i]),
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

class _Pill extends StatelessWidget {
  const _Pill({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: MasterySpace.md,
      vertical: MasterySpace.sm,
    ),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.18),
      borderRadius: BorderRadius.circular(MasteryRadius.pill),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: Colors.white),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class _PracticeCard extends StatelessWidget {
  const _PracticeCard({required this.course});

  final CourseSummary course;

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    return Container(
      padding: const EdgeInsets.all(MasterySpace.lg),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(MasteryRadius.lg + 4),
        border: Border.all(color: t.border),
        boxShadow: [
          BoxShadow(
            color: course.color.withValues(alpha: t.isDark ? 0 : 0.12),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CourseTile(course: course, size: 44),
              const SizedBox(width: MasterySpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.title,
                      style: TextStyle(
                        color: t.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      '${course.questionCount} questions${course.quizCount > 0 ? ' · ${course.quizCount} quiz' : ''}',
                      style: TextStyle(color: t.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: MasterySpace.md),
          if (course.questionCount > 0)
            Row(
              children: [
                Expanded(
                  child: MasteryButton(
                    label: 'Flashcards',
                    icon: Icons.style_outlined,
                    onPressed: () =>
                        context.push('/course/${course.id}/flashcards'),
                  ),
                ),
                const SizedBox(width: MasterySpace.sm),
                Expanded(
                  child: MasteryButton(
                    label: 'Questions',
                    icon: Icons.quiz_outlined,
                    variant: MasteryButtonVariant.secondary,
                    onPressed: () =>
                        context.push('/course/${course.id}/questions'),
                  ),
                ),
              ],
            ),
          if (course.quizCount > 0) ...[
            if (course.questionCount > 0)
              const SizedBox(height: MasterySpace.sm),
            MasteryButton(
              label: 'Quick quiz',
              icon: Icons.bolt_outlined,
              variant: MasteryButtonVariant.ghost,
              onPressed: () => context.push('/course/${course.id}/quiz'),
            ),
          ],
        ],
      ),
    );
  }
}
