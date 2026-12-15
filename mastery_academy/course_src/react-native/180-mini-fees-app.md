---
id: rn-mini-fees
title: Mini project — fee status app
level: 3
minutes: 20
module: Part 7: Advanced
---
Capstone for this course: a **Fee status** app a student union at Sunrise College could demo — roll lookup, list of fee heads, detail screen, pull-to-refresh, offline-friendly last roll. No real payment integration; use mock JSON or a local json-server. Building it end to end is the best proof that the earlier lessons fit together, and it gives you a concrete project to talk about in placements.

## User stories

| As a student I want to… | Screen |
|---|---|
| Enter my roll | Login |
| See all fee heads and status | Home list |
| Open one head for breakdown | Detail |
| Refresh after paying at the counter | Pull-to-refresh |

## Suggested folder layout

```text
src/
  screens/LoginScreen.tsx
  screens/FeeHomeScreen.tsx
  screens/FeeDetailScreen.tsx
  lib/fees.ts          # fetch + pure math
  lib/types.ts
  navigation/RootStack.tsx
```

## Mock API contract

Agree the JSON first; screens and tests both build on it. `due` is what is still owed, `paid` is what has been paid so far.

```javascript
const mockResponse = {
  roll: 101,
  name: "Anita",
  heads: [
    { id: "tuition", label: "Tuition", due: 4500, paid: 8000 },
    { id: "lab", label: "Lab", due: 1200, paid: 0 },
  ],
};
function summary(student) {
  const due = student.heads.reduce((s, h) => s + h.due, 0);
  return `${student.name} total due Rs ${due}`;
}
console.log(summary(mockResponse));
```

```output
Anita total due Rs 5700
```

## Build order

1. Static **FeeHome** with hard-coded `FlatList` data.
2. Add **navigation** to Detail with a `headId` param.
3. Replace data with **fetch** plus loading and error UI.
4. **AsyncStorage** for the last roll on Login.
5. **Pull-to-refresh** on the list.

Commit after each step, so a broken step never costs you the working app.

## Navigation (React Navigation 7, static API)

```javascript
// nocheck
import { createStaticNavigation } from "@react-navigation/native";
import { createNativeStackNavigator } from "@react-navigation/native-stack";
import LoginScreen from "../screens/LoginScreen";
import FeeHomeScreen from "../screens/FeeHomeScreen";
import FeeDetailScreen from "../screens/FeeDetailScreen";

const RootStack = createNativeStackNavigator({
  initialRouteName: "Login",
  screens: {
    Login: { screen: LoginScreen, options: { title: "Sunrise Fees" } },
    Home: { screen: FeeHomeScreen, options: { title: "My fees" } },
    Detail: { screen: FeeDetailScreen, options: { title: "Fee head" } },
  },
});

const Navigation = createStaticNavigation(RootStack);

export default function App() {
  return <Navigation />;
}
```

## The home screen

```javascript
// nocheck
import { useCallback, useEffect, useState } from "react";
import { ActivityIndicator, FlatList, Pressable, StyleSheet, Text, View } from "react-native";
import { useNavigation, useRoute } from "@react-navigation/native";

const API = "https://fees.sunrise-college.example/students";

export default function FeeHomeScreen() {
  const { roll } = useRoute().params;
  const navigation = useNavigation();
  const [student, setStudent] = useState(null);
  const [error, setError] = useState(null);
  const [refreshing, setRefreshing] = useState(false);

  const load = useCallback(async () => {
    setError(null);
    try {
      const res = await fetch(`${API}/${roll}`);
      if (!res.ok) throw new Error(res.status === 404 ? "Roll not found" : "Server error");
      setStudent(await res.json());
    } catch (e) {
      setError(e.message);
    }
  }, [roll]);

  useEffect(() => {
    load();
  }, [load]);

  const onRefresh = async () => {
    setRefreshing(true);
    await load();
    setRefreshing(false);
  };

  if (error) {
    return (
      <View style={styles.center}>
        <Text>{error}</Text>
        <Pressable accessibilityRole="button" onPress={load}>
          <Text style={styles.link}>Try again</Text>
        </Pressable>
      </View>
    );
  }
  if (!student) return <ActivityIndicator style={styles.center} />;

  return (
    <FlatList
      data={student.heads}
      keyExtractor={(h) => h.id}
      refreshing={refreshing}
      onRefresh={onRefresh}
      renderItem={({ item }) => (
        <Pressable
          accessibilityRole="button"
          style={styles.row}
          onPress={() => navigation.navigate("Detail", { roll, headId: item.id })}
        >
          <Text style={styles.label}>{item.label}</Text>
          <Text style={item.due > 0 ? styles.due : styles.clear}>
            {item.due > 0 ? `Due Rs ${item.due}` : "Clear"}
          </Text>
        </Pressable>
      )}
    />
  );
}

const styles = StyleSheet.create({
  center: { flex: 1, alignItems: "center", justifyContent: "center", gap: 8 },
  link: { color: "#1e40af", fontWeight: "600" },
  row: { flexDirection: "row", justifyContent: "space-between", padding: 16, borderBottomWidth: 1, borderColor: "#eee" },
  label: { fontSize: 16 },
  due: { color: "#b91c1c", fontWeight: "600" },
  clear: { color: "#15803d", fontWeight: "600" },
});
```

| Piece | React Native | Flutter version of the same app |
|---|---|---|
| List with refresh | `FlatList` + `refreshing`/`onRefresh` | `RefreshIndicator` + `ListView.builder` |
| Screens | React Navigation native stack | go_router / Navigator |
| Last roll | AsyncStorage | shared_preferences |

## Solutions (sketch)

**Login validation:** reuse `canSubmit` from the forms lesson — disable the button while `roll.length < 3`.

**Due total:**

```javascript
const heads = [
  { id: "tuition", due: 4500 },
  { id: "lab", due: 1200 },
];
function totalDue(rows) {
  return rows.reduce((s, h) => s + h.due, 0);
}
console.log(totalDue(heads));
```

```output
5700
```

**Detail param:** read `roll` and `headId` from `route.params`, load the student's heads (from the cache or the same API), then `heads.find((h) => h.id === headId)`. Passing only the id and reading from shared state or a cache is cleaner than passing whole objects in params, which also bloats deep links.

## The common mistake

Building every screen before any fetch works, then discovering the JSON shape is different. Spot it when you keep renaming fields in five files; fix it by agreeing the contract first and keeping all parsing in `lib/fees.ts`.

> tip: Record a 30-second screen capture for your placement portfolio — narrate the stack choice (React Native + Expo + React Navigation) and one bug you fixed.

> warn: A demo against an **http://** college LAN URL fails on Android 9+ release builds, which block cleartext by default — prefer HTTPS, or enable cleartext only for development through `expo-build-properties`.

?? Mini project ties together? | Only CSS | Lists, fetch, navigation, storage* | SQL only | It exercises the core React Native skills of the course.
?? totalDue uses? | paid only | sum of due fields* | roll number | It reduces over the heads, adding each due.
?? How does FlatList get pull-to-refresh? | ScrollView wrapper | refreshing plus onRefresh props* | A setInterval | FlatList renders a RefreshControl when both props are set.

Q: How mirror Flutter fee app from this catalog?
A: Use the same JSON contract and the same screens — then compare the component tree with the widget tree, and FlatList with ListView.builder, in interview answers.
T: Mini project
Q: What would you add next to make the fee app production ready?
A: Typed API layer and tests for fee math, an offline cache with a stale banner, an error boundary with crash reporting, secure token storage, accessibility labels, and an EAS build pipeline with internal testing.
T: Mini project
