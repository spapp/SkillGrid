---
id: oop-inheritance
title: Inheritance — is-a relationships
level: 1
minutes: 10
module: Part 2: Core pillars
---
Your library project has `Student` and `Faculty` members who share a name, an ID and a borrow limit rule. Copy-pasting the same fields into both classes means fixing every bug twice. **Inheritance** puts the shared part in a parent once.

**Inheritance** lets a **child** (derived class) reuse and extend a **parent** (base class) — `HostelStudent` **is-a** `Student`.

## Types of inheritance (exam list)

| Type | Shape | Example |
|---|---|---|
| Single | A → B | `Person` → `Student` |
| Multilevel | A → B → C | `Person` → `Student` → `HostelStudent` |
| Hierarchical | A → B, A → C | `Member` → `Student`, `Member` → `Faculty` |
| Multiple | A, B → C | C++ and Python allow it for classes; Java/C# use interfaces |

## Rules of thumb

| Good is-a | Bad is-a |
|---|---|
| Car extends Vehicle | Circle extends Rectangle |
| SavingsAccount extends Account | Stack extends Array (prefer has-a) |

## Reusing parent members

```cpp
#include <iostream>
#include <string>
struct Person {
  std::string name;
  void greet() const { std::cout << "Hi " << name << "\n"; }
};
struct Student : Person {
  int roll{};
  void study() const { std::cout << roll << " studying\n"; }
};
int main() {
  Student s;
  s.name = "Anita";
  s.roll = 101;
  s.greet();
  s.study();
  return 0;
}
```

```output
Hi Anita
101 studying
```

`Student` never declares `name` or `greet()`, yet it has both.

## Constructors and multilevel inheritance

```cpp
#include <iostream>
#include <string>
#include <utility>

class Person {
protected:
  std::string name;
public:
  explicit Person(std::string n) : name(std::move(n)) { std::cout << "Person ctor\n"; }
};

class Student : public Person {
protected:
  int roll;
public:
  Student(std::string n, int r) : Person(std::move(n)), roll(r) { std::cout << "Student ctor\n"; }
};

class HostelStudent : public Student {
  int room;
public:
  HostelStudent(std::string n, int r, int rm) : Student(std::move(n), r), room(rm) {
    std::cout << "HostelStudent ctor\n";
  }
  void card() const { std::cout << name << " roll " << roll << " room " << room << "\n"; }
};

int main() {
  HostelStudent h("Meera", 204, 12);
  h.card();
  return 0;
}
```

```output
Person ctor
Student ctor
HostelStudent ctor
Meera roll 204 room 12
```

How it works, step by step:

1. Constructors run **parent first**: `Person`, then `Student`, then `HostelStudent`.
2. Each child passes values up with the initializer list `: Student(...)`.
3. `name` and `roll` are `protected`, so `HostelStudent::card()` can read them, but `main` cannot.
4. Destructors run in the reverse order: child first, parent last.

> warn: Common mistake: using inheritance only to reuse code when there is no true is-a. `Stack : std::vector` exposes `insert` in the middle, which breaks the idea of a stack. Hold a vector inside instead (composition).

> note: Java and C# allow only **single** class inheritance. C++ allows **multiple** inheritance, which can cause the **diamond problem** when two parents share a grandparent; C++ solves it with `virtual` inheritance.

?? `struct Student : Person` means? | Has-a | Is-a inheritance* | Interface | Student extends Person.
?? Inherited greet() means? | Must rewrite it | Student can call the Person method* | Compile error | That is code reuse.
?? Which constructor runs first for HostelStudent? | HostelStudent | Person* | Student | Base classes are built before derived ones.

Q: Why favour composition when is-a is wrong?
A: Inheritance couples the child tightly to the parent and exposes all of the parent's public methods. Composition (a Car has an Engine) reuses behaviour through a member object, keeps the interface small, and lets you swap the part later.
T: Inheritance
