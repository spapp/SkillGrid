---
id: c-structures
title: struct — group related fields
level: 3
minutes: 10
module: Part 5: Advanced topics
---
A **struct** groups fields of different types under one name: name, roll, marks. College records, library books and cricket scorecards all map cleanly to `struct`.

Why it matters: "store details of N students and print the topper" is one of the most common end-semester lab questions, and it is almost impossible to write neatly without an array of structs.

## struct vocabulary

| Term | Example | Meaning |
|---|---|---|
| Definition | `struct Student { int roll; int marks; };` | Describes the shape |
| Variable | `struct Student s;` | One actual record |
| Member access | `s.marks` | Dot with a struct variable |
| Arrow access | `p->marks` | With a pointer to a struct; same as `(*p).marks` |
| typedef | `typedef struct Student Student;` | Lets you write `Student s;` |

## One student

```c
#include <stdio.h>

struct Student {
  int roll;
  int marks;
};

int main(void) {
  struct Student s = {.roll = 101, .marks = 78};
  printf("Roll %d marks %d\n", s.roll, s.marks);
  return 0;
}
```

```output
Roll 101 marks 78
```

`.roll = 101` is a **designated initialiser** (C99): you name each field, so the order does not matter.

## An array of structs and a pointer

```c
#include <stdio.h>

typedef struct {
  char name[20];
  int roll;
  double cgpa;
} Student;

void add_bonus(Student *s, double bonus) {
  s->cgpa += bonus;
}

int main(void) {
  Student batch[3] = {
    {"Divya", 11, 8.4},
    {"Imran", 12, 9.1},
    {"Lakshmi", 13, 7.6},
  };
  add_bonus(&batch[2], 0.2);
  int top = 0;
  for (int i = 1; i < 3; i++) {
    if (batch[i].cgpa > batch[top].cgpa) top = i;
  }
  for (int i = 0; i < 3; i++) {
    printf("%-8s %d %.1f\n", batch[i].name, batch[i].roll, batch[i].cgpa);
  }
  printf("Topper: %s\n", batch[top].name);
  printf("sizeof(Student)=%zu\n", sizeof(Student));
  return 0;
}
```

```output
Divya    11 8.4
Imran    12 9.1
Lakshmi  13 7.8
Topper: Imran
sizeof(Student)=32
```

## What the program shows

1. `batch[i].name` — pick a record with `[i]`, then a field with `.`.
2. `add_bonus` gets a pointer, so `s->cgpa` changes the caller's record.
3. On a typical 64-bit laptop the size is 32: 20 bytes of name plus 4 of roll is 24, already a multiple of 8, so the `double` fits right after. In other layouts the compiler adds **padding** bytes so a `double` starts at an 8-byte boundary. Never assume `sizeof` equals the sum of the fields.

## struct vs array

- Array: many values of the **same** type (60 marks).
- struct: a few values of **different** types that belong together (one student).
- Array of structs: many students, each with mixed fields.

> warn: Common mistake: forgetting the semicolon after the closing brace of a struct definition: `struct Student { ... };`. The error message then points to the next line, which confuses beginners.

> tip: Exam tip: use `->` whenever the left side is a pointer and `.` when it is a struct variable. If you write `p.marks` with a pointer, the compiler error says exactly that.

?? How do you access the marks field of struct variable s? | s.marks* | marks.s | Student.marks | Dot after the variable name.
?? Printed line in the first sample? | 101 only | Roll 101 marks 78* | 78 only | Both fields formatted.
?? With a pointer p to a struct, which accesses cgpa? | p.cgpa | p->cgpa* | cgpa.p | The arrow is for pointers to structs.

Q: struct vs array — when struct?
A: When fields have different types or meanings (name + id + fee); array when many items of the same type.
T: Structures
