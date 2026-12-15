---
id: fl-isolates
title: Concurrency: the event loop and isolates
level: 3
minutes: 11
module: Part 7: Advanced
---
Dart runs your code on one thread per **isolate**. `async` and `await` do not make code run in parallel; they let the thread do other work while it waits for I/O. CPU-heavy work still blocks the UI.

## The event loop

The main isolate takes events one at a time: a tap, a timer, a finished network call, a frame. Each one runs to completion. If one takes 200 ms, no frame is drawn for 200 ms.

| Work | Blocks frames? | What to do |
|---|---|---|
| Network or file wait | No, `await` yields | Plain `async` |
| Parsing 5 MB of JSON | Yes | Move to another isolate |
| Image filters, crypto, big sorts | Yes | Move to another isolate |

## Isolate.run

An isolate has its own memory. You send data in, get a result back; the data is copied.

```dart
import 'dart:convert';
import 'dart:isolate';

Future<List<dynamic>> parseBig(String body) {
  return Isolate.run(() => jsonDecode(body) as List<dynamic>);
}
```

`Isolate.run` starts an isolate, runs the function, returns the result and shuts the isolate down. `compute` from Flutter does the same and also works on the web (where it runs on the main thread, since the web has no isolates).

## Long-lived workers

For a stream of jobs, spawn one isolate and talk to it with a `SendPort` and `ReceivePort` instead of starting a new isolate for each job. Plugins that call platform code need `BackgroundIsolateBinaryMessenger.ensureInitialized` inside the new isolate.

## Futures in parallel

Independent network calls can wait together:

```dart
Future<int> a() async => 1;
Future<int> b() async => 2;

Future<int> both() async {
  final results = await Future.wait([a(), b()]);
  return results[0] + results[1];
}
```

> tip: If the profiler shows one long frame with your parse function in it, that is the moment for an isolate. Not before.

?? Does `await` make CPU work run in parallel? | Yes | No, it only waits without blocking on I/O* | Only on Android | Heavy CPU work still blocks the isolate it runs on.
?? What happens to data sent to another isolate? | It is shared | It is copied* | It is deleted | Isolates do not share memory.

Q: What is the difference between async and an isolate in Dart?
A: async and await let one isolate wait for I/O without blocking, but all code still runs on that one thread. An isolate is a separate thread with its own memory, so CPU-heavy work there does not block frames. Data passes by message and is copied. Use Isolate.run or compute for one-off heavy work.
T: Concurrency
