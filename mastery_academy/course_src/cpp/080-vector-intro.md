---
id: cpp-vector-intro
title: Intro to std::vector
level: 1
minutes: 10
module: Part 2: C++ fundamentals
---
In C you had to guess the array size before you knew how many students would join the class. `std::vector` removes that guess: it grows as you add marks. Placement coding rounds expect you to use it by default.

**vector** is a dynamic array. Its main operations:

| Operation | Meaning |
|---|---|
| `v.push_back(x)` | Add `x` at the end |
| `v.size()` | Number of elements |
| `v[i]` | Element `i`, no bounds check |
| `v.at(i)` | Element `i`, throws if out of range |
| `v.front()` / `v.back()` | First / last element |
| `v.pop_back()` | Remove the last element |
| `v.empty()` | True if there are no elements |

## Marks list

```cpp
#include <iostream>
#include <vector>

int main() {
  std::vector<int> marks = {40, 38, 42};
  marks.push_back(36);
  std::cout << "Count=" << marks.size() << " last=" << marks.back() << "\n";
  return 0;
}
```

```output
Count=4 last=36
```

## Hostel fee total and the highest fee

```cpp
#include <iostream>
#include <vector>

int main() {
  std::vector<int> fees;
  fees.push_back(18000);
  fees.push_back(21500);
  fees.push_back(19750);

  long total = 0;
  int highest = fees[0];
  for (int f : fees) {
    total += f;
    if (f > highest) highest = f;
  }
  std::cout << "Rooms=" << fees.size() << " total=" << total
            << " highest=" << highest << "\n";

  fees.pop_back();
  std::cout << "After pop: " << fees.size() << " rooms\n";
  return 0;
}
```

```output
Rooms=3 total=59250 highest=21500
After pop: 2 rooms
```

## How it grows, step by step

1. A vector keeps its elements in one block of heap memory.
2. `size()` is how many are used; `capacity()` is how many fit before growing.
3. When `push_back` finds the block full, it allocates a bigger block, moves the elements over and frees the old one.
4. When the vector goes out of scope, its memory is freed automatically — no `free` needed.

> warn: `marks[99]` on a 4-element vector is undefined behaviour — it may print garbage or crash. Use `at()` when the index comes from input, or check `i < marks.size()` first.

> tip: `size()` returns an unsigned type. Comparing it with an `int` loop variable gives a sign-compare warning under `-Wall -Wextra`; use `std::size_t i` or a range-for.

?? size after push_back? | 3 | 4* | 36 | One element was added to three.
?? back() returns? | First element | Last element* | Sum | 36 was pushed last.
?? What does at(i) do that [i] does not? | Sorts first | Checks bounds and throws* | Returns a copy | at() throws std::out_of_range on a bad index.

Q: How is a vector different from a C array on the stack?
A: A vector grows on the heap as needed, knows its own size, and frees its memory automatically. A C array's size is fixed at compile time and it does not remember its length when passed to a function.
T: STL
