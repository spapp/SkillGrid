---
id: rn-images-pressable
title: Images, Pressable and buttons
level: 2
minutes: 13
module: Part 3: Building screens
---
Fee receipts and college event posters need **images**; pay buttons need reliable **touch** targets. React Native gives you `Image` for bitmaps and **Pressable** for taps. Pressable is the recommended, future-proof touch API: the older `TouchableOpacity` family still works but is no longer the docs' recommendation, and the core `Button` is fine for a quick prototype but has very limited styling.

## Image sources

| Source | Code pattern | Size needed? |
|---|---|---|
| Bundled asset | `source={require("./logo.png")}` | No — read from the file at build time |
| Remote HTTPS | `source={{ uri: "https://..." }}` | **Yes** — give `width` and `height` (or `aspectRatio`) |
| Fit inside box | `resizeMode="cover"` / `"contain"` | — |

How a remote image loads: React renders an empty box of the size you gave, the native image loader downloads and decodes the file off the UI thread, then the pixels appear. Without a size, the box is 0×0 and nothing shows — the classic “my image is invisible” bug.

Keep the poster's shape with math (or with `aspectRatio` in the style):

```javascript
function aspectSize(w, h, maxW) {
  const scale = maxW / w;
  return { width: maxW, height: Math.round(h * scale) };
}
console.log(aspectSize(1200, 600, 300).height);
```

```output
150
```

## How Pressable reports a tap

Pressable tracks the finger as a small state machine: `onPressIn` when the finger lands, `onPressOut` when it lifts, then `onPress` if it lifted inside the target, or `onLongPress` if held about 500 ms. The `style` and `children` props can be functions that receive `{ pressed }`, so feedback is just a style.

```javascript
// Model of the events Pressable fires for a quick tap vs a long hold
function pressEvents(holdMs, liftedInside, longPressMs = 500) {
  const events = ["onPressIn", "onPressOut"];
  if (!liftedInside) return events;
  events.push(holdMs >= longPressMs ? "onLongPress" : "onPress");
  return events;
}
console.log(pressEvents(120, true).join(" > "));
console.log(pressEvents(700, true).join(" > "));
console.log(pressEvents(120, false).join(" > "));
```

```output
onPressIn > onPressOut > onPress
onPressIn > onPressOut > onLongPress
onPressIn > onPressOut
```

(In the real component `onLongPress` fires while the finger is still down; the model only shows which handler you get.)

## A poster card with a pay button

```javascript
// nocheck
// EventCard.jsx
import { useState } from "react";
import { Image, Pressable, StyleSheet, Text, View } from "react-native";

export default function EventCard() {
  const [registered, setRegistered] = useState(false);
  return (
    <View style={styles.card}>
      <Image
        source={{ uri: "https://cdn.lakeside-college.example/fest-poster-600.jpg" }}
        style={styles.poster}
        resizeMode="cover"
        accessibilityLabel="Tech fest poster"
      />
      <Image source={require("./assets/college-logo.png")} style={styles.logo} />
      <Text style={styles.title}>Tech fest entry — Rs 250</Text>
      <Pressable
        onPress={() => setRegistered(true)}
        disabled={registered}
        hitSlop={8}
        android_ripple={{ color: "#ffffff55" }}
        accessibilityRole="button"
        accessibilityLabel="Pay 250 rupees for tech fest entry"
        style={({ pressed }) => [styles.btn, pressed && styles.btnPressed, registered && styles.btnDone]}
      >
        <Text style={styles.btnText}>{registered ? "Registered" : "Pay and register"}</Text>
      </Pressable>
    </View>
  );
}

const styles = StyleSheet.create({
  card: { margin: 16, padding: 12, borderRadius: 12, backgroundColor: "white", gap: 8 },
  poster: { width: "100%", aspectRatio: 2, borderRadius: 8 },
  logo: { width: 48, height: 48 },
  title: { fontSize: 16, fontWeight: "600" },
  btn: { backgroundColor: "#5f3dc4", minHeight: 48, borderRadius: 8, justifyContent: "center", alignItems: "center" },
  btnPressed: { opacity: 0.7 },
  btnDone: { backgroundColor: "#868e96" },
  btnText: { color: "white", fontWeight: "600" },
});
```

`hitSlop` enlarges the touch area without changing the look; `minHeight: 48` meets the common 48 dp touch-target guideline. For heavy image screens, the `expo-image` package adds disk caching, placeholders and `contentFit`.

## Compared with Flutter

| Need | React Native | Flutter |
|---|---|---|
| Asset image | `require("./a.png")` | `Image.asset('a.png')` |
| Network image | `{ uri }` + explicit size | `Image.network(url)` |
| Tap with feedback | `Pressable` + `pressed` style | `InkWell` / `GestureDetector` |
| Bigger tap area | `hitSlop` | padding inside the detector |

> tip: Give every Pressable `accessibilityRole="button"` and a clear `accessibilityLabel` — screen readers otherwise announce nothing useful, and campus accessibility audits check this.

> warn: A 4000×3000 photo shown in a 300-pixel box is still decoded at full size and can use tens of MB of memory. Request a server-resized version (or a thumbnail URL) and give explicit dimensions. The mistake to spot in reviews: remote images with no size, or full-resolution URLs in a list.

?? require() for images? | Remote only | Bundle local file* | SQLite | Packaged asset resolved at build time.
?? Pressable pressed style? | Disabled forever | Visual feedback while the finger is down* | Only iOS | style can be a function of pressed.
?? A remote Image shows nothing. Most likely cause? | Wrong platform | No width and height given* | Missing Text wrapper | Remote images have no size until you set one.

Q: Why not use the default Button?
A: The core `Button` renders a platform button with only a `title` and `color`, so you cannot match a design. Pressable gives press states, long press, `hitSlop`, Android ripple and full styling, and it is the touch API the React Native docs recommend for new code.
T: UI

Q: What does hitSlop do?
A: It extends the touchable area beyond the visible bounds (for example 8 dp on every side), so small icons are easier to tap without making them look bigger.
T: UI
