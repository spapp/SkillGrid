---
id: oop-practice
title: Practice — 10 OOP drills
level: 3
minutes: 25
module: Part 4: Case and practice
---
These ten drills match the OOP questions that come up in semester papers, lab vivas and campus interviews. Attempt each on paper or in code first, then compare with the worked solutions below. Tie your own answers to college life: fees, hostel, sports, train tickets.

## Problems

| # | Grade | Topic |
|---|---|---|
| 1–3 | Easy | Class basics, encapsulation, inheritance |
| 4–6 | Medium | Polymorphism, interfaces, composition |
| 7–10 | Viva / interview | SOLID, coupling, UML, diamond problem |

1. **Easy.** Define class, object, attribute and method using a `TrainTicket` example.
2. **Easy.** Show encapsulation: private `pin`, public `withdraw(amount, pin)`.
3. **Easy.** When is inheritance appropriate for `Employee` → `Professor`?
4. **Medium.** Explain compile-time vs run-time polymorphism with one example each.
5. **Medium.** Compare an interface and an abstract class in at least four rows.
6. **Medium.** Why is composition better than `class Stack extends Array`?
7. **Viva.** Name two SOLID principles and apply them to a login module.
8. **Viva.** What is tight coupling between `Ui` and `MySqlConnection`? How do you loosen it?
9. **Viva.** Draw a 3-class diagram: User, Order, Product (associations only).
10. **Interview.** Explain the multiple-inheritance diamond problem in C++ and its fix.

## Hints

| # | Hint |
|---|---|
| 2 | Wrong PIN or amount above balance must not change the balance |
| 4 | Overload = compile time; virtual override = run time |
| 6 | What extra public methods would the stack inherit? |
| 8 | Introduce a repository interface between UI and DB |
| 10 | Two paths to the same base give two copies of its data |

> warn: Common mistake: answering "inheritance" for every relationship question. Check is-a first; if the sentence sounds wrong ("an order is a product"), it is association or composition.

> tip: In a viva, draw first, then talk. A small class box with fields and methods earns marks even if your sentence is not perfect.

## Solutions

**1. TrainTicket.** The class `TrainTicket` is the design. An object is one ticket, e.g. PNR 4521, Pune to Nagpur. Attributes are its fields (`pnr`, `from`, `to`, `fare`). Methods are its behaviour (`print()`, `cancel()`).

```cpp
#include <iostream>
#include <string>
#include <utility>
class TrainTicket {
  int pnr;
  std::string from, to;
  int fare;
public:
  TrainTicket(int p, std::string f, std::string t, int fr)
      : pnr(p), from(std::move(f)), to(std::move(t)), fare(fr) {}
  void print() const { std::cout << "PNR " << pnr << " " << from << "-" << to << " Rs " << fare << "\n"; }
};
int main() {
  TrainTicket t(4521, "Pune", "Nagpur", 450);
  t.print();
  return 0;
}
```

```output
PNR 4521 Pune-Nagpur Rs 450
```

**2. Encapsulated ATM account.**

```cpp
#include <iostream>
class Account {
  int pin;
  double balance;
public:
  Account(int p, double b) : pin(p), balance(b) {}
  bool withdraw(double amt, int enteredPin) {
    if (enteredPin != pin || amt <= 0 || amt > balance) return false;
    balance -= amt;
    return true;
  }
  double getBalance() const { return balance; }
};
int main() {
  Account a(1234, 2000);
  std::cout << (a.withdraw(500, 1111) ? "ok" : "wrong pin") << "\n";
  std::cout << (a.withdraw(500, 1234) ? "ok" : "refused") << "\n";
  std::cout << (a.withdraw(5000, 1234) ? "ok" : "refused") << "\n";
  std::cout << "balance " << a.getBalance() << "\n";
  return 0;
}
```

```output
wrong pin
ok
refused
balance 1500
```

**3. Employee → Professor.** It fits when every professor truly is an employee and can be used anywhere an employee is expected: both have an employee ID, salary and leave rules, and `Professor` adds `subjects` and `publications`. If a "professor" can be a visiting guest who is not on the payroll, use composition (a `Person` with an optional `Employment` record) instead.

**4. Two kinds of polymorphism.** Compile time: overloaded `area(int)` and `area(int, int)`, chosen by the compiler. Run time: a virtual `area()` called through a base pointer, chosen by the object's real type.

```cpp
#include <iostream>
int area(int s) { return s * s; }
int area(int l, int w) { return l * w; }
struct Shape {
  virtual int area() const = 0;
  virtual ~Shape() = default;
};
struct Square : Shape {
  int side;
  explicit Square(int s) : side(s) {}
  int area() const override { return side * side; }
};
int main() {
  std::cout << "overload: " << area(3) << " " << area(3, 5) << "\n";
  Square sq(4);
  Shape* p = &sq;
  std::cout << "virtual: " << p->area() << "\n";
  return 0;
}
```

```output
overload: 9 15
virtual: 16
```

**5. Interface vs abstract class.**

| | Interface | Abstract class |
|---|---|---|
| State | No instance fields | Can have fields |
| Constructor | No | Yes |
| Method bodies | Default and static methods (Java 8+, C# 8+) | Any |
| How many per class | Many | One |
| Use for | A capability (`Printable`) | A shared base (`Account`) |

**6. Stack vs Array.** If `Stack` extends `Array`, it inherits `insertAt(i)` and `get(i)`, so callers can break last-in-first-out order. With composition the stack holds an array privately and exposes only `push`, `pop` and `top`.

**7. SOLID in a login module.** Single responsibility: `LoginController` handles the request, `PasswordHasher` hashes, `UserRepository` reads users; a hashing change touches only one class. Dependency inversion: `LoginController` depends on an `IUserRepository` interface, so tests can pass an in-memory repository.

**8. Loosening Ui–MySqlConnection coupling.** Tight coupling means `Ui` creates and calls `MySqlConnection` directly, so it cannot run without MySQL. Introduce a repository interface and inject it:

```cpp
#include <iostream>
#include <string>
struct StudentRepo {
  virtual std::string nameOf(int roll) const = 0;
  virtual ~StudentRepo() = default;
};
struct InMemoryRepo : StudentRepo {
  std::string nameOf(int roll) const override { return roll == 101 ? "Anita" : "unknown"; }
};
class Ui {
  const StudentRepo& repo;
public:
  explicit Ui(const StudentRepo& r) : repo(r) {}
  void show(int roll) const { std::cout << roll << ": " << repo.nameOf(roll) << "\n"; }
};
int main() {
  InMemoryRepo repo;
  Ui ui(repo);
  ui.show(101);
  ui.show(999);
  return 0;
}
```

```output
101: Anita
999: unknown
```

A `MySqlRepo` class implementing `StudentRepo` is used in production; `Ui` never changes.

**9. Class diagram.** User 1 —— * Order (a user places many orders). Order * —— * Product, usually resolved through an `OrderLine` class holding quantity and price. Product has no link back to User.

| Class | Fields | Association |
|---|---|---|
| User | id, name | places many Orders |
| Order | id, date | belongs to one User; contains many Products |
| Product | id, title, price | appears in many Orders |

**10. Diamond problem.** `TA` inherits from `Student` and `Employee`, both of which inherit `Person`. Without help, `TA` gets two `Person` parts and `name` is ambiguous. Declaring `virtual` inheritance shares one `Person`:

```cpp
#include <iostream>
#include <string>
struct Person { std::string name{"Kiran"}; };
struct Student : virtual Person {};
struct Employee : virtual Person {};
struct TA : Student, Employee {};
int main() {
  TA t;
  std::cout << "TA name: " << t.name << "\n";
  std::cout << "one Person part: " << (&t.Student::name == &t.Employee::name ? "yes" : "no") << "\n";
  return 0;
}
```

```output
TA name: Kiran
one Person part: yes
```

Without `virtual`, `t.name` does not compile ("ambiguous"). Java and C# avoid the problem by allowing only one base class plus interfaces.

?? Runtime polymorphism in C++ needs? | No virtual | A virtual function called through a pointer or reference* | Only structs | That enables dynamic dispatch.
?? Loose coupling is achieved via? | Global variables | Abstractions such as interfaces* | Copy-paste | Depend on contracts, not concrete classes.
?? How many Person parts does TA have with virtual inheritance? | Two | One* | Zero | Virtual inheritance shares a single base subobject.

Q: What is one OOP mistake freshers make in projects?
A: Turning every relationship into inheritance. Many links are has-a (composition) or simply uses (association), and forcing them into is-a creates fragile hierarchies that are hard to change.
T: Practice
