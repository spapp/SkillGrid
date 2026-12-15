---
id: fl-state-ladder
title: State: where data should live
level: 2
minutes: 10
module: Part 4: State and architecture
---
"State" is any data that changes while the app runs. The skill is deciding **where it lives**. Put it as low as possible, and move it up only when more widgets need it.

## The ladder

| Where | For | Tools |
|---|---|---|
| Inside one widget | A toggle, a text field, an animation | `StatefulWidget`, `setState` |
| Shared by a few nearby widgets | A selected tab, a form | Lift state to the common parent, pass it down |
| Shared across screens | The signed-in user, settings, a cart | A state-management library |
| Saved between launches | Progress, preferences | `shared_preferences`, a database, files |

## Why not setState everywhere?

`setState` rebuilds the whole widget it belongs to and cannot be reached from a different screen. Once a second screen needs the same data, you either pass it through many constructors ("prop drilling") or you use a library that makes it available anywhere.

## Libraries in one table

| Library | Idea | Good for |
|---|---|---|
| Provider | `InheritedWidget` made easy | Small apps, simple sharing |
| **Riverpod** | Compile-safe providers, no `BuildContext` needed to read | Most new apps; testable |
| Bloc | Events in, states out, strict structure | Large teams, strict audit trails |
| GetX, MobX, signals | Other styles | Taste and team habit |

This course uses **Riverpod** because it is easy to test and has little ceremony. Everything you learn about *where state lives* applies to any of them.

> tip: Ask two questions of every piece of data: *who needs to read it?* and *what must survive a restart?* The answers pick the rung of the ladder.

?? A text field's current text is used only by that field. Where should it live? | A global provider | The widget's own State* | A database | Local, short-lived data belongs in the widget.
?? What is "prop drilling"? | A kind of animation | Passing data through many widgets that do not use it* | A build mode | Libraries like Riverpod avoid it by letting any widget read shared state.

Q: How do you choose a state management approach?
A: Start with the smallest scope: local state for one widget, lifted state for a few, and a library only when data is shared across screens or must outlive a widget. Choose the library for testability and team familiarity, not fashion. The key discipline is deciding where each piece of data lives.
T: State
