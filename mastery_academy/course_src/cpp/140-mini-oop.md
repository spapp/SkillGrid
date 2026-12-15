---
id: cpp-mini-oop
title: Mini project — student roster class
level: 2
minutes: 14
module: Part 3: Object-oriented C++
---
Your OOP practical exam usually asks for a small class, a few objects and a printed report. This mini project does exactly that in two steps, using only what Part 3 taught: a class with private data, a constructor, const member functions, and a `vector` of objects.

## Plan

| Piece | Choice | Why |
|---|---|---|
| Data | `name_`, `marks_` private | Nobody can set marks to 250 |
| Setup | Constructor with initializer list | Object is valid from the start |
| Logic | `label()` const | Read-only, works on const objects |
| Collection | `std::vector<Student>` | Roster of any size |

## Step 1 — one class, two objects

```cpp
#include <iostream>
#include <string>

class Student {
  std::string name_;
  int marks_;

 public:
  Student(std::string n, int m) : name_(std::move(n)), marks_(m) {}
  std::string label() const {
    if (marks_ >= 75) return name_ + " Distinction";
    if (marks_ >= 35) return name_ + " Pass";
    return name_ + " Fail";
  }
};

int main() {
  Student a{"Meera", 82};
  Student b{"Jo", 28};
  std::cout << a.label() << "\n" << b.label() << "\n";
  return 0;
}
```

```output
Meera Distinction
Jo Fail
```

## Step 2 — a roster with a class summary

```cpp
#include <iostream>
#include <string>
#include <vector>

class Student {
  std::string name_;
  int marks_;

 public:
  Student(std::string n, int m) : name_(std::move(n)), marks_(m) {}
  int marks() const { return marks_; }
  std::string label() const {
    if (marks_ >= 75) return name_ + " Distinction";
    if (marks_ >= 35) return name_ + " Pass";
    return name_ + " Fail";
  }
};

int main() {
  std::vector<Student> roster;
  roster.push_back(Student{"Meera", 82});
  roster.emplace_back("Jo", 28);
  roster.emplace_back("Arjun", 64);
  roster.emplace_back("Fatima", 91);

  int total = 0, passed = 0;
  for (const Student &s : roster) {
    std::cout << s.label() << "\n";
    total += s.marks();
    if (s.marks() >= 35) passed++;
  }
  std::cout << "Passed " << passed << " of " << roster.size() << "\n";
  std::cout << "Class average " << static_cast<double>(total) / roster.size() << "\n";
  return 0;
}
```

```output
Meera Distinction
Jo Fail
Arjun Pass
Fatima Distinction
Passed 3 of 4
Class average 66.25
```

How it works:

1. `push_back(Student{...})` builds a temporary object and moves it in; `emplace_back("Jo", 28)` builds the object directly inside the vector from constructor arguments.
2. The loop uses `const Student &` so no object is copied.
3. `static_cast<double>` avoids integer division: 265 / 4 would give 66.

> warn: Writing `total / roster.size()` with both sides integers prints 66, not 66.25. Cast one side to `double` before dividing.

> tip: Extend it yourself for practice: add a `topper()` function that returns the student with the highest marks, or sort the roster by marks.

?? Meera line? | Meera Pass | Meera Distinction* | Fail | 82 is at least 75.
?? Encapsulation here? | All public | private fields, public methods* | No class | name_ and marks_ are hidden.
?? Class average printed? | 66 | 66.25* | 265 | 265 divided by 4 as a double.

Q: How do you store several Student objects and print them?
A: Use `std::vector<Student> list;`, add objects with `push_back` or `emplace_back`, then loop with a range-for over `const Student &` calling `label()`.
T: Projects
