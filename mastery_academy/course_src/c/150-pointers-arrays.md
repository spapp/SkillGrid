---
id: c-pointers-arrays
title: Pointers and arrays
level: 2
minutes: 10
module: Part 4: Pointers
---
An array name **decays** to a pointer to its first element in most expressions: `marks` behaves like `&marks[0]`. `marks[i]` is defined as `*(marks + i)` — the formula examiners draw on boards.

Why it matters: understanding this link explains why arrays passed to functions lose their size, why `scanf("%s", name)` needs no `&`, and how pointer questions in placement tests work.

## Equivalent forms

| Subscript form | Pointer form | Meaning |
|---|---|---|
| `marks[0]` | `*marks` | First element |
| `marks[i]` | `*(marks + i)` | Element at index i |
| `&marks[i]` | `marks + i` | Address of element i |

## Same sum two ways

```c
#include <stdio.h>

int main(void) {
  int marks[3] = {10, 20, 30};
  int sum_index = marks[0] + marks[1] + marks[2];
  int sum_ptr = *(marks + 0) + *(marks + 1) + *(marks + 2);
  printf("sum_index=%d sum_ptr=%d\n", sum_index, sum_ptr);
  return 0;
}
```

```output
sum_index=60 sum_ptr=60
```

## Where an array is not a pointer

```c
#include <stdio.h>

void show_size(int *a) {
  printf("inside function: %zu bytes (a pointer)\n", sizeof(a));
}

int main(void) {
  int runs[4] = {45, 52, 38, 61};
  int *p = runs;
  printf("sizeof(runs)=%zu\n", sizeof(runs));
  printf("sizeof(p)=%zu\n", sizeof(p));
  printf("p[3]=%d\n", p[3]);
  printf("same address? %d\n", p == &runs[0]);
  show_size(runs);
  return 0;
}
```

```output
sizeof(runs)=16
sizeof(p)=8
p[3]=61
same address? 1
inside function: 8 bytes (a pointer)
```

## What the output teaches

1. `sizeof(runs)` is the whole array: 4 ints × 4 bytes = 16.
2. `sizeof(p)` is just the pointer: 8 bytes on a 64-bit laptop.
3. You can use `p[3]` on a pointer too; it means `*(p + 3)`.
4. `p` and `&runs[0]` hold the same address.
5. Inside `show_size`, the parameter is a pointer, so its size is 8 — the array size is lost. Writing the parameter as `int a[]` means exactly the same as `int *a`; clang even warns if you take `sizeof` of such a parameter, which is why the sample uses `int *a`.

## Things you cannot do with an array name

- Assign to it: `runs = p;` is a compile error.
- Increment it: `runs++` is an error. A pointer variable `p++` is fine.

> warn: Common mistake: computing `sizeof(a) / sizeof(a[0])` inside a function to get the length. `a` is a pointer there, so you get 8 / 4 = 2 regardless of the real array. Pass the length as a parameter.

> tip: Draw boxes: index row under values; an arrow from the pointer moves right by `sizeof(int)` bytes each `+1`.

?? Which pointer form equals marks[2]? | marks + 2 alone | The value at address marks + 2* | Address of marks only | Subscripting adds the offset and then reads the value.
?? Printed sums in the first sample? | 60 and 60* | 30 | 10 | Both expressions equal 60.
?? What is sizeof(runs) for four ints of 4 bytes? | 4 | 8 | 16* | The whole array: 4 × 4 bytes.

Q: What is the difference between `&marks[1]` and marks+1?
A: Both point to element index 1; type is `int *` in each case for array `int marks[]`.
T: Pointers
