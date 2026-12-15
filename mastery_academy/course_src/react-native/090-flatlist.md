---
id: rn-flatlist
title: Lists with FlatList
level: 2
minutes: 14
module: Part 3: Building screens
---
A semester marks screen at Sunrise College lists every subject a student has taken, and a fee history list keeps growing every term. If you build these with `map` inside a `ScrollView`, React Native creates a native view for every row at once, even rows far below the screen. Memory climbs and the first paint gets slow. **FlatList** fixes this by **virtualizing**: it mounts only the rows inside a window around the visible area and unmounts rows that scroll far away.

## How FlatList works, step by step

1. You give it `data` (an array) and `renderItem` (a function that returns one row).
2. `keyExtractor` turns each item into a stable string key so React can match rows between renders.
3. FlatList measures the viewport and renders the first `initialNumToRender` rows (10 by default).
4. As you scroll, it renders more rows in batches and unmounts rows outside its window (`windowSize`, 21 screens by default: 10 above, 10 below, plus the visible one).
5. When the user nears the end, `onEndReached` fires, which is where you load the next page.

Note what FlatList does **not** do: it does not reuse native views like iOS `UITableView` cells. It creates and destroys row components. **FlashList** (a separate library) adds true recycling and is the usual upgrade for very long lists.

## When to use what

| Component | Use when |
|---|---|
| `map` inside `ScrollView` | Few rows (under about 20), simple static pages |
| `FlatList` | Long or growing lists (marks, transactions) |
| `SectionList` | Headings plus rows (Semester, then subjects) |
| `FlashList` | Thousands of rows, measured jank on FlatList |

## Stable keys

```javascript
const marks = [
  { id: "db", subject: "DBMS", score: 88 },
  { id: "os", subject: "OS", score: 76 },
];
const lines = marks.map((m) => `${m.subject} ${m.score}`).join("|");
console.log(lines);
```

```output
DBMS 88|OS 76
```

## A complete marks list

```javascript
// nocheck
import { useCallback, useState } from "react";
import { FlatList, StyleSheet, Text, View } from "react-native";

const INITIAL = [
  { id: "db", subject: "DBMS", score: 88 },
  { id: "os", subject: "Operating Systems", score: 76 },
  { id: "cn", subject: "Computer Networks", score: 81 },
];

function MarkRow({ item }) {
  return (
    <View style={styles.row}>
      <Text style={styles.subject}>{item.subject}</Text>
      <Text>{item.score}</Text>
    </View>
  );
}

export default function MarksScreen() {
  const [marks, setMarks] = useState(INITIAL);
  const [refreshing, setRefreshing] = useState(false);

  const renderItem = useCallback(({ item }) => <MarkRow item={item} />, []);

  const onRefresh = useCallback(async () => {
    setRefreshing(true);
    // In a real app, refetch from the server here.
    setMarks((prev) => [...prev]);
    setRefreshing(false);
  }, []);

  return (
    <FlatList
      data={marks}
      keyExtractor={(item) => item.id}
      renderItem={renderItem}
      ItemSeparatorComponent={() => <View style={styles.separator} />}
      ListHeaderComponent={<Text style={styles.title}>Semester 5 marks</Text>}
      ListEmptyComponent={<Text>No marks yet</Text>}
      refreshing={refreshing}
      onRefresh={onRefresh}
    />
  );
}

const styles = StyleSheet.create({
  row: { flexDirection: "row", justifyContent: "space-between", padding: 16 },
  subject: { fontWeight: "600" },
  separator: { height: StyleSheet.hairlineWidth, backgroundColor: "#ced4da" },
  title: { fontSize: 20, fontWeight: "700", padding: 16 },
});
```

| Prop | Purpose |
|---|---|
| `ListHeaderComponent` | Title above the list, scrolls with it |
| `refreshing` + `onRefresh` | Pull-to-refresh |
| `ListEmptyComponent` | "No marks yet" when `data` is empty |
| `onEndReached` + `onEndReachedThreshold` | Load the next page |
| `getItemLayout` | Skip measuring when every row has the same height |

## React Native vs Flutter

| Idea | React Native | Flutter |
|---|---|---|
| Lazy list | `FlatList` | `ListView.builder` |
| Grouped list | `SectionList` | `CustomScrollView` with slivers |
| Row identity | `keyExtractor` | `Key` on each item widget |

> tip: Wrap `renderItem` in `useCallback` and the row in `React.memo` on heavy screens, so scrolling or a parent re-render does not rebuild every row.

> warn: Using the **array index as key** breaks after a sort or filter: React matches rows by position, so a row's local state (a text field, an expanded flag) sticks to the wrong subject. Spot it when edits "jump" to another row; fix it with a stable `id`.

> warn: Never put a vertical FlatList inside a vertical `ScrollView`. The outer view gives it unlimited height, virtualization switches off, and React Native warns about nested VirtualizedLists.

?? FlatList main benefit? | Simpler syntax | Renders only rows near the visible area* | CSS styling | It virtualizes, so memory stays bounded however long the list is.
?? keyExtractor should return? | Random each render | Stable unique id* | Index always | React uses the key to match each row to the same item across renders.
?? Which library adds true view recycling for very long lists? | SectionList | FlashList* | ScrollView | FlashList reuses row views instead of creating new ones.

Q: Pull to refresh wiring?
A: The screen keeps a `refreshing` boolean in state. `onRefresh` sets it to true, refetches the data, then sets it back to false; both are passed to `FlatList` as props, and the list shows the native spinner.
T: Lists

Q: An interviewer asks why your FlatList stutters with 2,000 fee transactions. What do you check?
A: That keys are stable ids, rows are memoized with `React.memo`, `renderItem` is wrapped in `useCallback`, rows do no heavy work while rendering, and `getItemLayout` is set if rows have a fixed height. If it still stutters in a release build, try FlashList.
T: Lists
