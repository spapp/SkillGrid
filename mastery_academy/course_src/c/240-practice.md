---
id: c-practice-problems
title: Practice problems — 10 drills
level: 3
minutes: 35
module: Part 5: Advanced topics
---
Attempt each problem before reading the solutions. The style matches board practicals and campus coding rounds: fixed input, exact output, one main idea each.

Why it matters: the C lab exam gives you about 30 minutes per program. These drills cover the topics that appear most often, so timing yourself here shows which lesson needs a second read.

## How the drills are graded

| Problems | Level | Lessons used |
|---|---|---|
| 1–3 | Easy | Loops, operators |
| 4–6 | Medium | Digit loops, arrays, strings |
| 7–8 | Medium | Pointers, structs |
| 9–10 | Exam style | Files, viva explanation |

## Problems

1. Print the even numbers 2 to 20 on one line, separated by spaces. *Hint: start at 2, step by 2.*
2. Factorial of 6 — print `720`. *Hint: the product starts at 1.*
3. Count the digits in `n = 50210` without strings. *Hint: divide by 10 until 0.*
4. Reverse the digits of `n = 1234` and print `4321`. *Hint: `rev = rev * 10 + n % 10`.*
5. Linear search: find `38` in `{12, 38, 45}`; print its index, or -1. *Hint: return as soon as it matches.*
6. String length without `strlen`. *Hint: count until `'\0'`.*
7. Pointer: double each element of `int a[3] = {1, 2, 3}` by walking a pointer. *Hint: `for (int *p = a; p < a + 3; p++)`.*
8. A `struct` with a 20-char name and marks — print the fields (fixed data). *Hint: `%s` for the name.*
9. Count the lines in a file. *Hint: read with `fgets` until it returns `NULL`.*
10. Viva: explain why `scanf("%d", n)` (without `&`) crashes. *Hint: what does scanf need to write into?*

> tip: For written papers, show `#include` and `main` even when only asked for a loop body — partial marks.

> warn: Common mistake: in problem 4, changing `n` and later printing it as "original number". Save a copy before the loop if you need it again, as in a palindrome check.

## Solutions

### 1. Even numbers 2 to 20

```c
#include <stdio.h>

int main(void) {
  for (int i = 2; i <= 20; i += 2) {
    printf(i < 20 ? "%d " : "%d\n", i);
  }
  return 0;
}
```

```output
2 4 6 8 10 12 14 16 18 20
```

### 2. Factorial 6

```c
#include <stdio.h>

int main(void) {
  int f = 1;
  for (int i = 1; i <= 6; i++) f *= i;
  printf("%d\n", f);
  return 0;
}
```

```output
720
```

### 3. Count digits

```c
#include <stdio.h>

int main(void) {
  int n = 50210, count = 0;
  do {
    count++;
    n /= 10;
  } while (n > 0);
  printf("Digits=%d\n", count);
  return 0;
}
```

```output
Digits=5
```

A `do-while` also gives the right answer (1) for `n = 0`, which a plain `while` would count as 0 digits.

### 4. Reverse digits

```c
#include <stdio.h>

int main(void) {
  int n = 1234, rev = 0;
  while (n > 0) {
    rev = rev * 10 + n % 10;
    n /= 10;
  }
  printf("%d\n", rev);
  return 0;
}
```

```output
4321
```

### 5. Linear search

```c
#include <stdio.h>

int find(const int a[], int n, int key) {
  for (int i = 0; i < n; i++) {
    if (a[i] == key) return i;
  }
  return -1;
}

int main(void) {
  int a[3] = {12, 38, 45};
  printf("38 at %d\n", find(a, 3, 38));
  printf("50 at %d\n", find(a, 3, 50));
  return 0;
}
```

```output
38 at 1
50 at -1
```

### 6. String length by hand

```c
#include <stdio.h>

int main(void) {
  char s[] = "Hostel";
  int len = 0;
  while (s[len] != '\0') len++;
  printf("Length=%d\n", len);
  return 0;
}
```

```output
Length=6
```

### 7. Double through a pointer

```c
#include <stdio.h>

int main(void) {
  int a[3] = {1, 2, 3};
  for (int *p = a; p < a + 3; p++) {
    *p *= 2;
  }
  printf("%d %d %d\n", a[0], a[1], a[2]);
  return 0;
}
```

```output
2 4 6
```

### 8. struct with a name

```c
#include <stdio.h>

struct Student {
  char name[20];
  int marks;
};

int main(void) {
  struct Student s = {"Nandini", 86};
  printf("Name=%s Marks=%d\n", s.name, s.marks);
  return 0;
}
```

```output
Name=Nandini Marks=86
```

### 9. Count lines in a file

```c
#include <stdio.h>

int main(void) {
  FILE *f = fopen("lines.txt", "w");
  if (f == NULL) return 1;
  fprintf(f, "Mon: Maths\nTue: Physics\nWed: C Lab\n");
  fclose(f);

  f = fopen("lines.txt", "r");
  if (f == NULL) return 1;
  char buf[100];
  int lines = 0;
  while (fgets(buf, sizeof buf, f) != NULL) {
    lines++;
  }
  fclose(f);
  remove("lines.txt");
  printf("Lines=%d\n", lines);
  return 0;
}
```

```output
Lines=3
```

The loop structure is "read one line; if that worked, count it; repeat". `fgets` returns `NULL` at the end of the file. (Lines longer than the buffer would be counted twice; 100 bytes is plenty here.)

### 10. Why scanf needs &

`scanf` must write the number into the caller's variable, so it needs that variable's **address**. `scanf("%d", n)` passes the *value* of `n` (often garbage, since it is not set yet). `scanf` treats that value as an address and writes there — undefined behaviour, usually a crash. `scanf("%d", &n)` passes the real address. With `-Wall`, the compiler warns that `%d` expects an `int *` but got an `int`.

?? Factorial output? | 120 | 720* | 6 | 6! = 720.
?? Missing & in scanf causes? | Faster input | Undefined behaviour / crash* | Compiler error always | Classic viva answer.
?? What does the pointer drill print? | 1 2 3 | 2 4 6* | 2 2 2 | Each element is doubled in place.

Q: What is the output of `printf("%zu", sizeof(char));`?
A: `1`. `sizeof(char)` is 1 by definition in C, on every system. `sizeof` gives a value of type `size_t`, so the correct specifier is `%zu`; printing it with `%d` is a type mismatch that `-Wall` reports.
T: Practice
