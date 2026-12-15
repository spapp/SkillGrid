---
id: c-while-loops
title: while and do-while loops
level: 1
minutes: 9
module: Part 2: Language basics
---
**while** checks the condition **before** each repetition. **do-while** runs the body **at least once**, then checks — good for menus.

Why it matters: digit problems (sum of digits, reverse a number, palindrome check) are always `while` loops, because you do not know in advance how many rounds you need. They appear in almost every lab exam.

## while vs do-while

| | while | do-while |
|---|---|---|
| Condition checked | Before the body | After the body |
| Minimum runs | 0 | 1 |
| Semicolon at the end | No | Yes: `} while (x < 5);` |
| Typical use | Digit loops, reading until end | Menus, "try again?" prompts |

## Sum 1 to 5

```c
#include <stdio.h>

int main(void) {
  int sum = 0, n = 1;
  while (n <= 5) {
    sum += n;
    n++;
  }
  printf("Sum=%d\n", sum);
  return 0;
}
```

```output
Sum=15
```

## Sum and reverse of digits

```c
#include <stdio.h>

int main(void) {
  int n = 4729;
  int sum = 0, rev = 0;
  while (n > 0) {
    int d = n % 10;
    sum += d;
    rev = rev * 10 + d;
    n /= 10;
  }
  printf("Digit sum=%d Reverse=%d\n", sum, rev);
  return 0;
}
```

```output
Digit sum=22 Reverse=9274
```

## Trace table

| Round | n before | d = n % 10 | sum | rev | n after |
|---|---|---|---|---|---|
| 1 | 4729 | 9 | 9 | 9 | 472 |
| 2 | 472 | 2 | 11 | 92 | 47 |
| 3 | 47 | 7 | 18 | 927 | 4 |
| 4 | 4 | 4 | 22 | 9274 | 0 |

`% 10` takes the last digit and `/ 10` removes it. When `n` becomes 0 the condition fails and the loop ends.

## do-while prints once even when false

```c
#include <stdio.h>

int main(void) {
  int x = 10;
  do {
    printf("Body once\n");
  } while (x < 5);
  return 0;
}
```

```output
Body once
```

`x < 5` is false from the start, yet the body ran once because the check comes after it.

> warn: Common mistake: an infinite loop when you forget `n++` (or `n /= 10`) in a `while`. Trace the variable that must move toward the exit; press Ctrl+C to stop a runaway program.

> tip: Exam tip: for a palindrome number, reverse it with the loop above and compare with a saved copy of the original. Save the copy first, because the loop destroys `n`.

?? What is sum after the first while loop? | 5 | 15* | 0 | 1+2+3+4+5.
?? When does do-while differ from while? | Never | do-while always runs body at least once* | do-while is faster | Entry vs exit check.
?? What is the reverse of 4729 in the sample? | 4729 | 9274* | 22 | Each round adds the last digit to rev.

Q: What is an infinite loop and how do you fix it?
A: The condition never becomes false; fix by ensuring the loop body updates variables that eventually falsify the condition, or use `break` with a clear exit rule.
T: Loops
