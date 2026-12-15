---
id: c-mini-sort-three
title: Mini project — sort three numbers
level: 2
minutes: 13
module: Part 4: Pointers
---
Placement warm-up: take three integers (here: fixed), print them in ascending order. It uses comparisons and swaps — the same moves as bubble sort's inner step. Then we grow it into a full bubble sort.

Why it matters: "sort three numbers without arrays" and "write bubble sort" are both common lab and interview questions. The swap-through-pointers idea from the last lesson is the whole trick.

## Plan

1. Compare a and b; swap if a is bigger. Now a ≤ b.
2. Compare a and c; swap if a is bigger. Now a is the smallest.
3. Compare b and c; swap if b is bigger. Now a ≤ b ≤ c.

## Part 1: sort three

```c
#include <stdio.h>

void swap(int *x, int *y) {
  int t = *x;
  *x = *y;
  *y = t;
}

void order3(int *a, int *b, int *c) {
  if (*a > *b) swap(a, b);
  if (*a > *c) swap(a, c);
  if (*b > *c) swap(b, c);
}

int main(void) {
  int a = 42, b = 7, c = 19;
  order3(&a, &b, &c);
  printf("%d %d %d\n", a, b, c);
  return 0;
}
```

```output
7 19 42
```

Inside `order3`, `a`, `b` and `c` are already pointers, so they go straight into `swap` without `&`.

## Trace with 42, 7, 19

| Step | Compare | Swap? | a, b, c after |
|---|---|---|---|
| 1 | 42 > 7 | Yes | 7, 42, 19 |
| 2 | 7 > 19 | No | 7, 42, 19 |
| 3 | 42 > 19 | Yes | 7, 19, 42 |

## Part 2: bubble sort of cricket scores

```c
#include <stdio.h>

void swap(int *x, int *y) {
  int t = *x;
  *x = *y;
  *y = t;
}

void bubble_sort(int a[], int n) {
  for (int pass = 0; pass < n - 1; pass++) {
    int swapped = 0;
    for (int i = 0; i < n - 1 - pass; i++) {
      if (a[i] > a[i + 1]) {
        swap(&a[i], &a[i + 1]);
        swapped = 1;
      }
    }
    if (!swapped) break;
  }
}

int main(void) {
  int scores[6] = {64, 12, 88, 45, 30, 71};
  bubble_sort(scores, 6);
  for (int i = 0; i < 6; i++) {
    printf(i < 5 ? "%d " : "%d", scores[i]);
  }
  printf("\n");
  return 0;
}
```

```output
12 30 45 64 71 88
```

## Why it works

- Each pass compares neighbours and pushes the largest remaining value to the end.
- After pass 1 the last element is final, so the inner loop stops one earlier each time (`n - 1 - pass`).
- If a whole pass makes no swap, the array is sorted and `break` ends early.
- Worst case: about n²/2 comparisons, so it is O(n²) — fine for lab sizes, slow for big data.

> warn: Common mistake: inner loop `i < n` instead of `i < n - 1`. Then `a[i + 1]` reads one element past the end of the array — undefined behaviour.

> tip: Trace on paper with three boxes before coding — interviewers ask for a trace, not memorised code.

?? Smallest printed first? | 7* | 42 | 19 | After ordering ascending.
?? Which idea is reused from the earlier lesson? | switch | swap via pointers* | malloc | Pointer parameters change the caller's variables.
?? After the first bubble-sort pass, which value is in the last position? | 12 | 71 | 88* | Each pass pushes the largest remaining value to the end.

Q: What is bubble sort in one line?
A: Repeatedly swap adjacent out-of-order pairs until the largest values bubble to the end each pass.
T: Projects
