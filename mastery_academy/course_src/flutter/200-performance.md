---
id: fl-performance
title: Performance: rebuilds, lists and the profiler
level: 3
minutes: 13
module: Part 7: Advanced
---
Flutter aims for 60 frames per second (16 ms per frame; 8 ms at 120 Hz). The two things that miss it are **doing too much in `build`** and **doing too much work on the main thread**.

## Measure first

- Run in **profile mode** on a real device: `flutter run --profile`. Debug mode is slow on purpose.
- Open **DevTools**: the Performance view shows frames that took too long, the CPU profiler shows hot functions, the memory view shows leaks.
- Turn on "Track widget rebuilds" to see what rebuilds more than you expect.

## The usual fixes, in order

1. **`const` constructors** wherever possible: Flutter skips rebuilding a const subtree.
2. **Smaller `build` scopes**: split a big widget so a change rebuilds only the part that needs it. With Riverpod use `ref.watch(provider.select((s) => s.field))` to watch one field.
3. **Lazy lists**: `ListView.builder`, never a `Column` of 500 children.
4. **Do not do work in build**: no sorting, parsing or filtering there. Compute once in a provider or in `initState`.
5. **`RepaintBoundary`** around something that animates constantly, so it repaints alone.
6. **Image sizes**: decode images at the size you show them (`cacheWidth`), and cache network images.
7. **Heavy parsing off the main thread**: `compute(parseFn, data)` or an `Isolate`.

```dart
import 'package:flutter/foundation.dart';

List<int> sortLarge(List<int> data) => (List.of(data)..sort());

Future<List<int>> sortInBackground(List<int> data) => compute(sortLarge, data);
```

`compute` runs the function in another isolate, so the UI keeps drawing while it works. Isolates do not share memory, so the data is copied; the function must be top-level or static.

## Jank you can see

| Symptom | Likely cause |
|---|---|
| Stutter the first time an animation runs | Shader compilation; test on a real device in profile mode |
| Scroll jank on a long list | Heavy `itemBuilder`, big images |
| Slow screen open | Work in `initState` or `build` on the main thread |
| Memory climbs | Controllers or subscriptions not disposed |

> tip: Never optimise from a guess. One profile run beats an hour of reading code.

?? Which mode should you use to judge performance? | Debug | Profile mode on a real device* | The simulator in debug | Debug mode includes checks that make the app slow.
?? What does `compute` do? | Caches a value | Runs a function in another isolate off the main thread* | Rebuilds a widget | It keeps heavy work from blocking frames.

Q: How would you debug a janky list?
A: Profile on a real device in profile mode and check DevTools. Common causes are building too much in `itemBuilder`, large undecoded images, and rebuilding the whole list for a small change. Fixes are `ListView.builder`, `const` widgets, sized and cached images, `select` to narrow rebuilds, and moving parsing to an isolate.
T: Performance
