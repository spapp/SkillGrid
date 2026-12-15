---
id: c-strings
title: Strings as char arrays
level: 2
minutes: 9
module: Part 3: Functions and arrays
---
C has no built-in `string` type. Text is a `char` array ending with **`'\0'`** (the null character). `"Ravi"` stores R, a, v, i, `'\0'` — five bytes for four letters.

Why it matters: "string length without strlen", "reverse a string" and "count vowels" are lab classics, and every one of them depends on understanding the `'\0'` at the end.

## What `char name[] = "Anita";` stores

| Index | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| Char | A | n | i | t | a | `'\0'` |

The array has 6 bytes; the string length is 5.

## Greet a student

```c
#include <stdio.h>

int main(void) {
  char name[] = "Anita";
  printf("Hello, %s\n", name);
  return 0;
}
```

```output
Hello, Anita
```

`%s` prints characters until it reaches `'\0'`.

## Useful functions in `<string.h>`

| Function | Does |
|---|---|
| `strlen(s)` | Length, not counting `'\0'` |
| `strcpy(dst, src)` | Copy src into dst (dst must be big enough) |
| `strcat(dst, src)` | Append src to dst |
| `strcmp(a, b)` | 0 if equal, negative or positive otherwise |

## Length by hand, strlen, and a copy

```c
#include <stdio.h>
#include <string.h>

int my_length(const char s[]) {
  int n = 0;
  while (s[n] != '\0') {
    n++;
  }
  return n;
}

int main(void) {
  char city[] = "Pune";
  char copy[20];
  strcpy(copy, city);
  strcat(copy, " Junction");
  printf("my_length=%d strlen=%zu sizeof=%zu\n", my_length(city), strlen(city), sizeof(city));
  printf("copy=%s\n", copy);
  printf("compare=%d\n", strcmp(city, "Pune") == 0);
  return 0;
}
```

```output
my_length=4 strlen=4 sizeof=5
copy=Pune Junction
compare=1
```

`strlen` counts 4 letters, but `sizeof` counts 5 bytes because it includes `'\0'`. `copy` needs 14 bytes: 13 for "Pune Junction" plus 1 for `'\0'`, and 20 is enough.

## Comparing strings

- `if (a == b)` compares **addresses**, not text — it is almost always wrong.
- `if (strcmp(a, b) == 0)` compares the characters.

> warn: Common mistake: `strcpy` or `strcat` into an array too small to hold the text plus `'\0'`. It writes past the end of the array (buffer overflow) — a security topic for later, but labs mention it.

> note: Viva note: `scanf("%s", name)` stops at the first space, so "Ravi Kumar" gives only "Ravi". Labs use `fgets` to read a full line.

?? How does C know where a string ends? | Newline | The null character `'\0'`* | Space | A zero byte marks the end of the text.
?? Which printf specifier for a string? | %d | %s* | %c | s = string.
?? For `char city[] = "Pune";`, what is `sizeof(city)`? | 4 | 5* | 8 | Four letters plus the terminator.

Q: Difference between `char *p = "hi"` and `char a[] = "hi"`?
A: `p` points to a string literal, which may be in read-only memory; modifying it is undefined behaviour. `a` is your own array with a copy of the text, so you may change its characters.
T: Strings
