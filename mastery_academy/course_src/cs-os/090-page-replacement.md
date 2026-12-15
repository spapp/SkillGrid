---
id: os-page-replacement
title: Virtual memory — FIFO and LRU
level: 2
minutes: 15
module: Part 3: Memory and coordination
---
When RAM is full, the OS **evicts** a page to disk (**swap**) and loads the needed page — a **page fault**. Policies decide whom to replace.

## Reference string (classic)

Pages referenced: `1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5` with **3 frames**, **FIFO** (evict oldest).

| Step | Ref | Frames (after) | Fault? |
|---|---|---|---|
| 1 | 1 | 1 | yes |
| 2 | 2 | 1,2 | yes |
| 3 | 3 | 1,2,3 | yes |
| 4 | 4 | 2,3,4 | yes (evict 1) |
| 5 | 1 | 3,4,1 | yes (evict 2) |
| 6 | 2 | 4,1,2 | yes (evict 3) |
| 7 | 5 | 1,2,5 | yes (evict 4) |
| 8 | 1 | 1,2,5 | no (hit) |
| 9 | 2 | 1,2,5 | no (hit) |
| 10 | 3 | 2,5,3 | yes (evict 1) |
| 11 | 4 | 5,3,4 | yes (evict 2) |
| 12 | 5 | 5,3,4 | no (hit) |

Total **page faults = 9** (standard workbook answer).

```c
#include <stdio.h>
int main(void) {
  int ref[] = {1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5};
  int n = 12, frames = 3;
  int mem[3], len = 0, faults = 0;
  for (int i = 0; i < n; i++) {
    int p = ref[i], hit = 0;
    for (int j = 0; j < len; j++)
      if (mem[j] == p) {
        hit = 1;
        break;
      }
    if (hit)
      continue;
    faults++;
    if (len < frames)
      mem[len++] = p;
    else {
      for (int j = 0; j < frames - 1; j++)
        mem[j] = mem[j + 1];
      mem[frames - 1] = p;
    }
  }
  printf("fifo faults %d\n", faults);
  return 0;
}
```

```output
fifo faults 9
```

**LRU** evicts **least recently used** — often fewer faults than FIFO but needs more bookkeeping (stack or counters).

## Same string, LRU (3 frames)

Evict the page whose **last use** is furthest in the past.

| Step | Ref | Frames (after) | Fault? |
|---|---|---|---|
| 1–3 | 1, 2, 3 | 1,2,3 | yes ×3 |
| 4 | 4 | 2,3,4 | yes (evict 1, last used step 1) |
| 5 | 1 | 3,4,1 | yes (evict 2) |
| 6 | 2 | 4,1,2 | yes (evict 3) |
| 7 | 5 | 1,2,5 | yes (evict 4) |
| 8 | 1 | 1,2,5 | no (hit) |
| 9 | 2 | 1,2,5 | no (hit) |
| 10 | 3 | 1,2,3 | yes (evict 5, last used step 7) |
| 11 | 4 | 2,3,4 | yes (evict 1, last used step 8) |
| 12 | 5 | 3,4,5 | yes (evict 2, last used step 9) |

LRU page faults = **10** — one **more** than FIFO on this particular string. LRU is usually better, not always.

## Same string, Optimal (3 frames)

Evict the page whose **next use** is furthest in the future (or never used again).

| Step | Ref | Frames (after) | Fault? |
|---|---|---|---|
| 1–3 | 1, 2, 3 | 1,2,3 | yes ×3 |
| 4 | 4 | 1,2,4 | yes (evict 3, next used step 10) |
| 5–6 | 1, 2 | 1,2,4 | no |
| 7 | 5 | 1,2,5 | yes (evict 4, next used step 11) |
| 8–9 | 1, 2 | 1,2,5 | no |
| 10 | 3 | 3,2,5 | yes (evict 1, never used again) |
| 11 | 4 | 3,4,5 | yes (evict 2, never used again) |
| 12 | 5 | 3,4,5 | no |

Optimal page faults = **7**, the minimum possible for 3 frames.

## Belady's anomaly, with numbers

Run FIFO on the same string with **4** frames and the faults go **up** from 9 to 10. More memory, more faults — this is Belady's anomaly, and it can happen to FIFO but never to LRU or Optimal. The program below checks every count on this page.

```c
#include <stdio.h>

int ref[] = {1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5};
int n = 12;

int find(const int *mem, int len, int p) {
  for (int j = 0; j < len; j++)
    if (mem[j] == p)
      return j;
  return -1;
}

int count_faults(int frames, char policy) {
  int mem[8], stamp[8], len = 0, faults = 0, next_slot = 0;
  for (int i = 0; i < n; i++) {
    int at = find(mem, len, ref[i]);
    if (at >= 0) {
      stamp[at] = i;
      continue;
    }
    faults++;
    int victim;
    if (len < frames) {
      victim = len++;
    } else if (policy == 'F') {
      victim = next_slot;
      next_slot = (next_slot + 1) % frames;
    } else if (policy == 'L') {
      victim = 0;
      for (int j = 1; j < frames; j++)
        if (stamp[j] < stamp[victim])
          victim = j;
    } else {
      victim = 0;
      int far = -1;
      for (int j = 0; j < frames; j++) {
        int k = i + 1;
        while (k < n && ref[k] != mem[j])
          k++;
        if (k > far) {
          far = k;
          victim = j;
        }
      }
    }
    mem[victim] = ref[i];
    stamp[victim] = i;
  }
  return faults;
}

int main(void) {
  printf("FIFO 3 frames: %d\n", count_faults(3, 'F'));
  printf("FIFO 4 frames: %d\n", count_faults(4, 'F'));
  printf("LRU  3 frames: %d\n", count_faults(3, 'L'));
  printf("OPT  3 frames: %d\n", count_faults(3, 'O'));
  return 0;
}
```

```output
FIFO 3 frames: 9
FIFO 4 frames: 10
LRU  3 frames: 10
OPT  3 frames: 7
```

| Policy | Plus | Minus |
|---|---|---|
| FIFO | Simple queue | Belady's anomaly possible |
| LRU | Good locality | Overhead |
| Optimal (OPT) | Theory min faults | Needs future — not real |

> warn: In Optimal, students often evict the page used **soonest**. It is the opposite: keep pages you need soon, evict the one needed **latest** (or never).

> tip: On exams, draw **three columns** for frames and mark **F** under each reference for a fault.

?? Page fault means? | CPU overheats | Needed page not in RAM* | Disk full | Trap to OS loader.
?? FIFO evicts? | LRU page | Oldest loaded page* | Random | Pages leave in the order they arrived.
?? On 1,2,3,4,1,2,5,1,2,3,4,5 FIFO gives 9 faults with 3 frames. With 4 frames it gives? | 8 | 9 | 10* | More frames, more faults: Belady's anomaly.

Q: What is thrashing?
A: Process spends more time swapping pages than executing — working set no longer fits RAM.
T: Virtual memory