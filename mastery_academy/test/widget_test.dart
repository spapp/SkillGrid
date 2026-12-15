import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mastery_academy/app/app.dart';
import 'package:mastery_academy/core/data/preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Learn screen lists courses from the bundled catalog', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const MasteryApp(),
    ));
    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pumpAndSettle();
    expect(find.text('SkillGrid'), findsOneWidget); // hero
    expect(find.text('Learn'), findsOneWidget); // tab label
    expect(find.text('Practice'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Free for students'), findsOneWidget); // free group first
    await tester.scrollUntilVisible(find.text('Flutter'), 300, scrollable: find.byType(Scrollable).first);
    expect(find.text('Flutter'), findsWidgets);
  });
}
