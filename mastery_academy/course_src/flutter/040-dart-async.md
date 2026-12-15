---
id: fl-dart-async
title: Future, async, await and Stream
level: 1
minutes: 9
module: Part 2: Dart and widgets
---
Apps wait for things: a network call, a file, a timer. Dart does this without freezing the screen.

A **Future** is one value that arrives later. A **Stream** is many values over time.

```dart
Future<String> fetchGreeting() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Hello';
}

Stream<int> counter() async* {
  for (var i = 1; i <= 3; i++) {
    await Future.delayed(const Duration(milliseconds: 300));
    yield i;
  }
}

Future<void> main() async {
  print(await fetchGreeting());
  await for (final n in counter()) {
    print(n);
  }
}
```

- `async` marks a function that returns a Future. `await` pauses *that function* until the value is ready, while the rest of the app keeps running.
- `async*` and `yield` make a Stream.
- Use `try` and `catch` around `await` to handle failures.

## In the UI

Flutter has two small widgets for these: `FutureBuilder` shows something different while loading, on error and when done. `StreamBuilder` rebuilds each time a new value arrives. With Riverpod you will usually use `AsyncValue.when` instead (Part 6).

> warn: Never `await` inside `build`. The build method must be quick and pure. Start async work in `initState`, a button handler or a provider.

?? What does `await` do? | Blocks the whole app | Pauses only the current function until the Future completes* | Cancels the Future | Other code and the UI keep running.
?? Which type gives you many values over time? | Future | Stream* | List | A Stream emits zero or more values as they become available.

Q: What is the difference between a Future and a Stream?
A: A Future delivers one value or one error later, like a single network call. A Stream delivers many values over time, like location updates or a database watch. You await a Future; you listen to a Stream or use StreamBuilder, and you cancel the subscription when done.
T: Async
