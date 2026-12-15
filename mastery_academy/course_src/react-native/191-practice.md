---
id: rn-practice
title: Practice — 10 React Native drills
level: 3
minutes: 30
module: Part 7: Advanced
---
These drills mirror Flutter and mobile interview loops. Each one is graded: **easy** problems check that you remember the idea, **medium** ones need a small piece of working code, **hard** ones need a design answer you can defend. Try each on paper first, then check it in your Expo project, then read the worked solution. If you get stuck, read only the hint and try again before looking at the answer.

## Problems

1. (Easy) Compare React Native, Flutter and native Android in one table: UI rendering and language.
2. (Easy) Write a `useState` counter for the canteen token number using the functional updater, and explain why it matters.
3. (Easy) Why must text live inside `<Text>` in React Native?
4. (Medium) `FlatList` vs `ScrollView` + `map` for 200 fee rows: which, and why?
5. (Medium) Pass `roll` from Login to Detail without prop drilling — give two approaches.
6. (Easy) List the packages to add a React Navigation 7 native stack to an Expo app.
7. (Medium) Write a controlled `TextInput` for a numeric roll number, and the three props that matter most.
8. (Medium) `res.ok` is false — map status codes to what you show the student.
9. (Medium) Name the release artifact for Google Play and for the App Store, and the version rule for each.
10. (Hard) Viva: how does JavaScript talk to native code, what was the bottleneck of the old bridge, and what does the New Architecture change?

## Hints

| # | Hint |
|---|---|
| 1 | Who draws the pixels: the OS widgets or the framework's own engine? |
| 2 | Two quick taps can run before React re-renders. |
| 3 | There is no DOM; raw strings have no native view to live in. |
| 4 | FlatList recycles and renders only what is near the screen. |
| 5 | Route params, or Context / a global store. |
| 6 | Use `npx expo install` for packages with native code. |
| 7 | value, onChangeText, keyboardType |
| 8 | 401, 404, 5xx, and the network failing before any status. |
| 9 | Bundle vs package; integer vs string build numbers. |
| 10 | JSON messages across an async queue vs direct calls through JSI. |

## Solutions

**1.** React Native renders **real platform views** (UIView, android.view.View) driven by JavaScript or TypeScript. Flutter draws every pixel with its own engine (Impeller) from Dart widgets. Native Android uses Kotlin with Jetpack Compose or XML views. Shared code: RN and Flutter yes, native no.

| | UI | Language |
|---|---|---|
| React Native | Native views | JavaScript / TypeScript |
| Flutter | Own engine draws widgets | Dart |
| Native Android | Compose / Views | Kotlin |

**2.** `setCount((c) => c + 1)` reads the latest value, so two taps before a re-render give +2. `setCount(count + 1)` twice uses the same stale `count` and gives +1. Simulated in plain JS:

```javascript
let state = 5;
const queue = [];
const setState = (next) => queue.push(next);
const render = () => {
  for (const next of queue) state = typeof next === "function" ? next(state) : next;
  queue.length = 0;
};
const count = state;
setState(count + 1);
setState(count + 1);
render();
console.log("stale updates:", state);
setState((c) => c + 1);
setState((c) => c + 1);
render();
console.log("functional updates:", state);
```

```output
stale updates: 6
functional updates: 8
```

**3.** React Native has no DOM. Each component maps to a native view, and only `<Text>` maps to a native text view that can measure and draw strings. A bare string inside `<View>` throws "Text strings must be rendered within a `<Text>` component".

**4.** `FlatList`. It is virtualized: it renders a window of rows near the screen and unmounts far ones, so memory and first render stay small. `ScrollView` + `map` mounts all 200 rows at once. Add `keyExtractor` and, for very long lists, consider FlashList.

**5.** (a) Route params: `navigation.navigate("Detail", { roll })` and read `useRoute().params.roll` — best when the value belongs to that screen. (b) A `RollContext` provider at the root (or a store such as Zustand) — best when many screens need the logged-in roll.

```javascript
// nocheck
import { createContext, useContext, useState } from "react";
import { Text } from "react-native";

const RollContext = createContext(null);

export function RollProvider({ children }) {
  const [roll, setRoll] = useState("");
  return <RollContext value={{ roll, setRoll }}>{children}</RollContext>;
}

export function useRoll() {
  const value = useContext(RollContext);
  if (!value) throw new Error("useRoll must be used inside RollProvider");
  return value;
}

export default function RollBadge() {
  const { roll } = useRoll();
  return <Text>Roll {roll}</Text>;
}
```

React 19 lets you render `<RollContext>` directly as the provider.

**6.** `npx expo install @react-navigation/native @react-navigation/native-stack react-native-screens react-native-safe-area-context`. Expo projects already include the native setup; `expo install` picks versions that match your SDK.

**7.** `value`, `onChangeText` and `keyboardType="number-pad"`; add `maxLength` and filter non-digits.

```javascript
// nocheck
import { useState } from "react";
import { StyleSheet, Text, TextInput, View } from "react-native";

export default function RollInput() {
  const [roll, setRoll] = useState("");
  return (
    <View style={styles.box}>
      <Text>Roll number</Text>
      <TextInput
        accessibilityLabel="Roll number"
        value={roll}
        onChangeText={(t) => setRoll(t.replace(/[^0-9]/g, ""))}
        keyboardType="number-pad"
        maxLength={6}
        style={styles.input}
      />
    </View>
  );
}

const styles = StyleSheet.create({
  box: { padding: 16, gap: 8 },
  input: { borderWidth: 1, borderColor: "#ccc", borderRadius: 8, padding: 12, fontSize: 18 },
});
```

**8.** Map the status to a message and an action; a thrown `fetch` (no status) means the network failed.

```javascript
function hint(status) {
  if (status === undefined) return "offline - showing saved data";
  if (status === 401) return "login";
  if (status === 404) return "not found";
  if (status >= 500) return "retry";
  return "ok";
}
console.log(hint(404));
for (const s of [401, 503, undefined]) console.log(s, "->", hint(s));
```

```output
not found
401 -> login
503 -> retry
undefined -> offline - showing saved data
```

**9.** Google Play: an `.aab` (Android App Bundle); `versionCode` is an integer that must increase every upload. App Store: an `.ipa` uploaded to App Store Connect (tested through TestFlight); the build number must be unique and higher than the last build for that version.

**10.** In the old architecture JavaScript and native talked through the **bridge**: every call was serialized to JSON, queued and handled asynchronously, so heavy traffic (fast scrolling, gestures) stalled. The New Architecture, default since 0.76, uses **JSI** so JavaScript holds direct references to native objects: **Turbo Modules** load lazily and can be called synchronously, **Fabric** renders with a C++ core and supports concurrent React features, and **codegen** checks types between the two sides.

| | Old bridge | New Architecture |
|---|---|---|
| Call style | Async JSON messages | Direct calls via JSI |
| Native modules | All loaded at startup | Turbo Modules, lazy |
| Renderer | Old renderer | Fabric |

## The common mistake

Reading the solution before trying. Interviewers ask follow-ups, and only answers you built yourself survive them. Mark each problem as solved alone, solved with hint, or read the answer, and redo the last group after two days.

> tip: Link each answer to a file in your **SunriseFees** project — interviewers like concrete project references more than definitions.

> warn: Do not memorise New Architecture internals you cannot draw — a clear diagram of JS, JSI, Turbo Modules and Fabric is enough for most interviews.

?? FlatList for 200 rows? | ScrollView only | Virtualized list* | WebView | FlatList renders only rows near the viewport.
?? Bridge bottleneck? | CSS | Serialization JS/native* | DNS | The old bridge sent async JSON messages; JSI in the New Architecture removes that cost.
?? Which updater is safe for two quick taps? | setCount(count + 1) | setCount((c) => c + 1)* | count++ | The functional form always reads the latest queued value.

Q: One thing to demo live in placement?
A: The fee list with pull-to-refresh and an error state — it shows fetch, lists and loading, error and empty handling in one screen.
T: Practice
Q: Explain the React Native New Architecture in one minute.
A: JSI replaces the async JSON bridge so JavaScript calls native code directly; Turbo Modules load lazily with typed specs from codegen; Fabric is the new renderer with a C++ core that supports concurrent React; it is the default since React Native 0.76.
T: Practice
