---
id: oop-cohesion-coupling
title: Cohesion, coupling, and SOLID sketch
level: 2
minutes: 11
module: Part 3: Design skills
---
In placement interviews, "What is SOLID?" separates students who wrote code from students who designed it. You do not need to recite a textbook; you need one example from a real project. This lesson gives you two runnable ones.

Good OO design has **high cohesion** (one class, one job) and **low coupling** (few, simple dependencies between classes).

## Cohesion vs coupling

| Term | Good | Bad |
|---|---|---|
| Cohesion | `FeeCalculator` only does fees | God class does UI + DB + email |
| Coupling | Classes talk through small interfaces | Every class knows every other class |

## SOLID (one line each)

| Letter | Idea |
|---|---|
| S | Single responsibility — one reason to change |
| O | Open for extension, closed for modification |
| L | Liskov substitution — a child must work wherever the parent is expected |
| I | Interface segregation — small, focused interfaces |
| D | Depend on abstractions, not concretions |

## S in practice: tax rule in its own class

```cpp
#include <iostream>
class Gst {
public:
  static double on(double base) { return base * 0.05; }
};
class CanteenBill {
  double subtotal;
public:
  explicit CanteenBill(double s) : subtotal(s) {}
  double total() const { return subtotal + Gst::on(subtotal); }
};
int main() {
  CanteenBill b(200);
  std::cout << "total " << b.total() << "\n";
  return 0;
}
```

```output
total 210
```

`CanteenBill` computes the total; the GST rule lives in `Gst`. If the rate changes, only `Gst` changes: one reason to change per class.

## D in practice: loosening coupling

Here the report screen depends on an abstract `MarksSource`, not on a concrete database class.

```cpp
#include <iostream>
#include <vector>

struct MarksSource {
  virtual std::vector<int> marks() const = 0;
  virtual ~MarksSource() = default;
};

struct FakeMarks : MarksSource {
  std::vector<int> marks() const override { return {72, 31, 88}; }
};

class ReportScreen {
  const MarksSource& source;
public:
  explicit ReportScreen(const MarksSource& s) : source(s) {}
  void show() const {
    int passed = 0;
    for (int m : source.marks())
      if (m >= 35) ++passed;
    std::cout << "passed " << passed << " of " << source.marks().size() << "\n";
  }
};

int main() {
  FakeMarks fake;
  ReportScreen screen(fake);
  screen.show();
  return 0;
}
```

```output
passed 2 of 3
```

How it lowers coupling, step by step:

1. `ReportScreen` only knows `MarksSource`, an abstraction.
2. In tests we pass `FakeMarks`; in the real app we pass a class that reads the database.
3. Replacing MySQL with SQLite changes one class, not the screen.
4. The dependency is handed in through the constructor (**dependency injection**).

> warn: Common mistake: a `ReportScreen` that creates `MySqlConnection` inside its own methods. The screen can then never be tested without a running database, and every database change forces UI changes.

> tip: Placement tip: pick **one** SOLID letter and tie it to a real class from your project, for example "Single responsibility: I split email sending out of `RegistrationController` into `EmailService`."

?? High cohesion means? | Many unrelated jobs | One focused purpose per class* | Many globals | It matches single responsibility.
?? Depending on an abstraction supports which principle? | SOLID D* | Only C language rules | No interfaces | Inject a MarksSource instead of a concrete database class.
?? How many marks pass in the FakeMarks sample? | 3 | 2* | 1 | 72 and 88 are at least 35.

Q: What are signs of low cohesion in student code?
A: One huge file or class that mixes HTML, SQL queries, validation and email sending, so every change touches it. Split it by responsibility: a page class, a repository for data, a validator and a mail service.
T: Design
