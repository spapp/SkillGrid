---
id: oop-start-here
title: Start here — OOP in any language
level: 1
minutes: 7
module: Part 1: Start here
---
OOP questions appear in almost every semester exam, every campus interview and every project viva: "What are the four pillars?", "Explain polymorphism with an example from your project". This short course gives you clear answers that work whether your lab uses Java, C++, C# or Python.

**Object-oriented programming (OOP)** models software as **objects** that combine **data** (fields) and **behaviour** (methods).

## The four pillars

| Pillar | One-line meaning | College example |
|---|---|---|
| Encapsulation | Keep data private, change it only through methods | `balance` changed only by `deposit()` |
| Inheritance | A child class reuses and extends a parent | `HostelStudent` is a `Student` |
| Polymorphism | One call, different behaviour per type | `fee()` differs for day scholar and hosteller |
| Abstraction | Show what an object does, hide how | `pay(amount)` without the bank's internal steps |

## Why colleges teach OOP

| Benefit | Example |
|---|---|
| Map to real things | `Student`, `FeeBill`, `TrainTicket` |
| Reuse | `SavingsAccount` extends `Account` |
| Hide details | PIN checked inside `withdraw()` |
| Teamwork | One student writes `Library`, another `Member` |

## Procedural vs OOP in one program

The same canteen bill, written as a function and as a class:

```cpp
#include <iostream>
#include <string>
#include <utility>

double billTotal(double price, int qty) { return price * qty; }

class Order {
  std::string item;
  double price;
  int qty;
public:
  Order(std::string i, double p, int q) : item(std::move(i)), price(p), qty(q) {}
  double total() const { return price * qty; }
  void print() const { std::cout << item << " x" << qty << " = Rs " << total() << "\n"; }
};

int main() {
  std::cout << "Procedural: Rs " << billTotal(60, 2) << "\n";
  Order o("Masala Dosa", 60, 2);
  o.print();
  return 0;
}
```

```output
Procedural: Rs 120
Masala Dosa x2 = Rs 120
```

In the procedural version, the data travels separately from the function. In the OOP version, `Order` carries its own data and knows how to total and print itself.

## How this course works

1. Diagrams and tables you can reproduce in a viva.
2. Runnable samples in **C++20** (compiled with `clang++ -std=c++20 -Wall -Wextra -Werror`). The same ideas map directly to Java and C# `class`.
3. A mini case (library system) and 10 practice drills with solutions.

> warn: Common mistake: saying "OOP is faster than procedural code". OOP is about organising code; it is not automatically faster. Say "easier to maintain and extend" instead.

> tip: Interview tip: prepare one class from your own project (login, library, hostel) with its fields, methods and one relationship. Most OOP follow-up questions can be answered from it.

?? OOP bundles? | Only functions | Data and methods in objects* | Only SQL tables | An object holds its state and behaviour together.
?? Inheritance mainly gives? | Faster CPU | Reuse and an is-a relationship* | No classes | The child extends the parent.
?? Which pillar keeps balance private behind deposit()? | Polymorphism | Encapsulation* | Inheritance | Data is hidden and changed through methods.

Q: OOP vs procedural?
A: Procedural code is organised around functions that act on separate data; OOP is organised around objects that own their data and the functions that work on it. For large programs, OOP makes it easier to find, reuse and safely change code.
T: Start here
