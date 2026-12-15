---
id: fl-adaptive-accessible
title: Adaptive layouts, accessibility and other languages
level: 2
minutes: 11
module: Part 6: Polish
---
One codebase runs on a small phone, a tablet, a foldable, the web and a desktop. A good app adapts to the space it gets, works with a screen reader and large text, and speaks the user's language.

## Adapt to the space, not the device

Ask "how wide am I?", not "am I a tablet?". `LayoutBuilder` gives the constraints of the widget's parent; `MediaQuery.sizeOf(context)` gives the whole window.

```dart
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      if (constraints.maxWidth >= 840) {
        return const Row(children: [
          SizedBox(width: 320, child: Placeholder()),
          Expanded(child: Placeholder()),
        ]);
      }
      return const Placeholder();
    });
  }
}
```

| Width | Common pattern |
|---|---|
| under 600 | One pane, bottom navigation bar |
| 600 to 840 | One pane, navigation rail |
| 840 and up | List and detail side by side, rail or drawer |

Use `MediaQuery.sizeOf` instead of `MediaQuery.of(context).size`: it rebuilds only when the size changes, not when the keyboard or text scale changes.

## Accessibility

- Every tappable icon needs a label: `IconButton(tooltip: 'Delete', ...)` also feeds the screen reader.
- Wrap custom drawings in `Semantics(label: ..., child: ...)`; hide decoration with `ExcludeSemantics`.
- Tap targets at least 48 by 48.
- Let text grow. Test with the largest system text size; use `Flexible` and wrapping instead of fixed heights.
- Do not use colour alone to show state; add an icon or text.
- Turn on TalkBack (Android) or VoiceOver (iOS) once per release and walk the main flow.

## Other languages

Add `flutter_localizations` and `intl`, write strings in ARB files (`app_en.arb`, `app_hi.arb`), and run code generation. Then `AppLocalizations.of(context)!.greeting(name)` returns the right text. Plurals and dates go through `intl` too, never string concatenation. Right-to-left languages flip layouts automatically if you use `start` and `end` instead of `left` and `right`.

> tip: Run your app once with text scale at 200 percent. Most layout bugs show up in a minute.

?? What should decide a two-pane layout? | The device model | The available width* | The operating system | A large phone in landscape can be wider than a small tablet.
?? Which helps a screen reader most for an icon button? | A bigger icon | A tooltip or semantics label* | A brighter colour | The label is what the screen reader says.

Q: How do you make a Flutter app work on phones, tablets and desktop?
A: Lay out by available width with LayoutBuilder or MediaQuery.sizeOf and a few breakpoints, switch navigation (bottom bar, rail, drawer) and show list and detail side by side when there is room. Keep widgets small so the same pieces compose into both layouts, and test with large text, keyboard and mouse.
T: Adaptive UI

Q: What do you check for accessibility before a release?
A: Labels on icon buttons and custom drawings, 48 point tap targets, layouts that survive the largest text size, information not carried by colour alone, sensible focus order, and one walk through the main flow with VoiceOver or TalkBack.
T: Accessibility
