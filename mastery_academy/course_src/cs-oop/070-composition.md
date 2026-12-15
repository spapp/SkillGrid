---
id: oop-composition
title: Composition vs inheritance
level: 2
minutes: 10
module: Part 3: Design skills
---
"Favour composition over inheritance" is a line every interviewer expects you to explain. Students often build `class Car extends Engine` in projects because it compiles. It also gives the car a `rpm()` method and makes "a car is an engine", which is wrong.

**Has-a** (**composition**) often beats a weak **is-a** (**inheritance**).

## Relationship words for UML and viva

| Relationship | Meaning | Lifetime | Example |
|---|---|---|---|
| Inheritance | is-a | — | `HostelStudent` is a `Student` |
| Association | uses / knows | Independent | `Student` uses a `Library` |
| Aggregation | has-a, parts can exist alone | Part outlives whole | `Department` has `Professor`s |
| Composition | has-a, strong ownership | Part dies with whole | `Car` has an `Engine`; `Order` has `OrderLine`s |

## Car and engine

| Design | Code smell |
|---|---|
| `Car has Engine` | `Car extends Engine` |

```cpp
#include <iostream>
struct Engine {
  void start() const { std::cout << "engine on\n"; }
};
struct Car {
  Engine engine;
  void drive() const {
    engine.start();
    std::cout << "car moving\n";
  }
};
int main() {
  Car c;
  c.drive();
  return 0;
}
```

```output
engine on
car moving
```

`Car::drive` **delegates** to its part. The engine is created and destroyed with the car: composition.

## Swapping a part at run time

Composition plus an abstract part lets you change behaviour without new subclasses.

```cpp
#include <iostream>
#include <memory>
#include <utility>

struct FeePolicy {
  virtual int fee(int base) const = 0;
  virtual ~FeePolicy() = default;
};
struct Regular : FeePolicy {
  int fee(int base) const override { return base; }
};
struct Scholarship : FeePolicy {
  int fee(int base) const override { return base / 2; }
};

class Admission {
  std::unique_ptr<FeePolicy> policy;
public:
  explicit Admission(std::unique_ptr<FeePolicy> p) : policy(std::move(p)) {}
  void setPolicy(std::unique_ptr<FeePolicy> p) { policy = std::move(p); }
  int payable(int base) const { return policy->fee(base); }
};

int main() {
  Admission a(std::make_unique<Regular>());
  std::cout << "before scholarship: " << a.payable(60000) << "\n";
  a.setPolicy(std::make_unique<Scholarship>());
  std::cout << "after scholarship: " << a.payable(60000) << "\n";
  return 0;
}
```

```output
before scholarship: 60000
after scholarship: 30000
```

With inheritance you would need `RegularAdmission` and `ScholarshipAdmission`, and an object could never switch between them. Here one `Admission` changes its policy while running. This is the **Strategy** design pattern.

## When to use which

| Prefer inheritance when | Prefer composition when |
|---|---|
| True is-a and Liskov substitution holds | You only want to reuse behaviour |
| You need one shared interface for polymorphism | Parts must change at run time |
| The hierarchy is shallow and stable | The "parent" has methods the child should not expose |

> warn: Common mistake: deep inheritance trees (`Person → Student → UGStudent → HostelUGStudent → ...`). Every change at the top ripples down and testing gets hard. Two levels is usually enough; use composition for the rest.

> tip: Viva tip: for composition vs aggregation, ask "if the whole is deleted, does the part die too?" Yes means composition; no means aggregation.

?? Car contains an Engine object. This is? | Inheritance | Composition* | Polymorphism | It is a has-a relationship with ownership.
?? drive() calling engine.start() shows? | Tight coupling is always bad | Delegation to a part* | Multiple inheritance | Composition in action.
?? Why could Admission switch from Regular to Scholarship? | It inherits both | It holds a replaceable policy object* | Templates | The policy is a member, not a base class.

Q: Explain the Liskov substitution principle in plain words.
A: A child object must work anywhere the parent is expected without breaking the parent's promises. Square extending Rectangle is the classic violation: setting the width of a square also changes its height, which surprises code written for rectangles.
T: Composition
