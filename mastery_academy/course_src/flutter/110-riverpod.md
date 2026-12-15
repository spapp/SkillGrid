---
id: fl-riverpod
title: Riverpod: providers, notifiers and AsyncValue
level: 2
minutes: 14
module: Part 4: State and architecture
---
Riverpod keeps your state in **providers** outside the widget tree. Widgets *watch* a provider and rebuild when it changes.

## Setup

Add `flutter_riverpod`, then wrap the app in a `ProviderScope`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() => runApp(const ProviderScope(child: MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(home: Scaffold(body: Center(child: Text('Providers are ready'))));
}
```

## A simple value and a Notifier

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Counter extends Notifier<int> {
  @override
  int build() => 0;

  void increment() => state++;
}

final counterProvider = NotifierProvider<Counter, int>(Counter.new);

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    return Scaffold(
      body: Center(child: Text('$count')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(counterProvider.notifier).increment(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

- `ref.watch` in `build`: rebuild when it changes.
- `ref.read` in a callback: read once, do not subscribe.
- Assigning to `state` notifies every watcher.

## Loading data: FutureProvider and AsyncValue

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final greetingProvider = FutureProvider<String>((ref) async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Hello from the server';
});

class GreetingView extends ConsumerWidget {
  const GreetingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final greeting = ref.watch(greetingProvider);
    return greeting.when(
      loading: () => const CircularProgressIndicator(),
      error: (e, _) => Text('Failed: $e'),
      data: (text) => Text(text),
    );
  }
}
```

`AsyncValue` forces you to handle all three situations (loading, error, data), so you cannot forget the error case.

## Parameters and dependencies

`FutureProvider.family` takes an argument (for example a course id). One provider can `ref.watch` another, so a chain of data is rebuilt automatically when its source changes.

> warn: Do not call `ref.read` inside `build` to get data you display. It will not rebuild. Use `watch` for anything the UI shows.

?? When do you use ref.read instead of ref.watch? | In build, always | In event handlers and callbacks* | Never | `read` fetches once without subscribing, which is what a tap handler needs.
?? What does AsyncValue.when force you to do? | Cache the data | Handle loading, error and data* | Use Streams | All three states must be given, so a missing error case is a compile error.

Q: What are the main benefits of Riverpod over Provider?
A: Providers are global, compile-safe values that do not depend on `BuildContext`, so they can be read from other providers and from tests. It handles async state with `AsyncValue`, supports parameters with `family`, disposes state automatically when nothing listens, and avoids many runtime errors Provider has.
T: State
