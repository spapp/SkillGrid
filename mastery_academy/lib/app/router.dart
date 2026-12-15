import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../features/course/course_screen.dart';
import '../features/learn/learn_screen.dart';
import '../features/lesson/lesson_screen.dart';
import '../features/notes/notes_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/practice/flashcards_screen.dart';
import '../features/premium/paywall_screen.dart';
import '../features/practice/practice_screen.dart';
import '../features/practice/questions_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/practice/quick_quiz_screen.dart';
import '../features/search/search_screen.dart';
import 'splash_screen.dart';
import 'shell.dart';

/// Gentle fade + rise used for every pushed screen and for splash -> Learn.
/// Honours the platform "reduce motion" setting by collapsing to a plain fade.
CustomTransitionPage<void> _fade(GoRouterState state, Widget child) => CustomTransitionPage<void>(
      key: state.pageKey,
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 240),
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);
        final reduce = MediaQuery.disableAnimationsOf(context);
        if (reduce) return FadeTransition(opacity: curved, child: child);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 0.03), end: Offset.zero).animate(curved),
            child: child,
          ),
        );
      },
    );

/// One route table, ids only. Mirrors the iOS `Route` enum; gives the PWA real URLs.
/// Tabs keep their own navigation stack; course, lesson and practice screens open on top of the tab bar.
final router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
    GoRoute(path: '/welcome', pageBuilder: (_, s) => _fade(s, const OnboardingScreen())),
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => AppShell(shell: shell),
      branches: [
        StatefulShellBranch(routes: [GoRoute(path: '/', pageBuilder: (_, s) => _fade(s, const LearnScreen()))]),
        StatefulShellBranch(routes: [GoRoute(path: '/practice', builder: (_, _) => const PracticeScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: '/search', builder: (_, _) => const SearchScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: '/profile', builder: (_, _) => const ProfileScreen())]),
      ],
    ),
    GoRoute(path: '/premium', pageBuilder: (_, s) => _fade(s, const PaywallScreen())),
    GoRoute(path: '/course/:id', pageBuilder: (_, s) => _fade(s, CourseScreen(courseId: s.pathParameters['id']!))),
    GoRoute(path: '/course/:id/questions', pageBuilder: (_, s) => _fade(s, QuestionsScreen(courseId: s.pathParameters['id']!))),
    GoRoute(path: '/course/:id/notes', pageBuilder: (_, s) => _fade(s, NotesScreen(courseId: s.pathParameters['id']!))),
    GoRoute(path: '/course/:id/quiz', pageBuilder: (_, s) => _fade(s, QuickQuizScreen(courseId: s.pathParameters['id']!))),
    GoRoute(path: '/course/:id/flashcards', pageBuilder: (_, s) => _fade(s, FlashcardsScreen(courseId: s.pathParameters['id']!))),
    GoRoute(
      path: '/course/:id/lesson/:lessonId',
      pageBuilder: (_, s) => _fade(s, LessonScreen(courseId: s.pathParameters['id']!, lessonId: s.pathParameters['lessonId']!)),
    ),
  ],
);
