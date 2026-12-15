---
id: rn-styles-flex
title: StyleSheet and Flexbox layout
level: 2
minutes: 14
module: Part 3: Building screens
---
Most RN layouts use **Flexbox** — the same mental model as CSS flex, computed by the **Yoga** layout engine, with a few defaults flipped. Fee receipts, mark cards, and bottom pay bars all come down to rows, columns, and `flex: 1`. Learn the two axes once and you can build almost any phone screen without guessing pixel values.

## How styling works

- Styles are plain JavaScript objects with **camelCase** keys: `backgroundColor`, not `background-color`.
- Numbers are **density-independent pixels** (dp/points) — no `px`, `rem` or `em`. `16` looks the same physical size on a budget phone and a flagship.
- There is no cascade: a `Text` does not inherit font from a `View`. Only nested `Text` inherits from its parent `Text`.
- `style` accepts an array; later entries win: `style={[styles.btn, paid && styles.btnPaid]}`. Falsy entries are ignored.

## The two axes

`flexDirection` sets the **main axis**. `justifyContent` places children along it; `alignItems` places them across it. `flex: 1` tells a child to take the remaining space on the main axis. `gap` (supported since RN 0.71) adds space between children without margins.

## Defaults that differ from web

| Property | Web default | RN default |
|---|---|---|
| `flexDirection` | row | **column** |
| `alignContent` | normal (stretch) | **flex-start** |
| `flexShrink` | 1 | **0** |
| `display` | block / inline | **flex** on every view |

## A fee receipt screen

```javascript
// nocheck
// Receipt.jsx
import { StyleSheet, Text, View } from "react-native";
import { SafeAreaView } from "react-native-safe-area-context";

const heads = [
  { id: "tuition", name: "Tuition", amount: 45000 },
  { id: "lab", name: "Lab", amount: 3500 },
];

export default function Receipt() {
  const total = heads.reduce((s, h) => s + h.amount, 0);
  return (
    <SafeAreaView style={styles.screen}>
      <Text style={styles.header}>Riverbend Institute — Receipt</Text>
      <View style={styles.body}>
        {heads.map((h) => (
          <View key={h.id} style={styles.row}>
            <Text style={styles.label}>{h.name}</Text>
            <Text>Rs {h.amount}</Text>
          </View>
        ))}
      </View>
      <View style={[styles.row, styles.payBar]}>
        <Text style={styles.total}>Total Rs {total}</Text>
        <Text style={styles.total}>Pay now</Text>
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: "#f8f9fa" },
  header: { fontSize: 20, fontWeight: "700", padding: 16 },
  body: { flex: 1, paddingHorizontal: 16, gap: 8 },
  row: { flexDirection: "row", justifyContent: "space-between", alignItems: "center" },
  label: { flexShrink: 1, marginRight: 8 },
  payBar: { padding: 16, backgroundColor: "#1c7ed6" },
  total: { color: "white", fontWeight: "600" },
});
```

The screen is a column: header (natural height), body with `flex: 1` (takes all remaining space), pay bar pinned at the bottom. Each row flips to `flexDirection: "row"` and pushes label and amount apart with `space-between`. `flexShrink: 1` on the label lets a long name wrap instead of pushing the amount off-screen.

## Compute balance in JS (testable)

```javascript
const heads = [
  { name: "Tuition", amount: 45000 },
  { name: "Lab", amount: 3500 },
];
const total = heads.reduce((s, h) => s + h.amount, 0);
console.log(`total Rs ${total}`);
```

```output
total Rs 48500
```

## Quick reference, with Flutter

| Style task | React Native | Flutter |
|---|---|---|
| Horizontal / vertical stack | `flexDirection: "row"` / default column | `Row` / `Column` |
| Center a child | `justifyContent` + `alignItems: "center"` | `Center` |
| Fill remaining space | `flex: 1` on child | `Expanded` |
| Space between children | `gap: 8` | `spacing: 8` / `SizedBox` |
| Fixed header, scroll body | Header outside `ScrollView`, body `flex: 1` | `Column` + `Expanded(ListView)` |

> tip: Define styles with `StyleSheet.create` at the bottom of the file. It gives TypeScript checking of style keys, freezes the objects in development so accidental mutation throws, and keeps style objects out of the render function, so they are not recreated on every render. Inline `style={{ margin: 8 }}` is fine for one-offs.

> warn: **Percentage heights** need a parent with a known height, and a screen without `flex: 1` on its root often shows only a sliver of content. When something is invisible, add a temporary `backgroundColor: "red"` to each parent to see who has zero height.

?? RN default flexDirection? | row | column* | grid | Vertical stacks on a phone.
?? justifyContent space-between? | Stacks on z-axis | Pushes ends apart on the main axis* | Colors text | Row label/amount pattern.
?? A child should take all leftover vertical space. Which style? | height: 100% | flex: 1* | alignItems: stretch | flex 1 fills the remaining main-axis space.

Q: Safe area on notched iPhones?
A: Use `SafeAreaView` (or the `useSafeAreaInsets` hook) from `react-native-safe-area-context`, with `SafeAreaProvider` at the app root, so content clears the status bar, notch and home indicator on both platforms. The core `SafeAreaView` from `react-native` is iOS-only and deprecated.
T: Layout

Q: justifyContent vs alignItems?
A: `justifyContent` positions children along the main axis set by `flexDirection`; `alignItems` positions them on the cross axis. In a row, justify is horizontal and align is vertical; in a column it is the reverse.
T: Layout
