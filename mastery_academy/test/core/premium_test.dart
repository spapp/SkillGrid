import 'package:flutter_test/flutter_test.dart';
import 'package:mastery_academy/core/models/catalog.dart';
import 'package:mastery_academy/core/models/level.dart';
import 'package:mastery_academy/core/premium/premium.dart';

void main() {
  test('free users get the first lessons of each paid course, premium gets all', () {
    for (var i = 0; i < FreeTier.freeLessonsPerCourse; i++) {
      expect(lessonUnlocked(premium: false, courseFree: false, lessonIndex: i), isTrue);
    }
    expect(lessonUnlocked(premium: false, courseFree: false, lessonIndex: FreeTier.freeLessonsPerCourse), isFalse);
    expect(lessonUnlocked(premium: true, courseFree: false, lessonIndex: 500), isTrue);
  });

  test('free courses stay unlocked without premium', () {
    expect(lessonUnlocked(premium: false, courseFree: true, lessonIndex: 99), isTrue);
    expect(cardUnlocked(premium: false, courseFree: true, cardIndex: 500), isTrue);
  });

  test('catalog parses free flag', () {
    final cat = Catalog.fromJson({
      'courses': [
        {
          'id': 'basics',
          'title': 'T',
          'free': true,
          'group': Catalog.freeStudentsGroup,
          'lessonCount': 1,
          'questionCount': 0,
          'quizCount': 0,
          'minutes': 1,
        },
        {'id': 'swiftui', 'title': 'S', 'group': 'Mobile', 'lessonCount': 1, 'questionCount': 0, 'quizCount': 0, 'minutes': 1},
      ],
    });
    expect(cat.courses[0].free, isTrue);
    expect(cat.courses[1].free, isFalse);
    expect(cat.byGroup.keys.first, Catalog.freeStudentsGroup);
  });

  test('level tiers map and unknown tiers fall back to beginner', () {
    expect(Level.fromTier(1), Level.beginner);
    expect(Level.fromTier(2), Level.intermediate);
    expect(Level.fromTier(3), Level.advanced);
    expect(Level.fromTier(9), Level.beginner);
    expect(Level.fromTier(null), Level.beginner);
  });
}