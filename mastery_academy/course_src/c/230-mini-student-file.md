---
id: c-mini-student-file
title: Mini project — save a student record
level: 3
minutes: 14
module: Part 5: Advanced topics
---
Write `struct` records to a text file and read them back — the typical semester lab file question. This project joins structs, arrays, loops, functions and file I/O.

Why it matters: the final C lab exam at many colleges is "create a student database in a file": add records, display them, find one. If you can build this, you can handle that question in the time given.

## Specification

| Requirement | How |
|---|---|
| One record = roll and marks | `struct Record { int roll; int marks; };` |
| Save every record | One line per record: `roll marks` |
| Read them all back | Loop until `fscanf` stops returning 2 |
| Report | Print each record and the class average |
| Be safe | Check `fopen` and `fscanf` results |

## Part 1: one record, with every result checked

```c
#include <stdio.h>

struct Record {
  int roll;
  int marks;
};

int main(void) {
  struct Record s = {42, 88};
  FILE *f = fopen("rec.txt", "w");
  if (f == NULL) {
    printf("Cannot create rec.txt\n");
    return 1;
  }
  fprintf(f, "%d %d", s.roll, s.marks);
  fclose(f);

  struct Record r = {0, 0};
  f = fopen("rec.txt", "r");
  if (f == NULL) {
    printf("Cannot open rec.txt\n");
    return 1;
  }
  if (fscanf(f, "%d %d", &r.roll, &r.marks) != 2) {
    printf("rec.txt is damaged\n");
    fclose(f);
    return 1;
  }
  fclose(f);
  printf("Read roll=%d marks=%d\n", r.roll, r.marks);
  return 0;
}
```

```output
Read roll=42 marks=88
```

`fscanf` returns how many values it filled. Anything other than 2 means the file is missing data, so we stop instead of printing zeros.

## Part 2: a whole class

```c
#include <stdio.h>

struct Record {
  int roll;
  int marks;
};

int save_all(const char *path, const struct Record list[], int n) {
  FILE *f = fopen(path, "w");
  if (f == NULL) return 0;
  for (int i = 0; i < n; i++) {
    fprintf(f, "%d %d\n", list[i].roll, list[i].marks);
  }
  fclose(f);
  return 1;
}

int load_all(const char *path, struct Record out[], int max) {
  FILE *f = fopen(path, "r");
  if (f == NULL) return -1;
  int n = 0;
  while (n < max && fscanf(f, "%d %d", &out[n].roll, &out[n].marks) == 2) {
    n++;
  }
  fclose(f);
  return n;
}

int main(void) {
  struct Record cls[4] = {{1, 72}, {2, 91}, {3, 58}, {4, 84}};
  if (!save_all("class.txt", cls, 4)) {
    printf("Save failed\n");
    return 1;
  }
  struct Record back[10];
  int n = load_all("class.txt", back, 10);
  if (n < 0) {
    printf("Load failed\n");
    return 1;
  }
  int sum = 0;
  for (int i = 0; i < n; i++) {
    printf("Roll %d: %d\n", back[i].roll, back[i].marks);
    sum += back[i].marks;
  }
  printf("Loaded %d records, average %.2f\n", n, (double)sum / n);
  remove("class.txt");
  return 0;
}
```

```output
Roll 1: 72
Roll 2: 91
Roll 3: 58
Roll 4: 84
Loaded 4 records, average 76.25
```

## Design choices

1. `save_all` and `load_all` return a status, so `main` decides what to print on failure.
2. `n < max` in the loop stops a long file from overflowing the `back` array.
3. Sum is 72 + 91 + 58 + 84 = 305, and 305 / 4 = 76.25 with a `double`.
4. `remove` deletes the practice file at the end.

## Extend it

- Add a `char name[20]` field and read it with `%19s`.
- Write a `find_roll` function that returns the marks for one roll number, or -1.

> warn: Common mistake: using the data after an unchecked `fscanf`. If the file is empty or damaged, the variables keep their old values (here zeros), and the report prints wrong numbers with no error.

> note: Production apps use CSV, JSON or a database — the exam pattern is plain-text fields separated by spaces.

?? Marks read back in Part 1? | 42 | 88* | 0 | The second field is marks.
?? Which functions connect a struct to disk here? | printf only | fprintf and fscanf* | malloc | File APIs persist data.
?? What does load_all return if the file cannot be opened? | 0 | -1* | 4 | -1 signals failure; 0 would mean an empty file.

Q: How would you store many students?
A: Loop: write each struct on one line, or binary `fwrite` of an array with count in header — trade text readability vs speed.
T: Projects
