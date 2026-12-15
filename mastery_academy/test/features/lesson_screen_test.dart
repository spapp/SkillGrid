import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mastery_academy/core/data/content_repository.dart';
import 'package:mastery_academy/core/data/preferences.dart';
import 'package:mastery_academy/core/data/progress_store.dart';
import 'package:mastery_academy/core/models/course.dart';
import 'package:mastery_academy/features/lesson/lesson_screen.dart';
import 'package:mastery_ui/mastery_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _course = Course(
  id: 'c1',
  title: 'Course',
  subtitle: '',
  modules: [
    CourseModule(id: 'm1', title: 'M', summary: '', lessons: [
      Lesson(id: 'l1', title: 'Lesson one', minutes: 3, blocks: [TextBlock('Hello **world**')]),
    ]),
  ],
);

void main() {
  testWidgets('Mark complete and bookmark save progress for the lesson', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final container = ProviderContainer(overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      courseProvider('c1').overrideWith((ref) async => _course),
    ]);
    addTearDown(container.dispose);

    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(
        home: MasteryTheme(
          mode: MasteryThemeMode.light,
          child: LessonScreen(courseId: 'c1', lessonId: 'l1'),
        ),
      ),
    ));
    await tester.pump();
    await tester.pump();

    await tester.ensureVisible(find.text('Mark complete'));
    await tester.tap(find.text('Mark complete'));
    await tester.pump();
    expect(container.read(progressProvider).isLessonDone('c1', 'l1'), isTrue);
    expect(find.text('Completed'), findsNWidgets(2));
    expect(container.read(progressProvider).streak(DateTime.now()), 1);

    await tester.tap(find.byTooltip('Bookmark'));
    await tester.pump();
    expect(container.read(progressProvider).isBookmarked('c1', 'l1'), isTrue);
    expect(container.read(progressProvider).lastLessonId, 'l1');
  });
}
