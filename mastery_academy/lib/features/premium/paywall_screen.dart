import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../app/app_info.dart';
import '../../core/data/content_repository.dart';
import '../../core/premium/premium.dart';
import '../../core/product/release_config.dart';

/// Premium offer. The purchase button is intentionally inert until billing is connected
/// (see docs/LAUNCH.md): no price is shown because prices come from the stores.
class PaywallScreen extends ConsumerWidget {
  const PaywallScreen({super.key});

  static const _perks = [
    (
      Icons.style_outlined,
      'All flashcards and interview questions',
      'Thousands of model answers',
    ),
    (
      Icons.account_tree_outlined,
      'Every diagram and quiz',
      'Step through real system designs',
    ),
    (
      Icons.cloud_off_outlined,
      'Offline reading',
      'Study anywhere, no signal needed',
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = MasteryTheme.of(context);
    final premium = ref.watch(premiumProvider);
    final paid = ref
        .watch(catalogProvider)
        .value
        ?.courses
        .where((c) => !c.free)
        .length;
    final perks = [
      (
        Icons.menu_book,
        'Every lesson',
        paid == null
            ? 'Every paid course, beginner to advanced'
            : 'All $paid paid courses, beginner to advanced',
      ),
      ..._perks,
    ];
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          MasteryHero(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.18),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.close),
                  onPressed: () =>
                      context.canPop() ? context.pop() : context.go('/'),
                ),
                const SizedBox(height: MasterySpace.lg),
                const Icon(
                  Icons.workspace_premium,
                  color: Colors.white,
                  size: 44,
                ),
                const SizedBox(height: MasterySpace.sm),
                const Text(
                  'Unlock ${AppInfo.name}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    height: 1.1,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: MasterySpace.sm),
                const Text(
                  'Learn at your level and finish what you start.',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(MasterySpace.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final p in perks)
                  Padding(
                    padding: const EdgeInsets.only(bottom: MasterySpace.md),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: t.accent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(p.$1, color: t.accent),
                        ),
                        const SizedBox(width: MasterySpace.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.$2,
                                style: TextStyle(
                                  color: t.textPrimary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                p.$3,
                                style: TextStyle(
                                  color: t.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: MasterySpace.md),
                if (premium)
                  MasteryCard(
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: t.success),
                        const SizedBox(width: 12),
                        Text(
                          'You have premium',
                          style: TextStyle(
                            color: t.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  )
                else if (!ReleaseConfig.billingEnabled)
                  MasteryCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.schedule, color: t.accent),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${AppInfo.name} Pro is coming soon',
                                style: TextStyle(
                                  color: t.textPrimary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                ReleaseConfig.allCoursesFree
                                    ? 'Until then, every course is fully open and free.'
                                    : 'Until then, every free course is fully open, and paid courses show their first ${FreeTier.freeLessonsPerCourse} lessons.',
                                style: TextStyle(
                                  color: t.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                else ...[
                  const SizedBox(
                    width: double.infinity,
                    child: MasteryButton(label: 'Continue', onPressed: null),
                  ),
                  const SizedBox(height: MasterySpace.md),
                  Text(
                    'Subscriptions renew until cancelled. Manage or cancel in your store account settings.',
                    style: TextStyle(color: t.textSecondary, fontSize: 11),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
