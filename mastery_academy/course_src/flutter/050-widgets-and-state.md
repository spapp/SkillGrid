---
id: fl-widgets-state
title: Widgets, StatelessWidget and StatefulWidget
level: 1
minutes: 11
module: Part 2: Dart and widgets
---
A widget is a small description of a piece of UI. You build screens by putting widgets inside widgets, forming a **widget tree**.

## StatelessWidget

Use it when the widget depends only on what you pass in.

```dart
class Greeting extends StatelessWidget {
  const Greeting({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Text('Hello, $name');
  }
}
```

## StatefulWidget

Use it when the widget owns data that changes over time, such as a counter or a text field.

```dart
class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Tapped $count times'),
        ElevatedButton(
          onPressed: () => setState(() => count++),
          child: const Text('Tap'),
        ),
      ],
    );
  }
}
```

`setState` tells Flutter "my data changed, call `build` again". Changing `count` without `setState` updates the variable but not the screen.

## The life of a State object

| Method | When it runs | Use it for |
|---|---|---|
| `initState` | Once, before the first build | Create controllers, start listening |
| `build` | Every time the state changes | Describe the UI, nothing else |
| `didUpdateWidget` | When the parent passes new values | React to changed inputs |
| `dispose` | Once, when removed | Release controllers and subscriptions |

> tip: Whatever you create in `initState` (a `TextEditingController`, an `AnimationController`, a stream subscription), release in `dispose`. Forgetting this is the most common leak.

?? Your counter variable changes but the screen does not. What is missing? | A hot restart | A call to setState* | A const constructor | `setState` marks the widget dirty so `build` runs again.
?? Where should you release a controller? | build | initState | dispose* | `dispose` runs once when the State is removed from the tree.

Q: When should you use StatefulWidget instead of StatelessWidget?
A: Use StatefulWidget when the widget itself owns data that changes during its life, such as a text controller, an animation, or a local toggle. If the data is shared by several widgets or must survive navigation, it belongs in app-level state management instead, and the widget can usually stay stateless.
T: Widgets
