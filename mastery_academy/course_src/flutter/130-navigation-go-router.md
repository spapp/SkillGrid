---
id: fl-go-router
title: go_router: URLs, deep links and tabs
level: 2
minutes: 11
module: Part 5: Navigation and data
---
`go_router` describes your screens as **routes with paths**, like a website. That gives you deep links, the browser back button and shareable URLs on the web.

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(routes: [
  GoRoute(path: '/', builder: (_, _) => const Home()),
  GoRoute(
    path: '/course/:id',
    builder: (_, state) => CourseScreen(id: state.pathParameters['id']!),
  ),
]);

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(routerConfig: router);
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: FilledButton(
            onPressed: () => context.push('/course/flutter'),
            child: const Text('Open Flutter course'),
          ),
        ),
      );
}

class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(id)));
}
```

## `go` or `push`?

- `context.go('/path')` replaces the current location, like typing a URL. Good for tabs and sign-in redirects.
- `context.push('/path')` adds a screen on top, so Back returns to the previous one.

## Tabs that remember their place

`StatefulShellRoute.indexedStack` keeps one navigation stack per tab, so switching tabs does not lose where you were.

## Guards

A `redirect` function can send people elsewhere: for example, to the sign-in or purchase screen when a route needs it. It runs before the screen is built.

> tip: Pass **ids** in the path and look the data up on the screen. Passing whole objects makes deep links and the browser refresh impossible.

?? Why prefer ids in the route path? | They are shorter | The screen can be opened from a link or refresh* | Objects cannot be passed | A URL cannot carry an object, so ids make deep links work.
?? What does context.push do that context.go does not? | Replaces the screen | Adds a screen on top so Back works* | Clears history | `push` keeps the previous screen on the stack.

Q: Why use go_router instead of plain Navigator.push?
A: go_router maps URLs to screens, so deep links, the browser back button and web URLs work, redirects can guard routes such as sign-in, and tabs keep their own stacks with StatefulShellRoute. Navigation state becomes declarative and testable instead of scattered push calls.
T: Navigation
