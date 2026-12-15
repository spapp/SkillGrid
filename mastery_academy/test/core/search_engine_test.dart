import 'package:flutter_test/flutter_test.dart';
import 'package:mastery_academy/core/models/course.dart';
import 'package:mastery_academy/core/search/search_engine.dart';

const _course = Course(
  id: 'c',
  title: 'Course',
  subtitle: '',
  modules: [
    CourseModule(id: 'm', title: 'Concurrency', summary: '', lessons: [
      Lesson(id: 'a', title: 'Actors', minutes: 1, blocks: [TextBlock('Isolation for `mutable` state')]),
      Lesson(id: 'b', title: 'Tasks', minutes: 1, blocks: [TextBlock('Run work with actors in a group')]),
    ]),
  ],
  questions: [QAItem(id: 'q1', topic: 'Swift', q: 'What is an actor?', a: 'A reference type that isolates state.')],
);

void main() {
  final engine = SearchEngine()..add(_course);

  test('title match ranks above body match', () {
    final hits = engine.search('actors');
    expect(hits.first.itemId, 'a');
    expect(hits.map((h) => h.itemId), contains('b'));
  });

  test('every word must match and marks are ignored', () {
    expect(engine.search('mutable state').map((h) => h.itemId), ['a']);
    expect(engine.search('actor zzz'), isEmpty);
  });

  test('questions are searchable and carry their kind', () {
    final hit = engine.search('isolates').single;
    expect(hit.kind, SearchKind.question);
    expect(hit.itemId, 'q1');
  });

  test('empty query gives nothing', () => expect(engine.search('  '), isEmpty));
}
