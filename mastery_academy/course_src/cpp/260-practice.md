---
id: cpp-practice-problems
title: Practice — 10 C++ drills
level: 3
minutes: 30
module: Part 5: Modern C++
---
These ten drills match the questions set in C++ lab exams and placement coding rounds. Try each one yourself first, trace it on paper, and only then read the solution. Problems get harder as you go: 1–3 are warm-ups, 4–7 use classes and STL, 8–10 use templates, exceptions and theory.

| Problems | Skill | Lessons to revisit |
|---|---|---|
| 1–3 | IO, vector, string | Part 2, string |
| 4–5 | Classes, inheritance | Part 3 |
| 6–7 | map, sort | Part 4 |
| 8–10 | Templates, exceptions, theory | Part 5 |

## Problems

1. **(Easy)** Three innings scores are fixed in `main`: 45, 78, 62. Print the highest using only `if`. *Hint: keep a `best` variable and compare it with each score.*
2. **(Easy)** Store 5 marks in a `vector<int>` and print the average as a `double`. *Hint: make the sum a `double`, or cast before dividing.*
3. **(Easy)** Reverse the order of words in "I love cricket". *Hint: `std::istringstream` splits on spaces; push the words into a vector and print it backwards.*
4. **(Medium)** Write class `Rectangle` with a constructor and an `area()` method. *Hint: keep length and breadth private.*
5. **(Medium)** Derive `Square` from `Rectangle` so a square of side 4 reports area 16. *Hint: call the base constructor with the side twice.*
6. **(Medium)** A `map<string, int>` holds marks; count students with marks ≥ 35. *Hint: range-for with structured bindings, or `count_if`.*
7. **(Medium)** Sort a vector of fees in descending order. *Hint: pass `std::greater<int>()` as the third argument.*
8. **(Medium)** Write a template `swapValues(T &a, T &b)` and use it on two ints and two strings. *Hint: one temporary of type `T`.*
9. **(Hard)** Write `setMarks(int m)` that throws for negative marks, and catch the error in `main`. *Hint: throw `std::invalid_argument`, catch by const reference.*
10. **(Theory)** Viva: give four differences between `std::vector` and a C array. *Hint: think size, growth, memory, safety.*

> warn: Most wrong answers in these drills come from integer division (problem 2) and from using `operator[]` on a map, which inserts missing keys (problem 6). Check both before you run.

> tip: In the exam, write the `#include` lines first. A missing `<algorithm>`, `<sstream>` or `<stdexcept>` is the most common reason a correct idea fails to compile.

## Solutions

**1. Highest of three**

```cpp
#include <iostream>

int main() {
  int a = 45, b = 78, c = 62;
  int best = a;
  if (b > best) best = b;
  if (c > best) best = c;
  std::cout << "Highest " << best << "\n";
  return 0;
}
```

```output
Highest 78
```

**2. Average of five marks**

```cpp
#include <iostream>
#include <vector>

int main() {
  std::vector<int> v = {10, 20, 30, 40, 50};
  double sum = 0;
  for (int x : v) sum += x;
  std::cout << sum / v.size() << "\n";
  return 0;
}
```

```output
30
```

The sum 150 is a `double`, so `150.0 / 5` is 30.0; `cout` prints it as `30`.

**3. Reverse words**

```cpp
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

int main() {
  std::istringstream in("I love cricket");
  std::vector<std::string> words;
  std::string w;
  while (in >> w) words.push_back(w);
  for (std::size_t i = words.size(); i > 0; i--) {
    std::cout << words[i - 1] << (i > 1 ? " " : "\n");
  }
  return 0;
}
```

```output
cricket love I
```

The loop counts down from `size()` to 1 and uses `i - 1`, which avoids an unsigned index going below zero.

**4 and 5. Rectangle and Square**

```cpp
#include <iostream>

class Rectangle {
  int l_, b_;

 public:
  Rectangle(int l, int b) : l_(l), b_(b) {}
  int area() const { return l_ * b_; }
};

class Square : public Rectangle {
 public:
  explicit Square(int side) : Rectangle(side, side) {}
};

int main() {
  Rectangle r{5, 3};
  Square s{4};
  std::cout << "Rectangle " << r.area() << ", Square " << s.area() << "\n";
  return 0;
}
```

```output
Rectangle 15, Square 16
```

`Square` reuses `area()` from `Rectangle`; it only supplies a constructor.

**6. Count passes in a map**

```cpp
#include <iostream>
#include <map>
#include <string>

int main() {
  std::map<std::string, int> marks{{"Anita", 72}, {"Jo", 28}, {"Ravi", 35}, {"Sana", 34}};
  int pass = 0;
  for (const auto &[name, m] : marks) {
    if (m >= 35) pass++;
  }
  std::cout << "Passed " << pass << "\n";
  return 0;
}
```

```output
Passed 2
```

Ravi's 35 counts (≥ 35); Sana's 34 does not.

**7. Sort fees descending**

```cpp
#include <algorithm>
#include <functional>
#include <iostream>
#include <vector>

int main() {
  std::vector<int> fees = {1200, 4500, 800, 2500};
  std::sort(fees.begin(), fees.end(), std::greater<int>());
  for (std::size_t i = 0; i < fees.size(); i++) {
    std::cout << fees[i] << (i + 1 < fees.size() ? " " : "\n");
  }
  return 0;
}
```

```output
4500 2500 1200 800
```

**8. Template swap**

```cpp
#include <iostream>
#include <string>

template <typename T>
void swapValues(T &a, T &b) {
  T t = a;
  a = b;
  b = t;
}

int main() {
  int x = 3, y = 9;
  std::string p = "tea", q = "coffee";
  swapValues(x, y);
  swapValues(p, q);
  std::cout << x << " " << y << " " << p << " " << q << "\n";
  return 0;
}
```

```output
9 3 coffee tea
```

**9. Throw on negative marks**

```cpp
#include <iostream>
#include <stdexcept>

int setMarks(int m) {
  if (m < 0) throw std::invalid_argument("marks cannot be negative");
  return m;
}

int main() {
  for (int m : {67, -4}) {
    try {
      int saved = setMarks(m);
      std::cout << "Saved " << saved << "\n";
    } catch (const std::invalid_argument &e) {
      std::cout << "Error: " << e.what() << "\n";
    }
  }
  return 0;
}
```

```output
Saved 67
Error: marks cannot be negative
```

**10. vector vs C array (viva answer)**

| Point | `std::vector` | C array |
|---|---|---|
| Size | Known: `v.size()` | Not stored; lost when passed to a function |
| Growth | Grows with `push_back` | Fixed at compile time |
| Memory | Heap, freed automatically | Usually stack; fixed block |
| Safety | `at()` checks bounds | No checks at all |
| Copy | `b = a` copies all elements | Cannot assign arrays |

?? Average printed in solution 2? | 150 | 30* | 50 | 150 divided by 5.
?? vector size() returns? | Elements count* | Bytes | Capacity only | size() is the number of elements.
?? How many pass in solution 6? | 1 | 2* | 3 | Anita 72 and Ravi 35; Sana 34 fails.

Q: When would you choose deque over vector?
A: When you need fast insertion at both ends: deque gives amortized O(1) push_front and push_back. push_front and push_back on a deque do invalidate all iterators, but references and pointers to existing elements stay valid; a vector reallocation invalidates iterators, references and pointers alike.
T: Practice
