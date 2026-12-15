---
id: cpp-templates
title: Function templates
level: 3
minutes: 10
module: Part 5: Modern C++
---
Without templates you would write `maxInt`, `maxDouble` and `maxString` — three copies of the same logic. Templates are also why `vector<int>` and `vector<string>` exist, so "what is a template?" comes up in almost every C++ interview.

A **template** is a recipe the compiler uses to generate a function (or class) for each type you use it with.

```cpp
#include <iostream>

template <typename T>
T maxOf(T a, T b) {
  return a > b ? a : b;
}

int main() {
  std::cout << maxOf(3, 7) << " " << maxOf(3.5, 2.1) << "\n";
  return 0;
}
```

```output
7 3.5
```

## What the compiler does, step by step

1. It sees `maxOf(3, 7)`; both arguments are `int`, so `T = int`.
2. It generates `int maxOf(int, int)` from the recipe (this is called instantiation).
3. For `maxOf(3.5, 2.1)` it deduces `T = double` and generates a second version.
4. Types you never use produce no code.

| Term | Meaning |
|---|---|
| `template <typename T>` | Declares a type parameter `T` |
| Deduction | Compiler works out `T` from the arguments |
| Explicit argument | `maxOf<double>(3, 2.5)` forces `T` |
| Instantiation | Generating real code for one `T` |

## A template for any vector, and a class template

```cpp
#include <iostream>
#include <string>
#include <vector>

template <typename T>
T total(const std::vector<T> &items) {
  T sum{};
  for (const T &x : items) sum += x;
  return sum;
}

template <typename T>
class Pair {
 public:
  T first, second;
  Pair(T a, T b) : first(a), second(b) {}
  T bigger() const { return first > second ? first : second; }
};

int main() {
  std::vector<int> fees = {1200, 800, 450};
  std::vector<double> bills = {35.5, 20.25};
  std::vector<std::string> parts = {"Hos", "tel"};
  std::cout << total(fees) << " " << total(bills) << " " << total(parts) << "\n";

  Pair<int> score{186, 201};
  std::cout << "Higher innings " << score.bigger() << "\n";
  return 0;
}
```

```output
2450 55.75 Hostel
Higher innings 201
```

`T sum{}` starts at zero for numbers and at an empty string for `std::string`, so one function adds numbers and joins text. For a class template you usually write the type yourself: `Pair<int>`.

> warn: `maxOf(3, 2.5)` does not compile: `T` would have to be both `int` and `double`. Fix it with `maxOf<double>(3, 2.5)` or by writing `3.0`.

> note: Template definitions normally live in header files, because the compiler needs the full body in every file that instantiates them.

?? Integer max? | 3 | 7* | 10 | maxOf(3, 7) instantiates with int.
?? typename T means? | Type parameter* | Text | Template only for int | T is a placeholder for a type.
?? total(parts) with Hos and tel prints? | Hos | Hostel* | Error | T is std::string, so += joins the parts.

Q: Give an example of a class template.
A: `template <typename T> class Stack { ... };` — and every STL container (vector, map, set) is a class template, which is why you write `vector<int>`.
T: Templates
