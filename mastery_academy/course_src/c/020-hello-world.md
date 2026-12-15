---
id: c-hello-world
title: Hello World and how a C program runs
level: 1
minutes: 9
module: Part 1: Start here
---
A C program is text saved as `something.c`. A **compiler** turns it into machine instructions. The **linker** bundles your code with the C library so `printf` works. You run the result.

Why it matters: "explain the steps from source code to executable" is a standard 5-mark question, and knowing which step failed (compile or link or run) tells you where to look when your lab program will not work.

## Four steps you will repeat in lab

1. **Preprocess** — `#include` lines are replaced by header text.
2. **Compile** — your `.c` file becomes an object file (`.o`).
3. **Link** — object code is joined with the C library into an executable.
4. **Run** — `./prog`, then check the output.

`clang -o prog main.c` does steps 1–3 in one command.

## Hello, World

```c
#include <stdio.h>

int main(void) {
  printf("Hello from C\n");
  return 0;
}
```

```output
Hello from C
```

## Line by line

| Line | Meaning |
|---|---|
| `#include <stdio.h>` | Brings in the declaration of `printf` |
| `int main(void)` | Execution starts here; `main` returns an `int` |
| `printf("...\n");` | Prints text; `\n` moves to a new line |
| `return 0;` | Tells the operating system the program finished OK |

Since C99, if `main` reaches its closing brace without a `return`, it behaves as if it returned 0. Write `return 0;` anyway: it shows your intent clearly and many teachers expect it.

## More than one printf

```c
#include <stdio.h>

int main(void) {
  printf("Name: Kavya\n");
  printf("College: Sunrise Institute of Technology\n");
  printf("Lab: PPS, Batch B2\n");
  return 0;
}
```

```output
Name: Kavya
College: Sunrise Institute of Technology
Lab: PPS, Batch B2
```

Statements run in order, top to bottom, and each ends with a semicolon.

## Errors at each stage

- **Compile-time error**: missing semicolon or misspelt `prinft` — no program is produced.
- **Link error**: you call a function that is declared but never defined.
- **Runtime error**: the program builds but crashes or prints wrong output.

> warn: Common mistake: forgetting `\n` at the end of `printf`. The next output (or your shell prompt) then appears on the same line, and an auto-checker marks it wrong.

> note: Viva note: `main` returning non-zero (for example `return 1;`) signals failure to the operating system. Scripts and build tools use this exit code.

?? Where does a C program start executing? | printf | main* | #include | The runtime calls main.
?? What does `return 0` usually mean? | Print zero | Success to the operating system* | Infinite loop | Non-zero often signals an error.
?? Which step joins your code with the C library? | Preprocessor | Linker* | Editor | The linker produces the final executable.

Q: What is a compile-time error vs a runtime error?
A: Compile-time: the code breaks grammar or types and never becomes an executable. Runtime: the executable runs but crashes or prints wrong output because of logic or bad data.
T: Basics
