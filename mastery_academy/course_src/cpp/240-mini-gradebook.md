---
id: cpp-mini-gradebook
title: Mini project — STL gradebook
level: 3
minutes: 14
module: Part 5: Modern C++
---
The "record of students" practical is the most common C++ lab final: store marks, find the lowest and highest, rank the class and print a report. With `map`, `vector`, `sort` and a lambda it takes a page instead of three, and each line is easy to explain in the viva.

## Plan

| Need | STL tool |
|---|---|
| Name → marks, no duplicate names | `std::map<std::string, int>` |
| Values in marks order | `std::vector` + `std::sort` |
| Rank by marks | `vector` of pairs + sort with a lambda |
| Class average | `std::accumulate` |

## Step 1 — lowest and highest marks

```cpp
#include <algorithm>
#include <iostream>
#include <map>
#include <string>
#include <vector>

int main() {
  std::map<std::string, int> book{{"Anita", 40}, {"Ravi", 38}};
  std::vector<int> vals;
  for (const auto &p : book) vals.push_back(p.second);
  std::sort(vals.begin(), vals.end());
  std::cout << "Low=" << vals.front() << " High=" << vals.back() << "\n";
  return 0;
}
```

```output
Low=38 High=40
```

## Step 2 — full report with ranks

```cpp
#include <algorithm>
#include <iomanip>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <utility>
#include <vector>

int main() {
  std::map<std::string, int> book{
      {"Anita", 72}, {"Ravi", 88}, {"Meera", 65}, {"Jo", 30}, {"Kiran", 91}};

  std::vector<std::pair<std::string, int>> ranked(book.begin(), book.end());
  std::sort(ranked.begin(), ranked.end(),
            [](const auto &a, const auto &b) { return a.second > b.second; });

  int rank = 1;
  for (const auto &[name, marks] : ranked) {
    std::cout << rank++ << ". " << std::left << std::setw(6) << name << marks
              << (marks >= 35 ? "" : "  (re-test)") << "\n";
  }

  int total = std::accumulate(ranked.begin(), ranked.end(), 0,
                              [](int sum, const auto &p) { return sum + p.second; });
  std::cout << std::fixed << std::setprecision(1)
            << "Average " << static_cast<double>(total) / ranked.size() << "\n";
  std::cout << "Lookup Meera: " << book.at("Meera") << "\n";
  return 0;
}
```

```output
1. Kiran 91
2. Ravi  88
3. Anita 72
4. Meera 65
5. Jo    30  (re-test)
Average 69.2
Lookup Meera: 65
```

How it works:

1. The `vector` is built straight from the map's range, copying every (name, marks) pair.
2. `sort` with a lambda orders pairs by marks, highest first.
3. `accumulate` with a lambda adds only the `.second` of each pair: 91 + 88 + 72 + 65 + 30 = 346, and 346 / 5 = 69.2.
4. `book.at("Meera")` looks up by name and would throw if the name were missing.

> note: A map iterates in alphabetical key order, which differs from marks order — that is why we copy into a vector and sort by value.

> warn: Using `book["Meeraa"]` with a typo silently inserts a new student with 0 marks and changes your average. Use `at()` or `find()` for lookups.

?? High marks in step 1? | 38 | 40* | Anita | back() of the sorted values.
?? map key type here? | int | string* | char | Student names are the keys.
?? Who is rank 1 in step 2? | Ravi | Kiran* | Anita | 91 is the highest marks.

Q: How would you upgrade this gradebook to store a full Student class?
A: Use `std::map<int, Student>` keyed by roll number for fast lookup, or `std::vector<Student>` if a linear search is acceptable for a small class; sort with a lambda comparing the marks member.
T: Projects
