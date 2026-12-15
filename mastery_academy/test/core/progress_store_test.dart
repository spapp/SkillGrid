import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mastery_academy/core/data/preferences.dart';
import 'package:mastery_academy/core/data/progress_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> make() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  return ProviderContainer(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)]);
}

void main() {
  test('done and bookmark persist and streak counts consecutive days', () async {
    final c = await make();
    final store = c.read(progressProvider.notifier);
    var today = DateTime(2026, 12, 9);
    store.now = () => today;
    store.setLessonDone('flutter', 'a', true);
    today = DateTime(2026, 12, 10);
    store.setLessonDone('flutter', 'b', true);
    store.toggleBookmark('flutter', 'b');

    final s = c.read(progressProvider);
    expect(s.isLessonDone('flutter', 'a'), isTrue);
    expect(s.isBookmarked('flutter', 'b'), isTrue);
    expect(s.streak(DateTime(2026, 12, 10)), 2);
    expect(s.streak(DateTime(2026, 12, 13)), 0);

    final again = ProviderContainer(overrides: [sharedPreferencesProvider.overrideWithValue(c.read(sharedPreferencesProvider))]);
    expect(again.read(progressProvider).isLessonDone('flutter', 'b'), isTrue);
  });
}
