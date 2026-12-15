---
id: oop-abstraction
title: Abstraction and interfaces
level: 2
minutes: 10
module: Part 3: Design skills
---
When you pay the college fee online, you choose "pay" and get "success" or "failed". You never see how the bank moves the money. Your code should work the same way: callers see **what** an object does, not **how**. That is abstraction, and "abstract class vs interface" is a favourite interview question.

**Abstraction** shows the **essential** operations and hides the implementation details.

## Interface idea (Java / C# style)

| Method | Contract |
|---|---|
| `pay(amount)` | Debit if funds are enough, report success |
| `name()` | A label for receipts |

## Abstract class vs interface

| | Abstract class | Interface (Java / C#) |
|---|---|---|
| Fields (state) | Yes | No instance fields |
| Constructors | Yes | No |
| Methods with bodies | Yes | Default methods (Java 8+, C# 8+) |
| A class can extend / implement | One | Many |
| C++ equivalent | Class with at least one `= 0` function | Class with only `= 0` functions and no data |

## One contract, two implementations

```cpp
#include <iostream>
#include <string>

class PaymentGateway {
public:
  virtual bool pay(double amt) = 0;
  virtual std::string name() const = 0;
  virtual ~PaymentGateway() = default;
};

class UpiWallet : public PaymentGateway {
  double wallet{1000};
public:
  bool pay(double amt) override {
    if (amt > wallet) return false;
    wallet -= amt;
    return true;
  }
  std::string name() const override { return "UPI wallet"; }
};

class CampusCard : public PaymentGateway {
  int credits{3};
public:
  bool pay(double) override {
    if (credits == 0) return false;
    --credits;
    return true;
  }
  std::string name() const override { return "Campus card"; }
};

void checkout(PaymentGateway& g, double amt) {
  std::cout << g.name() << " pays Rs " << amt << ": " << (g.pay(amt) ? "ok" : "fail") << "\n";
}

int main() {
  UpiWallet u;
  CampusCard c;
  checkout(u, 250);
  checkout(u, 900);
  checkout(c, 60);
  return 0;
}
```

```output
UPI wallet pays Rs 250: ok
UPI wallet pays Rs 900: fail
Campus card pays Rs 60: ok
```

How it works, step by step:

1. `PaymentGateway` is **abstract**: it only lists `pay` and `name` with `= 0`. You cannot create a `PaymentGateway` object.
2. `checkout` takes a `PaymentGateway&`. It has no idea which concrete class it has.
3. The wallet starts at 1000: 250 succeeds (750 left), 900 fails because 900 > 750.
4. The campus card uses a completely different rule (credits), yet `checkout` did not change.

Adding a third method of payment means writing one new class. `checkout` and every other caller stay untouched.

## Abstraction vs encapsulation

| Abstraction | Encapsulation |
|---|---|
| Design level: which operations to expose | Implementation level: how data is protected |
| Answers "what does it do?" | Answers "who may touch the data?" |
| Tool: abstract class, interface | Tool: `private`, methods that check rules |

> warn: Common mistake: forgetting to override one pure virtual function. The child then stays abstract too, and `UpiWallet u;` fails to compile with "cannot declare variable of abstract type".

> note: In C++, the closest thing to a Java interface is a class with only pure virtual functions and a virtual destructor, like `PaymentGateway` above.

?? Abstraction focuses on? | Memory addresses | What an object does* | Private keywords only | It exposes the essential operations.
?? pay(900) on the wallet fails because? | Any amount fails | Only 750 is left in the wallet* | Always fails | The implementation guards the balance.
?? Can you create an object of PaymentGateway? | Yes | No, it has pure virtual functions* | Only on the heap | An abstract class cannot be instantiated.

Q: Difference between abstraction and encapsulation?
A: Abstraction decides which operations to show and hides how they work, using abstract classes or interfaces. Encapsulation protects an object's data by making it private and changing it only through methods that enforce rules. Abstraction is about design; encapsulation is about implementation.
T: Abstraction
