---
id: os-paging
title: Paging — logical address to frame
level: 2
minutes: 12
module: Part 3: Memory and coordination
---
**Paging** splits virtual memory into fixed-size **pages** mapped to physical **frames**. The **MMU** translates on every access. Paging numericals are quick marks: split an address, find the physical address, size a page table, or compute access time with a TLB.

## Address split

If page size = **4 KB** = \(2^{12}\) bytes, low **12 bits** = offset inside page, high bits = **page number**.

| Logical address | Page # | Offset |
|---|---|---|
| 8196 (decimal) | 2 | 4 |

With 4 KB pages: `8196 / 4096 = 2` remainder `4`.

## Simple page table

| Page | Frame |
|---|---|
| 0 | 5 |
| 1 | 2 |
| 2 | 7 |

Physical = `frame * page_size + offset` → page 2, offset 4 → frame 7 → `7*4096+4 = 28676`.

```c
#include <stdio.h>
int main(void) {
  int page_size = 4096;
  int logical = 8196;
  int page = logical / page_size;
  int offset = logical % page_size;
  int frame = 7;
  int physical = frame * page_size + offset;
  printf("page %d offset %d physical %d\n", page, offset, physical);
  return 0;
}
```

```output
page 2 offset 4 physical 28676
```

## The same split with bits

Because 4096 = 2¹², dividing by the page size is a right shift by 12, and the remainder is the low 12 bits. This is exactly what the MMU hardware does.

```c
#include <stdio.h>
int main(void) {
  unsigned logical = 8196;
  unsigned page = logical >> 12;
  unsigned offset = logical & 0xFFF;
  printf("page %u offset %u\n", page, offset);
  printf("logical 5000 -> page %u offset %u\n", 5000u >> 12, 5000u & 0xFFF);
  return 0;
}
```

```output
page 2 offset 4
logical 5000 -> page 1 offset 904
```

Check the second line by hand: 5000 − 4096 = 904, so page 1, offset 904.

## Worked numerical: counting bits and pages

Logical addresses are 16 bits, page size is 1 KB, physical memory is 32 KB.

| Quantity | Working | Answer |
|---|---|---|
| Offset bits | 1 KB = 2¹⁰ | 10 bits |
| Page-number bits | 16 − 10 | 6 bits |
| Number of pages | 2⁶ | 64 pages |
| Number of frames | 32 KB / 1 KB | 32 frames |

## Worked numerical: page table size

32-bit addresses, 4 KB pages, 4-byte page-table entries: pages = 2³² / 2¹² = 2²⁰ = 10,48,576 entries; size = 2²⁰ × 4 B = 4 MB per process. This is why real systems use multi-level page tables.

## Worked numerical: TLB access time

TLB lookup 20 ns, memory access 100 ns, TLB hit ratio 80 %.

| Case | Time | Weight |
|---|---|---|
| TLB hit | 20 + 100 = 120 ns | 0.8 |
| TLB miss | 20 + 100 (page table) + 100 (data) = 220 ns | 0.2 |

Effective access time = 0.8 × 120 + 0.2 × 220 = 96 + 44 = **140 ns**.

> warn: **Internal fragmentation** wastes space inside the last page; **external fragmentation** is a bigger issue for variable partitions — paging fixes external frag at cost of tables.

> tip: Convert every size to a power of two before you start (1 KB = 2¹⁰, 4 KB = 2¹², 1 MB = 2²⁰). Bit counts then fall out by subtraction.

?? Page number uses? | Disk name | High bits of logical address* | CPU id | The page size is fixed, so the low bits are the offset.
?? Page table maps? | Frame to disk | Page to frame* | Thread to process | Each process has its own table.
?? With 16-bit addresses and 1 KB pages, how many pages are there? | 16 | 64* | 1024 | 16 − 10 = 6 page-number bits, and 2 to the power 6 is 64.

Q: Why translation lookaside buffer (TLB)?
A: Caches recent page→frame entries so most accesses avoid full page table walk.
T: Paging
