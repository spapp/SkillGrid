---
id: cpp-encapsulation
title: private, getters and setters
level: 2
minutes: 9
module: Part 3: Object-oriented C++
---
If marks are a public `int`, any line of code can set them to -5 or 250, and the bug shows up only when the report card prints. **Encapsulation** stops that: data is `private`, and the only way in is through `public` functions that check the value. It is one of the four OOP pillars every viva asks about.

| Access | Same class | Derived class | Outside code |
|---|---|---|---|
| `private` | Yes | No | No |
| `protected` | Yes | Yes | No |
| `public` | Yes | Yes | Yes |

Members of a `class` are private until you write `public:`.

## Marks that reject bad values

```cpp
#include <iostream>

class Marks {
  int value = 0;

 public:
  void set(int m) {
    if (m >= 0 && m <= 100) value = m;
  }
  int get() const { return value; }
};

int main() {
  Marks m;
  m.set(42);
  m.set(-5);
  std::cout << m.get() << "\n";
  return 0;
}
```

```output
42
```

The invalid `-5` is ignored, so `value` stays 42. Code outside the class cannot write `m.value = -5;` — it does not compile.

## Wallet that reports failures

Silently ignoring bad input can hide bugs. A setter can also return whether it worked:

```cpp
#include <iostream>

class CanteenWallet {
  int balance_ = 0;

 public:
  bool recharge(int amt) {
    if (amt <= 0) return false;
    balance_ += amt;
    return true;
  }
  bool pay(int bill) {
    if (bill > balance_) return false;
    balance_ -= bill;
    return true;
  }
  int balance() const { return balance_; }
};

int main() {
  CanteenWallet w;
  w.recharge(200);
  std::cout << "Pay 70: " << w.pay(70) << "\n";
  std::cout << "Pay 500: " << w.pay(500) << "\n";
  std::cout << "Recharge -10: " << w.recharge(-10) << "\n";
  std::cout << "Balance " << w.balance() << "\n";
  return 0;
}
```

```output
Pay 70: 1
Pay 500: 0
Recharge -10: 0
Balance 130
```

The balance can never go negative, because every change passes through `pay` or `recharge`.

> warn: Writing a getter and setter for every field with no checks is not encapsulation — it is a public field with extra typing. Add a rule (range, sign, non-empty) or do not add the setter.

> note: Many style guides prefer few getters and meaningful actions (`pay`, `recharge`) over raw setters. For exams, a setter with validation scores well.

?? After invalid -5 set? | -5 | 42* | 0 | The setter ignores invalid values.
?? value member is? | public | private* | protected | Class members are private by default.
?? Final wallet balance? | 200 | 130* | -370 | 200 minus 70; the other two calls were refused.

Q: What is a friend function?
A: A non-member function that the class explicitly grants access to its private members, often used for operator overloads like <<. Use it sparingly; too many friends break encapsulation.
T: OOP
