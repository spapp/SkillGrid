---
id: fl-what-is-flutter
title: What Flutter is and how it draws
level: 1
minutes: 6
module: Part 1: Start here
---
Flutter is a toolkit for building apps for phones, the web and desktop from **one codebase**. You write Dart. Flutter draws every pixel itself instead of asking the phone to draw buttons for it. That is why an app looks the same on an iPhone and on an Android phone.

## The three ideas to hold on to

- **Everything is a widget.** A button, a padding, a screen and the whole app are all widgets.
- **The UI is a function of state.** You describe what the screen should look like for the current data. When the data changes, Flutter rebuilds that description.
- **Widgets are cheap, so rebuild freely.** Rebuilding a widget is not the same as redrawing the screen. Flutter compares the old and new description and only repaints what changed.

> tip: If you remember one sentence, remember this one: *you do not change the screen, you change the data, and the screen follows.*

## One codebase, several targets

| Target | How it runs | Good to know |
|---|---|---|
| iOS and Android | Compiled to native code | Fast start, store release |
| Web | Compiled to JavaScript or WebAssembly | Larger first download, real URLs |
| macOS, Windows, Linux | Compiled to native code | Same widgets, different window |

## Your first app

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: Center(child: Text('Hello, Flutter')),
    ),
  ));
}
```

`runApp` takes a widget and makes it the root of the app. `MaterialApp` sets up the look and navigation. `Scaffold` gives a screen with an app bar and body. `Center` puts its child in the middle. `Text` shows words.

?? What does Flutter use to describe the screen? | Native buttons from each phone | XML layout files | Widgets* | Every screen is a tree of widgets.
?? You want a different screen. What do you change? | The pixels directly | The data the widgets are built from* | The operating system | Flutter rebuilds the description from your data, so you change the data.

Q: What makes Flutter different from React Native?
A: Flutter draws its own pixels with its own engine, so the result is identical on every platform. React Native asks the platform for real native views. Flutter trades a larger runtime for consistency and full control of rendering.
T: Basics
