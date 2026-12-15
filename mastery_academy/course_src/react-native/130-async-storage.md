---
id: rn-async-storage
title: Persist with AsyncStorage
level: 2
minutes: 14
module: Part 5: Navigation and data
---
Users expect the app to remember the **last roll number searched** and their **theme choice** after they swipe it away or restart the phone. React state lives only in memory, so it is gone when the app process ends. **AsyncStorage** (`@react-native-async-storage/async-storage`) is the standard small, persistent key-value store: string keys, string values, and every call returns a promise. On Android it is backed by an SQLite database; on iOS it writes files in the app's own sandbox.

## Install

```bash
# nocheck
npx expo install @react-native-async-storage/async-storage
```

## How it works, step by step

1. `setItem(key, value)` saves a **string**. Objects must be turned into text with `JSON.stringify` first.
2. `getItem(key)` resolves to the string, or `null` if the key was never saved.
3. Because every call is async, the first render cannot have the value yet: read it in `useEffect`, show a loading state, then update state.
4. `removeItem(key)` deletes one key; `multiRemove([...])` deletes several, which is handy on logout.

## Serialize objects yourself

```javascript
const student = { roll: 101, name: "Anita" };
const raw = JSON.stringify(student);
const back = JSON.parse(raw);
console.log(back.name);
```

```output
Anita
```

## Safe JSON helpers

Stored data can be missing (first launch) or corrupt (an old app version wrote a different shape). Wrap reads so the app never crashes on boot.

```javascript
const memory = new Map();
const storage = {
  async setItem(key, value) { memory.set(key, String(value)); },
  async getItem(key) { return memory.has(key) ? memory.get(key) : null; },
};

async function saveJSON(key, value) {
  await storage.setItem(key, JSON.stringify(value));
}

async function loadJSON(key, fallback) {
  const raw = await storage.getItem(key);
  if (raw === null) return fallback;
  try {
    return JSON.parse(raw);
  } catch {
    return fallback;
  }
}

await saveJSON("prefs", { theme: "dark", lastRoll: "101" });
await storage.setItem("broken", "{not json");
console.log((await loadJSON("prefs", {})).theme);
console.log(await loadJSON("missing", { theme: "system" }));
console.log(await loadJSON("broken", "fallback used"));
```

```output
dark
{ theme: 'system' }
fallback used
```

The `storage` object here is an in-memory stand-in with the same `getItem`/`setItem` shape, so the helpers work unchanged with the real AsyncStorage.

## A complete screen that remembers the last roll

```javascript
// nocheck
import AsyncStorage from "@react-native-async-storage/async-storage";
import { useEffect, useState } from "react";
import { ActivityIndicator, Pressable, Text, TextInput, View } from "react-native";

const LAST_ROLL_KEY = "lastRoll";

export default function LoginScreen() {
  const [roll, setRoll] = useState("");
  const [ready, setReady] = useState(false);

  useEffect(() => {
    AsyncStorage.getItem(LAST_ROLL_KEY)
      .then((saved) => {
        if (saved !== null) setRoll(saved);
      })
      .finally(() => setReady(true));
  }, []);

  async function onContinue() {
    await AsyncStorage.setItem(LAST_ROLL_KEY, roll);
    // Navigate to the fee screen here.
  }

  if (!ready) return <ActivityIndicator />;

  return (
    <View style={{ padding: 16, gap: 8 }}>
      <TextInput
        value={roll}
        onChangeText={setRoll}
        keyboardType="number-pad"
        accessibilityLabel="Roll number"
      />
      <Pressable onPress={onContinue} accessibilityRole="button">
        <Text>Continue</Text>
      </Pressable>
    </View>
  );
}
```

| Data | Storage choice |
|---|---|
| Last roll, theme flag | AsyncStorage |
| Auth refresh token | `expo-secure-store` (Keychain / Keystore) |
| Large offline data you query | SQLite (`expo-sqlite`) |
| Downloaded receipts, images | `expo-file-system` |

## React Native vs Flutter

| Idea | React Native | Flutter |
|---|---|---|
| Small key-value data | AsyncStorage | `shared_preferences` |
| Secrets | `expo-secure-store` | `flutter_secure_storage` |
| Local database | `expo-sqlite` | `sqflite`, Drift |

> tip: On boot, read `lastRoll` in an effect and pre-fill the login field, and show a spinner until the read finishes, so the field does not flash empty and then fill.

> warn: AsyncStorage is **not encrypted**. Treat it like a sticky note on a hostel notice board: no passwords, tokens or personal IDs in it. Spot the mistake by searching for `setItem("token"` in code review.

> note: AsyncStorage is meant for small values. On Android the default database limit is about 6 MB, and every value is read into memory as a whole string, so a big JSON blob slows the app down. Use SQLite for lists you query.

?? AsyncStorage stores? | Binary images | String values* | JSX trees | Each key maps to one string.
?? JSON object on disk? | AsyncStorage.setItem(obj) | stringify then setItem* | Automatic | You serialize with JSON.stringify and parse on read.
?? What does getItem resolve to for a key that was never saved? | An empty string | null* | undefined | It throws | Always handle null on first launch.

Q: AsyncStorage vs Redux Persist?
A: Redux holds live app state in memory; the persist middleware writes selected slices to a storage engine such as AsyncStorage, so the store rehydrates on the next launch.
T: Storage

Q: Why can the first render not show the saved theme, and how do you avoid a flash?
A: AsyncStorage reads are asynchronous, so the value arrives after the first render. Keep the splash screen visible (Expo's `SplashScreen.preventAutoHideAsync`) or render a loading state until the read finishes, then show the themed UI.
T: Storage
