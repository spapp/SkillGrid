---
id: rn-debugging
title: Debugging and Metro
level: 2
minutes: 14
module: Part 7: Advanced
---
When the fee screen goes red on demo day, guessing wastes the slot. You need a **system**: read the red box, check the Metro terminal, reproduce on both platforms, inspect with React Native DevTools, then narrow the bug down with breakpoints or logs. Debugging skill is also a favourite interview question because it shows how you think.

## The tools and what each one tells you

1. **Metro** watches your files, bundles the JavaScript and serves it to Expo Go or your development build. "Unable to resolve module" almost always means a wrong import path or a missing package.
2. **Red box** (full-screen red) means an uncaught JavaScript error; the stack trace points at your file and line. **LogBox** (the yellow or grey banners at the bottom) shows warnings such as missing list keys — read them, they are usually real bugs.
3. **Dev menu**: shake the device, press `Cmd+D` on the iOS Simulator or `Cmd+M` on the Android emulator, or press `m` in the Expo terminal.
4. **React Native DevTools** (press `j` in the Expo or Metro terminal) is the default debugger since React Native 0.76: console, breakpoints in Sources, the React Components tree and the Profiler, working against Hermes. The old "Debug in Chrome" remote debugging and Flipper are gone from new projects.
5. **Element Inspector** in the dev menu: tap a view to see its component and box, which finds flex mistakes fast.

| Symptom | First check |
|---|---|
| Red box "undefined is not a function" | Import/export typo, default vs named import |
| LogBox "Each child in a list should have a unique key" | `keyExtractor` on `FlatList` |
| White screen, no error | Exception while a module loads — read the Metro terminal |
| Works on iOS, crashes on Android | Platform-only code, missing permission, cleartext HTTP |
| Change not showing | Fast Refresh lost state — press `r` to reload |

## Guard before divide

Many "NaN%" bugs come from dividing by a zero total before the data loads:

```javascript
function percent(paid, total) {
  if (total === 0) return "no total";
  return ((paid / total) * 100).toFixed(1) + "%";
}
console.log(percent(8000, 10000));
console.log(percent(0, 0));
```

```output
80.0%
no total
```

## Bisecting a wrong total

Log the intermediate values with labels, so you see where the number first goes wrong. Here the canteen bill was stored as a string:

```javascript
const rows = [
  { head: "tuition", amount: 5000 },
  { head: "canteen", amount: "350" },
];
let sum = 0;
for (const r of rows) {
  sum = sum + r.amount;
  console.log(r.head, typeof r.amount, sum);
}
const fixed = rows.reduce((s, r) => s + Number(r.amount), 0);
console.log("fixed", fixed);
```

```output
tuition number 5000
canteen string 5000350
fixed 5350
```

## React Native vs Flutter

| Need | React Native | Flutter |
|---|---|---|
| Debugger | React Native DevTools | Dart DevTools |
| Reload keeping state | Fast Refresh | Hot reload |
| Inspect layout | Element Inspector | Widget Inspector |
| Fatal error screen | Red box | Red error screen in debug |

## The common mistake

Sprinkling `console.log` everywhere and leaving it in. Logs in a long `FlatList` slow the app, and logs of tokens leak data. Prefer a breakpoint in DevTools, and wrap any remaining logs in `if (__DEV__)`.

> tip: **Fast Refresh** keeps component state when it can — if state looks stuck after a large refactor, press `r` once to do a full reload.

> warn: Logging full tokens or card numbers to the console in production builds leaks them to device logs — strip or guard logs with `__DEV__`.

?? Metro job? | Sign APK | Bundle and serve JavaScript* | Design UI | Metro is the JavaScript bundler and dev server.
?? Red box means? | Warning | Uncaught JS error* | Slow network | A red box is a fatal uncaught error with a stack trace; warnings go to LogBox.
?? Default debugger in new RN 0.76+ projects? | Remote Chrome debugging | React Native DevTools* | Flipper | Press j in the Metro or Expo terminal to open it.

Q: Element Inspector use?
A: Tap a view on the device to see its component name and layout box — it finds wrong flex or padding quickly.
T: Debugging
Q: The app shows a white screen with no red box. How do you debug it?
A: Read the Metro terminal for an error during module load, reload with r, check the last changed import, open React Native DevTools for console errors, and reproduce on the other platform to see if it is platform-specific.
T: Debugging
