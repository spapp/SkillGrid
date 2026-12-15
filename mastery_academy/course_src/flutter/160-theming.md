---
id: fl-theming
title: Theming, dark mode and design tokens
level: 2
minutes: 10
module: Part 6: Polish
---
A theme is how you change the look of the whole app in one place instead of in a hundred widgets.

```dart
import 'package:flutter/material.dart';

ThemeData buildTheme(Brightness brightness) {
  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3B4CCA), brightness: brightness),
    textTheme: const TextTheme(bodyLarge: TextStyle(height: 1.5)),
  );
}

class ThemedApp extends StatelessWidget {
  const ThemedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: Text('Primary colour', style: TextStyle(color: Theme.of(context).colorScheme.primary)),
          ),
        ),
      ),
    );
  }
}
```

Read colours with `Theme.of(context).colorScheme`, never hard-code a colour inside a widget. Then dark mode, high contrast and re-branding cost nothing.

## Design tokens in three layers

Large apps add a layer between "a hex colour" and "a button":

1. **Foundations**: raw values (palette, spacing scale, radii).
2. **Semantics**: meaning (`background`, `textPrimary`, `accent`, `danger`).
3. **Theme**: each mode maps the semantic names to foundations (light, dark, sepia).

Components read only semantic names. To add a theme you write one mapping and touch no component. The `mastery_ui` package in this app is built exactly this way.

## Accessibility is part of theming

- Respect the user's text size: do not clamp `textScaler` to 1.0.
- Keep contrast ratios high enough (4.5:1 for body text).
- Give icon buttons a `tooltip`; it becomes the screen-reader label.

?? Why read colours from Theme instead of hard-coding them? | It compiles faster | One change restyles the whole app, including dark mode* | Flutter requires it | Widgets stay consistent and themeable.
?? What does the semantic layer of design tokens contain? | Hex colours | Names for purpose, like textPrimary* | Widgets | Components use names, and each theme decides the actual colour.

Q: How do you support dark mode and a design system in Flutter?
A: Build a ThemeData for light and dark from one ColorScheme seed or token set, pass both to MaterialApp with themeMode, and read colours and text styles from Theme.of(context) instead of hardcoding them. Custom tokens go in a ThemeExtension so widgets read them the same way.
T: Theming
