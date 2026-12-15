---
id: oop-class-object
title: Class, object, and message passing
level: 1
minutes: 9
module: Part 2: Core pillars
---
"Differentiate class and object" is one of the most repeated two-mark questions in OOP papers. The answer is simple once you see one class producing several objects, each with its own values.

A **class** is the blueprint; an **object** is one instance created from it at run time.

## Class vs object

| | Class | Object |
|---|---|---|
| What | Design, template | A real instance in memory |
| When | Written at compile time | Created at run time |
| How many | One `MenuItem` class | Many items: dosa, idli, tea |
| Memory | No field storage by itself | Each object has its own fields |

## Canteen item example

| Class field | Object value |
|---|---|
| `name` | `"Masala Dosa"` |
| `price` | `60.0` |

```cpp
#include <iostream>
#include <string>
struct MenuItem {
  std::string name;
  double price;
};
int main() {
  MenuItem dosa{"Masala Dosa", 60.0};
  std::cout << dosa.name << " Rs " << dosa.price << "\n";
  return 0;
}
```

```output
Masala Dosa Rs 60
```

## State, behaviour and messages

An object has **state** (its field values) and **behaviour** (its methods). Calling a method on an object is called **message passing**: you send `applyDiscount(10)` to the dosa object, and only that object changes.

```cpp
#include <iostream>
#include <string>
#include <utility>

class MenuItem {
  std::string name;
  double price;
public:
  MenuItem(std::string n, double p) : name(std::move(n)), price(p) {}
  void applyDiscount(int percent) { price -= price * percent / 100; }
  void display() const { std::cout << name << " Rs " << price << "\n"; }
};

int main() {
  MenuItem dosa("Masala Dosa", 60);
  MenuItem tea("Tea", 15);
  dosa.applyDiscount(10);
  dosa.display();
  tea.display();
  return 0;
}
```

```output
Masala Dosa Rs 54
Tea Rs 15
```

What happened, step by step:

1. The **constructor** `MenuItem(...)` runs when each object is created and sets its starting state.
2. `dosa.applyDiscount(10)` sends a message to `dosa` only: 60 − 6 = 54.
3. `tea` is a separate object with separate fields, so it stays at 15.
4. `display()` is marked `const`, meaning it promises not to change the object.

## Identity

Two objects can have equal values and still be different objects. Two `Tea` items at Rs 15 have the same state but different **identity** (different memory addresses).

> warn: Common mistake: saying "a class takes memory for its fields". Only objects store field values. The class is the design; each object created from it gets its own copy of the fields.

> note: In C++, `struct` and `class` are the same except for the default access: `struct` members are public by default, `class` members are private by default.

?? Object is? | A file | An instance of a class* | A function | It lives in memory at run time.
?? `MenuItem dosa{...}` creates? | A class | One object* | An interface | Aggregate initialisation builds one instance.
?? After dosa.applyDiscount(10), the tea price is? | 13.5 | 15* | 54 | Each object has its own state.

Q: What is state vs behaviour?
A: State is the current values of an object's fields, such as marks or balance. Behaviour is the set of methods that read or change that state, such as addMarks() or withdraw().
T: Class and object
