---
id: c-start-here
title: Start here — C, your lab language
level: 1
minutes: 8
module: Part 1: Start here
---
**C** is still the first serious language in most Indian boards and B.Tech programs. Operating systems, embedded chips, and placement tests all assume you can read C: variables, loops, pointers and simple `struct`s.

Why it matters: your first-semester "Programming for Problem Solving" lab, most aptitude-round coding questions and every embedded systems course use C. Learning it well once makes C++, Java and Python feel easy later.

## What you will build in this course

| Part | Topics | Mini project |
|---|---|---|
| 1–2 | Syntax, types, printf, decisions, loops | — |
| 3 | Functions, arrays, strings | Marks report |
| 4 | Pointers | Sort three numbers |
| 5 | Structs, files, `malloc`, preprocessor | Student record file |

## Install and run for free

| Option | How |
|---|---|
| Mac (Terminal) | `clang --version` — comes with Xcode Command Line Tools |
| VS Code | C/C++ extension + run from the built-in Terminal |
| Online | Any "C online compiler" in the browser |

Compile and run:

```text
clang -std=c17 -Wall -Wextra -Werror -o prog main.c
./prog
```

## What each flag does

- `-std=c17` — use the C17 standard, a bug-fix revision of C11. It includes everything from C99 that your syllabus uses.
- `-Wall -Wextra` — turn on most useful warnings.
- `-Werror` — treat every warning as an error, so you cannot ignore it.
- `-o prog` — name the output program `prog`.

## Your first check

```c
#include <stdio.h>

int main(void) {
  printf("C course, lesson 1 of 24\n");
  printf("Compiler is working\n");
  return 0;
}
```

```output
C course, lesson 1 of 24
Compiler is working
```

If you see these two lines, your setup is ready for every lesson that follows.

> warn: Common mistake: saving the file as `main.c.txt` from a text editor, or running `./prog` before compiling again after an edit. Always recompile after every change.

> tip: Every lesson sample in this course is a full file you can copy. Samples are checked automatically; they must print exactly what the **output** block shows.

?? Why do colleges still teach C first? | It is only for web apps | It is close to the machine and used in OS and embedded* | Python replaced it everywhere | Syllabus and interviews still use C.
?? On a Mac, which command compiles `main.c`? | python main.c | clang -o prog main.c* | java main.c | clang is the default C compiler on macOS.
?? What does `-Werror` do? | Hides warnings | Treats every warning as an error* | Makes code faster | You must fix warnings before you get a program.

Q: What is the difference between C and C++ in one sentence?
A: C is a small procedural language; C++ adds classes, references and the STL on top of C — you learn C first to understand memory and pointers.
T: Start here
