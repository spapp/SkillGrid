---
id: cpp-types-auto
title: Types, const and auto
level: 1
minutes: 9
module: Part 2: C++ fundamentals
---
Output-prediction questions in placement tests love `auto`, integer division and `const`. One wrong guess about a type changes the printed answer, so know exactly what type each variable gets.

C++ keeps C's integer and floating types and adds **`bool`** (true/false), **`auto`** (let the compiler deduce the type from the initializer) and stricter **`const`** for values that must not change.

## Common types

| Type | Example | Typical size | Note |
|---|---|---|---|
| `int` | `1500` | 4 bytes | Whole numbers |
| `long long` | `9000000000LL` | 8 bytes | Large totals |
| `double` | `82.5` | 8 bytes | Decimals, default for `2.5` literals |
| `char` | `'A'` | 1 byte | One character |
| `bool` | `true` | 1 byte | Prints as 1 or 0 |

## Fee with const and auto

```cpp
#include <iostream>

int main() {
  const int tuition = 12000;
  auto lab = 1500;
  auto total = tuition + lab;
  std::cout << "Total Rs " << total << "\n";
  return 0;
}
```

```output
Total Rs 13500
```

`lab` is an `int` because `1500` is an int literal; `total` is `int + int`, so also `int`.

## How auto deduces, step by step

1. Look at the type of the right-hand side.
2. Drop top-level `const` and references (`const int` becomes `int`).
3. That is the variable's type, fixed for its whole life.

```cpp
#include <iostream>

int main() {
  auto avg = 245 / 3;
  auto exact = 245 / 3.0;
  bool passed = avg >= 35;
  std::cout << avg << " " << exact << " " << passed << "\n";
  std::cout << std::boolalpha << passed << "\n";
  return 0;
}
```

```output
81 81.6667 1
true
```

`245 / 3` is integer division, so `avg` is the int `81`. One `double` operand makes `exact` a double. `std::boolalpha` prints `true` instead of `1`.

> note: `auto` still has a real type at compile time — it is not a dynamic "any" type like Python. Assigning a string to `avg` later would not compile.

> warn: `const int x; x = 5;` is illegal — a const must be given its value at declaration. Also `auto avg = 245 / 3;` is int, not double; write `3.0` when you want decimals.

?? const on tuition means? | Faster CPU | Cannot reassign tuition* | Global only | A const value is fixed after initialization.
?? auto lab = 1500 deduces? | double | int* | long | 1500 is an int literal, so auto deduces int.
?? auto avg = 245 / 3 prints? | 81.6667 | 81* | 82 | Both operands are int, so integer division truncates.

Q: When should you avoid auto in exams?
A: When the type is not obvious from the right-hand side — teachers may ask you to write explicit types on paper, and explicit types make integer-versus-double mistakes easier to spot.
T: Types
