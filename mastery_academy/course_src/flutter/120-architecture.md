---
id: fl-architecture
title: Project structure and clean layers
level: 2
minutes: 10
module: Part 4: State and architecture
---
A good structure makes the next feature easy and the next bug obvious.

## Four layers

```
UI (screens, widgets)   -> shows state, sends user actions
Controllers (Notifiers) -> hold screen state, apply business rules
Repositories            -> one place that knows where data comes from
Data sources            -> files, database, HTTP, platform channels
```

Rule: dependencies point **down**. A widget may use a controller, a controller may use a repository, and never the other way round. A repository knows nothing about widgets.

## Folder layout that scales

```
lib/
  app/            app widget, router, theme
  core/           models, data (repositories), networking, utilities
  features/       one folder per feature: learn/, course/, search/ ...
  shared/         widgets used by several features
```

Group by **feature**, not by type. When you work on "search", everything for search is in one folder.

## Models

Keep models small and immutable: `final` fields, a `fromJson` factory, and a `copyWith` if you change them. A sealed class is a good fit for "one of several shapes", such as the blocks of a lesson:

```dart
sealed class Block {
  const Block();
}

class TextBlock extends Block {
  const TextBlock(this.text);
  final String text;
}

class CodeBlock extends Block {
  const CodeBlock(this.code);
  final String code;
}

String describe(Block b) => switch (b) {
      TextBlock(:final text) => 'text: $text',
      CodeBlock(:final code) => 'code: ${code.length} chars',
    };
```

The compiler checks the `switch` is exhaustive, so adding a new block type makes every `switch` that forgot it fail to compile.

> tip: If you cannot say in one sentence what a class is responsible for, it is doing too much. Split it.

?? In a layered app, which direction may dependencies point? | Any direction | Down, from UI toward data* | Up, from data to UI | The UI depends on controllers, controllers on repositories, never the reverse.
?? Why group code by feature instead of by type? | It compiles faster | Everything for one feature sits together* | It is required by Flutter | You open one folder to understand or change a feature.

Q: How would you structure a large Flutter app?
A: Separate UI, state controllers, repositories and data sources, with dependencies pointing downward, and group files by feature. Keep models immutable, put side effects in repositories, and inject dependencies through providers so each layer can be tested alone.
T: Architecture
