---
id: cpp-exceptions
title: try, catch and throw
level: 3
minutes: 9
module: Part 5: Modern C++
---
A fee calculator that divides by zero or accepts marks of 140 should not crash or print nonsense. Exceptions let the function that detects the problem report it, and let a caller far away decide what to do. "Explain try, catch and throw" is a standard 5-mark theory question.

- **throw** signals an error and leaves the current function immediately.
- **try** marks code that may throw.
- **catch** handles a matching exception type.

## Divide safely

```cpp
#include <iostream>
#include <stdexcept>

int safe_div(int a, int b) {
  if (b == 0) throw std::runtime_error("divide by zero");
  return a / b;
}

int main() {
  try {
    std::cout << safe_div(10, 2) << "\n";
    safe_div(1, 0);
    std::cout << "never printed\n";
  } catch (const std::exception &e) {
    std::cout << "caught: " << e.what() << "\n";
  }
  return 0;
}
```

```output
5
caught: divide by zero
```

After the throw, the rest of the `try` block is skipped and control jumps to the `catch`.

## Common standard exceptions

| Exception | Thrown by / used for |
|---|---|
| `std::invalid_argument` | `std::stoi("abc")`, bad input values |
| `std::out_of_range` | `vector::at`, `map::at` with a bad key |
| `std::runtime_error` | Errors found while running |
| `std::bad_alloc` | `new` cannot get memory |

All derive from `std::exception`, so `catch (const std::exception &e)` catches any of them.

## Validating marks with several catch blocks

```cpp
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

int parseMarks(const std::string &text) {
  int m = std::stoi(text);
  if (m < 0 || m > 100) throw std::out_of_range("marks must be 0-100");
  return m;
}

int main() {
  std::vector<std::string> inputs = {"78", "140", "abc"};
  for (const auto &s : inputs) {
    try {
      int m = parseMarks(s);
      std::cout << "Saved " << m << "\n";
    } catch (const std::out_of_range &e) {
      std::cout << s << ": " << e.what() << "\n";
    } catch (const std::invalid_argument &) {
      std::cout << s << ": not a number\n";
    }
  }
  std::cout << "Done\n";
  return 0;
}
```

```output
Saved 78
140: marks must be 0-100
abc: not a number
Done
```

The loop continues after each error, because each item has its own `try`. `parseMarks` is called before printing starts; inside one `cout` chain, "Saved " could already be printed when the throw happens. Catch blocks are tried top to bottom; the first matching type wins.

> warn: Catch by `const` reference (`const std::exception &e`), not by value — catching by value slices a derived exception down to the base type. Also, do not use exceptions for normal control flow in tight loops.

> note: Viva link to RAII: when an exception unwinds the stack, destructors of local objects still run, so files and smart pointers are released automatically.

?? First line printed? | 5* | caught | Error | 10 / 2 succeeds before the throw.
?? What happens at safe_div(1, 0)? | Prints 0 | Throws, and the catch block runs* | Crash | The exception path skips the rest of try.
?? std::stoi("abc") throws? | out_of_range | invalid_argument* | runtime_error | No digits could be converted.

Q: How is RAII connected to exceptions?
A: When an exception is thrown, stack objects are destroyed as the stack unwinds, so locks, files and memory wrapped in RAII types are released automatically without extra cleanup code.
T: Exceptions
