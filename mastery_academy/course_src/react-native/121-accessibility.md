---
id: rn-accessibility
title: Accessibility and font scaling
level: 2
minutes: 13
module: Part 6: Polish
---
A fee app must work for a student who uses **large system fonts**, and for one who is blind and uses a **screen reader** (TalkBack on Android, VoiceOver on iOS). Both stores review accessibility, and in many organisations it is a legal requirement. The good news: React Native maps its props to each platform's own accessibility API, so a few props per control go a long way.

## How a screen reader sees your app, step by step

1. It walks the tree of **accessible elements**. `Pressable`, `Text` and `TextInput` are focusable; a plain `View` is not unless you set `accessible`.
2. For each element it reads the **label**, then the **role** ("button", "header"), then the **state** ("disabled", "selected").
3. Double-tapping activates the focused element, which calls `onPress`.
4. If you give no label, it reads the text inside. An icon-only button with no text is read as just "button", which is useless.

| Prop (newer alias) | Effect |
|---|---|
| `accessibilityLabel` (`aria-label`) | Spoken name of the control |
| `accessibilityRole` (`role`) | "button", "header", "link" and so on |
| `accessibilityState` (`aria-disabled`, `aria-selected`) | Spoken state |
| `accessibilityHint` | What happens on activate |
| `accessible` | Groups a View and its children into one element |
| `aria-hidden` | Hides decorative content from the screen reader |

## Touch target size

```javascript
function minTapTarget(px) {
  const min = 44; // iOS HIG minimum, in points
  return px < min ? min : px;
}
console.log(minTapTarget(32));
```

```output
44
```

Apple recommends at least 44 by 44 points, and Android's Material guidance asks for 48 by 48 dp. If the icon must look small, keep it small and add `hitSlop` so the touchable area is bigger than the drawing.

## Speak numbers the way people say them

```javascript
function dueLabel(amount, head) {
  const words = amount.toLocaleString("en-IN");
  return `${head} fee due, ${words} rupees`;
}
console.log(dueLabel(18000, "Hostel"));
console.log(dueLabel(125000, "Tuition"));
```

```output
Hostel fee due, 18,000 rupees
Tuition fee due, 1,25,000 rupees
```

A visual "Rs 18,000" may be read as "R S eighteen thousand". A label written for the ear removes the guesswork.

## A complete accessible row

```javascript
// nocheck
import { Ionicons } from "@expo/vector-icons";
import { Pressable, StyleSheet, Text, View } from "react-native";

export default function FeeDueRow({ head, amount, onPay }) {
  return (
    <View style={styles.row}>
      <Text style={styles.text} maxFontSizeMultiplier={2}>
        {head}: Rs {amount.toLocaleString("en-IN")}
      </Text>
      <Pressable
        onPress={onPay}
        accessibilityRole="button"
        accessibilityLabel={`Pay ${head} fee, ${amount} rupees`}
        accessibilityHint="Opens the payment screen"
        hitSlop={12}
        style={styles.payButton}
      >
        <Ionicons name="card-outline" size={24} color="#087f5b" aria-hidden={true} />
      </Pressable>
    </View>
  );
}

const styles = StyleSheet.create({
  row: { flexDirection: "row", alignItems: "center", padding: 16, gap: 12 },
  text: { flex: 1, fontSize: 16 },
  payButton: { minWidth: 44, minHeight: 44, alignItems: "center", justifyContent: "center" },
});
```

`maxFontSizeMultiplier={2}` still lets text grow with the system setting, but caps it so the row does not break. Use `flex: 1` and wrapping text rather than fixed heights, so large fonts push content down instead of clipping it.

## React Native vs Flutter

| Idea | React Native | Flutter |
|---|---|---|
| Spoken name | `accessibilityLabel` | `Semantics(label: ...)` |
| Hide decoration | `aria-hidden` | `ExcludeSemantics` |
| Font scaling | On by default, cap with `maxFontSizeMultiplier` | `MediaQuery.textScalerOf` |

> tip: Turn on **VoiceOver** or **TalkBack** for one walkthrough of your mini project. Unlabeled icons and wrong reading order show up within a minute.

> warn: `opacity: 0` hides a Pressable visually but it still receives touches and screen-reader focus. To remove it, do not render it at all, or use `pointerEvents="none"` together with `aria-hidden`.

?? accessibilityLabel helps? | SEO | Screen reader* | Metro | It is the spoken name of the control.
?? 44px touch target? | Android only | Recommended minimum* | Optional | Apple's guidance is 44 by 44 points; fingers miss smaller targets.

Q: Difference vs web aria-label?
A: Same idea. React Native maps the prop to the platform accessibility API (UIAccessibility on iOS, AccessibilityNodeInfo on Android) instead of a DOM attribute, and since React Native 0.71 it even accepts `aria-label` and `role` as aliases.
T: Accessibility

Q: How do you tell a screen-reader user that a payment succeeded when nothing gets focus?
A: Call `AccessibilityInfo.announceForAccessibility("Payment successful")`, or render the message in a view with `accessibilityLiveRegion="polite"` on Android so changes are read automatically.
T: Accessibility
