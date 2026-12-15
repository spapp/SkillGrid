---
id: c-file-io
title: File I/O with fprintf and fscanf
level: 3
minutes: 11
module: Part 5: Advanced topics
---
A `FILE *` connects your program to a file on disk. `fopen`, `fprintf` / `fscanf`, `fclose`. Lab projects store fees, attendance or cricket stats between runs this way.

Why it matters: without files, every value disappears when the program ends. "Store student records in a file and display them" is a standard final-lab question, and examiners check that you test `fopen` for failure and close the file.

## File modes

| Mode | Opens for | If the file exists | If it does not |
|---|---|---|---|
| `"r"` | Reading | Read from the start | `fopen` returns NULL |
| `"w"` | Writing | **Emptied** first | Created |
| `"a"` | Appending | Write at the end | Created |
| `"r+"` | Read and write | Kept | Returns NULL |

## Write then read one value

```c
#include <stdio.h>

int main(void) {
  FILE *f = fopen("fee.txt", "w");
  if (f == NULL) {
    printf("Cannot open fee.txt\n");
    return 1;
  }
  fprintf(f, "%d", 2500);
  fclose(f);

  f = fopen("fee.txt", "r");
  if (f == NULL) {
    printf("Cannot open fee.txt\n");
    return 1;
  }
  int fee = 0;
  if (fscanf(f, "%d", &fee) != 1) {
    printf("Bad data\n");
  }
  fclose(f);
  printf("Fee=%d\n", fee);
  return 0;
}
```

```output
Fee=2500
```

## Steps every file program follows

1. `fopen` the file and check the pointer is not `NULL` (wrong path, no permission).
2. Read or write with `fprintf`, `fscanf`, `fgets` or `fputs`.
3. Check what the read functions return.
4. `fclose` the file so buffered data is written and the handle is released.

## Many lines: a hostel cricket league file

```c
#include <stdio.h>

int main(void) {
  FILE *f = fopen("scores.txt", "w");
  if (f == NULL) return 1;
  fprintf(f, "Aarav 64\nKiran 88\n");
  fclose(f);

  f = fopen("scores.txt", "a");
  if (f == NULL) return 1;
  fprintf(f, "Sameer 45\n");
  fclose(f);

  f = fopen("scores.txt", "r");
  if (f == NULL) return 1;
  char name[20];
  int runs, total = 0, lines = 0;
  while (fscanf(f, "%19s %d", name, &runs) == 2) {
    printf("%s scored %d\n", name, runs);
    total += runs;
    lines++;
  }
  fclose(f);
  remove("scores.txt");
  printf("Players=%d Total=%d\n", lines, total);
  return 0;
}
```

```output
Aarav scored 64
Kiran scored 88
Sameer scored 45
Players=3 Total=197
```

`fscanf` returns the number of items it filled. When it cannot read both a name and a number (at the end of the file it returns `EOF`), the loop stops. `%19s` stops the name from overflowing the 20-byte array. Finally `remove` deletes the practice file so your folder stays clean.

> warn: Common mistake: opening an existing file with `"w"` when you meant `"a"`. Mode `"w"` empties the file first, so all old records are lost silently.

> note: Viva note: forgetting `fclose` can leave the last writes sitting in a memory buffer, and every open file uses a handle that the system limits. Always close what you open.

?? After the first program runs, what prints? | 0 | Fee=2500* | 2500 alone | It reads back what was written.
?? Which mode opens a file for writing and empties it first? | "r" | "w"* | "a" | w creates or truncates the file.
?? What does fopen return when a file cannot be opened? | 0 bytes | NULL* | -1 | Always test for NULL before using the pointer.

Q: Text vs binary mode `"rb"` / `"wb"`?
A: Text may translate newlines on Windows; binary reads bytes as-is — needed for images and exact byte layouts.
T: Files
