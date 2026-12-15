---
id: c-pointers-functions
title: Pointers as function parameters
level: 2
minutes: 10
module: Part 4: Pointers
---
C passes arguments **by value** — the function gets copies. To change the caller's variable, pass a **pointer**: `void increment(int *x)`.

Why it matters: "write a function to swap two numbers" is asked in almost every lab and interview, and the wrong version (without pointers) compiles fine but does nothing. Pointers are also how one function can hand back more than one result.

## Value vs pointer parameters

| | Pass by value | Pass a pointer |
|---|---|---|
| Call | `try_swap(x, y)` | `swap(&x, &y)` |
| Function gets | Copies of the values | Addresses of x and y |
| Can change caller's x? | No | Yes, through `*a` |

## Swap that fails, swap that works

```c
#include <stdio.h>

void try_swap(int a, int b) {
  int t = a;
  a = b;
  b = t;
}

void swap(int *a, int *b) {
  int t = *a;
  *a = *b;
  *b = t;
}

int main(void) {
  int x = 3, y = 7;
  try_swap(x, y);
  printf("after try_swap: x=%d y=%d\n", x, y);
  swap(&x, &y);
  printf("after swap: x=%d y=%d\n", x, y);
  return 0;
}
```

```output
after try_swap: x=3 y=7
after swap: x=7 y=3
```

`try_swap` exchanged its own copies, which vanished when it returned. `swap` wrote through the addresses into `x` and `y`.

## Returning two results: min and max of marks

```c
#include <stdio.h>

void min_max(const int a[], int n, int *lo, int *hi) {
  *lo = a[0];
  *hi = a[0];
  for (int i = 1; i < n; i++) {
    if (a[i] < *lo) *lo = a[i];
    if (a[i] > *hi) *hi = a[i];
  }
}

int main(void) {
  int marks[5] = {67, 88, 45, 92, 71};
  int lowest, highest;
  min_max(marks, 5, &lowest, &highest);
  printf("Lowest=%d Highest=%d\n", lowest, highest);
  return 0;
}
```

```output
Lowest=45 Highest=92
```

## Reading the signature

1. `const int a[]` — the array arrives as a pointer; `const` promises not to change the marks.
2. `int n` — the length, because the pointer does not know it.
3. `int *lo, int *hi` — **output parameters**: the function fills them in.
4. The caller passes `&lowest` and `&highest`, the addresses of its own variables.

> note: Arrays passed to functions decay to pointers, so the function can change the caller's array elements even without `&`. Add `const` when it should only read them.

> warn: Common mistake: calling `swap(x, y)` instead of `swap(&x, &y)`. The ints are then treated as addresses. clang rejects this with an "incompatible integer to pointer conversion" error (an error by default in current clang, even without `-Wall`) — do not silence it with a cast.

?? After swap, x is? | 3 | 7* | 0 | Values exchanged via pointers.
?? Why `&x` in the swap call? | Required to pass addresses* | Faster | Syntax sugar | The function needs pointers to modify x.
?? What does try_swap change in main? | Both x and y | Nothing* | Only x | It swaps its own copies.

Q: What is pass by reference in C?
A: There is no reference type like C++; you simulate it with pointers to the original variables.
T: Pointers
