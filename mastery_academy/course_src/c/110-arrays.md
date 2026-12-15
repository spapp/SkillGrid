---
id: c-arrays
title: One-dimensional arrays
level: 2
minutes: 9
module: Part 3: Functions and arrays
---
An **array** stores many values of the same type with one name: `int marks[5];`. Index **0** is the first seat — off-by-one errors lose marks in vivas.

Why it matters: highest marks, class average, linear search and counting passes are all array programs, and they make up a big share of first-semester lab exams.

## Array basics

| Code | Meaning |
|---|---|
| `int marks[5];` | Five ints, values unknown (garbage) |
| `int marks[5] = {16, 19, 14, 18, 15};` | Five ints, all set |
| `int marks[5] = {0};` | All five set to 0 |
| `marks[2]` | Third element (index 2) |
| Valid indices | 0 to 4 |

Elements sit next to each other in memory, which is why indexing is fast.

## Highest of five test scores

```c
#include <stdio.h>

int main(void) {
  int marks[5] = {16, 19, 14, 18, 15};
  int best = marks[0];
  for (int i = 1; i < 5; i++) {
    if (marks[i] > best) best = marks[i];
  }
  printf("Highest=%d\n", best);
  return 0;
}
```

```output
Highest=19
```

| Index | Value |
|---|---|
| 0 | 16 |
| 1 | 19 |
| 2 | 14 |
| 3 | 18 |
| 4 | 15 |

## Passing an array to a function

```c
#include <stdio.h>

double average(const int a[], int n) {
  int sum = 0;
  for (int i = 0; i < n; i++) {
    sum += a[i];
  }
  return (double)sum / n;
}

int search(const int a[], int n, int key) {
  for (int i = 0; i < n; i++) {
    if (a[i] == key) return i;
  }
  return -1;
}

int main(void) {
  int marks[] = {72, 85, 64, 90, 78};
  int n = sizeof(marks) / sizeof(marks[0]);
  printf("Count=%d\n", n);
  printf("Average=%.1f\n", average(marks, n));
  printf("90 found at index %d\n", search(marks, n, 90));
  printf("50 found at index %d\n", search(marks, n, 50));
  return 0;
}
```

```output
Count=5
Average=77.8
90 found at index 3
50 found at index -1
```

`sizeof(marks) / sizeof(marks[0])` is 20 / 4 = 5 here, because `marks` is a real array declared in the same function. Inside `average`, the parameter `a` is only a pointer, so the length must be passed as `n`. `-1` is the usual "not found" answer because it can never be a valid index.

## Steps of linear search

1. Start at index 0.
2. Compare each element with the key.
3. If equal, return the index immediately.
4. If the loop ends, return -1.

> tip: `sizeof(arr)/sizeof(arr[0])` counts elements only for a real array in the same scope. Once the array is passed to a function it decays to a pointer, and the same expression gives the wrong answer — pass the length as a separate parameter.

> warn: Common mistake: `for (i = 0; i <= 5; i++)` on `int a[5]`. The last round reads `a[5]`, which is outside the array — undefined behaviour with no error message.

?? Valid indices for `int a[5]`? | 1..5 | 0..4* | 0..5 | Five elements, last index 4.
?? What does the highest-score sample print? | 16 | 19* | 15 | Loop finds maximum.
?? Why does `average` take a separate `n` parameter? | Style only | An array parameter is a pointer and loses its length* | C forbids sizeof | Decay drops the size, so pass it.

Q: What happens if you access `a[5]` when size is 5?
A: Undefined behaviour — no bounds checking in C; you may read garbage, corrupt other variables or crash.
T: Arrays
