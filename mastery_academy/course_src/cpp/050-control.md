---
id: cpp-control
title: if, loops and range-for
level: 1
minutes: 9
module: Part 2: C++ fundamentals
---
Grading programs, bill totals and "print a pattern" questions all need decisions and loops. The C forms work unchanged in C++; the new **range-for** loop makes summing arrays and vectors shorter and harder to get wrong.

| Statement | Use when |
|---|---|
| `if / else if / else` | Choose between paths (pass, fail, distinction) |
| `switch` | One int or char against fixed values (menu choice) |
| `while` | Repeat until a condition changes |
| `for (init; cond; step)` | Counting loops, when you need the index |
| `for (int x : arr)` | Visit every element, no index needed |

## Pass mark

```cpp
#include <iostream>

int main() {
  int marks = 40;
  if (marks >= 75) std::cout << "Distinction\n";
  else if (marks >= 35) std::cout << "Pass\n";
  else std::cout << "Fail\n";
  return 0;
}
```

```output
Pass
```

Conditions are checked top to bottom; the first true one wins. Putting `>= 35` first would print Pass even for 90.

## Sum array with range-for

```cpp
#include <iostream>

int main() {
  int scores[3] = {10, 20, 30};
  int sum = 0;
  for (int s : scores) sum += s;
  std::cout << sum << "\n";
  return 0;
}
```

```output
60
```

`s` is a copy of each element in turn. To change elements, write `for (int &s : scores)`.

## Index loop and switch together

```cpp
#include <iostream>

int main() {
  int overs[4] = {6, 12, 4, 9};
  for (int i = 0; i < 4; i++) {
    std::cout << "Over " << i + 1 << ": " << overs[i];
    switch (overs[i] / 6) {
      case 0: std::cout << " quiet\n"; break;
      case 1: std::cout << " good\n"; break;
      default: std::cout << " big\n";
    }
  }
  return 0;
}
```

```output
Over 1: 6 good
Over 2: 12 big
Over 3: 4 quiet
Over 4: 9 good
```

Here the index is needed to print the over number, so a classic `for` is the right choice.

> warn: A missing `break` in `switch` makes control fall through to the next case. Add `break` to every case unless fall-through is truly intended (mark it with `[[fallthrough]];`).

> tip: Trace loops on paper with a small table of `i` and the variable values; output questions in exams are designed to punish guessing.

?? marks 40 prints? | Fail | Pass* | Distinction | 40 is below 75 but at least 35.
?? Range-for sum? | 30 | 60* | 10 | Adds all elements.
?? How do you modify elements inside a range-for? | for (int s : a) | for (int &s : a)* | for (s in a) | A reference binds to the real element.

Q: When do you use a traditional index for instead of range-for?
A: When you need the index (to print a position or compare neighbours), or to step by more than one or loop backwards.
T: Control flow
