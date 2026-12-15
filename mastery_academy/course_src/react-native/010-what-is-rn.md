---
id: rn-what-is-rn
title: What React Native is
level: 1
minutes: 12
module: Part 1: Start here
---
Campus placement brochures now list **React Native** beside Flutter and native Android/iOS. It matters because many product teams already know **React** from web dashboards — they reuse that thinking for mobile instead of learning Swift and Kotlin in parallel. Knowing *how* it draws the screen is what separates a confident answer from a memorised one in a viva.

**React Native** lets you ship **iOS and Android** from one **JavaScript or TypeScript** codebase. You write **React components**; React Native turns them into real **UIKit** views on iOS and real **Android Views** on Android. The app is not “a website in a WebView” unless you deliberately embed a WebView.

## How this course fits the Mobile group

| Course in app | What you learn |
|---|---|
| SwiftUI / Android | One platform, native UI |
| Flutter | One UI engine, Dart |
| **React Native** | Native widgets, JavaScript |
| KMP | Shared Kotlin logic, flexible UI |

## Compare stacks (vivas love this table)

| Stack | Who draws the button? | Typical language |
|---|---|---|
| Native | iOS/Android OS | Swift / Kotlin |
| Flutter | Flutter's own engine (Impeller, older Skia) | Dart |
| React Native | Platform widgets via Fabric renderer | JavaScript / TypeScript |
| KMP | You choose per screen | Kotlin (+ Swift/Compose) |

## The New Architecture, step by step

Since React Native 0.76 the **New Architecture** is on by default. The old asynchronous **bridge** (JSON messages queued between JS and native) is gone from new apps. What replaced it:

1. You change **state** in a component (say, a student marks the hostel fee as paid).
2. React builds a new **element tree** — cheap JavaScript objects describing the UI.
3. The **Fabric** renderer diffs it against the previous tree in C++ and computes layout with **Yoga** (the flexbox engine).
4. Only the changed native views are updated on the UI thread.
5. When JS needs the camera or storage, it calls **Turbo Native Modules** directly through **JSI** (JavaScript Interface) — no serialising to JSON.

The JavaScript itself runs on **Hermes**, a JS engine built for phones: it compiles your bundle to bytecode at build time, so cold start is faster.

## A tiny model of “UI is a function of state”

This is plain JavaScript, not React, but it shows the idea React and Flutter share: describe the screen from data, then compare old and new descriptions.

```javascript
function feeCard(state) {
  return { type: "Text", text: state.paid ? "Hostel fee: Paid" : "Hostel fee: Due Rs 18000" };
}
const before = feeCard({ paid: false });
const after = feeCard({ paid: true });
console.log(before.text);
console.log(after.text);
console.log(before.text === after.text ? "no native update" : "update one Text view");
```

```output
Hostel fee: Due Rs 18000
Hostel fee: Paid
update one Text view
```

## A real component (preview)

```javascript
// nocheck
// App.jsx — the first screen of an Expo app
import { StyleSheet, Text, View } from "react-native";

export default function App() {
  return (
    <View style={styles.screen}>
      <Text style={styles.title}>Sunrise College Fees</Text>
      <Text>Semester 3 tuition: Rs 45,000</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, justifyContent: "center", alignItems: "center" },
  title: { fontSize: 22, fontWeight: "700", marginBottom: 8 },
});
```

`View` becomes a `UIView` on iOS and an Android `ViewGroup`; `Text` becomes the platform's text view.

> tip: If you already did the **Flutter** course in this app, map `Widget` → `Component`, `setState` / Riverpod → `useState` / context, `Navigator` / go_router → React Navigation or Expo Router.

> warn: React Native is **not** “write once, ignore platform.” You still test on both phones and use `Platform` APIs when gestures, safe areas, or permissions differ. Many old blog posts still describe the bridge — check the date before trusting them.

## Interview angle

The common mistake is saying “RN is slow because of the bridge.” In current RN the bridge is replaced by JSI and Fabric, so say that, then name the real costs: a JS thread that can still be blocked by heavy work, and two platforms to test.

?? React Native uses real native views? | No, only HTML | Yes, rendered through Fabric* | Only on Android | Not a WebView by default.
?? Main authoring language? | Dart | JavaScript/TypeScript* | Swift only | JSX is syntax sugar over JavaScript.
?? What replaced the old bridge in the New Architecture? | A WebView | JSI with Fabric and Turbo Modules* | Dart isolates | JS calls native directly through JSI; Fabric renders.

Q: React Native vs Flutter — what do interviewers want to hear?
A: RN mounts platform-native controls through the Fabric renderer, so buttons and text look and behave like the OS. Flutter draws every pixel with its own engine (Impeller), so the UI is identical on both platforms. Trade-off: native feel and easy reuse of native SDKs versus pixel consistency. Mention that RN's JS talks to native through JSI, not the old JSON bridge.
T: Basics

Q: What is Hermes and why does it matter?
A: Hermes is the default JavaScript engine in React Native. It precompiles JS to bytecode at build time, which cuts startup time and memory compared with parsing source on the phone.
T: Basics
