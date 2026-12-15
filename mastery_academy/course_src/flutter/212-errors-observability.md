---
id: fl-errors
title: Errors, crash reporting and logs
level: 3
minutes: 10
module: Part 7: Advanced
---
Users will hit errors you never saw. The app should fail politely and tell you what happened.

## Three places errors go

| Kind | Where it lands | Catch it with |
|---|---|---|
| Error during build, layout or paint | Red (debug) or grey (release) box | `FlutterError.onError` |
| Uncaught error in async code | The platform dispatcher | `PlatformDispatcher.instance.onError` |
| Expected failure (no network, 404) | Your code | `try` and `catch`, typed results |

```dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void report(Object error, StackTrace? stack) {
  debugPrint('error: $error');
}

void main() {
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    report(details.exception, details.stack);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    report(error, stack);
    return true;
  };
  runApp(const MaterialApp(home: Scaffold()));
}
```

In a real app `report` sends to a crash service such as Firebase Crashlytics or Sentry.

## Expected failures are not crashes

Turn them into state the UI can show: an `AsyncValue.error` in Riverpod, or a result type with success and failure. Every screen that loads data needs three looks: loading, error with a retry button, and empty.

## Logs that help

- Log events with context (screen, id, status code), never personal data, tokens or passwords.
- Use a log level, and keep verbose logs out of release builds.
- Upload debug symbols for obfuscated builds (`--split-debug-info`), or crash stacks are unreadable.

> warn: A catch block that swallows the error and does nothing is worse than a crash: you will never hear about the bug.

?? Which handler sees an error thrown in a build method? | PlatformDispatcher.onError | FlutterError.onError* | A try around runApp | Framework errors go through FlutterError.
?? What must you keep to read stacks from an obfuscated release build? | The source maps of the web | The split debug info symbols* | Nothing | Upload the symbols to your crash service.

Q: How do you set up error handling in a production Flutter app?
A: Set FlutterError.onError for framework errors and PlatformDispatcher.instance.onError for uncaught async errors, and send both to a crash service with symbols uploaded. Model expected failures as state the UI shows with a retry. Log with context but without personal data.
T: Reliability
