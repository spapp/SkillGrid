---
id: cpp-hello
title: Hello World with iostream
level: 1
minutes: 9
module: Part 1: Start here
---
The first question in almost every C++ viva is "explain each line of Hello World". Examiners want to hear the words header, namespace, stream and insertion operator. Learn them once here and you will use them in every later program.

C++ uses **streams** for IO. `std::cout` is the output stream, and `<<` pushes values into it.

```cpp
#include <iostream>

int main() {
  std::cout << "Hello from C++\n";
  return 0;
}
```

```output
Hello from C++
```

## Line by line

| Line | Meaning |
|---|---|
| `#include <iostream>` | Brings in the stream library (`cout`, `cin`) |
| `int main()` | Program starts here; returns an int to the OS |
| `std::cout` | Standard output stream from namespace `std` |
| `<<` | Insertion operator: sends the value to the stream |
| `"\n"` | Newline character |
| `return 0;` | Tells the OS the program ended normally |

Headers like `<iostream>` live in the C++ standard library — no `.h` needed in modern code.

## Chaining and using namespace

`<<` returns the stream itself, so you can chain many values in one statement. `using namespace std;` lets you skip the `std::` prefix. It is fine in small school files; in bigger projects prefer the `std::` prefix so your own names never clash with library names.

```cpp
#include <iostream>
using namespace std;

int main() {
  int runs = 87;
  cout << "Ravi scored " << runs << " runs" << endl;
  cout << "Strike rate: " << 87.0 / 60 * 100 << "\n";
  return 0;
}
```

```output
Ravi scored 87 runs
Strike rate: 145
```

`endl` prints a newline and also flushes the buffer. The strike rate prints as `145` because `cout` shows a double without trailing zeros by default.

> warn: Leaving out `return 0` from `main` is allowed in C++ (and C99+), but keep the habit. Leaving it out of any other non-void function is a bug.

> note: Viva answer for "why std::"? Standard library names live in namespace `std`, so `std::cout` means "the cout that belongs to the standard library".

?? Header for cout? | stdio.h | iostream* | vector | C++ streams header.
?? Insertion operator to cout? | >> | <<* | <<< | << sends values into the stream and can be chained.
?? What does endl do that "\n" does not? | Adds two newlines | Flushes the output buffer* | Clears the screen | endl is newline plus flush.

Q: What is a namespace?
A: A named scope that groups identifiers; `std` holds standard library names so `cout` does not collide with your own `cout` function.
T: Basics
