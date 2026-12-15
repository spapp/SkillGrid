---
id: c-pointer-arithmetic
title: Pointer arithmetic
level: 2
minutes: 9
module: Part 4: Pointers
---
Adding 1 to an `int *` moves it by **sizeof(int)** bytes, not one byte. That is how you walk an array without `[]` syntax in viva answers.

Why it matters: "if p holds address 1000 and points to int, what is p + 1?" is a fixed placement aptitude question. The answer is 1004, not 1001, and you only get it right if you know how pointer steps scale.

## Allowed operations

| Operation | Example | Result |
|---|---|---|
| Pointer + int | `p + 2` | Address two elements ahead |
| Pointer − int | `p - 1` | Address one element back |
| `p++`, `p--` | `p++` | Move to next / previous element |
| Pointer − pointer | `q - p` | Number of elements between them |
| Compare | `p < end` | Which comes first in the array |
| Pointer + pointer | `p + q` | Not allowed |

## Step size depends on the type

| Pointer type | Size of element | p = 1000, then p + 1 = |
|---|---|---|
| `char *` | 1 | 1001 |
| `int *` | 4 | 1004 |
| `double *` | 8 | 1008 |

## Walk an array with an offset

```c
#include <stdio.h>

int main(void) {
  int runs[3] = {45, 52, 38};
  int *p = runs;
  int sum = 0;
  for (int i = 0; i < 3; i++) {
    sum += *(p + i);
  }
  printf("Innings total=%d\n", sum);
  return 0;
}
```

```output
Innings total=135
```

## Walk with p++ and an end pointer

```c
#include <stdio.h>

int main(void) {
  int runs[5] = {45, 52, 38, 61, 12};
  int *start = runs;
  int *end = runs + 5;
  int count50 = 0;
  for (int *p = start; p < end; p++) {
    if (*p >= 50) count50++;
  }
  int *last = end - 1;
  printf("Fifties=%d\n", count50);
  printf("Last innings=%d\n", *last);
  printf("Elements between=%td\n", end - start);
  printf("Byte gap for one step=%td\n", (char *)(start + 1) - (char *)start);
  return 0;
}
```

```output
Fifties=2
Last innings=12
Elements between=5
Byte gap for one step=4
```

## How the loop runs

1. `p` starts at `runs[0]` and `end` points one past the last element.
2. Each round reads `*p`, then `p++` moves 4 bytes to the next int.
3. When `p` reaches `end`, the condition `p < end` fails.
4. `end - start` is 5 elements, printed with `%td` (the type is `ptrdiff_t`).

Casting both to `char *` measures the distance in bytes, which shows one `int` step is 4 bytes.

> warn: Common mistake: walking past the end of the array. Pointing to one past the last element (like `end`) is allowed, but reading `*end` is undefined behaviour. Stay inside the same array object.

> tip: Exam tip: for "p + n" address questions, multiply n by the element size and add it to the starting address: 1000 + 3 × 4 = 1012 for an int pointer.

?? Total runs in the first sample? | 52 | 135* | 45 | 45+52+38.
?? If an int pointer holds 1000, what does p + 1 hold? | 1001 | 1004* | 1000 | One int step is 4 bytes here.
?? What does end minus start give in the second sample? | 20 bytes | 5 elements* | 1 | Pointer difference counts elements, not bytes.

Q: Can you subtract two pointers?
A: Yes, when both point into the same array (or one past its end); the difference is element count, not bytes, and its type is `ptrdiff_t`.
T: Pointers
