---
id: fl-navigation-basic
title: Moving between screens
level: 1
minutes: 9
module: Part 3: Building screens
---
A screen in Flutter is just a widget. **Navigation** is a stack of screens: push one on top to go forward, pop it to go back.

```dart
import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Courses')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final picked = await Navigator.of(context).push<String>(
              MaterialPageRoute(builder: (_) => const DetailScreen()),
            );
            debugPrint('Came back with $picked');
          },
          child: const Text('Open'),
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.of(context).pop('Flutter'),
          child: const Text('Pick Flutter'),
        ),
      ),
    );
  }
}
```

`push` returns a Future that completes when the screen is popped, with whatever value `pop` passed back.

## When push is not enough

This basic `Navigator` is perfect for simple apps. For real apps you want **named routes with URLs** so that a web link, a notification or a deep link opens the right screen. That is `go_router`, covered in the intermediate part.

?? What does `Navigator.pop(context, value)` do? | Opens a new screen | Closes the screen and returns value to the caller* | Clears the stack | The Future from `push` completes with that value.

Q: How do you return a value from a screen you pushed?
A: Await Navigator.push, which returns a Future, and call Navigator.pop(context, value) on the second screen. Check that the first screen is still mounted before using context after the await.
T: Navigation
