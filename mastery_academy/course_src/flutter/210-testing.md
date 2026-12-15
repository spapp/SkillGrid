---
id: fl-testing
title: Testing: unit, widget and integration
level: 3
minutes: 12
module: Part 7: Advanced
---
Tests are what let you change code without fear.

| Kind | Tests | Speed | Needs a device |
|---|---|---|---|
| Unit | Pure Dart: models, rules, repositories | Milliseconds | No |
| Widget | One widget or screen, with a fake tree | Fast | No |
| Integration | The whole app on a device or emulator | Slow | Yes |
| Golden | A screenshot compared with a saved image | Fast | No |

Most of your tests should be unit and widget tests.

## A unit test

```dart
import 'package:flutter_test/flutter_test.dart';

int streak(Set<String> days, DateTime today) {
  var day = DateTime(today.year, today.month, today.day);
  var n = 0;
  String key(DateTime d) => '${d.year}-${d.month}-${d.day}';
  while (days.contains(key(day))) {
    n++;
    day = day.subtract(const Duration(days: 1));
  }
  return n;
}

void main() {
  test('counts consecutive days ending today', () {
    final days = {'2026-12-9', '2026-12-10'};
    expect(streak(days, DateTime(2026, 12, 10)), 2);
    expect(streak(days, DateTime(2026, 12, 13)), 0);
  });
}
```

## A widget test

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class Toggle extends StatefulWidget {
  const Toggle({super.key});

  @override
  State<Toggle> createState() => _ToggleState();
}

class _ToggleState extends State<Toggle> {
  bool on = false;

  @override
  Widget build(BuildContext context) => TextButton(
        onPressed: () => setState(() => on = !on),
        child: Text(on ? 'On' : 'Off'),
      );
}

void main() {
  testWidgets('tapping flips the label', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Toggle()));
    expect(find.text('Off'), findsOneWidget);
    await tester.tap(find.byType(TextButton));
    await tester.pump();
    expect(find.text('On'), findsOneWidget);
  });
}
```

## Testing with Riverpod

Create a `ProviderContainer` with `overrides` to swap a real repository for a fake, then read or tap and assert. Because providers do not depend on `BuildContext`, most logic can be tested without widgets at all.

## Habits that pay off

- Test **behaviour**, not implementation: what the user sees and gets.
- Inject the clock (`DateTime Function() now`) so time-based rules are testable.
- Fake the network with a custom Dio adapter instead of calling a real server.
- Run `flutter analyze` and the tests in CI on every pull request.

?? Which tests should there be the most of? | Integration tests | Unit and widget tests* | Manual tests | They are fast and do not need a device.
?? How do you test code that depends on the current time? | Wait for midnight | Inject the clock as a parameter* | Skip it | Passing `now` in lets a test choose any date.

Q: How do you test a screen that loads data from a server?
A: Override the repository or HTTP client provider with a fake that returns known data, pump the widget, wait for the async state to settle, and assert on what is shown for loading, success and error. No real network is involved, so the test is fast and deterministic.
T: Testing
