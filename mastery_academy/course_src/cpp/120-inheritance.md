---
id: cpp-inheritance
title: Inheritance
level: 2
minutes: 10
module: Part 3: Object-oriented C++
---
College records have students, then undergraduates and postgraduates who are students with a few extra details. Writing `name` and `roll` again in every class is wasted work. **Inheritance** lets a derived class reuse the base class, and its types and constructor order are standard viva questions.

**Public inheritance** models "is-a": an `UnderGraduate` is a `Student`. The derived class gets the base's members and adds its own.

```cpp
#include <iostream>
#include <string>

class Student {
 public:
  std::string name;
  Student(std::string n) : name(std::move(n)) {}
};

class UnderGraduate : public Student {
 public:
  int year;
  UnderGraduate(std::string n, int y) : Student(n), year(y) {}
};

int main() {
  UnderGraduate u{"Ravi", 2};
  std::cout << u.name << " year " << u.year << "\n";
  return 0;
}
```

```output
Ravi year 2
```

`: Student(n)` calls the base constructor first; then `year` is set.

## Access after inheritance

| Base member | `public` inheritance | `protected` inheritance | `private` inheritance |
|---|---|---|---|
| public | public | protected | private |
| protected | protected | protected | private |
| private | not accessible | not accessible | not accessible |

Use `public` inheritance for is-a relationships; the other two are rare in student code.

## Constructor and destructor order, plus protected

```cpp
#include <iostream>
#include <string>

class Person {
 protected:
  std::string name_;

 public:
  Person(const std::string &n) : name_(n) { std::cout << "Person built\n"; }
  ~Person() { std::cout << "Person gone\n"; }
};

class Hosteller : public Person {
  int room_;

 public:
  Hosteller(const std::string &n, int room) : Person(n), room_(room) {
    std::cout << "Hosteller built\n";
  }
  ~Hosteller() { std::cout << "Hosteller gone\n"; }
  void show() const { std::cout << name_ << " in room " << room_ << "\n"; }
};

int main() {
  Hosteller h{"Neha", 214};
  h.show();
  return 0;
}
```

```output
Person built
Hosteller built
Neha in room 214
Hosteller gone
Person gone
```

Base parts are built first and destroyed last. `name_` is `protected`, so `Hosteller::show` can read it, but `main` cannot.

## Types of inheritance (syllabus list)

- Single: `B : A`
- Multilevel: `C : B`, `B : A`
- Multiple: `C : A, B`
- Hierarchical: `B : A` and `C : A`
- Hybrid: a mix of the above

> warn: Multiple inheritance with a shared base creates the diamond problem (two copies of the base). Avoid it in lab code unless the syllabus asks; `virtual` inheritance is the fix you mention in viva.

> tip: If the base class has no default constructor, every derived constructor must call a base constructor in its initializer list — otherwise you get a compile error.

?? u.name accessible because? | Friend | public in base* | Global | Public inheritance keeps public base members public.
?? year value? | 0 | 2* | Ravi | The second constructor argument.
?? Which line prints first for Hosteller h? | Hosteller built | Person built* | Neha in room 214 | The base part is constructed before the derived part.

Q: What does protected access mean?
A: A protected member is visible inside the class and its derived classes, but not to outside code — a middle ground between private and public.
T: OOP
