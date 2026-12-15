---
id: c-printf-scanf
title: printf and scanf
level: 1
minutes: 10
module: Part 2: Language basics
---
**printf** prints formatted output. **scanf** reads formatted input. Placement papers and lab exams use both constantly.

Why it matters: a wrong format specifier is the most common reason a correct-looking lab program prints garbage. Matching `%` codes to types is a small rule that saves a lot of marks.

## Common format specifiers

| Specifier | In printf | In scanf |
|---|---|---|
| `%d` | int | int (pass `&n`) |
| `%f` | float or double | float only |
| `%lf` | double (same as `%f`) | double |
| `%c` | char | char |
| `%s` | string (char array) | word into a char array |
| `%zu` | size_t (from `sizeof`) | — |

Why the difference for `%f`? When you pass a `float` to `printf`, C automatically promotes it to `double`, so `%f` works for both. `scanf` receives an address and must know the exact size to store, so it needs `%f` for `float` and `%lf` for `double`.

## Print a fee receipt (no keyboard needed)

```c
#include <stdio.h>

int main(void) {
  int roll = 2026042;
  double fee = 1250.50;
  printf("Roll %d fee Rs %.2f\n", roll, fee);
  return 0;
}
```

```output
Roll 2026042 fee Rs 1250.50
```

## Width and precision

```c
#include <stdio.h>

int main(void) {
  double cgpa = 8.456;
  printf("[%.1f]\n", cgpa);
  printf("[%6.2f]\n", cgpa);
  printf("[%5d]\n", 42);
  printf("[%-5d]\n", 42);
  printf("Grade %c, %d%% attendance\n", 'A', 82);
  return 0;
}
```

```output
[8.5]
[  8.46]
[   42]
[42   ]
Grade A, 82% attendance
```

- `.1` and `.2` set digits after the point, with rounding.
- `6` and `5` set a minimum width, padded with spaces on the left.
- `-` pads on the right instead, useful for tables.
- `%%` prints a single `%` sign.

## scanf shape (for your notebook)

This sample needs keyboard input, so it is not run by the checker.

```c
// nocheck
int n;
double fee;
scanf("%d", &n);      /* & is required: scanf needs the address */
scanf("%lf", &fee);   /* %lf for double in scanf */
```

In real labs you type a number and press Enter. `scanf` returns how many values it read; checking that `scanf(...) == 1` catches bad input such as letters. Lesson samples use fixed values so they can be checked automatically.

> warn: Common mistake: forgetting `&` in `scanf("%d", &n)` is the #1 C lab bug. `printf` never needs `&` for simple values.

> tip: Exam tip: with `-Wall`, the compiler checks every specifier against its argument and warns on a mismatch. Never ignore those warnings.

?? What does `%d` match in printf? | double | int* | char | d = decimal integer.
?? Why does scanf need `&variable`? | Style | So scanf knows where to store the value* | To make it faster | Addresses tie into pointers later.
?? Which specifier reads a double with scanf? | %d | %f | %lf* | scanf needs %lf to store 8 bytes into a double.

Q: What happens if you pass `printf("%d", 3.14)`?
A: Undefined behaviour. 3.14 is passed as a double, but `%d` makes printf fetch an int, so it prints garbage. Always match the specifier to the type; `-Wall` warns about this mismatch.
T: IO
