import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mastery_ui/mastery_ui.dart';

import '../../core/data/app_flags.dart';
import '../../core/data/content_repository.dart';

class _Slide {
  const _Slide(this.icon, this.title, this.body);
  final IconData icon;
  final String title;
  final String body;
}

List<_Slide> _slidesFor(int courses, int lessons) => [
  _Slide(
    Icons.school_rounded,
    courses == 0
        ? 'Courses for every level'
        : '$courses courses, $lessons lessons',
    'Learn to code your way — from programming basics to AI engineering. Every course is free and works fully offline.',
  ),
  _Slide(
    Icons.tune_rounded,
    'Pick your level',
    'Beginner, intermediate or advanced. Filter any course to match exactly where you are right now.',
  ),
  _Slide(
    Icons.checklist_rounded,
    'Practice makes it stick',
    'Flashcards, interview questions and quizzes on every topic. Study anywhere, anytime, no account needed.',
  ),
];

/// First-run tutorial. Shown once (gated by [AppFlags.onboardingSeen]); routes to Learn when finished.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;
  List<_Slide> _slides = _slidesFor(0, 0);

  Future<void> _finish() async {
    await ref.read(appFlagsProvider).setOnboardingSeen();
    if (mounted) context.go('/');
  }

  void _next() {
    if (_index >= _slides.length - 1) {
      _finish();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = MasteryTheme.of(context);
    final catalog = ref.watch(catalogProvider).value;
    if (catalog != null) {
      _slides = _slidesFor(
        catalog.courses.length,
        catalog.courses.fold<int>(0, (a, c) => a + c.lessonCount),
      );
    }
    final last = _index == _slides.length - 1;
    final dark =
        ThemeData.estimateBrightnessForColor(t.background) == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: t.background,
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.all(MasterySpace.md),
                  child: TextButton(
                    onPressed: _finish,
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        color: t.textSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemCount: _slides.length,
                  itemBuilder: (_, i) {
                    final s = _slides[i];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: MasterySpace.xl,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 112,
                            height: 112,
                            decoration: BoxDecoration(
                              color: t.accent.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(s.icon, size: 54, color: t.accent),
                          ),
                          const SizedBox(height: MasterySpace.xl),
                          Text(
                            s.title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: t.textPrimary,
                              fontSize: 26,
                              height: 1.15,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.4,
                            ),
                          ),
                          const SizedBox(height: MasterySpace.md),
                          Text(
                            s.body,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: t.textSecondary,
                              fontSize: 15,
                              height: 1.45,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < _slides.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: i == _index ? 22 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == _index ? t.accent : t.border,
                        borderRadius: BorderRadius.circular(MasteryRadius.pill),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: MasterySpace.xl),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  MasterySpace.xl,
                  0,
                  MasterySpace.xl,
                  MasterySpace.xl,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: _next,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: MasterySpace.lg,
                      ),
                      decoration: BoxDecoration(
                        color: t.accent,
                        borderRadius: BorderRadius.circular(MasteryRadius.lg),
                      ),
                      child: Center(
                        child: Text(
                          last ? 'Get started' : 'Next',
                          style: TextStyle(
                            color: t.onAccent,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
