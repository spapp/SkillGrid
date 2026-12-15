---
id: c-malloc-free
title: Dynamic memory — malloc and free
level: 3
minutes: 11
module: Part 5: Advanced topics
---
A local array has a size fixed when you write the code. **malloc** asks for a block of heap memory at run time; **free** gives it back. Placement questions love "why free" and "what is a dangling pointer".

Why it matters: when the class size is only known while the program runs (40 students today, 65 tomorrow), you need dynamic memory. Linked lists, the next big topic in Data Structures, are built entirely with `malloc`.

## The four functions in `<stdlib.h>`

| Function | Does | Starting values |
|---|---|---|
| `malloc(bytes)` | Allocates a block | Garbage |
| `calloc(count, size)` | Allocates count × size bytes | All zero |
| `realloc(p, bytes)` | Grows or shrinks a block | Old values kept |
| `free(p)` | Releases the block | — |

All allocation functions return `NULL` if they fail.

## Allocate five integers

```c
#include <stdio.h>
#include <stdlib.h>

int main(void) {
  int *arr = malloc(5 * sizeof(int));
  if (!arr) return 1;
  for (int i = 0; i < 5; i++) arr[i] = (i + 1) * 10;
  printf("third=%d\n", arr[2]);
  free(arr);
  return 0;
}
```

```output
third=30
```

## A class whose size is decided at run time

```c
#include <stdio.h>
#include <stdlib.h>

int main(void) {
  int n = 4;
  int *marks = calloc(n, sizeof *marks);
  if (marks == NULL) return 1;
  int given[4] = {55, 72, 81, 66};
  for (int i = 0; i < n; i++) marks[i] = given[i];

  int *bigger = realloc(marks, 6 * sizeof *marks);
  if (bigger == NULL) {
    free(marks);
    return 1;
  }
  marks = bigger;
  marks[4] = 90;
  marks[5] = 47;
  n = 6;

  int sum = 0;
  for (int i = 0; i < n; i++) sum += marks[i];
  printf("Students=%d Sum=%d Average=%.2f\n", n, sum, (double)sum / n);
  free(marks);
  marks = NULL;
  return 0;
}
```

```output
Students=6 Sum=411 Average=68.50
```

## Step by step

1. `calloc(n, sizeof *marks)` makes room for 4 ints, all zero.
2. Two students join late, so `realloc` grows the block to 6 ints. The result goes into a new variable first: if `realloc` fails it returns `NULL` but the old block is still valid and must still be freed.
3. `free(marks)` returns the memory; `marks = NULL` makes sure we cannot use the freed address by accident.

## Stack vs heap

- **Stack**: local variables, freed automatically when the function returns, limited size.
- **Heap**: `malloc`ed memory, lives until you `free` it, much larger.

> warn: Common mistakes: a **memory leak** is `malloc` without a matching `free`, so memory is lost until the program ends. A **dangling pointer** is a pointer that still holds the address of memory that has been freed; using it (use-after-free) is undefined behaviour. Set pointers to `NULL` after `free`.

> tip: Exam tip: write `malloc(n * sizeof *p)` instead of `malloc(n * 4)`. It stays correct on every machine and even if you later change the type of `p`.

?? What is the third element in the first sample? | 20 | 30* | 10 | arr[2] is the third element: (2+1) × 10.
?? Why check `if (!arr)` after malloc? | Style | malloc can fail and return NULL* | Required by the compiler | Handle out-of-memory safely.
?? What is a dangling pointer? | A pointer set to NULL | A pointer still holding the address of freed memory* | A pointer to a char | Using it after free is undefined behaviour.

Q: Difference between stack and heap?
A: Stack for local automatic variables, fast and scoped; heap for manual lifetime via malloc/free, survives until freed.
T: Memory
