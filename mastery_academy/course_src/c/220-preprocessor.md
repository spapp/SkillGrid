---
id: c-preprocessor
title: #define, macros and headers
level: 3
minutes: 9
module: Part 5: Advanced topics
---
The **preprocessor** runs before compilation: `#include` copies headers in, `#define` substitutes text, and `#ifdef` can switch code on or off.

Why it matters: "what is the output" questions with macros are placement favourites, because a macro is pure text replacement and the answer is often surprising. Header guards also appear in every multi-file project.

## Common directives

| Directive | Does | Example |
|---|---|---|
| `#include <file>` | Paste a system header | `#include <stdio.h>` |
| `#include "file"` | Paste your own header (searched in your folder first) | `#include "marks.h"` |
| `#define NAME value` | Constant macro | `#define PASS 35` |
| `#define F(x) ...` | Function-like macro | `#define SQ(x) ((x) * (x))` |
| `#ifdef / #ifndef / #endif` | Include code only if a name is (not) defined | Header guards, debug prints |

## Macro for exam pass mark

```c
#include <stdio.h>

#define PASS 35

int main(void) {
  int marks = 40;
  if (marks >= PASS) {
    printf("Pass threshold=%d\n", PASS);
  }
  return 0;
}
```

```output
Pass threshold=35
```

Before compiling, every `PASS` becomes `35`.

## Why brackets matter in macros

```c
#include <stdio.h>

#define SQ_BAD(x) x * x
#define SQ(x) ((x) * (x))
#define MAX(a, b) ((a) > (b) ? (a) : (b))
#define DEBUG

int main(void) {
  printf("SQ_BAD(1 + 2) = %d\n", SQ_BAD(1 + 2));
  printf("SQ(1 + 2) = %d\n", SQ(1 + 2));
  printf("MAX(64, 88) = %d\n", MAX(64, 88));
#ifdef DEBUG
  printf("debug build\n");
#endif
  return 0;
}
```

```output
SQ_BAD(1 + 2) = 5
SQ(1 + 2) = 9
MAX(64, 88) = 88
debug build
```

## How SQ_BAD(1 + 2) expands

1. The preprocessor copies the text: `1 + 2 * 1 + 2`.
2. `*` runs first: `2 * 1 = 2`.
3. Then the additions: `1 + 2 + 2 = 5`.

With brackets, `SQ(1 + 2)` becomes `((1 + 2) * (1 + 2))` = 9. Remove `#define DEBUG` and the debug line disappears from the program completely.

## Macro vs const vs function

- A macro has no type and is replaced as text, so errors can be strange.
- `const int PASS = 35;` has a type the compiler checks.
- A function evaluates each argument once; `MAX(i++, j)` may increment `i` twice.

> warn: Common mistake: macro arguments without brackets. `#define SQ(x) x*x` then `SQ(1+2)` gives `1+2*1+2` = 5, not 9. Bracket every argument and the whole body.

> tip: Exam tip: for any macro output question, write the expanded text on paper first, then apply precedence. Never calculate the macro "as a function".

?? What prints in the first sample? | 40 | Pass threshold=35* | PASS | The macro is replaced with 35.
?? Where does `#include <stdio.h>` look? | Your folder only | The standard system include path* | Internet | Angle brackets mean system headers.
?? What is SQ_BAD(1 + 2) with the unbracketed macro? | 9 | 5* | 6 | Text expands to 1 + 2 times 1 + 2.

Q: Header guard purpose?
A: `#ifndef FOO_H` / `#define FOO_H` / `#endif` prevents double inclusion when files include each other.
T: Preprocessor
