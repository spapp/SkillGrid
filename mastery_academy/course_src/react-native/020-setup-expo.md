---
id: rn-setup-expo
title: Set up with Expo
level: 1
minutes: 12
module: Part 1: Start here
---
You do not need a paid Mac lab slot on day one: **Expo** gives you a real app on your phone while you learn components and navigation. Final Play Store builds still need signing steps later — but the learning loop matches how many startups prototype fee portals and attendance apps. Expo is also the framework the React Native docs themselves recommend for new projects, so this is not a toy path.

## What gets installed

| Piece | Role |
|---|---|
| **Node.js** (LTS) | Runs the Metro bundler and CLI tools |
| **npx create-expo-app** | Creates the project from a template |
| **npx expo start** | Starts Metro, the dev server that serves your JS bundle |
| **Expo Go** (phone app) | Loads your bundle over Wi‑Fi for quick learning |
| **VS Code** (optional) | Editing, TypeScript hints, debugging |

## Create and run a project

```bash
# nocheck
npx create-expo-app@latest SunriseFees
cd SunriseFees
npx expo start
```

What happens, step by step:

1. `create-expo-app` downloads a template. The default template uses **TypeScript** and **Expo Router** (screens live in the `app/` folder).
2. `expo start` launches **Metro**, which bundles every `.js`/`.tsx` file into one bundle and watches for saves.
3. Scan the QR code with **Expo Go** on Android or the Camera app on iOS. The phone downloads the bundle and runs it.
4. Save a file: **Fast Refresh** pushes the change in about a second and keeps component state.

## Check Node is new enough

Current Expo SDKs (SDK 57) need Node 22.13 or newer. This plain script checks the version the same way:

```javascript
const [major, minor] = process.versions.node.split(".").map(Number);
const ok = major > 22 || (major === 22 && minor >= 13);
console.log(ok ? "node ok" : "upgrade node to the current LTS");
```

```output
node ok
```

## Expo Go vs development build

| | Expo Go | Development build |
|---|---|---|
| Install | From the store, once | You build it (`npx expo run:android` or EAS Build) |
| Native code | Only modules bundled in Expo Go | Any library, including your own native code |
| SDK version | Only the version Expo Go supports | Whatever your project uses |
| Best for | First weeks of learning | Real projects, payment or Bluetooth SDKs |

A development build is your own app with dev tools inside. `npx expo prebuild` generates the `android/` and `ios/` folders from your config when you need them — Expo calls this Continuous Native Generation.

## Common setup problems

| Problem | Fix |
|---|---|
| Red screen “Unable to resolve module” | `npx expo install <package>`, fix the import path |
| Phone cannot reach laptop | Same Wi‑Fi; college Wi‑Fi often blocks it, try `npx expo start --tunnel` |
| “Project is incompatible with this version of Expo Go” | Update Expo Go or use a development build |
| Old Node | Install the current LTS from nodejs.org |

> tip: Keep one **SunriseFees** folder for this whole course. Commit with git when a lesson works — you will thank yourself before the mini project. Use `npx expo install` (not plain `npm install`) for libraries so versions match your Expo SDK.

> warn: **Expo Go** cannot load every native module. Custom Bluetooth or payment-gateway SDKs need a **development build** — say that honestly in a viva if asked about limits.

## Interview angle

The classic mistake is saying “Expo means you must eject for native code.” Ejecting is gone: you add a config plugin or native module and make a development build. If you know Flutter, map `flutter run` to `npx expo start` and hot reload to Fast Refresh.

?? Expo Go runs your? | Compiled APK from store | JavaScript bundle from the dev server* | Swift binary | Metro serves the bundle; Expo Go executes it.
?? create-expo-app needs? | Android Studio first | Node + npx* | Paid Apple account | Free toolchain to start.
?? You need a payment SDK with native code. What do you use? | Expo Go | A development build* | A WebView only | Expo Go only contains a fixed set of native modules.

Q: Expo vs bare React Native CLI?
A: Expo is a framework on top of React Native: it gives routing, a curated SDK, development builds and EAS for cloud builds. With Continuous Native Generation the `android/` and `ios/` folders are generated from config, so you rarely hand-edit them. A bare project keeps those folders in git and you maintain them yourself. Teams no longer “eject”; they add config plugins or native modules and use development builds.
T: Setup

Q: What is Metro?
A: The JavaScript bundler React Native uses. It resolves imports, transforms JSX/TypeScript with Babel, serves the bundle to the device, and powers Fast Refresh.
T: Setup
