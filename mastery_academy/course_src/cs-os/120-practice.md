---
id: os-practice
title: Practice — 10 OS drills
level: 3
minutes: 25
module: Part 5: Practice
---
Solve on paper first; use tables for Gantt charts and frame snapshots. These ten problems mirror the short and numerical questions in a typical OS internal test, and the solutions below show the exact working an examiner wants to see.

## Problems

1. Draw five process states and label one **Waiting** and one **Ready** transition.
2. Bursts P1=6, P2=2, P3=8 FCFS — fill waiting times and average.
3. Same bursts, **non-preemptive SJF** — who runs first?
4. RR quantum=2 on P1=5, P2=3 — draw first two quanta of Gantt.
5. Page size 4 KB: logical address **12292** → page number and offset.
6. FIFO page faults on `7,0,1,2,0,3,0,4` with 3 frames (count faults).
7. Name **four** deadlock conditions and one prevention trick for circular wait.
8. Mutex vs binary semaphore — same or different? One sentence.
9. Why does TLB help paging?
10. Viva: difference between **multiprocessing** and **multiprogramming**.

## Hints

| # | Hint |
|---|---|
| 1 | I/O request and I/O completion are the two arrows to label |
| 2 | Waiting 0, 6, 8 → avg 14/3 |
| 3 | SJF picks P2 (burst 2) first if all arrive at 0 |
| 4 | Keep a "remaining burst" column |
| 5 | 12292 / 4096 = 3, offset 12292 − 12288 = 4 |
| 6 | Track the oldest page; a hit does not change FIFO order |
| 7 | Total ordering of resource acquisition breaks circular wait |
| 8 | Think about who is allowed to unlock |
| 9 | Count memory accesses with and without it |
| 10 | Many CPUs vs many jobs in memory |

> warn: In problem 6, a common error is moving a page to the back of the queue on a **hit**. That is LRU behaviour; FIFO order changes only when a page is loaded.

> tip: Write the formula line (TAT = CT − AT, WT = TAT − BT) before every scheduling table. It earns a mark on its own and keeps your columns honest.

## Solutions

**1.** New → Ready → Running → Terminated, with Running → Waiting labelled "requests I/O (e.g. reads a file)" and Waiting → Ready labelled "I/O complete (interrupt)". Also show Running → Ready labelled "quantum expired / preempted".

**2. FCFS.** Gantt: P1 0–6, P2 6–8, P3 8–16.

| Process | Burst | CT | TAT | WT |
|---|---|---|---|---|
| P1 | 6 | 6 | 6 | 0 |
| P2 | 2 | 8 | 8 | 6 |
| P3 | 8 | 16 | 16 | 8 |

Average WT = (0 + 6 + 8) / 3 = 14 / 3 = 4.67 ms; average TAT = (6 + 8 + 16) / 3 = 10 ms.

**3. SJF.** P2 runs first (shortest burst 2). Gantt: P2 0–2, P1 2–8, P3 8–16.

| Process | CT | TAT | WT |
|---|---|---|---|
| P2 | 2 | 2 | 0 |
| P1 | 8 | 8 | 2 |
| P3 | 16 | 16 | 8 |

Average WT = (0 + 2 + 8) / 3 = 10 / 3 = 3.33 ms — better than FCFS's 4.67.

**4. Round Robin, q = 2.** The first two quanta are P1 0–2 and P2 2–4; the full chart is below.

| Slot | Runs | Remaining after |
|---|---|---|
| 0–2 | P1 | P1: 3 |
| 2–4 | P2 | P2: 1 |
| 4–6 | P1 | P1: 1 |
| 6–7 | P2 | P2: 0, done at 7 |
| 7–8 | P1 | P1: 0, done at 8 |

WT(P1) = 8 − 5 = 3 ms; WT(P2) = 7 − 3 = 4 ms; average 3.5 ms.

**5.** 4 KB = 4096. 12292 ÷ 4096 = 3 remainder 12292 − 3 × 4096 = 12292 − 12288 = 4. Page **3**, offset **4**.

**6. FIFO, 3 frames.**

| Ref | Frames after | Fault? |
|---|---|---|
| 7 | 7 | yes |
| 0 | 7,0 | yes |
| 1 | 7,0,1 | yes |
| 2 | 0,1,2 | yes (evict 7) |
| 0 | 0,1,2 | no |
| 3 | 1,2,3 | yes (evict 0) |
| 0 | 2,3,0 | yes (evict 1) |
| 4 | 3,0,4 | yes (evict 2) |

Total faults = **7** out of 8 references.

**Checking 2, 3 and 6 with code:**

```c
#include <stdio.h>

double avg_wait(const int *burst, const int *order, int n) {
  int t = 0;
  double sum = 0;
  for (int k = 0; k < n; k++) {
    sum += t;
    t += burst[order[k]];
  }
  return sum / n;
}

int main(void) {
  int burst[] = {6, 2, 8};
  int fcfs[] = {0, 1, 2}, sjf[] = {1, 0, 2};
  printf("FCFS avg wait %.2f\n", avg_wait(burst, fcfs, 3));
  printf("SJF  avg wait %.2f\n", avg_wait(burst, sjf, 3));

  int ref[] = {7, 0, 1, 2, 0, 3, 0, 4};
  int mem[3], len = 0, oldest = 0, faults = 0;
  for (int i = 0; i < 8; i++) {
    int hit = 0;
    for (int j = 0; j < len; j++)
      if (mem[j] == ref[i])
        hit = 1;
    if (hit)
      continue;
    faults++;
    if (len < 3) {
      mem[len++] = ref[i];
    } else {
      mem[oldest] = ref[i];
      oldest = (oldest + 1) % 3;
    }
  }
  printf("FIFO faults %d\n", faults);
  return 0;
}
```

```output
FCFS avg wait 4.67
SJF  avg wait 3.33
FIFO faults 7
```

**7.** Mutual exclusion, hold and wait, no preemption, circular wait. To break circular wait, number every resource and make every process request resources only in increasing number order; a cycle then cannot form.

**8.** Different in ownership: a mutex must be unlocked by the same thread that locked it, while a binary semaphore can be signalled by any thread, so semaphores also suit signalling ("job ready") and not just locking.

**9.** Without a TLB every memory access costs two memory reads (page table, then data). The TLB caches recent page → frame entries, so on a hit the translation costs only a fast TLB lookup. Example: 20 ns TLB, 100 ns memory, 80 % hits gives 140 ns instead of 200 ns.

**10.** Multiprogramming keeps several jobs in memory so one CPU switches to another job when the current one waits for I/O. Multiprocessing uses two or more CPUs (or cores) that truly run jobs at the same instant.

?? Multiprogramming improves? | Disk speed | CPU utilisation* | Monitor size | Several jobs are kept in memory.
?? TLB is? | Disk cache | Cache for page translations* | Thread list | It speeds up logical to physical translation.
?? FIFO on 7,0,1,2,0,3,0,4 with 3 frames gives how many faults? | 6 | 7* | 8 | Only the second reference to 0 is a hit.

Q: Which topic links OS and DBMS interviews?
A: Both touch **concurrency**, **buffering**, and **I/O** — transactions vs file fsync, locks vs mutex.
T: Practice
