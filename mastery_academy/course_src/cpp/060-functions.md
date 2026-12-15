---
id: cpp-functions
title: Functions and overloading
level: 1
minutes: 9
module: Part 2: C++ fundamentals
---
"What is function overloading?" is one of the most common C++ viva questions, and default arguments show up in output-prediction MCQs. Both features let one name serve several situations, like a GST calculator that works with or without a custom rate.

C++ adds two things on top of C functions:

- **Overloading** — same name, different parameter lists (number or types).
- **Default arguments** — a parameter gets a value when the caller leaves it out.

## GST overload

```cpp
#include <iostream>

int gst(int price) { return price * 5 / 100; }

int gst(int price, int rate) { return price * rate / 100; }

int main() {
  std::cout << gst(1000) << " " << gst(1000, 18) << "\n";
  return 0;
}
```

```output
50 180
```

The compiler picks the version whose parameters match the call. This choice happens at **compile time**.

## How the compiler chooses

| Call | Candidates | Chosen |
|---|---|---|
| `gst(1000)` | one int vs two ints | `gst(int)` |
| `gst(1000, 18)` | one int vs two ints | `gst(int, int)` |
| `area(2.5)` | `area(int)` vs `area(double)` | `area(double)`, exact match |

## Default arguments and double overloads

```cpp
#include <iostream>
#include <string>

double area(double r) { return 3.14 * r * r; }
int area(int l, int b) { return l * b; }

void ticket(const std::string &to, int seats = 1, int fare = 450) {
  std::cout << "To " << to << ": " << seats << " x " << fare << " = Rs "
            << seats * fare << "\n";
}

int main() {
  std::cout << area(2.0) << " " << area(4, 5) << "\n";
  ticket("Pune");
  ticket("Delhi", 3);
  ticket("Goa", 2, 900);
  return 0;
}
```

```output
12.56 20
To Pune: 1 x 450 = Rs 450
To Delhi: 3 x 450 = Rs 1350
To Goa: 2 x 900 = Rs 1800
```

Defaults fill parameters from the right: `ticket("Delhi", 3)` keeps `fare = 450`.

> warn: Overloads that differ only by return type are **not** allowed — the parameter lists must differ. Also, mixing overloads and defaults can make a call ambiguous, which is a compile error.

> tip: Put default values in the declaration (usually the header), not again in the definition — writing them in both places is an error.

?? Output of gst(1000) in the sample? | 50* | 180 | 5 | 5% of 1000.
?? Overloading requires? | Same return type only | Different parameter lists* | Same body | The compiler picks by argument types and count.
?? ticket("Delhi", 3) charges? | Rs 450 | Rs 1350* | Rs 2700 | 3 seats times the default fare 450.

Q: What is the rule for default arguments?
A: Defaults must be on the rightmost parameters; once a parameter has a default, every parameter after it must have one too. You cannot skip a middle argument in a call.
T: Functions
