---
id: oop-polymorphism
title: Polymorphism — one interface, many forms
level: 2
minutes: 11
module: Part 3: Design skills
---
"Explain compile-time and run-time polymorphism with one example each" is a near-certain 5-mark question. The fee module of a college app is the perfect example: every student has a fee, but a hosteller's fee is calculated differently from a day scholar's.

**Polymorphism** ("many forms") lets one name or one call do different things depending on the type.

## Two kinds

| | Compile-time (static) | Run-time (dynamic) |
|---|---|---|
| How | Function **overloading**, operator overloading, templates | **virtual** functions overridden in subclasses |
| Decided by | Compiler, from argument types | The actual object type, while running |
| C++ needs | Different parameter lists | `virtual` + pointer or reference to base |
| Example | `area(int)` vs `area(int, int)` | `Student* s; s->fee()` |

## Run-time polymorphism

| Type | `fee()` |
|---|---|
| DayScholar | Bus pass Rs 1200 |
| Hosteler | Room Rs 45000 |

```cpp
#include <iostream>
struct Student {
  virtual int fee() const = 0;
  virtual ~Student() = default;
};
struct DayScholar : Student {
  int fee() const override { return 1200; }
};
struct Hosteler : Student {
  int fee() const override { return 45000; }
};
int main() {
  DayScholar d;
  Hosteler h;
  Student* s = &d;
  std::cout << s->fee() << "\n";
  s = &h;
  std::cout << s->fee() << "\n";
  return 0;
}
```

```output
1200
45000
```

The same line `s->fee()` gives two answers because `s` points to different object types.

How the call is resolved, step by step:

1. A class with a `virtual` function gets a hidden **vtable**: a table of function addresses.
2. Each object stores a pointer to its class's vtable.
3. `s->fee()` looks up `fee` in the vtable of the object `s` points to, then calls it.
4. Without `virtual`, the compiler would use the pointer's type (`Student`) and never reach the child version.

## Compile-time polymorphism

```cpp
#include <iostream>

int area(int side) { return side * side; }
int area(int length, int width) { return length * width; }
double area(double radius) { return 3.14 * radius * radius; }

int main() {
  std::cout << "square " << area(4) << "\n";
  std::cout << "rectangle " << area(4, 6) << "\n";
  std::cout << "circle " << area(10.0) << "\n";
  return 0;
}
```

```output
square 16
rectangle 24
circle 314
```

The compiler picks the overload from the argument types, so nothing is decided at run time. 3.14 × 10 × 10 = 314.

> warn: Common mistake: forgetting the `virtual` destructor in a polymorphic base class. Deleting a `Hosteler` through a `Student*` then skips the `Hosteler` destructor, which is undefined behaviour in C++.

> tip: Exam tip: write `override` on every overriding function. If the signature does not match the base (for example a missing `const`), the compiler reports an error instead of silently creating a new function.

?? Calling an overridden virtual fee() through a base pointer is? | Compile-time only | Runtime dispatch via the vtable* | A macro | It is dynamic polymorphism.
?? Abstract class with =0 means? | No objects of Student (pure abstract type)* | Delete class | C struct | Must subclass.
?? area(4, 6) is chosen by? | The vtable at run time | The compiler from argument types* | Random choice | That is compile-time polymorphism by overloading.

Q: Can you have polymorphism without inheritance?
A: Yes. Function and operator overloading and C++ templates give compile-time polymorphism without any class hierarchy, and Python uses duck typing (any object with the right method works). Most syllabi still stress the inheritance plus virtual function route.
T: Polymorphism
