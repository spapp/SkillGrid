---
id: cpp-move-semantics
title: Move semantics (overview)
level: 3
minutes: 9
module: Part 5: Modern C++
---
Copying a vector of 10,000 marks copies all 10,000 numbers. Often the old vector is never used again, so the copy is wasted work. **Move semantics** (C++11) let the new object take over the old one's memory instead. Interviewers ask about it even for freshers, usually as "what does `std::move` do?".

## Copy vs move

| | Copy | Move |
|---|---|---|
| Triggered by | `b = a;` | `b = std::move(a);` or a temporary |
| Work for a vector of n items | Allocate and copy n items: O(n) | Take the internal pointer: O(1) |
| Source afterwards | Unchanged | Valid but unspecified state |
| Special members | Copy constructor / copy assignment | Move constructor / move assignment |

```cpp
#include <iostream>
#include <string>
#include <utility>

int main() {
  std::string a = "hello cricket";
  std::string b = std::move(a);
  std::cout << "b=" << b << " a empty=" << a.empty() << "\n";
  return 0;
}
```

```output
b=hello cricket a empty=1
```

`std::move` itself moves nothing: it is a cast that marks `a` as "may be moved from" (an rvalue). The string's move constructor then takes `a`'s buffer. The standard only promises `a` is left in a valid but unspecified state; common libraries leave a moved-from string empty, which is what you see here.

## Moving into a vector and reusing the source

```cpp
#include <iostream>
#include <string>
#include <utility>
#include <vector>

int main() {
  std::vector<std::string> roster;
  std::string name = "Anita Rao";
  roster.push_back(name);
  roster.push_back(std::move(name));
  name = "Ravi Kumar";
  roster.push_back(std::move(name));

  for (const auto &n : roster) std::cout << n << "\n";

  std::vector<int> marks(10000, 50);
  std::vector<int> archive = std::move(marks);
  std::cout << "archive " << archive.size() << ", marks now reassigned to ";
  marks = {35};
  std::cout << marks.size() << "\n";
  return 0;
}
```

```output
Anita Rao
Anita Rao
Ravi Kumar
archive 10000, marks now reassigned to 1
```

Step by step:

1. The first `push_back(name)` copies; `name` still holds "Anita Rao".
2. `push_back(std::move(name))` moves; `name` is now unspecified.
3. Assigning `"Ravi Kumar"` gives `name` a known value again, so reusing it is safe.
4. Moving the 10,000-element vector just hands over its buffer.

> warn: After a move the source is valid but unspecified. Calls with no preconditions such as `empty()`, `size()` or assignment are allowed, but never rely on its old value — assign a new value before you reuse it.

> note: Returning a local object from a function (`return v;`) is already moved or elided automatically. Writing `return std::move(v);` can actually block that optimisation, so do not add it.

?? a.empty() after move in this sample? | 0 | 1 meaning true* | Error | Valid but unspecified state; common libraries leave a moved-from string empty.
?? std::move does? | Copy always | Cast to rvalue so a move can happen* | Delete | It enables the move constructor or move assignment.
?? Moving a 10,000-element vector costs about? | 10,000 copies | A few pointer assignments* | Nothing is transferred | The buffer pointer is handed over, O(1).

Q: Compare copy and move cost for a large vector.
A: A copy allocates new memory and duplicates every element, O(n). A move takes over the internal pointer, size and capacity, O(1), and leaves the source valid but unspecified.
T: Modern C++
