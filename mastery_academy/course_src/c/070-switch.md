---
id: c-switch
title: switch and break
level: 1
minutes: 8
module: Part 2: Language basics
---
**switch** compares one integer expression against many **case** labels. Use it for menu choices: 1 = Add, 2 = Subtract, 3 = Exit.

Why it matters: menu-driven calculator and "day of the week" programs are standard lab questions, and "what happens without break?" is a standard viva question.

## Rules of switch

- The expression must be an integer type (`int`, `char`, `enum`), not `float` or a string.
- Each `case` label must be a constant, such as `3` or `'A'`.
- Two cases cannot have the same value.
- `default` runs when no case matches; it is optional.
- `break` leaves the switch. Without it, execution falls through to the next case.

## Day-of-week label

```c
#include <stdio.h>

int main(void) {
  int day = 3;
  switch (day) {
    case 1: printf("Mon\n"); break;
    case 2: printf("Tue\n"); break;
    case 3: printf("Wed\n"); break;
    default: printf("Other\n");
  }
  return 0;
}
```

```output
Wed
```

## Menu calculator with char cases

```c
#include <stdio.h>

int main(void) {
  int a = 20, b = 4;
  char ops[4] = {'+', '-', 'x', '?'};
  for (int i = 0; i < 4; i++) {
    switch (ops[i]) {
      case '+': printf("%d + %d = %d\n", a, b, a + b); break;
      case '-': printf("%d - %d = %d\n", a, b, a - b); break;
      case 'x': printf("%d x %d = %d\n", a, b, a * b); break;
      default:  printf("Unknown option %c\n", ops[i]);
    }
  }
  return 0;
}
```

```output
20 + 4 = 24
20 - 4 = 16
20 x 4 = 80
Unknown option ?
```

## Useful fall-through: grouping cases

Several labels can share one body. Here the vowel check groups five cases.

```c
#include <stdio.h>

int main(void) {
  char letters[3] = {'e', 'k', 'u'};
  for (int i = 0; i < 3; i++) {
    switch (letters[i]) {
      case 'a': case 'e': case 'i': case 'o': case 'u':
        printf("%c is a vowel\n", letters[i]);
        break;
      default:
        printf("%c is a consonant\n", letters[i]);
    }
  }
  return 0;
}
```

```output
e is a vowel
k is a consonant
u is a vowel
```

## switch vs else-if

| Use switch | Use else-if |
|---|---|
| One variable vs fixed values | Ranges like marks ≥ 75 |
| Menu options 1, 2, 3 | Conditions on several variables |

> warn: Common mistake: without **break**, execution **falls through** to the next case. With `day = 2` and no breaks, the program would print Tue, Wed and Other.

> note: Viva note: a `break` inside a switch only leaves the switch, not an enclosing loop. That is why the menu loop above keeps running after each case.

?? What does `break` do inside switch? | Exits the program | Leaves the switch* | Restarts loop | Stops fall-through.
?? Can switch use floating-point cases? | Yes always | No — cases must be integer-like* | Only char | switch needs constant integer cases.
?? In the vowel sample, what prints for k? | k is a vowel | k is a consonant* | Nothing | No case matches, so default runs.

Q: switch vs else-if — when prefer switch?
A: When comparing one variable to many constant values; else-if when ranges overlap or conditions mix types.
T: Decisions
