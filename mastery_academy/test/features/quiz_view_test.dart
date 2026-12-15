import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mastery_academy/core/models/course.dart';
import 'package:mastery_academy/features/lesson/quiz_view.dart';
import 'package:mastery_ui/mastery_ui.dart';

void main() {
  testWidgets('quiz counts correct answers and reports the score once finished', (tester) async {
    int? gotScore, gotTotal;
    await tester.pumpWidget(MaterialApp(
      home: MasteryTheme(
        mode: MasteryThemeMode.light,
        child: Scaffold(
          body: SingleChildScrollView(
            child: QuizView(
              questions: const [
                QuizQuestion(q: 'First?', options: ['no', 'yes'], answer: 1, why: 'because'),
                QuizQuestion(q: 'Second?', options: ['yes', 'no'], answer: 0, why: ''),
              ],
              onFinish: (s, t) {
                gotScore = s;
                gotTotal = t;
              },
            ),
          ),
        ),
      ),
    ));

    await tester.tap(find.text('yes'));
    await tester.pump();
    expect(find.text('because'), findsOneWidget);
    await tester.tap(find.text('Next question'));
    await tester.pump();
    await tester.tap(find.text('no')); // wrong on purpose
    await tester.pump();
    await tester.tap(find.text('See result'));
    await tester.pump();

    expect(find.text('1 of 2 correct'), findsOneWidget);
    expect((gotScore, gotTotal), (1, 2));
  });
}
