---
id: c-for-loops
title: for loops and nested loops
level: 1
minutes: 9
module: Part 2: Language basics
---
A **for** loop packs initialise, test and update in one line: `for (int i = 0; i < n; i++)`. Use it when the repetition count is known — tables, arrays, patterns.

Why it matters: star patterns, multiplication tables and "sum of first n numbers" are fixed questions in board practicals and first-year labs. Nested loops for patterns are almost guaranteed in at least one exam.

## The order of a for loop

1. **Initialise** once: `int i = 1`.
2. **Test**: if `i <= 5` is false, leave the loop.
3. Run the **body**.
4. **Update**: `i++`, then go back to step 2.

## Table of 7 (first five lines)

```c
#include <stdio.h>

int main(void) {
  for (int i = 1; i <= 5; i++) {
    printf("7 x %d = %d\n", i, 7 * i);
  }
  return 0;
}
```

```output
7 x 1 = 7
7 x 2 = 14
7 x 3 = 21
7 x 4 = 28
7 x 5 = 35
```

## Nested loops: a star triangle

The outer loop picks the **row**; the inner loop prints that many stars.

```c
#include <stdio.h>

int main(void) {
  int rows = 4;
  for (int r = 1; r <= rows; r++) {
    for (int c = 1; c <= r; c++) {
      printf("*");
    }
    printf("\n");
  }
  return 0;
}
```

```output
*
**
***
****
```

| Row r | Inner loop runs | Prints |
|---|---|---|
| 1 | 1 time | one star |
| 2 | 2 times | two stars |
| 4 | 4 times | four stars |

The inner loop restarts from `c = 1` on every row. The `printf("\n")` sits outside the inner loop, after each row.

## Other loop shapes

| Loop | Runs for |
|---|---|
| `for (i = 0; i < 10; i++)` | 0 to 9, ten times |
| `for (i = 1; i <= 10; i++)` | 1 to 10, ten times |
| `for (i = 10; i >= 1; i--)` | 10 down to 1 |
| `for (i = 2; i <= 20; i += 2)` | Even numbers 2 to 20 |

## break and continue

- `break` leaves the loop at once, e.g. stop searching when a roll number is found.
- `continue` skips the rest of this round and moves to the update step.

> note: C99 lets you declare `int i` inside `for`, and the variable exists only inside the loop. Very old compilers (C89) want declarations at the start of a block.

> warn: Common mistake: a semicolon right after the for header, as in `for (i = 1; i <= 5; i++);`. The loop then runs an empty body five times and the block below runs only once.

?? Which part of for runs first? | Update | Initialisation* | Condition | init → test → body → update → repeat.
?? What prints for the i=3 line of the table? | 21 | 7 x 3 = 21* | 7 x 3 | Third iteration.
?? How many lines does the triangle with rows = 4 print? | 1 | 4* | 10 | The outer loop runs once per row.

Q: What is off-by-one error in `for (i = 0; i <= n; i++)` vs `< n`?
A: `<= n` runs n+1 times when you meant n; align loop bound with problem statement (10 items → i < 10 if zero-based).
T: Loops
