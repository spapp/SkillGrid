---
id: cpp-start-here
title: Start here — C++ after C
level: 1
minutes: 8
module: Part 1: Start here
---
Most second-year lab exams and campus placement tests ask C++ questions: stream IO, classes, and STL containers like `vector` and `map`. If you already know C, you are halfway there. This course shows the C++ way of doing what you already do in C, then adds classes and the STL.

**C++** extends C with **classes**, **references**, safer abstractions and the **STL** (Standard Template Library): `vector`, `string`, `map`, `sort` and many more ready-made tools.

## What you already know from C

| C idea | C++ upgrade | Why it helps |
|---|---|---|
| `printf` / `scanf` | `std::cout` / `std::cin` | Type-safe, no `%d` mistakes |
| `char[]` strings | `std::string` | Grows by itself, `+` joins |
| Fixed arrays | `std::vector` | Knows its size, grows on demand |
| `malloc` / `free` | `std::unique_ptr` | Frees memory automatically |
| `struct` with data | `class` with data and functions | Bundles rules with data |

## Your first C++ program

```cpp
#include <iostream>
#include <string>

int main() {
  std::string college = "Riverside College";
  int fee = 45000;
  std::cout << college << " fee: Rs " << fee << "\n";
  return 0;
}
```

```output
Riverside College fee: Rs 45000
```

Notice there is no `%d` or `%s`. The `<<` operator works out the type of each value for you.

## Compile (same clang as C, different driver)

```text
clang++ -std=c++20 -Wall -Wextra -Werror -o prog main.cpp
./prog
```

- `clang++` (not `clang`) links the C++ standard library.
- `-std=c++20` picks the C++20 standard, which every sample in this course uses.
- `-Wall -Wextra -Werror` turns warnings into errors, so sloppy code does not compile.

## How this course is laid out

1. Part 1–2: IO, types, functions, references, first look at `vector`.
2. Part 3: classes, constructors, inheritance, virtual functions.
3. Part 4: STL containers and algorithms.
4. Part 5: templates, smart pointers, files, exceptions, lambdas, move.

> warn: Saving the file as `main.c` and compiling with `clang` gives errors like "unknown header iostream". Use the `.cpp` extension and `clang++`.

> tip: Every sample here is complete and was compiled with the command above, so you can paste it into VS Code and run it as is.

?? STL mainly provides? | Graphics | Containers and algorithms* | SQL drivers | vector, map, sort and friends live in the STL.
?? Which command compiles C++ in this course? | gcc main.c | clang++ -std=c++20 main.cpp* | javac main.cpp | clang++ links the C++ standard library.
?? What does -Werror do? | Hides warnings | Treats warnings as errors* | Speeds up code | Any warning stops the build.

Q: Is C++ a strict superset of C?
A: No. Most C code compiles as C++, but not all: for example C allows assigning malloc's void pointer to an int pointer without a cast, and C++ does not. Treat them as related languages with overlapping syntax.
T: Start here
