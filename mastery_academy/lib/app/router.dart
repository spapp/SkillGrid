import 'package:go_router/go_router.dart';

import '../features/course/course_screen.dart';
import '../features/learn/learn_screen.dart';
import '../features/lesson/lesson_screen.dart';
import '../features/practice/flashcards_screen.dart';
import '../features/premium/paywall_screen.dart';
import '../features/practice/practice_screen.dart';
import '../features/practice/questions_screen.dart';
import '../features/search/search_screen.dart';
import 'splash_screen.dart';
import 'shell.dart';

/// One route table, ids only. Mirrors the iOS `Route` enum; gives the PWA real URLs.
/// Tabs keep their own navigation stack; course, lesson and practice screens open on top of the tab bar.
final router = GoRouter(
  initialLocation: '/splash',
  routes: [
  GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
  StatefulShellRoute.indexedStack(
    builder: (_, _, shell) => AppShell(shell: shell),
    branches: [
      StatefulShellBranch(routes: [GoRoute(path: '/', builder: (_, _) => const LearnScreen())]),
      StatefulShellBranch(routes: [GoRoute(path: '/practice', builder: (_, _) => const PracticeScreen())]),
      StatefulShellBranch(routes: [GoRoute(path: '/search', builder: (_, _) => const SearchScreen())]),
    ],
  ),
  GoRoute(path: '/premium', builder: (_, _) => const PaywallScreen()),
  GoRoute(path: '/course/:id', builder: (_, s) => CourseScreen(courseId: s.pathParameters['id']!)),
  GoRoute(path: '/course/:id/questions', builder: (_, s) => QuestionsScreen(courseId: s.pathParameters['id']!)),
  GoRoute(path: '/course/:id/flashcards', builder: (_, s) => FlashcardsScreen(courseId: s.pathParameters['id']!)),
  GoRoute(
    path: '/course/:id/lesson/:lessonId',
    builder: (_, s) => LessonScreen(courseId: s.pathParameters['id']!, lessonId: s.pathParameters['lessonId']!),
  ),
],
);
