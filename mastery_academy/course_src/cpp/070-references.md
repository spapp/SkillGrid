---
id: cpp-references
title: References vs pointers
level: 1
minutes: 10
module: Part 2: C++ fundamentals
---
"Difference between a reference and a pointer" is asked in nearly every C++ interview and viva. References also explain why `swap` works, why `const std::string &` is used everywhere, and how range-for can modify a vector.

A **reference** `int &r = x;` is another name (an alias) for an existing object. It must be bound when declared and always refers to that same object.

## Swap with references

```cpp
#include <iostream>

void swap(int &a, int &b) {
  int t = a;
  a = b;
  b = t;
}

int main() {
  int x = 3, y = 7;
  swap(x, y);
  std::cout << x << " " << y << "\n";
  return 0;
}
```

```output
7 3
```

`a` and `b` are the caller's `x` and `y`, so the change is visible after the call. With plain `int a, int b` only copies would swap.

## Reference vs pointer

| Point | Reference | Pointer |
|---|---|---|
| Declaration | `int &r = x;` | `int *p = &x;` |
| Can be null | No | Yes (`nullptr`) |
| Must be initialized | Yes | No (but should be) |
| Can point elsewhere later | No | Yes |
| Access value | `r` | `*p` |

## Three ways to pass

```cpp
#include <iostream>
#include <string>

void addBonus(int &m) { m += 5; }
void addByPointer(int *m) {
  if (m != nullptr) *m += 5;
}
void show(const std::string &name, int m) {
  std::cout << name << ": " << m << "\n";
}

int main() {
  int marks = 60;
  addBonus(marks);
  addByPointer(&marks);
  addByPointer(nullptr);
  show("Kavya", marks);
  int &alias = marks;
  alias = 90;
  std::cout << marks << "\n";
  return 0;
}
```

```output
Kavya: 70
90
```

- `int &` — function may change the caller's variable.
- `int *` — same, but can be "nothing" (`nullptr`), so check first.
- `const std::string &` — no copy, and the function promises not to modify it.

> note: References cannot be re-seated: `alias = other;` copies `other`'s value into `marks`, it does not make `alias` refer to `other`.

> warn: Never return a reference to a local variable — the local dies when the function returns and the reference dangles.

?? After swap x is? | 3 | 7* | 0 | Swapped via references.
?? Reference must be? | Null | Initialized when declared* | Pointer sized | There are no null references in correct C++.
?? Which parameter avoids copying a large string and forbids changes? | std::string s | const std::string &s* | std::string &s | const reference: no copy, read-only.

Q: Reference vs pointer parameter — what do you say in an interview?
A: A reference has cleaner syntax and cannot be null, so use it when an argument is required. Use a pointer when the argument is optional or a C API needs an address. Use a const reference for read-only large objects.
T: References
