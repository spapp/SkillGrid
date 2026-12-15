---
id: rn-performance
title: Performance — lists and re-renders
level: 3
minutes: 15
module: Part 7: Advanced
---
A marks list that stutters while scrolling, or a pay button that takes half a second to respond, makes an app feel cheap even if every feature works. In React Native, jank almost always comes from two places: **too many re-renders** (React redoing work whose result did not change) or **heavy work on the JavaScript thread** (which blocks touches and list updates). It is the same conversation as Flutter rebuilds and jank, and interviewers love it because it shows you understand how React actually updates the screen.

## How a re-render spreads, step by step

1. A state change in a component re-runs that component and, by default, **every child** below it.
2. React compares the new output with the old one and only sends real differences to native views, but running all those components still costs JavaScript time.
3. `React.memo(Row)` makes React skip a child when its props are **shallowly equal** to last time (same values, same object and function references).
4. So a memoized row only helps if the parent passes stable props: objects that are reused, and callbacks wrapped in `useCallback`.

The sample below simulates that shallow comparison for three fee rows when only the mess fee changes:

```javascript
function shallowEqual(a, b) {
  const ka = Object.keys(a);
  return ka.length === Object.keys(b).length && ka.every((k) => Object.is(a[k], b[k]));
}

function rowsToRender(prevProps, nextProps, memo) {
  return nextProps.filter((p, i) => !memo || !shallowEqual(prevProps[i], p)).length;
}

const heads = [{ id: "t", due: 42000 }, { id: "h", due: 18000 }, { id: "m", due: 9000 }];
const onPay = () => {};
const before = heads.map((head) => ({ head, onPay }));

// Only the mess fee changes; other head objects are reused.
const nextHeads = [heads[0], heads[1], { ...heads[2], due: 0 }];
const stable = nextHeads.map((head) => ({ head, onPay }));
const inline = nextHeads.map((head) => ({ head, onPay: () => {} }));

console.log("no memo:", rowsToRender(before, stable, false));
console.log("memo + stable callback:", rowsToRender(before, stable, true));
console.log("memo + inline callback:", rowsToRender(before, inline, true));
```

```output
no memo: 3
memo + stable callback: 1
memo + inline callback: 3
```

The last line is the common mistake: a new arrow function on every render makes `React.memo` useless.

## A tuned fee list

```javascript
// nocheck
import { memo, useCallback } from "react";
import { FlatList, Pressable, StyleSheet, Text } from "react-native";

const ROW_HEIGHT = 56;

const FeeRow = memo(function FeeRow({ head, onPay }) {
  return (
    <Pressable style={styles.row} onPress={() => onPay(head.id)} accessibilityRole="button">
      <Text>
        {head.name}: Rs {head.due}
      </Text>
    </Pressable>
  );
});

export default function FeeList({ heads, onPay }) {
  const renderItem = useCallback(({ item }) => <FeeRow head={item} onPay={onPay} />, [onPay]);

  const getItemLayout = useCallback(
    (_data, index) => ({ length: ROW_HEIGHT, offset: ROW_HEIGHT * index, index }),
    []
  );

  return (
    <FlatList
      data={heads}
      keyExtractor={(item) => item.id}
      renderItem={renderItem}
      getItemLayout={getItemLayout}
      initialNumToRender={12}
      windowSize={7}
    />
  );
}

const styles = StyleSheet.create({
  row: { height: ROW_HEIGHT, justifyContent: "center", paddingHorizontal: 16 },
});
```

The parent must also pass `onPay` from a `useCallback`, or the memo chain breaks one level up.

| Technique | Goal |
|---|---|
| `React.memo` on row component | Skip unchanged rows |
| `useCallback` for `renderItem` and handlers | Stable props, so memo works |
| `keyExtractor` stable ids | Rows keep their identity |
| `getItemLayout` for fixed-height rows | No measuring, fast jumps |
| Move heavy work out of render | Parse and sort once, outside `renderItem` |

## Measure before you fix

Judge real speed on a **release** build, because development mode adds checks that make everything slower. To find the cause, use a development build: the React Native DevTools profiler shows which components re-render, and the Perf Monitor (Dev Menu → Show Perf Monitor) shows the JS and UI frame rates. Remember that dev timings are inflated. If the JS frame rate drops while the UI one stays high, your JavaScript is the bottleneck.

## React Native vs Flutter

| Idea | React Native | Flutter |
|---|---|---|
| Skip unchanged UI | `React.memo` | `const` widgets, smaller widgets |
| Stable callbacks | `useCallback` | Methods on the State object |
| Profiler | React Native DevTools | Flutter DevTools |

> tip: **Hermes** is the default JavaScript engine in React Native and Expo. It compiles your bundle to bytecode at build time, which speeds up startup and lowers memory use: a good answer when asked about JS engines.

> warn: `console.log` inside `renderItem` is a quick way to prove extra renders in development, but remove it before profiling: logging itself is slow, and in release builds it still runs unless you strip it.

?? React.memo on row? | Slower always | Skip re-render if props same* | Breaks FlatList | It compares props shallowly before re-running the row.
?? Heavy loop in renderItem? | Good | Blocks scroll* | Uses GPU | It runs on the JS thread for every row, so keep rows light.
?? React.memo row still re-renders every time. Most likely cause? | FlatList ignores memo | A new inline function or object prop each render* | Hermes is disabled | New references fail the shallow comparison.

Q: InteractionManager.runAfterInteractions?
A: It used to defer non-urgent work until running animations and touches finished. React Native deprecated it in 0.80 (from then on it behaved like `setImmediate`) and removed it in 0.87. Use `requestIdleCallback` for background work, split long tasks into small chunks, or use React's `startTransition` to mark a state update as non-urgent.
T: Performance

Q: How would you find out why the hostel allotment screen is slow?
A: Confirm it is slow in a release build, then reproduce it in a development build, open the React Native DevTools profiler, record the slow action, and look for components that re-render without changed props or take long to render. Then fix the biggest cost first (memoize, move work out of render, or virtualize the list) and measure again in a release build.
T: Performance
