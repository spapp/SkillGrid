---
id: cpp-lambda
title: Lambdas with STL
level: 3
minutes: 9
module: Part 5: Modern C++
---
"Sort students by marks, highest first" or "count fees above a limit" needs a small rule passed to an STL algorithm. Writing a separate named function for each tiny rule clutters the file. A **lambda** writes the rule right where it is used, and capture lists are a favourite output-prediction topic.

Syntax: `[capture](params) { body }`

| Capture | Meaning |
|---|---|
| `[]` | Uses no outside variables |
| `[x]` | Copies `x` when the lambda is created |
| `[&x]` | Refers to the real `x` |
| `[=]` | Copies every outside variable it uses |
| `[&]` | Refers to every outside variable it uses |

## Filter fees above 1000

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {
  std::vector<int> fees = {800, 1200, 500, 1500};
  int threshold = 1000;
  auto count = std::count_if(fees.begin(), fees.end(), [&](int x) {
    return x > threshold;
  });
  std::cout << count << "\n";
  return 0;
}
```

```output
2
```

`[&]` captures `threshold` by reference, so the lambda reads the variable from `main`.

## Sorting by marks and capture by value vs reference

```cpp
#include <algorithm>
#include <iostream>
#include <string>
#include <vector>

struct Student {
  std::string name;
  int marks;
};

int main() {
  std::vector<Student> cls = {{"Anita", 72}, {"Ravi", 88}, {"Meera", 65}};
  std::sort(cls.begin(), cls.end(),
            [](const Student &a, const Student &b) { return a.marks > b.marks; });
  for (const auto &s : cls) std::cout << s.name << " " << s.marks << "\n";

  int bonus = 5;
  auto byValue = [bonus](int m) { return m + bonus; };
  auto byRef = [&bonus](int m) { return m + bonus; };
  bonus = 10;
  std::cout << byValue(60) << " " << byRef(60) << "\n";
  return 0;
}
```

```output
Ravi 88
Anita 72
Meera 65
65 70
```

How it works:

1. `sort` calls the lambda to ask "should `a` come before `b`?"; returning `a.marks > b.marks` gives descending order.
2. `byValue` copied `bonus` when it was 5, so later changes do not affect it.
3. `byRef` reads the current `bonus`, which is 10 by the time it is called.

> warn: A lambda that captures by reference must not outlive the variables it refers to. Returning `[&]` lambdas from a function, or storing them for later, leaves dangling references.

> tip: In viva, call a lambda "an unnamed function object written at the call site". Use a named function instead when the rule is long or reused in several places.

?? Count above 1000? | 3 | 2* | 4 | 1200 and 1500.
?? What does the capture [&] mean? | Copy all | Refer to outside variables by reference* | No capture | The ampersand means by reference.
?? byValue(60) prints? | 70 | 65* | 60 | bonus was copied as 5 when the lambda was made.

Q: When do you use a lambda instead of a named function?
A: For a short, one-off rule at the call site, such as a sort order or a filter. Use a named function when the logic is long, reused, or needs its own tests.
T: Modern C++
