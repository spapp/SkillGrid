---
id: fl-animation
title: Animation: implicit, explicit and custom painting
level: 2
minutes: 12
module: Part 6: Polish
---
Pick the simplest tool that works.

| Level | Tool | Use when |
|---|---|---|
| 1 | Implicit widgets: `AnimatedContainer`, `AnimatedOpacity`, `AnimatedSwitcher` | A value changes and you want it to glide |
| 2 | `TweenAnimationBuilder` | You animate one value without a controller |
| 3 | `AnimationController` + `AnimatedBuilder` | Looping, sequences, play/pause control |
| 4 | `CustomPainter` | Drawing your own shapes |

## Implicit: change a value and it animates

```dart
import 'package:flutter/material.dart';

class ExpandingBox extends StatefulWidget {
  const ExpandingBox({super.key});

  @override
  State<ExpandingBox> createState() => _ExpandingBoxState();
}

class _ExpandingBoxState extends State<ExpandingBox> {
  bool big = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => big = !big),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        width: big ? 200 : 100,
        height: big ? 200 : 100,
        decoration: BoxDecoration(
          color: big ? Colors.indigo : Colors.teal,
          borderRadius: BorderRadius.circular(big ? 40 : 12),
        ),
      ),
    );
  }
}
```

## Explicit: you own the controller

```dart
import 'package:flutter/material.dart';

class Pulse extends StatefulWidget {
  const Pulse({super.key});

  @override
  State<Pulse> createState() => _PulseState();
}

class _PulseState extends State<Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 1))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) => Transform.scale(scale: 0.8 + 0.2 * _c.value, child: child),
      child: const Icon(Icons.favorite, size: 64, color: Colors.pink),
    );
  }
}
```

`vsync: this` ties the animation to the screen's refresh so it stops when the widget is off screen. Always `dispose` the controller. Pass static parts as `child` so only the scale is rebuilt each frame.

## Custom painting

`CustomPainter` gives you a `Canvas` to draw paths, arcs and text. This app draws its progress rings and lesson diagrams this way. Keep `shouldRepaint` accurate so Flutter only repaints when something changed.

> tip: Animate `opacity` and `transform`, not layout properties like width, wherever you can. They are cheaper because they do not re-run layout.

?? What is the first thing to try for a simple animation? | AnimationController | An implicit animated widget* | CustomPainter | Implicit widgets need no controller and no dispose.
?? Why mix in SingleTickerProviderStateMixin? | To save memory | To give an AnimationController a vsync ticker* | To make widgets const | The ticker drives the animation frame by frame.

Q: When do you use an implicit animation and when an AnimationController?
A: Implicit widgets such as AnimatedContainer or AnimatedOpacity animate from old to new values when a property changes, with no controller; use them for simple state changes. Use an AnimationController with a ticker when you need to start, stop, repeat, reverse or chain animations, drive several properties together, or tie progress to a gesture. Dispose the controller.
T: Animation
