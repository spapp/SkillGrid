---
id: fl-render-pipeline
title: Under the hood: three trees, keys and BuildContext
level: 3
minutes: 12
module: Part 7: Advanced
---
Widgets are cheap descriptions. Flutter keeps two longer-lived trees behind them, and knowing them explains most "why did my state disappear?" bugs.

## Three trees

| Tree | What it is | Lifetime |
|---|---|---|
| Widget | Immutable configuration you return from `build` | Rebuilt often, thrown away |
| Element | The mounted instance; holds `State` and links parent to child | Kept while the type and key match |
| RenderObject | Layout, painting, hit testing | Kept and updated by its element |

On rebuild Flutter walks the new widgets and asks each element: same `runtimeType` and same `key` as before? If yes, the element and its State are kept and just updated. If no, the old element is thrown away and a new one is made, with fresh State.

`BuildContext` is the element. That is why `Theme.of(context)` works: it looks up the element tree from where you are.

## Layout in one sentence

**Constraints go down, sizes go up, the parent sets the position.** A parent tells a child the min and max width and height; the child picks a size inside them; the parent places it. "Unbounded height" errors happen when a list is put inside a column, which gives it no maximum height.

## Keys

Without keys, Flutter matches children by position. Reorder a list of stateful rows and the State stays with the position, not with the item.

```dart
import 'package:flutter/material.dart';

class Todo {
  const Todo(this.id, this.title);
  final String id;
  final String title;
}

Widget todoList(List<Todo> todos) {
  return ListView(
    children: [
      for (final t in todos)
        CheckboxListTile(
          key: ValueKey(t.id),
          value: false,
          onChanged: (_) {},
          title: Text(t.title),
        ),
    ],
  );
}
```

| Key | Use it when |
|---|---|
| `ValueKey(id)` | Items have a stable id (most cases) |
| `ObjectKey(obj)` | Identity of the object itself matters |
| `UniqueKey()` | Force a fresh State every build (rarely) |
| `GlobalKey` | Reach a State from outside, e.g. a `Form`; costly, use sparingly |

> warn: Never use the list index as a key for a list that can be reordered or filtered; it is the same as no key.

## Custom painting and render objects

`CustomPainter` draws on a canvas and covers charts, rings and diagrams. Write a `RenderObject` only when you need custom layout rules that no combination of widgets gives; it is rare.

?? When is an element and its State kept across a rebuild? | Always | When the widget type and key match* | Only for const widgets | Different type or key means a new element and new State.
?? What is a BuildContext? | A global object | The element for this widget in the tree* | The theme | Lookups like Theme.of walk up from that element.

Q: Why did my TextField lose its text when the list was reordered?
A: Elements are matched by type and position when there are no keys, so the State moved with the position, not with the item. Give each row a ValueKey with a stable id so the element and State follow the item.
T: Keys

Q: Explain the widget, element and render object trees.
A: Widgets are immutable configuration rebuilt freely. Elements are the mounted instances that hold State and are reused when type and key match. Render objects do layout, painting and hit testing and are updated by their element. This split makes rebuilding cheap while keeping state and layout objects alive.
T: Rendering
