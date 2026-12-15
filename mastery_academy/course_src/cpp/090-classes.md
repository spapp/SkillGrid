---
id: cpp-classes
title: Classes and objects
level: 2
minutes: 10
module: Part 3: Object-oriented C++
---
Every OOP lab sheet starts with "create a class Student with name and marks". The viva follows with "what is the difference between a class and an object?" Get these two words right and the rest of the OOP unit builds on them.

A **class** bundles data **members** and **member functions**. An **object** is one instance created from that class, like one filled-in admission form made from a blank template.

| Term | Meaning | In the sample |
|---|---|---|
| Class | Blueprint / type | `Student` |
| Object | One instance in memory | `s`, `t` |
| Data member | Variable inside the class | `name`, `marks` |
| Member function | Function inside the class | `show()`, `grade()` |
| Access specifier | Who may use a member | `public:` |

## Student snapshot

```cpp
#include <iostream>
#include <string>

class Student {
 public:
  std::string name;
  int marks;

  void show() const {
    std::cout << name << ": " << marks << "\n";
  }
};

int main() {
  Student s{"Anita", 88};
  s.show();
  return 0;
}
```

```output
Anita: 88
```

`Student s{"Anita", 88};` fills the public members in order. `s.show()` calls the function on object `s`, so inside `show`, `name` means `s.name`.

## Two objects, one class

```cpp
#include <iostream>
#include <string>

class Student {
 public:
  std::string name;
  int marks;

  char grade() const {
    if (marks >= 75) return 'A';
    if (marks >= 50) return 'B';
    return 'C';
  }
  void addGrace(int g) { marks += g; }
};

int main() {
  Student s{"Anita", 88};
  Student t{"Rohan", 47};
  t.addGrace(5);
  std::cout << s.name << " " << s.grade() << "\n";
  std::cout << t.name << " " << t.marks << " " << t.grade() << "\n";
  return 0;
}
```

```output
Anita A
Rohan 52 B
```

Each object has its own copy of the data members; changing `t` does not touch `s`. The member functions are shared code.

> tip: `const` after `show()` promises not to modify the object. Mark every read-only member function `const` — const objects can only call const functions.

> warn: Forgetting the semicolon after the closing `}` of a class is the most common compile error in OOP labs.

?? show() const means? | Static method | Won't modify object members* | Private | Const-correctness promise.
?? Output line? | 88 only | Anita: 88* | Error | name and marks are printed.
?? After t.addGrace(5), Rohan's grade is? | A | B* | C | 47 plus 5 is 52, which is at least 50.

Q: What is the difference between class and struct in C++?
A: Only the default access. Members and base classes of a struct are public by default; in a class they are private (so `struct D : B` inherits publicly, `class D : B` privately). Otherwise they are identical. By convention, struct is used for plain data.
T: OOP
