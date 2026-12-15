---
id: oop-encapsulation
title: Encapsulation and access control
level: 1
minutes: 10
module: Part 2: Core pillars
---
If any part of your hostel app can write `room.beds = -3`, the bug can come from anywhere. **Encapsulation** fixes that: data is private and every change goes through a method that checks the rule. Expect a question on access modifiers in every OOP paper.

Encapsulation hides internal fields and exposes a small **public** API — like an ATM: you press buttons, you never touch the cash drawer.

## Access modifiers

| Modifier | Who can access |
|---|---|
| private | Same class only |
| protected | Class + subclasses (Java: also same package) |
| public | Everyone |

C++ has no "package" level. Java adds a fourth, **package-private** (no keyword), meaning the same package only. C# adds `internal` (same assembly).

## A bank account with one rule

```cpp
#include <iostream>
class BankAccount {
  double balance{0};
public:
  void deposit(double amt) {
    if (amt > 0) balance += amt;
  }
  double getBalance() const { return balance; }
};
int main() {
  BankAccount a;
  a.deposit(500);
  std::cout << "balance " << a.getBalance() << "\n";
  return 0;
}
```

```output
balance 500
```

Writing `a.balance = 99999;` in `main` does not compile: `balance` is private.

## Guarding more rules: hostel room

```cpp
#include <iostream>
#include <string>

class HostelRoom {
  int capacity;
  int occupied{0};
public:
  explicit HostelRoom(int cap) : capacity(cap > 0 ? cap : 1) {}
  bool allot() {
    if (occupied == capacity) return false;
    ++occupied;
    return true;
  }
  bool vacate() {
    if (occupied == 0) return false;
    --occupied;
    return true;
  }
  int freeBeds() const { return capacity - occupied; }
};

int main() {
  HostelRoom r(2);
  for (int i = 1; i <= 3; ++i)
    std::cout << "student " << i << (r.allot() ? " allotted" : " waitlisted") << "\n";
  std::cout << "free beds: " << r.freeBeds() << "\n";
  std::cout << (r.vacate() ? "one bed vacated" : "nothing to vacate") << "\n";
  std::cout << "free beds: " << r.freeBeds() << "\n";
  return 0;
}
```

```output
student 1 allotted
student 2 allotted
student 3 waitlisted
free beds: 0
one bed vacated
free beds: 1
```

How encapsulation protects the room, step by step:

1. `occupied` can only change through `allot()` and `vacate()`.
2. Both methods check the **invariant** `0 <= occupied <= capacity` before changing it.
3. Nobody outside can set `occupied` to 5 or −1, so `freeBeds()` is always correct.
4. If the rule changes (say, reserve one bed for wardens), you edit one class, not the whole program.

## Getters and setters

A getter (`getBalance`) gives read access. Add a setter only if outside code really needs to change the value, and validate inside it. A setter that assigns anything without checks is not encapsulation; it is a public field in disguise.

> warn: Common mistake: making every field private and then adding a plain `setX` for every field. The data is still unprotected. Expose meaningful actions (`deposit`, `allot`) instead of raw setters.

> tip: Exam tip: define encapsulation as "binding data and the methods that operate on it into one unit, and restricting direct access to the data". Then give the bank account example.

?? Encapsulation hides? | Public methods | Internal representation* | Constructors | Data stays behind the public API.
?? deposit checks amt > 0 to? | Slow the code | Reject invalid input* | Bypass the bank | It guards the class invariant.
?? A protected member in C++ can be used by? | Everyone | The class and its subclasses* | Only main | Subclasses inherit access to protected members.

Q: Are getters and setters always needed?
A: No. Add them only when outside code needs that access. A read-only value like an account balance gets a getter but no setter; changes happen through actions like deposit and withdraw that check rules.
T: Encapsulation
