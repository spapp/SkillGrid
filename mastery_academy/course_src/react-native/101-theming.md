---
id: rn-theming
title: Theming and dark mode
level: 2
minutes: 13
module: Part 6: Polish
---
Students check fee dues in a dark hostel room at midnight, so **dark mode** is expected, and a white screen at full brightness feels broken. The fix is not to sprinkle `if (dark)` checks everywhere. Like Flutter's `ThemeData`, you keep every colour and spacing value in one **theme object**, pick light or dark once, and let components read from it.

## How it works, step by step

1. Define **tokens**: named values such as `colors.background`, `colors.text`, `spacing.md`.
2. Build one object per scheme (light and dark) with the same keys.
3. Read the system setting with `useColorScheme()`, which returns `"light"` or `"dark"` (or a "no preference" value on some devices, which you treat as light) and re-renders when the user flips the setting.
4. Pass the chosen theme down through Context, so any component can call `useTheme()`.
5. In Expo, set `"userInterfaceStyle": "automatic"` in `app.json`; otherwise the app stays locked to light mode.

```javascript
const light = { bg: "#ffffff", text: "#212529", accent: "#087f5b" };
const dark = { bg: "#121212", text: "#f8f9fa", accent: "#38d9a9" };
function pick(scheme) {
  return scheme === "dark" ? dark : light;
}
console.log(pick("dark").accent);
```

```output
#38d9a9
```

## A complete themed screen

```javascript
// nocheck
import { createContext, useContext } from "react";
import { StyleSheet, Text, useColorScheme, View } from "react-native";

const lightTheme = {
  colors: { background: "#ffffff", text: "#212529", accent: "#087f5b" },
  spacing: { md: 16 },
};
const darkTheme = {
  colors: { background: "#121212", text: "#f8f9fa", accent: "#38d9a9" },
  spacing: { md: 16 },
};

const ThemeContext = createContext(lightTheme);

export function useTheme() {
  return useContext(ThemeContext);
}

function DueCard() {
  const theme = useTheme();
  return (
    <View style={[styles.card, { backgroundColor: theme.colors.background, padding: theme.spacing.md }]}>
      <Text style={{ color: theme.colors.text }}>Hostel fee due</Text>
      <Text style={[styles.amount, { color: theme.colors.accent }]}>Rs 18,000</Text>
    </View>
  );
}

export default function App() {
  const scheme = useColorScheme();
  const theme = scheme === "dark" ? darkTheme : lightTheme;
  return (
    <ThemeContext value={theme}>
      <View style={[styles.screen, { backgroundColor: theme.colors.background }]}>
        <DueCard />
      </View>
    </ThemeContext>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, justifyContent: "center" },
  card: { borderRadius: 12, margin: 16 },
  amount: { fontSize: 24, fontWeight: "700" },
});
```

Static parts (radius, font size) live in `StyleSheet.create`; colours that change with the scheme are added in an array style, so the later entry wins.

| Token | Use |
|---|---|
| `colors.background` | Screen base |
| `colors.text` | Body copy |
| `colors.accent` | Buttons, amounts, links |
| `spacing.md` | 16 points of padding |

## React Native vs Flutter

| Idea | React Native | Flutter |
|---|---|---|
| System setting | `useColorScheme()` | `MediaQuery.platformBrightnessOf(context)` |
| Theme object | Your own object in Context | `ThemeData` with `theme` and `darkTheme` |
| Read it | `useTheme()` hook | `Theme.of(context)` |

> tip: If you add an in-app toggle (System / Light / Dark), store the choice in AsyncStorage under a key like `theme` and fall back to `useColorScheme()` when it is "System".

> warn: Hard-coded `#fff` in fifty files makes dark mode impossible. Spot it by searching the project for hex colours during code review; every colour outside the theme file is a bug waiting to happen.

> note: Check contrast in both schemes. A green that reads well on white can be too dark on `#121212`, which is why `accent` has a lighter value in the dark theme.

?? useColorScheme reads? | Battery | System light/dark* | Redux | It returns the OS appearance preference and updates when it changes.
?? Theme object centralizes? | Network | Colours and spacing* | Navigation | Design tokens in one place.

Q: React Navigation theming?
A: Pass a `theme` prop to the navigation container (`NavigationContainer`, or the component from `createStaticNavigation`). Start from the built-in `DefaultTheme` or `DarkTheme` and override `colors` such as `primary`, `background`, `card` and `text`, so headers, tab bars and screen backgrounds match your palette.
T: Theming

Q: Why use Context for the theme instead of importing a theme file everywhere?
A: A plain import is fixed at load time, so it cannot switch when the user changes the system setting or your toggle. Context re-renders consumers when the theme value changes.
T: Theming
