---
id: cpp-polymorphism
title: virtual functions and overriding
level: 2
minutes: 11
module: Part 3: Object-oriented C++
---
"What happens without the `virtual` keyword?" is a classic viva trap, and abstract classes appear in every OOP theory paper. Polymorphism lets one loop over a list of shapes call the right area formula for each, without `if` checks on the type.

**virtual** enables **runtime polymorphism**: a base-class pointer or reference calls the derived class's version of `area_hint()`.

```cpp
#include <iostream>

struct Shape {
  virtual void area_hint() const { std::cout << "Shape\n"; }
  virtual ~Shape() = default;
};

struct Circle : Shape {
  void area_hint() const override { std::cout << "Circle pi*r^2\n"; }
};

int main() {
  Circle c;
  Shape *p = &c;
  p->area_hint();
  return 0;
}
```

```output
Circle pi*r^2
```

`p` has type `Shape *` but points to a `Circle`. Because `area_hint` is virtual, the call is decided at run time by the real object.

## Compile time vs run time polymorphism

| Kind | Mechanism | Decided |
|---|---|---|
| Compile time (static) | Function overloading, templates | When compiling |
| Run time (dynamic) | `virtual` functions + base pointer/reference | When running, via the vtable |

## Abstract class and a list of shapes

```cpp
#include <iostream>
#include <memory>
#include <vector>

struct Shape {
  virtual double area() const = 0;
  virtual const char *name() const = 0;
  virtual ~Shape() = default;
};

struct Rect : Shape {
  double l, b;
  Rect(double l_, double b_) : l(l_), b(b_) {}
  double area() const override { return l * b; }
  const char *name() const override { return "Rect"; }
};

struct Circle : Shape {
  double r;
  explicit Circle(double r_) : r(r_) {}
  double area() const override { return 3.14 * r * r; }
  const char *name() const override { return "Circle"; }
};

int main() {
  std::vector<std::unique_ptr<Shape>> plot;
  plot.push_back(std::make_unique<Rect>(20, 15));
  plot.push_back(std::make_unique<Circle>(10));
  double total = 0;
  for (const auto &s : plot) {
    std::cout << s->name() << " " << s->area() << "\n";
    total += s->area();
  }
  std::cout << "Total " << total << "\n";
  return 0;
}
```

```output
Rect 300
Circle 314
Total 614
```

`= 0` makes a function **pure virtual**, so `Shape` is abstract: `Shape s;` does not compile. Each derived class must implement both functions.

> warn: Without `virtual`, a pointer-to-base calls the base version — the classic viva question. And without a virtual destructor, deleting a derived object through a base pointer is undefined behaviour.

> tip: Always write `override` on derived functions. If you misspell the name or forget `const`, the compiler reports an error instead of silently creating a new function.

?? What does the first sample print? | Shape | The Circle line* | Error | override dispatches to Circle at run time.
?? virtual destructor on base? | Optional always | Needed when deleting via base pointer* | Illegal | It ensures the derived destructor runs.
?? A class with one pure virtual function is? | Final | Abstract* | Static | It cannot be instantiated.

Q: What does a pure virtual function `= 0` do?
A: It makes the class abstract, so you cannot create objects of it; every concrete derived class must implement the function. This is how C++ expresses interfaces.
T: OOP
