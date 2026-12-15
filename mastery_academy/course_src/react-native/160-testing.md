---
id: rn-testing
title: Testing with Jest
level: 3
minutes: 14
module: Part 7: Advanced
---
Exams and interviews ask how you **verify** fee math without tapping every screen by hand. Tests let you change code on the night before submission without fear. In React Native, **Jest** runs **unit tests** in Node, **React Native Testing Library** (RNTL) renders components and simulates taps, and **Maestro** or **Detox** drive the real app end to end.

## How the layers fit

1. Keep logic in plain modules (`src/lib/fees.js`): totals, validators, status text. These are the cheapest and fastest tests.
2. Test components the way a user sees them: find by visible text or role, press, then assert what appears. Do not test internal state.
3. Mock only the edges: network (`fetch`), navigation, storage. Feed them realistic JSON fixtures.
4. Keep a few end-to-end flows (login, view fees, refresh) running on CI against a release-like build.

Expo projects use the `jest-expo` preset; bare projects use the `react-native` preset. With React 19, use RNTL 14, which drops the deprecated `react-test-renderer` for the new `test-renderer` package and makes `render` and `fireEvent` async. RNTL 13 still uses `react-test-renderer`.

## Pure functions first

```javascript
function feeTotal(lines) {
  return lines.reduce((sum, row) => sum + row.amount, 0);
}
function formatDue(total, paid) {
  const due = total - paid;
  return due <= 0 ? "clear" : `due ${due}`;
}
const total = feeTotal([{ amount: 5000 }, { amount: 3500 }]);
console.log(formatDue(total, 8000));
console.log(feeTotal([{ amount: 500 }, { amount: 750 }]));
```

```output
due 500
1250
```

## What `test` and `expect` really do

Jest gives you `test`, `expect` and matchers. A tiny version shows the idea — a test is a function that throws when an expectation fails:

```javascript
function expect(actual) {
  return {
    toBe(expected) {
      if (actual !== expected) throw new Error(`expected ${expected}, got ${actual}`);
    },
  };
}
function test(name, fn) {
  try {
    fn();
    console.log("PASS", name);
  } catch (e) {
    console.log("FAIL", name, "-", e.message);
  }
}
const formatDue = (total, paid) => (total - paid <= 0 ? "clear" : `due ${total - paid}`);
test("fully paid is clear", () => expect(formatDue(10000, 10000)).toBe("clear"));
test("overpaid is clear", () => expect(formatDue(10000, 12000)).toBe("clear"));
test("partial shows due", () => expect(formatDue(10000, 9000)).toBe("due 100"));
```

```output
PASS fully paid is clear
PASS overpaid is clear
FAIL partial shows due - expected due 100, got due 1000
```

The failing test caught a wrong expectation — tests check your thinking as well as your code.

## A component test with RNTL

```javascript
// nocheck
import { useState } from "react";
import { Pressable, Text, View } from "react-native";
import { render, screen, fireEvent } from "@testing-library/react-native";

function PayButton({ due }) {
  const [paid, setPaid] = useState(false);
  if (due === 0 || paid) return <Text>All fees clear</Text>;
  return (
    <View>
      <Text>Due Rs {due}</Text>
      <Pressable accessibilityRole="button" onPress={() => setPaid(true)}>
        <Text>Pay now</Text>
      </Pressable>
    </View>
  );
}

test("pressing Pay now shows clear", async () => {
  await render(<PayButton due={1200} />);
  expect(screen.getByText("Due Rs 1200")).toBeOnTheScreen();
  await fireEvent.press(screen.getByRole("button", { name: "Pay now" }));
  expect(screen.getByText("All fees clear")).toBeOnTheScreen();
});

export default PayButton;
```

| Layer | Tool | React Native | Flutter equivalent |
|---|---|---|---|
| Fee math, validators | Unit | Jest | `test` package |
| Button shows "Pay now" | Component | RNTL | `testWidgets` |
| Login, home, pay | End to end | Maestro / Detox | `integration_test` |

## The common mistake

Querying by `testID` everywhere or asserting on component state. Such tests pass while the visible label is wrong. Spot it when a test file never mentions any text a student would read; prefer `getByRole` and `getByText`.

> tip: Keep fee math in `src/lib/fees.js` and import it into screens — the same habit as keeping logic out of widgets in Flutter.

> warn: Tests that mock everything can pass while production fails — keep at least one **integration** test that uses real JSON fixtures from the API.

?? Jest runs without emulator? | No | Yes for pure JS* | Only on CI Mac | Jest runs in Node; RNTL renders components without a device.
?? Why extract feeTotal? | Smaller APK | Test without native UI* | Faster Metro | Pure functions are trivial to unit test.
?? Best RNTL query for a button? | getByTestId | getByRole with its name* | Component state | Role and visible name match how users and screen readers find it.

Q: What is a mock?
A: A fake implementation of fetch, navigation or storage so a test controls the responses and avoids real side effects.
T: Testing
Q: How would you test a fee screen that loads data from an API?
A: Unit-test the parsing and totals as pure functions; in an RNTL test mock fetch with a fixture, render the screen, wait with findByText for the loaded rows, then test the error path with a failing mock; cover the real flow with one Maestro test.
T: Testing
