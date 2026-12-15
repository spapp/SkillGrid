---
id: cpp-smart-pointers
title: unique_ptr and memory safety
level: 3
minutes: 10
module: Part 5: Modern C++
---
Memory leaks and double `delete` are the bugs that crash long-running lab projects and appear in interview questions like "what is RAII?". Smart pointers make the compiler-generated destructor do the `delete` for you, so you cannot forget it.

**unique_ptr** owns a heap object and deletes it automatically when the `unique_ptr` goes out of scope. Prefer it over raw `new`/`delete` in modern C++.

```cpp
#include <iostream>
#include <memory>

int main() {
  auto p = std::make_unique<int>(42);
  std::cout << *p << "\n";
  return 0;
}
```

```output
42
```

No `delete` anywhere, yet no leak: when `p` dies at the end of `main`, it deletes the int.

## The three main smart pointers

| Type | Owners | Copyable | Use for |
|---|---|---|---|
| `std::unique_ptr<T>` | Exactly one | No (move only) | Default choice |
| `std::shared_ptr<T>` | Many, reference counted | Yes | Truly shared ownership |
| `std::weak_ptr<T>` | Observes a shared_ptr | Yes | Breaking reference cycles |

## Ownership in action

```cpp
#include <iostream>
#include <memory>
#include <string>
#include <utility>

class Locker {
  std::string owner_;

 public:
  explicit Locker(std::string o) : owner_(std::move(o)) {
    std::cout << "Locker for " << owner_ << "\n";
  }
  ~Locker() { std::cout << "Locker freed (" << owner_ << ")\n"; }
};

int main() {
  auto a = std::make_unique<Locker>("Priya");
  std::unique_ptr<Locker> b = std::move(a);
  std::cout << "a empty: " << (a == nullptr) << "\n";

  auto s1 = std::make_shared<int>(500);
  {
    auto s2 = s1;
    std::cout << "owners: " << s1.use_count() << "\n";
  }
  std::cout << "owners: " << s1.use_count() << "\n";
  std::cout << "End of main\n";
  return 0;
}
```

```output
Locker for Priya
a empty: 1
owners: 2
owners: 1
End of main
Locker freed (Priya)
```

Step by step:

1. `std::move(a)` hands ownership to `b`; `a` becomes null. Writing `b = a;` would not compile, because a `unique_ptr` cannot be copied.
2. Copying `s1` into `s2` raises the shared count to 2; when `s2` leaves its block, the count drops to 1.
3. At the end of `main`, `b` deletes the locker and its destructor prints.

> warn: Never create two smart pointers from the same raw pointer, and never `delete` memory a smart pointer owns — the memory gets deleted twice. Create objects with `make_unique` / `make_shared` instead of `new`.

> note: Full syllabus depth varies — some labs still use `new` and `delete`. Know both, and say "RAII: the resource is released in the destructor" in viva.

?? Printed value? | 0 | 42* | Address | The owned int is dereferenced.
?? make_unique advantage? | Slower | Exception-safe allocation, no raw new* | Required in C++98 | make_unique is a C++14 helper.
?? Can you copy a unique_ptr with b = a? | Yes | No, only move it* | Only in C++20 | Single ownership means copy is deleted.

Q: Explain shared_ptr vs unique_ptr in one line each.
A: unique_ptr has a single owner and is move-only, with no extra cost over a raw pointer; shared_ptr keeps a reference count and deletes the object when the last owner goes away.
T: Memory
