---
id: rn-usestate
title: useState — local UI state
level: 1
minutes: 14
module: Part 2: Components and hooks
---
Screens need memory: what the user typed, whether a modal is open, which semester tab is selected. **useState** stores that memory between renders and tells React to **re-render** when it changes. Get this hook right and most “button does nothing” bugs disappear.

## Why a plain variable is not enough

A component function runs again on every render, so a local `let` is reset each time, and changing it never tells React to redraw:

```javascript
let count = 0;
function bump() {
  count += 1;
}
bump();
bump();
console.log(`plain count ${count}`);
```

```output
plain count 2
```

The variable changed, but nothing on screen would. React needs a value it *owns* and a setter it *hears*.

## How useState works, step by step

1. `const [roll, setRoll] = useState("")` — on the first render React stores `""` and returns it with a setter.
2. A handler calls `setRoll("101")`. React schedules a re-render; the variable `roll` in the current run does **not** change.
3. React calls your component again; this time `useState` returns `"101"`.
4. If the new value is identical (`Object.is`) to the old one, React can skip the re-render.

Several setter calls in one event are **batched** into one render (React 18+ does this everywhere, including timeouts and promises). That is why the functional updater matters:

```javascript
// A tiny model of React's update queue
function runUpdates(start, updates) {
  return updates.reduce((value, u) => (typeof u === "function" ? u(value) : u), start);
}
const count = 0;
console.log(runUpdates(0, [count + 1, count + 1, count + 1]));
console.log(runUpdates(0, [(c) => c + 1, (c) => c + 1, (c) => c + 1]));
```

```output
1
3
```

Passing `count + 1` three times queues the same value three times. Passing `(c) => c + 1` reads the latest queued value each time.

## A controlled roll-number field

```javascript
function clampRoll(text) {
  const digits = text.replace(/\D/g, "").slice(0, 6);
  return digits;
}
console.log(clampRoll("a10b1c23"));
```

```output
10123
```

```javascript
// nocheck
// RollEntry.jsx
import { useState } from "react";
import { Pressable, StyleSheet, Text, TextInput, View } from "react-native";

function clampRoll(text) {
  return text.replace(/\D/g, "").slice(0, 6);
}

export default function RollEntry() {
  const [roll, setRoll] = useState("");
  const [attempts, setAttempts] = useState(0);
  const valid = roll.length === 6;

  return (
    <View style={styles.screen}>
      <TextInput
        value={roll}
        onChangeText={(text) => setRoll(clampRoll(text))}
        keyboardType="number-pad"
        placeholder="6-digit roll number"
        style={styles.input}
      />
      <Pressable
        disabled={!valid}
        onPress={() => setAttempts((a) => a + 1)}
        style={[styles.btn, !valid && styles.btnOff]}
      >
        <Text style={styles.btnText}>Check fees</Text>
      </Pressable>
      <Text>Checked {attempts} time(s)</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { padding: 16, gap: 12 },
  input: { borderWidth: 1, borderColor: "#ccc", borderRadius: 6, padding: 10 },
  btn: { backgroundColor: "#2f9e44", padding: 12, borderRadius: 6, alignItems: "center" },
  btnOff: { opacity: 0.4 },
  btnText: { color: "white", fontWeight: "600" },
});
```

`value` + `onChangeText` makes this a **controlled** input: state is the single source of truth, and `valid` is **derived** during render rather than stored in a second state.

## useState vs Flutter

| Idea | React Native | Flutter |
|---|---|---|
| Local state | `useState` | `StatefulWidget` + `setState` |
| Trigger redraw | Call the setter | Call `setState(() {...})` |
| Stays between rebuilds | Hook slot, by call order | The `State` object |

| State mistake | Symptom | Fix |
|---|---|---|
| `state.push(x)` | UI unchanged | `[...state, x]` |
| Same object mutated | No re-render | New object `{ ...s, name }` |
| Reading state right after the setter | Old value printed | Use the new value you computed, or an effect |
| Storing what can be computed | Values drift apart | Derive it in render |

> tip: Name state after user meaning: `roll`, `dueAmount`, `loading` — not `data1`. Pass a function to `useState(() => expensiveInit())` when the first value is costly to compute.

> warn: Do not call a setter directly in the component body — it triggers a render, which calls the setter again: “Too many re-renders”. Call setters in handlers or effects. Also call hooks only at the top level, never inside `if` or loops; React matches state to hooks by call order.

?? useState returns? | One number | Value + setter function* | Redux store | An array pair you destructure.
?? setCount(c => c + 1) helps with? | Styling | Batched updates* | Navigation | Each update reads the latest queued value.
?? After setRoll("101") in a handler, roll on the next line is? | "101" | Still the old value* | undefined | State updates show up on the next render.

Q: useState vs useRef for a timer id?
A: `useRef` holds a mutable value that survives renders without causing one; store the interval id there. Keep the displayed seconds in `useState`, because changing them must redraw the screen.
T: State

Q: Why must hooks not be called inside conditions?
A: React stores hook values in a list per component and matches them by call order. A hook inside an `if` changes that order between renders, so state ends up attached to the wrong hook.
T: State
