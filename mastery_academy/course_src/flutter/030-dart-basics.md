---
id: fl-dart-basics
title: Dart you need on day one
level: 1
minutes: 12
module: Part 2: Dart and widgets
---
Dart looks familiar if you know Swift, Kotlin, Java or TypeScript. It is typed, has classes, and compiles ahead of time for release.

## Variables

```dart
void main() {
  var name = 'Asha';          // type inferred as String
  final age = 29;             // set once, at runtime
  const pi = 3.14159;         // fixed at compile time
  String? nickname;           // may be null
  print('$name is $age');     // string interpolation
  print(nickname ?? 'none');  // use a default when null
}
```

- `var` lets the type be inferred. `final` is set once. `const` is a compile-time constant and lets Flutter reuse widgets.
- A type ending in `?` can be null. Without `?` it can never be null. This is **null safety** and it removes a whole class of crashes.

## Null operators

| Operator | Meaning |
|---|---|
| `a ?? b` | Use `a`, or `b` if `a` is null |
| `a?.length` | Read only if `a` is not null |
| `a ??= b` | Assign `b` only when `a` is null |
| `a!` | "I promise this is not null". It crashes if you are wrong, so avoid it |

## Functions and named parameters

```dart
String greet(String name, {String greeting = 'Hello', required int times}) {
  return List.filled(times, '$greeting, $name').join('\n');
}

void main() {
  print(greet('Asha', times: 2));
}
```

Named parameters are written `{...}`. Callers must write the name, so calls read clearly. `required` means the caller must provide it. Most Flutter widgets use named parameters.

## Collections

```dart
void main() {
  final numbers = [1, 2, 3, 4];
  final even = numbers.where((n) => n.isEven).toList();
  final doubled = numbers.map((n) => n * 2).toList();
  final ages = {'Asha': 29, 'Ravi': 31};
  final unique = {1, 2, 2, 3};
  print([even, doubled, ages['Asha'], unique]);
}
```

Lists use `[]`, maps and sets use `{}`. `where`, `map` and `fold` return lazy iterables, so call `.toList()` when you need a list.

## Classes

```dart
class Course {
  const Course({required this.title, this.lessons = 0});

  final String title;
  final int lessons;

  String get summary => '$title ($lessons lessons)';
}

void main() {
  const c = Course(title: 'Flutter', lessons: 40);
  print(c.summary);
}
```

?? What does `String?` mean? | A string of unknown length | A string that may be null* | A string that is optional to print | A `?` after a type allows null. Without it the value can never be null.
?? Which keyword makes a compile-time constant? | final | var | const* | `const` is decided at compile time, `final` at runtime.
?? What does `required` do on a named parameter? | Makes it faster | Forces callers to pass it* | Gives it a default | The code will not compile without it.

Q: What is the difference between `final` and `const` in Dart?
A: Both mean the variable is not reassigned. `final` is assigned once at runtime, so its value can come from a computation or a network call. `const` must be known at compile time and the object is created once and reused, which is why `const` widgets are cheaper for Flutter to rebuild.
T: Dart

Q: What is null safety?
A: A type system feature where types are non-nullable by default. A value can only be null if its type ends in `?`. The compiler forces you to handle null before using such a value, which removes most null-reference crashes.
T: Dart
