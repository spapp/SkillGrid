---
id: cpp-algorithms
title: STL algorithms — count, find, max
level: 2
minutes: 10
module: Part 4: STL containers
---
In timed coding rounds, writing your own loop for "find the topper" or "count the passes" wastes minutes and invites off-by-one bugs. The `<algorithm>` and `<numeric>` headers already have tested versions. Knowing their names also answers the viva question "name some STL algorithms".

All of them work on an iterator range `[first, last)`, so they work on vectors, arrays, strings and more.

| Algorithm | Header | Returns |
|---|---|---|
| `std::count_if(f, l, pred)` | algorithm | How many elements match |
| `std::find(f, l, x)` | algorithm | Iterator to `x`, or `l` if absent |
| `std::max_element(f, l)` | algorithm | Iterator to the largest |
| `std::min_element(f, l)` | algorithm | Iterator to the smallest |
| `std::accumulate(f, l, init)` | numeric | Sum starting from `init` |
| `std::reverse(f, l)` | algorithm | Nothing; reverses in place |

## Count passes ≥ 35

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {
  std::vector<int> m = {40, 28, 72, 34};
  auto pass = std::count_if(m.begin(), m.end(), [](int x) { return x >= 35; });
  std::cout << "Pass count=" << pass << "\n";
  return 0;
}
```

```output
Pass count=2
```

Only 40 and 72 are at least 35; 34 just misses.

## Topper, total and search

```cpp
#include <algorithm>
#include <iostream>
#include <numeric>
#include <vector>

int main() {
  std::vector<int> m = {40, 28, 72, 34, 66};
  auto top = std::max_element(m.begin(), m.end());
  auto low = std::min_element(m.begin(), m.end());
  int total = std::accumulate(m.begin(), m.end(), 0);
  std::cout << "Top " << *top << " at index " << (top - m.begin()) << "\n";
  std::cout << "Lowest " << *low << ", total " << total << "\n";

  auto it = std::find(m.begin(), m.end(), 34);
  if (it != m.end()) std::cout << "34 found at index " << (it - m.begin()) << "\n";
  if (std::find(m.begin(), m.end(), 99) == m.end()) std::cout << "99 not found\n";

  std::reverse(m.begin(), m.end());
  std::cout << "First after reverse " << m.front() << "\n";
  return 0;
}
```

```output
Top 72 at index 2
Lowest 28, total 240
34 found at index 3
99 not found
First after reverse 66
```

`max_element` returns an iterator, not the value: `*top` is the value, and `top - m.begin()` is its index.

> warn: `std::accumulate(v.begin(), v.end(), 0)` adds in `int` because the starting value `0` is an int. For decimal totals write `0.0`, otherwise every double is truncated as it is added.

> tip: A lambda like `[](int x) { return x >= 35; }` is an inline function object. In viva, describe it as "an unnamed function written at the place it is used".

?? How many pass? | 3 | 2* | 4 | 40 and 72 only.
?? count_if returns? | Index | Count of matches* | Iterator | The number of elements meeting the predicate.
?? max_element returns? | The largest value | An iterator to the largest* | Its index | Dereference it with the star operator to get the value.

Q: Name three STL algorithms besides sort.
A: find, count_if, max_element, reverse, binary_search (on a sorted range), lower_bound, and accumulate from the numeric header.
T: STL
