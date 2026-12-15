---
id: c-variables-types
title: Variables and data types
level: 1
minutes: 9
module: Part 2: Language basics
---
C requires a **type** for every variable: how much memory it uses and what operations are legal. `int` for whole marks, `double` for fees with paise, `char` for one character.

Why it matters: questions like "what is the output of `int x = 7 / 2;`" and "what is the size of `char`" appear in almost every placement aptitude test. The type decides the answer.

## Common types in exams

| Type | Size (typical) | Example | printf |
|---|---|---|---|
| `int` | 4 bytes | `marks = 78` | `%d` |
| `float` | 4 bytes | `cgpa = 8.4f` | `%f` |
| `double` | 8 bytes | `fee = 1250.50` | `%f` or `%lf` |
| `char` | 1 byte (always) | `grade = 'A'` | `%c` |

`sizeof(char)` is 1 by definition. The other sizes depend on the machine; 4 and 8 are what you will see on a laptop.

## Declare and print

```c
#include <stdio.h>

int main(void) {
  int maths = 42;
  int physics = 38;
  int total = maths + physics;
  printf("Total marks: %d\n", total);
  return 0;
}
```

```output
Total marks: 80
```

`%d` in `printf` is the format for `int`.

## Three types in one program

```c
#include <stdio.h>

int main(void) {
  int roll = 17;
  double fee = 1250.50;
  char grade = 'B';
  int x = (int)3.9;
  printf("Roll %d, fee %.2f, grade %c\n", roll, fee, grade);
  printf("(int)3.9 stores %d\n", x);
  printf("sizeof(char) = %zu\n", sizeof(char));
  return 0;
}
```

```output
Roll 17, fee 1250.50, grade B
(int)3.9 stores 3
sizeof(char) = 1
```

Converting 3.9 to `int` keeps only 3: the fraction is dropped, not rounded. The `(int)` cast says the loss is intended; without it, clang warns that the value changes, and `-Werror` stops the build. `sizeof` gives a `size_t`, printed with `%zu`.

## Declaration vs initialisation

- `int marks;` — **declaration**: a box is made, but its value is unknown.
- `int marks = 78;` — **initialisation**: box made and filled in one step.
- `marks = 80;` — **assignment**: a new value replaces the old one.

> note: C does **not** round when converting a decimal to `int`. `int x = 3.9` gives 3, and `int y = -3.9` gives -3 (the fraction is removed towards zero).

> warn: Common mistake: reading an uninitialised local variable. `int sum; sum = sum + 5;` uses garbage, so the answer changes from run to run. Always start counters at 0.

?? What type fits whole marks 0–100? | char | int* | double only | int is the usual exam choice.
?? In the first sample, what is `total`? | 42 | 80* | 38 | Sum of maths and physics.
?? What does `int x = 3.9;` store? | 4 | 3* | 3.9 | Conversion to int drops the fraction.

Q: What is a literal in C?
A: A value written directly in source code, such as `42`, `3.14` or `'A'`, as opposed to a value stored in a variable.
T: Types
