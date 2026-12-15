---
id: c-operators
title: Operators and expressions
level: 1
minutes: 9
module: Part 2: Language basics
---
Arithmetic `+ - * / %`, comparisons `== != < >`, and logic `&& || !` build expressions. **Precedence** matches maths: `*` before `+`.

Why it matters: "predict the output" questions in campus tests are full of integer division, `%` and `++`. Each one is a single rule, and knowing the rule is the whole answer.

## Operator groups

| Group | Operators | Result |
|---|---|---|
| Arithmetic | `+ - * / %` | A number |
| Relational | `== != < > <= >=` | 1 (true) or 0 (false) |
| Logical | `&&` (AND), two bars (OR), `!` (NOT) | 1 or 0 |
| Assignment | `= += -= *=` | Stores a value |
| Increment | `++ --` | Adds or subtracts 1 |

In C, a true comparison gives the `int` value 1 and a false one gives 0.

## Modulo for even roll numbers

| `n % 2` | Meaning |
|---|---|
| 0 | Even |
| 1 | Odd (for positive n) |

## Average of three unit tests

```c
#include <stdio.h>

int main(void) {
  int t1 = 16, t2 = 18, t3 = 15;
  int sum = t1 + t2 + t3;
  int avg = sum / 3;
  double exact = sum / 3.0;
  printf("Sum: %d\n", sum);
  printf("Integer average: %d\n", avg);
  printf("Exact average: %.2f\n", exact);
  return 0;
}
```

```output
Sum: 49
Integer average: 16
Exact average: 16.33
```

The sum is 49. With both operands `int`, `49 / 3` gives 16, not 16.33: integer division throws away the fraction. Writing `3.0` makes one operand a `double`, so the division keeps decimals. Use `double` whenever the question asks for decimals.

## Precedence, comparisons and logic

```c
#include <stdio.h>

int main(void) {
  int marks = 72, attendance = 80;
  printf("%d\n", 2 + 3 * 4);
  printf("%d\n", 17 % 5);
  printf("%d\n", marks >= 35);
  printf("%d\n", marks >= 35 && attendance >= 75);
  printf("%d\n", !(marks > 90));
  return 0;
}
```

```output
14
2
1
1
1
```

`3 * 4` runs before the addition. Each comparison prints 1 because it is true.

## Short-circuit, step by step

1. In `a && b`, C evaluates `a` first.
2. If `a` is false, the answer must be false, so `b` is skipped.
3. In `a || b`, if `a` is true, `b` is skipped.

That is why `if (n != 0 && total / n > 40)` is safe: the division never runs when `n` is 0.

> warn: Common mistake: `=` assigns, `==` compares. Writing `if (x = 5)` instead of `if (x == 5)` stores 5 and is always true — a classic viva trap. `-Wall` warns about it.

> tip: Exam tip: in "find the output" questions, first circle every division and check whether both sides are `int`. That single check catches most trick questions.

?? What is `17 % 5`? | 2* | 3 | 5 | Remainder after division is 2.
?? Which operator tests equality? | = | ==* | := | Single equals assigns.
?? With `int sum = 49`, what is `sum / 3`? | 16.33 | 16* | 17 | Integer division drops the fraction.

Q: What is short-circuit evaluation for `&&` and `||`?
A: If the left operand of `&&` is false, the right is not evaluated; if the left of `||` is true, the right is skipped. This matters when the right side could crash, such as dividing by a value that might be zero.
T: Operators
