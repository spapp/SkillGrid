---
id: rn-components-jsx
title: Components and JSX
level: 1
minutes: 13
module: Part 2: Components and hooks
---
A screen in React Native is built from **components** — plain functions that return **JSX**. Splitting a fee screen into small components (header, fee row, pay bar) is what makes it testable and reusable, exactly like splitting a Flutter screen into widgets.

## What JSX really is

JSX looks like HTML but is just JavaScript syntax. Babel compiles it, before the app runs, into function calls. With the modern JSX transform (React 17 and later) `<Text>Hi</Text>` becomes roughly `jsx(Text, { children: "Hi" })`, imported automatically from `react/jsx-runtime` — that is why you no longer need `import React` at the top of every file. Each call returns a plain object (an **element**) describing what to show.

```javascript
// What a JSX element boils down to: a plain description object
function jsx(type, props) {
  return { type, props };
}
const el = jsx("Text", { children: "Fee due: Rs 4500" });
console.log(el.type, "->", el.props.children);
```

```output
Text -> Fee due: Rs 4500
```

## Core building blocks

| RN component | Role | Web analogue | Flutter analogue |
|---|---|---|---|
| `View` | Layout container | `div` | `Container` / `Column` |
| `Text` | All visible text | `span` / `p` | `Text` |
| `Image` | Bitmaps with `uri` or `require()` | `img` | `Image` |
| `Pressable` | Touches with feedback | `button` | `InkWell` / `GestureDetector` |
| `ScrollView` | Scroll a short, fixed set of children | overflow scroll | `SingleChildScrollView` |
| `TextInput` | Keyboard entry | `input` | `TextField` |

## A minimal fee banner

```javascript
// nocheck
// FeeBanner.jsx
import { StyleSheet, Text, View } from "react-native";

export function FeeBanner({ name, due }) {
  return (
    <View style={styles.box}>
      <Text style={styles.title}>Fee reminder</Text>
      <Text>{name}, please pay Rs {due} before the deadline.</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  box: { padding: 16, backgroundColor: "#fff3bf", borderRadius: 8 },
  title: { fontWeight: "600", marginBottom: 4 },
});
```

Curly braces `{ }` switch from JSX back to JavaScript: `{name}` inserts a value, `style={styles.box}` passes an object.

## Composing components into a screen

```javascript
// nocheck
// FeeScreen.jsx
import { ScrollView, StyleSheet, Text, View } from "react-native";
import { FeeBanner } from "./FeeBanner";

function FeeHead({ label, amount }) {
  return (
    <View style={styles.row}>
      <Text>{label}</Text>
      <Text>Rs {amount}</Text>
    </View>
  );
}

export default function FeeScreen() {
  const heads = [
    { id: "tuition", label: "Tuition", amount: 45000 },
    { id: "hostel", label: "Hostel", amount: 18000 },
  ];
  const hasDue = heads.length > 0;
  return (
    <ScrollView contentContainerStyle={styles.screen}>
      {hasDue && <FeeBanner name="Ravi" due={63000} />}
      {heads.map((h) => (
        <FeeHead key={h.id} label={h.label} amount={h.amount} />
      ))}
    </ScrollView>
  );
}

const styles = StyleSheet.create({
  screen: { padding: 16, gap: 8 },
  row: { flexDirection: "row", justifyContent: "space-between" },
});
```

Two patterns appear here: `cond && <X />` for conditional UI, and `array.map(...)` with a stable `key` for repeated rows. Long lists use `FlatList` instead (later lesson).

## Rules that trip up beginners

1. **Every string users read must be inside `<Text>`.** A bare string inside a `View` throws “Text strings must be rendered within a <Text> component.”
2. **One root** per return — wrap siblings in `View` or a fragment `<>...</>`.
3. **Component names start with a capital letter** — `feeRow` is treated as a built-in tag and fails.
4. **`{count && <X />}` with `count = 0`** renders the number `0` as a bare string and crashes on RN. Use `count > 0 && ...`.

> tip: Write every component as a function (`export default function FeeScreen() { ... }`). Class components still run but are legacy; hooks only work in functions.

> warn: Do not copy web CSS into `style={{ }}` — many properties differ (`flexDirection` defaults to column, no `display: grid`, no CSS units like `px` or `rem`). Use the RN style docs for each property.

?? Text must wrap strings because? | Android law | RN requires Text for any rendered string* | Performance only | Native text views are the only place strings can render.
?? View is primarily for? | Networking | Layout grouping* | Images only | Container like a div.
?? What does JSX compile to? | HTML strings | Function calls that return element objects* | Native code at runtime | Babel turns tags into jsx() calls before the app runs.

Q: JSX vs HTML — one difference?
A: On web JSX uses `className` for CSS classes; on RN there are no classes at all — you pass `style` objects with camelCase keys (`backgroundColor`). Tags are RN primitives (`View`, `Text`), not HTML elements, and text must sit inside `Text`.
T: Components

Q: Why does a list rendered with map need a key?
A: React uses the key to match each element with its previous version between renders. A stable id lets it update, reorder or remove just the right row; using the array index breaks when items are inserted or deleted.
T: Components
