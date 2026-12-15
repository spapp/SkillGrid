---
id: c-mini-marks
title: Mini project — class marks report
level: 2
minutes: 14
module: Part 3: Functions and arrays
---
Combine arrays, loops and functions: print each student's total, grade and the class average. Same idea as a board practical or a first C lab.

Why it matters: the end-of-semester lab exam usually has one "report" question like this. It tests whether you can join small pieces — arrays, loops, functions, if-else — into one working program.

## Specification

| Student | Three marks |
|---|---|
| Asha | 40, 38, 42 |
| Bilal | 35, 36, 34 |
| Charu | 28, 30, 25 |

For each student print the total out of 150 and a result: **Pass** if the total is at least 105 (70%), else **Retest**. Then print the class average with two decimals and the topper.

## Plan

1. Store marks in a 2D array `marks[3][3]`: row = student, column = subject.
2. Write `total3` for one row.
3. Loop over rows: compute total, decide result, track the best.
4. Print the average using `double`.

## Solution

```c
#include <stdio.h>

#define STUDENTS 3
#define SUBJECTS 3

int total3(const int row[]) {
  int sum = 0;
  for (int j = 0; j < SUBJECTS; j++) {
    sum += row[j];
  }
  return sum;
}

int main(void) {
  const char *names[STUDENTS] = {"Asha", "Bilal", "Charu"};
  int marks[STUDENTS][SUBJECTS] = {
    {40, 38, 42},
    {35, 36, 34},
    {28, 30, 25},
  };
  int class_sum = 0;
  int best = 0;
  for (int i = 0; i < STUDENTS; i++) {
    int t = total3(marks[i]);
    class_sum += t;
    if (t > total3(marks[best])) best = i;
    printf("%-6s total=%3d %s\n", names[i], t, t >= 105 ? "Pass" : "Retest");
  }
  printf("Class average=%.2f\n", (double)class_sum / STUDENTS);
  printf("Topper=%s\n", names[best]);
  return 0;
}
```

```output
Asha   total=120 Pass
Bilal  total=105 Pass
Charu  total= 83 Retest
Class average=102.67
Topper=Asha
```

## Check by hand

| Student | Total | ≥ 105? |
|---|---|---|
| Asha | 40 + 38 + 42 = 120 | Pass |
| Bilal | 35 + 36 + 34 = 105 | Pass (exactly 105) |
| Charu | 28 + 30 + 25 = 83 | Retest |

Class sum = 308, and 308 / 3 = 102.67. With integer division you would print 102.

## New pieces used here

- `marks[i]` is one row of the 2D array, passed to `total3` like a 1D array.
- `cond ? "Pass" : "Retest"` is the **ternary operator**, a short if-else that gives a value.
- `%-6s` left-aligns the name in 6 columns; `%3d` right-aligns the total.
- `#define STUDENTS 3` keeps the size in one place.

> warn: Common mistake: printing `class_sum / STUDENTS` with `%d` and calling it the average. Both are `int`, so the fraction is lost. Cast one side to `double` first.

> tip: Exam tip: write the hand-check table in your answer sheet. If the program has a small bug, the examiner can still see your logic was right.

?? Asha's total? | 105 | 120* | 40 | 40+38+42.
?? Class average printed? | 102 | 102.67* | 120 | 308 / 3 with a double.
?? Bilal's total is exactly 105. What result prints? | Retest | Pass* | Nothing | The rule is at least 105, so >= includes it.

Q: How would you scale this to N students without N separate arrays?
A: Use `int marks[N][3]` or an array of `struct` with name and scores, and loop with one index `i`; only the `#define` changes.
T: Projects
