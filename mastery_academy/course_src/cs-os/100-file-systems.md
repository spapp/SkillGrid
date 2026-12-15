---
id: os-file-systems
title: Files, directories, allocation
level: 3
minutes: 12
module: Part 4: Storage and cases
---
A **file system** names bytes on disk: **files**, **directories**, permissions, and free-space tracking. Exams ask you to compare allocation methods and to compute the largest file an i-node can address; in the lab, every `fopen` you write ends up as file-system calls.

## Typical metadata per file

| Field | Purpose |
|---|---|
| Name | Human label |
| Size | Bytes |
| Permissions | Read/write for owner/group |
| Pointers | Blocks on disk |

## Allocation methods (compare)

| Method | Idea | Issue |
|---|---|---|
| Contiguous | One run of blocks | External fragmentation |
| Linked list | Each block points to next | Slow random access |
| Indexed (i-node) | Index block of pointers | Used in Unix-like FS |

## Worked numerical: reading block 10 of a file

| Method | Disk reads to reach block 10 (counting from block 1) | Why |
|---|---|---|
| Contiguous | 1 | start + 9 gives the address directly |
| Linked | 10 | must follow pointers through blocks 1 to 9 first |
| Indexed | 2 | read the index block, then the data block |

## Worked numerical: wasted space

Block size 4 KB, file `marks.csv` is 10 KB. Blocks needed = ⌈10 / 4⌉ = 3, space used = 12 KB, wasted = 12 − 10 = 2 KB. That waste inside the last block is **internal fragmentation**.

## Worked numerical: biggest file an i-node can hold

An i-node has 12 direct pointers, 1 single-indirect and 1 double-indirect pointer. Block size 4 KB, pointer size 4 bytes, so one block holds 4096 / 4 = 1024 pointers.

| Part | Blocks reachable | Size |
|---|---|---|
| 12 direct | 12 | 48 KB |
| Single indirect | 1024 | 4 MB |
| Double indirect | 1024 × 1024 | 4 GB |

```c
#include <stdio.h>
int main(void) {
  long block_kb = 4, ptrs = 4096 / 4;
  long direct = 12 * block_kb;
  long single = ptrs * block_kb;
  long dbl = ptrs * ptrs * block_kb;
  printf("direct %ld KB, single %ld KB, double %ld KB\n", direct, single, dbl);
  printf("max file %ld KB\n", direct + single + dbl);
  return 0;
}
```

```output
direct 48 KB, single 4096 KB, double 4194304 KB
max file 4198448 KB
```

## A file from C, end to end

`tmpfile()` creates a temporary file that the OS deletes on close. Behind `fputs` and `fgets`, libc calls the `write` and `read` system calls.

```c
#include <stdio.h>
int main(void) {
  FILE *f = tmpfile();
  if (!f)
    return 1;
  fputs("101,78\n102,65\n103,91\n", f);
  rewind(f);
  char line[32];
  int rows = 0;
  while (fgets(line, sizeof line, f))
    rows++;
  printf("rows read back: %d\n", rows);
  fclose(f);
  return 0;
}
```

```output
rows read back: 3
```

## Directory tree

Path `/home/student/marks.txt` — directories are special files mapping names → file ids.

> warn: **journaled** file systems (ext4 on Linux, NTFS on Windows, HFS+ on older Macs) log changes so crash recovery is faster — exam phrase: metadata integrity. Modern APFS gets the same safety with copy-on-write instead of a journal.

> tip: In the i-node numerical, first write "pointers per block = block size ÷ pointer size". Almost every mistake in this question comes from skipping that line.

?? i-node stores? | Only file name | Block pointers and metadata* | CPU registers | It is the Unix-style index block.
?? Directory entry maps? | Disk serial | File name to file identifier* | IP address | It is used for name lookup.
?? Block size 4 KB, pointer size 4 bytes. How many pointers fit in one block? | 4 | 1024* | 4096 | 4096 bytes divided by 4 bytes per pointer.

Q: Why not treat whole disk as one giant file?
A: Users need names, sharing, protection, and efficient growth — directories provide structure.
T: File systems
