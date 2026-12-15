---
id: cpp-cin-cout
title: cin, cout and formatting
level: 1
minutes: 9
module: Part 2: C++ fundamentals
---
Lab programs read input with `cin` and print neat results with `cout`. Examiners also check formatting: a bill printed as `Rs 1250.5` instead of `Rs 1250.50` can cost marks. This lesson covers both.

Chain `<<` to `cout` to print, and `>>` from `cin` to read. In checked samples we use fixed values because the checker gives no keyboard input; in the lab you replace them with `cin >> x`.

## Print cricket innings

```cpp
#include <iostream>

int main() {
  int a = 45, b = 52;
  std::cout << "Innings " << a << " + " << b << " = " << (a + b) << "\n";
  return 0;
}
```

```output
Innings 45 + 52 = 97
```

The brackets around `(a + b)` matter for readability; for operators like `<<` vs `&` they matter for correctness.

## Manual input shape

This one waits for keyboard input, so it is marked `nocheck` and not run by the checker.

```cpp
// nocheck
#include <iostream>
#include <string>

int main() {
  int marks;
  std::string name;
  std::cin >> marks;
  std::getline(std::cin >> std::ws, name);
  std::cout << name << " got " << marks << "\n";
  return 0;
}
```

`std::ws` skips the newline left behind by `cin >> marks`, so `getline` reads the full name.

## Formatting with iomanip

| Manipulator | Effect |
|---|---|
| `std::fixed` | Always show decimal point |
| `std::setprecision(2)` | With `fixed`: 2 digits after the point |
| `std::setw(8)` | Pad the next value to 8 characters |
| `std::left` / `std::right` | Alignment inside `setw` |

```cpp
#include <iomanip>
#include <iostream>

int main() {
  double canteen = 1250.5;
  std::cout << std::fixed << std::setprecision(2);
  std::cout << std::left << std::setw(8) << "Item" << "Amount\n";
  std::cout << std::left << std::setw(8) << "Canteen" << canteen << "\n";
  std::cout << std::left << std::setw(8) << "Hostel" << 18000.0 << "\n";
  return 0;
}
```

```output
Item    Amount
Canteen 1250.50
Hostel  18000.00
```

`setw` applies only to the next value; `fixed` and `setprecision` stay on until changed.

> warn: `cin >> word` stops at whitespace — "Anita Rao" becomes just "Anita". Use `getline` for full names, and skip the leftover newline first.

> tip: In exams, write `#include <iomanip>` whenever you use `setw` or `setprecision`; forgetting it is a common compile error.

?? Output line total runs? | 45 | 97* | 52 | The sum is printed in the chain.
?? cin >> reads? | Whole line always | Formatted token until whitespace* | Binary | Token-based extraction stops at spaces.
?? 1250.5 with fixed and setprecision(2) prints? | 1250.5 | 1250.50* | 1251 | fixed shows exactly two decimals.

Q: Why use `\n` instead of `std::endl`?
A: `\n` prints a newline; `endl` also flushes the buffer, which is slightly slower in loops. Either is fine in small programs.
T: IO
