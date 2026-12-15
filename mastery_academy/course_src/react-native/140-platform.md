---
id: rn-platform
title: Platform-specific code
level: 2
minutes: 14
module: Part 6: Polish
---
iOS and Android share most React Native code, but **safe areas**, **shadows**, **back buttons**, **keyboards** and **native SDKs** differ. React Native gives you the `Platform` module and **platform file extensions** so you can branch in a few small places instead of forking the whole app. Getting this right is what makes the hostel fee app feel native on a classmate's iPhone and on the warden's budget Android phone.

## How the branching works

1. **Runtime branch**: `Platform.OS` is `"ios"`, `"android"` (or `"web"` with Expo web). `Platform.select({ ios, android, native, default })` returns the matching value, so it is ideal for small style differences.
2. **Version branch**: `Platform.Version` is the Android **API level** (a number such as 34) on Android and the iOS version **string** (such as `"18.2"`) on iOS. Compare carefully: numbers on one side, strings on the other.
3. **File branch**: when a whole component differs, write `FeeCard.ios.tsx` and `FeeCard.android.tsx` and import `./FeeCard`. Metro picks the most specific file at bundle time; `.native.tsx` covers both phones when you also ship web.
4. **Native branch**: when no JavaScript API can reach the hardware (a canteen receipt printer, a payment SDK), write a native module. In the New Architecture that is a **Turbo Module** (typed spec + codegen), or with Expo the **Expo Modules API** in Swift and Kotlin.

```javascript
const Platform = {
  OS: "android",
  select: (o) => (o.android ?? o.native ?? o.default),
};
const pad = Platform.select({ ios: 20, android: 16, default: 12 });
console.log(`${Platform.OS} pad ${pad}`);
```

```output
android pad 16
```

## Split files

| File | Loaded on |
|---|---|
| `FeeCard.tsx` | Any platform without a more specific file |
| `FeeCard.native.tsx` | iOS and Android (not web) |
| `FeeCard.ios.tsx` | iOS only |
| `FeeCard.android.tsx` | Android only |

| Need | API |
|---|---|
| OS name | `Platform.OS` |
| Version | `Platform.Version` (number on Android, string on iOS) |
| TV build | `Platform.isTV` |
| iPad | `Platform.isPad` (iOS only) |

## A real screen with platform differences

Shadows are the classic example: iOS uses `shadow*` props, Android uses `elevation`. Since React Native 0.76 the New Architecture also supports a cross-platform `boxShadow` style, but many teams still meet the older pair in existing code.

```javascript
// nocheck
import { Platform, StyleSheet, Text, View } from "react-native";
import { SafeAreaView } from "react-native-safe-area-context";

export default function HostelFeeCard({ amount }) {
  return (
    <SafeAreaView style={styles.screen} edges={["top"]}>
      <View style={styles.card}>
        <Text style={styles.title}>Hostel fee (Sunrise College)</Text>
        <Text style={styles.amount}>Rs {amount}</Text>
        <Text style={styles.hint}>
          {Platform.OS === "ios" ? "Swipe back to return" : "Press back to return"}
        </Text>
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, padding: 16 },
  card: {
    backgroundColor: "#fff",
    borderRadius: 12,
    padding: Platform.select({ ios: 20, android: 16 }),
    ...Platform.select({
      ios: { shadowColor: "#000", shadowOpacity: 0.15, shadowRadius: 8, shadowOffset: { width: 0, height: 4 } },
      android: { elevation: 4 },
    }),
  },
  title: { fontSize: 16, fontWeight: "600" },
  amount: { fontSize: 28, marginVertical: 8 },
  hint: { color: "#666" },
});
```

## React Native vs Flutter

| Concern | React Native | Flutter |
|---|---|---|
| Check the OS | `Platform.OS` | `Platform.isIOS` / `defaultTargetPlatform` |
| Per-platform file | `.ios.tsx` / `.android.tsx` | No file convention; branch in code |
| Call native SDK | Turbo Module / Expo Module | Platform channel / Pigeon / FFI |
| Native look | Real native views underneath | Material and Cupertino widgets drawn by Flutter |

## The common mistake

Hard-coding `paddingTop: 44` for the iPhone notch. It breaks on Android, on iPhones with a Dynamic Island and in landscape. Spot it by searching for magic top padding numbers; replace them with `react-native-safe-area-context` (`SafeAreaView` or `useSafeAreaInsets`).

> tip: Use **react-native-safe-area-context** instead of hard-coding notch padding — it reports real insets for every device and orientation.

> warn: Calling `Platform.select` inside a big list's `renderItem` repeats the work for every row — hoist platform styles into a `StyleSheet.create` outside the component.

> note: In the interview, say when you would **not** branch: most screens should look the same on both platforms; branch only for system conventions (back behaviour, shadows, permissions text).

?? Platform.select picks? | Web only | Entry for current OS* | Fastest device | It returns the value whose key matches Platform.OS, falling back to native then default.
?? .android.tsx extension? | Slower builds | Android-specific module* | Gradle only | Metro resolves the Android file when bundling for Android.
?? Platform.Version on Android is? | iOS-style string | API level number* | Expo SDK version | Android reports the integer API level; iOS reports a version string.

Q: When create a native module?
A: When no JavaScript or Expo API can reach the hardware or SDK (a receipt printer, a payment SDK). In the New Architecture write a Turbo Module with a typed spec and codegen, or use the Expo Modules API in Swift and Kotlin, and expose a small typed JS surface.
T: Platform
Q: How do you handle the iPhone notch and Android status bar in one codebase?
A: Wrap screens with SafeAreaProvider at the root and use SafeAreaView or useSafeAreaInsets from react-native-safe-area-context, never fixed padding numbers.
T: Platform
