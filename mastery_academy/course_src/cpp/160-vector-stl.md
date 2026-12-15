---
id: cpp-vector-stl
title: vector — iteration and algorithms prep
level: 2
minutes: 10
module: Part 4: STL containers
---
Sorting a mark list, inserting a late admission in the middle, removing a dropped student — these vector operations appear in almost every STL lab. They all use **iterators**, the same idea every STL algorithm builds on, so learn them here once.

An **iterator** marks a position in a container. `v.begin()` is the first element; `v.end()` is one past the last.

| Expression | Meaning |
|---|---|
| `v.begin()` | Iterator to the first element |
| `v.end()` | One past the last (never dereference it) |
| `*it` | Element at the iterator |
| `++it` | Move to the next element |
| `v.begin() + 2` | Third element (vectors allow jumps) |
| `v.insert(it, x)` | Insert `x` before `it` |
| `v.erase(it)` | Remove the element at `it` |

## Sort marks ascending

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {
  std::vector<int> v = {42, 18, 35};
  std::sort(v.begin(), v.end());
  std::cout << v[0] << " " << v[1] << " " << v[2] << "\n";
  return 0;
}
```

```output
18 35 42
```

## Iterator loop, insert and erase

```cpp
#include <algorithm>
#include <functional>
#include <iostream>
#include <vector>

void print(const std::vector<int> &v) {
  for (auto it = v.begin(); it != v.end(); ++it) {
    if (it != v.begin()) std::cout << " ";
    std::cout << *it;
  }
  std::cout << "\n";
}

int main() {
  std::vector<int> marks = {55, 72, 40};
  marks.insert(marks.begin() + 1, 90);
  print(marks);
  marks.erase(marks.begin());
  print(marks);
  marks.push_back(85);
  std::sort(marks.begin(), marks.end(), std::greater<int>());
  print(marks);
  std::cout << "size " << marks.size() << "\n";
  return 0;
}
```

```output
55 90 72 40
90 72 40
90 85 72 40
size 4
```

Step by step:

1. `insert(begin() + 1, 90)` puts 90 before the old second element.
2. `erase(begin())` removes 55; everything after shifts left.
3. `push_back(85)` adds at the end, then `std::greater<int>()` makes `sort` descending.

Inserting or erasing in the middle shifts elements, so it is O(n). `push_back` at the end is O(1) on average.

> warn: An iterator is invalidated when the vector reallocates (for example during `push_back` past capacity), and `insert`/`erase` invalidate iterators at or after the change point. Never keep using an old iterator after modifying the vector — reacquire it.

> note: Every STL algorithm takes a half-open range `[first, last)`. That is why `sort(v.begin(), v.end())` sorts the whole vector and `sort(v.begin(), v.begin() + 3)` sorts only the first three.

?? After sort first element? | 42 | 18* | 35 | Ascending order puts the smallest first.
?? sort needs which header? | vector only | algorithm* | string | std::sort is declared in algorithm.
?? After insert(begin() + 1, 90) on {55, 72, 40}? | 90 55 72 40 | 55 90 72 40* | 55 72 90 40 | It inserts before the element at index 1.

Q: What do begin() and end() return?
A: Iterators forming a half-open range [begin, end); end points one past the last element. Every STL algorithm uses this convention, and an empty container has begin equal to end.
T: STL
