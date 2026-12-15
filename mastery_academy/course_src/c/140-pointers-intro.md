---
id: c-pointers-intro
title: Pointers — addresses and *
level: 2
minutes: 11
module: Part 4: Pointers
---
A **pointer** holds a **memory address**. `&x` is "address of x"; `*p` reads the value at the address in `p`. Pointers unlock arrays, strings, `scanf`, and dynamic memory.

Why it matters: pointers are the topic interviewers use to separate students who memorised C from students who understand it. Every "find the output" paper has at least one `*` and `&` question.

## Two operators, opposite jobs

| Symbol | Name | Read as | Example |
|---|---|---|---|
| `&` | Address-of | "address of" | `&fee` |
| `*` in a declaration | Pointer type | "pointer to" | `int *p;` |
| `*` in an expression | Dereference | "value at" | `*p` |

## Picture it

Think of hostel rooms. `fee` is a room with 1500 inside. `&fee` is the room number. `p` is a slip of paper with that room number written on it. `*p` means "go to the room written on the slip and look inside".

## See a value through a pointer

```c
#include <stdio.h>

int main(void) {
  int fee = 1500;
  int *p = &fee;
  printf("value=%d\n", *p);
  printf("fee via name=%d\n", fee);
  return 0;
}
```

```output
value=1500
fee via name=1500
```

Printing the address itself with `%p` gives a different hex number on each run, so lesson samples print values.

## Change a variable through a pointer

```c
#include <stdio.h>

int main(void) {
  int fee = 1500;
  int *p = &fee;
  *p = *p + 250;
  printf("fee after late fine=%d\n", fee);
  int *q = p;
  *q = 2000;
  printf("fee after revision=%d\n", fee);
  printf("p and q equal? %d\n", p == q);
  printf("pointer size=%zu bytes\n", sizeof(p));
  return 0;
}
```

```output
fee after late fine=1750
fee after revision=2000
p and q equal? 1
pointer size=8 bytes
```

Writing to `*p` changes `fee` itself, because `p` holds the address of `fee`. Copying `p` into `q` gives a second slip with the same room number. A pointer on a 64-bit laptop is 8 bytes, whatever type it points to.

## NULL: a pointer to nothing

- `int *p = NULL;` means "points nowhere yet".
- Always test `if (p != NULL)` before using a pointer that might be empty.
- Dereferencing `NULL` crashes the program on most systems.

> warn: Common mistake: using an uninitialised pointer, as in `int *p; *p = 5;`. `p` holds a garbage address, so the write lands somewhere random — undefined behaviour and often a crash. Initialise pointers to a real address or `NULL`.

> tip: Exam tip: read `int *p = &fee;` right to left as "p is a pointer to int, holding the address of fee". Saying it aloud in viva shows you understand the declaration.

?? What type is `&fee` when fee is an int? | int | pointer to int* | float | The address of an int has type int pointer.
?? In the second sample, what is fee after the late fine? | 1500 | 1750* | 250 | Writing through p changes fee itself.
?? What should an unused pointer be set to? | 0.0 | NULL* | Any number | NULL means points nowhere and can be tested.

Q: Why does scanf need addresses?
A: scanf must write into the caller's variables; only pointers carry those locations across function boundaries.
T: Pointers
