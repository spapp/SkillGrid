---
id: c-if-else
title: if, else and else-if
level: 1
minutes: 9
module: Part 2: Language basics
---
**Selection** chooses a path. Syllabus favourite: pass if marks ≥ 35, grade bands for scholarships, "largest of three numbers".

Why it matters: nearly every first-semester lab sheet has at least one if-else program, and viva examiners love to change the input and ask "now which branch runs?".

## How if works

1. C evaluates the condition in brackets.
2. Any non-zero value counts as **true**; 0 counts as **false**.
3. If true, the `if` block runs; otherwise the `else` block (if any) runs.
4. Execution continues after the whole statement.

## Pass or fail

```c
#include <stdio.h>

int main(void) {
  int marks = 42;
  if (marks >= 35) {
    printf("Pass\n");
  } else {
    printf("Fail\n");
  }
  return 0;
}
```

```output
Pass
```

## Else-if ladder

| Marks | Grade |
|---|---|
| ≥ 90 | A |
| ≥ 75 | B |
| ≥ 35 | C |
| else | F |

Checks run top to bottom and stop at the first true one, so put the highest band first.

```c
#include <stdio.h>

char grade_for(int marks) {
  if (marks >= 90) {
    return 'A';
  } else if (marks >= 75) {
    return 'B';
  } else if (marks >= 35) {
    return 'C';
  } else {
    return 'F';
  }
}

int main(void) {
  int list[4] = {95, 75, 60, 20};
  for (int i = 0; i < 4; i++) {
    printf("%d -> %c\n", list[i], grade_for(list[i]));
  }
  return 0;
}
```

```output
95 -> A
75 -> B
60 -> C
20 -> F
```

## Largest of three (nested logic)

```c
#include <stdio.h>

int main(void) {
  int a = 48, b = 91, c = 67;
  int big;
  if (a >= b && a >= c) {
    big = a;
  } else if (b >= c) {
    big = b;
  } else {
    big = c;
  }
  printf("Largest = %d\n", big);
  return 0;
}
```

```output
Largest = 91
```

If `a` is not the largest, only `b` and `c` remain, so one more comparison is enough.

> warn: Common mistake: a semicolon after the condition, as in `if (marks >= 35);`. That empty statement is the whole `if` body, so the block below always runs.

> tip: Trace with one concrete `marks` value on paper before coding in exams. Boundary values (34, 35, 75, 90) catch most mistakes.

?? When marks are 34, what prints in the pass/fail sample? | Pass | Fail* | A | Below 35.
?? Braces `{ }` around one-line if bodies — why use them? | Optional style | Prevent bugs when adding a second line* | Faster CPU | Always brace in professional C.
?? In C, which value of a condition counts as false? | 1 | 0* | -1 | Only zero is false; any non-zero value is true.

Q: What is dangling else?
A: An `else` binds to the nearest `if` without braces, which can surprise you when nesting — use braces to make intent clear.
T: Decisions
