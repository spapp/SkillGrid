---
id: cpp-constructors
title: Constructors and destructors
level: 2
minutes: 10
module: Part 3: Object-oriented C++
---
A favourite output question prints messages from constructors and destructors and asks for the order. Getting it right needs one rule: objects are destroyed in the reverse order of creation. Constructors are also how real classes make sure an object never starts in a broken state.

A **constructor** runs when an object is created; a **destructor** (`~ClassName`) runs when it is destroyed. Initialise members in the **member initializer list** (`: amount(a)`).

| Kind | Example | When it runs |
|---|---|---|
| Default constructor | `Fee()` | `Fee f;` |
| Parameterized | `Fee(int a)` | `Fee f{1250};` |
| Copy constructor | `Fee(const Fee &o)` | `Fee g = f;` |
| Destructor | `~Fee()` | End of scope, or `delete` |

## Fee with constructor

```cpp
#include <iostream>

class Fee {
 public:
  int amount;
  Fee(int a) : amount(a) {}
  ~Fee() {}
};

int main() {
  Fee f{1250};
  std::cout << f.amount << "\n";
  return 0;
}
```

```output
1250
```

## Watching the order

```cpp
#include <iostream>
#include <string>

class Ticket {
  std::string route_;

 public:
  Ticket() : route_("General") {
    std::cout << "Book " << route_ << "\n";
  }
  Ticket(const std::string &route) : route_(route) {
    std::cout << "Book " << route_ << "\n";
  }
  ~Ticket() { std::cout << "Cancel " << route_ << "\n"; }
};

int main() {
  Ticket a;
  Ticket b{"Chennai-Mumbai"};
  {
    Ticket c{"Pune-Nagpur"};
  }
  std::cout << "End of main\n";
  return 0;
}
```

```output
Book General
Book Chennai-Mumbai
Book Pune-Nagpur
Cancel Pune-Nagpur
End of main
Cancel Chennai-Mumbai
Cancel General
```

Step by step:

1. `a` and `b` are built in order.
2. `c` lives only inside the inner `{ }`, so it is destroyed as soon as that block ends.
3. At the end of `main`, `b` is destroyed before `a` — reverse order of creation.

> warn: Once you write any constructor, the compiler no longer gives you a free default constructor. `Fee f;` fails for the first sample unless you add `Fee() : amount(0) {}` or write `Fee() = default;` with a member initializer.

> tip: Prefer `: amount(a)` over assigning inside the constructor body. For `const` members and references it is the only way; for objects like `std::string` it avoids building twice.

?? Printed amount? | 0 | 1250* | Garbage | The constructor sets amount.
?? When does the destructor run? | Never | When the object is destroyed* | At compile time | End of scope or delete.
?? In the Ticket sample, which is cancelled last? | Pune-Nagpur | Chennai-Mumbai | General* | a was created first, so it is destroyed last.

Q: Explain the rule of three/five briefly.
A: If a class needs a custom destructor, copy constructor or copy assignment (usually because it manages a raw resource), it probably needs all three. Since C++11, add the move constructor and move assignment too, making five.
T: OOP
