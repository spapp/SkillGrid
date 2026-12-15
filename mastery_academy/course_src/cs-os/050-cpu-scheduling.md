---
id: os-cpu-scheduling
title: CPU scheduling — FCFS, SJF, Round Robin
level: 2
minutes: 14
module: Part 2: Processes and CPU
---
**Scheduling** picks which **Ready** process runs. Exams ask for **Gantt chart**, **waiting time**, **turnaround time**, and **average** waiting time. This is the single most repeated OS numerical; below, the **same three processes** are solved with all three policies so you can compare.

## Formulas (write these first in the answer)

| Term | Formula |
|---|---|
| Completion time (CT) | When the process finishes, read from the Gantt chart |
| Turnaround time (TAT) | CT − arrival time |
| Waiting time (WT) | TAT − burst time |

## Three arrivals (FCFS)

Burst times ms: P1=4, P2=3, P3=2 (all arrive at 0).

| Process | Burst | Waiting | Turnaround |
|---|---|---|---|
| P1 | 4 | 0 | 4 |
| P2 | 3 | 4 | 7 |
| P3 | 2 | 7 | 9 |

**Gantt (FCFS):** `| P1(4) | P2(3) | P3(2) |` → average waiting \((0+4+7)/3 = 3.67\) ms; average turnaround (4+7+9)/3 = 6.67 ms.

## Same processes, SJF (non-preemptive)

Shortest burst first: P3 (2), then P2 (3), then P1 (4).

| Gantt slot | 0–2 | 2–5 | 5–9 |
|---|---|---|---|
| Runs | P3 | P2 | P1 |

| Process | CT | TAT | WT |
|---|---|---|---|
| P1 | 9 | 9 | 5 |
| P2 | 5 | 5 | 2 |
| P3 | 2 | 2 | 0 |

Average WT = (5+2+0)/3 = 2.33 ms; average TAT = (9+5+2)/3 = 5.33 ms.

## Same processes, Round Robin (q = 2 ms)

**Round Robin** with quantum **q**: each process gets at most q ms per turn, then goes to back of Ready queue — fair for lab terminals.

| Gantt slot | 0–2 | 2–4 | 4–6 | 6–8 | 8–9 |
|---|---|---|---|---|---|
| Runs | P1 | P2 | P3 | P1 | P2 |
| Remaining after | P1: 2 | P2: 1 | P3: 0 done | P1: 0 done | P2: 0 done |

| Process | CT | TAT | WT |
|---|---|---|---|
| P1 | 8 | 8 | 4 |
| P2 | 9 | 9 | 6 |
| P3 | 6 | 6 | 4 |

Average WT = (4+6+4)/3 = 4.67 ms; average TAT = (8+9+6)/3 = 7.67 ms.

## Check all three with one program

```c
#include <stdio.h>

int main(void) {
  int burst[] = {4, 3, 2};
  int n = 3;
  int ct[3], rem[3], done = 0, t = 0, q = 2;
  double w;

  w = 0; t = 0;
  for (int i = 0; i < n; i++) { w += t; t += burst[i]; }
  printf("FCFS avg wait %.2f\n", w / n);

  int order[] = {2, 1, 0};
  w = 0; t = 0;
  for (int k = 0; k < n; k++) { w += t; t += burst[order[k]]; }
  printf("SJF  avg wait %.2f\n", w / n);

  for (int i = 0; i < n; i++) rem[i] = burst[i];
  t = 0;
  while (done < n) {
    for (int i = 0; i < n; i++) {
      if (rem[i] == 0) continue;
      int run = rem[i] < q ? rem[i] : q;
      t += run;
      rem[i] -= run;
      if (rem[i] == 0) { ct[i] = t; done++; }
    }
  }
  w = 0;
  for (int i = 0; i < n; i++) w += ct[i] - burst[i];
  printf("RR   avg wait %.2f\n", w / n);
  return 0;
}
```

```output
FCFS avg wait 3.67
SJF  avg wait 2.33
RR   avg wait 4.67
```

| Policy | Good when | Bad when |
|---|---|---|
| FCFS | Simple batch | Long job blocks short jobs |
| SJF (non-preemptive) | Minimises average wait on paper | Needs future burst knowledge |
| Round Robin | Time-sharing | Higher context switches |

> warn: When processes arrive at different times, students forget to subtract the arrival time. TAT = CT − **arrival**, not just CT. All arrivals here are 0, so CT equals TAT only in this example.

> tip: For RR, redraw Gantt every quantum; carry **remaining burst** in a small table.

?? FCFS average waiting 0,4,7 bursts 4,3,2 is? | 3.00 | 3.67* | 7.00 | (0 + 4 + 7) / 3 = 11 / 3.
?? Round Robin needs? | No ready queue | Time quantum q* | Only one CPU | The running process is preempted after q.
?? For bursts 4, 3, 2 all arriving at 0, which policy gives the lowest average waiting time? | FCFS | SJF* | Round Robin with q = 2 | SJF gives 2.33 ms against 3.67 and 4.67.

Q: Convoy effect?
A: Many short processes stuck behind one long CPU-bound job under FCFS — CPU looks busy but response time suffers.
T: Scheduling
