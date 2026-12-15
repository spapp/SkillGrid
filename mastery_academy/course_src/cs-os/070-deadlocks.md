---
id: os-deadlocks
title: Deadlock — conditions and avoidance
level: 2
minutes: 12
module: Part 3: Memory and coordination
---
**Deadlock** is a cycle of processes each **waiting** for a resource held by another — nothing moves (print queue + scanner in lab). Every OS paper has either "state the four necessary conditions" or a Banker's algorithm numerical, often both.

## Four necessary conditions (memorise)

| # | Condition |
|---|---|
| 1 | Mutual exclusion |
| 2 | Hold and wait |
| 3 | No preemption of resources |
| 4 | Circular wait |

Break **any one** to prevent deadlock.

| Condition to break | How (lab example) |
|---|---|
| Hold and wait | Ask for printer and scanner together, or release before asking again |
| No preemption | If the scanner is busy, give back the printer you hold |
| Circular wait | Number resources (printer = 1, scanner = 2); always request in increasing order |

## Resource allocation graph

Process → resource edge = waiting; resource → process = held. A **cycle** with only one instance per resource type ⇒ deadlock **exists**; with several instances per type, a cycle means deadlock is only **possible**.

## Strategies

| Approach | Example |
|---|---|
| Prevention | Order all mutex locks by id |
| Avoidance | Banker's algorithm (safe state) |
| Detection + recovery | Kill or preempt |
| Ignore | Some desktop OS (rare deadlock, user reboots) |

**Banker's idea (sketch):** before granting a request, simulate allocation and check if all processes can still **finish** with available + released resources — if yes, state is **safe**.

## Banker's worked example

A lab has **12 laptops**. Three project teams declare their maximum need.

| Team | Max | Allocated | Need = Max − Allocated |
|---|---|---|---|
| P0 | 10 | 5 | 5 |
| P1 | 4 | 2 | 2 |
| P2 | 9 | 2 | 7 |

Available = 12 − (5 + 2 + 2) = 3.

| Step | Pick a team with Need ≤ Available | Available after it finishes |
|---|---|---|
| 1 | P1 (needs 2, 3 free) | 3 + 2 = 5 |
| 2 | P0 (needs 5, 5 free) | 5 + 5 = 10 |
| 3 | P2 (needs 7, 10 free) | 10 + 2 = 12 |

Safe sequence ⟨P1, P0, P2⟩ exists, so the state is **safe**. If P2 now asks for 1 more laptop, pretend to grant it: Available = 2, P2's need = 6. P1 can still finish (2 ≤ 2, Available becomes 4), but then P0 needs 5 and P2 needs 6 — neither fits. Unsafe, so the request must wait.

```c
#include <stdio.h>

int safe(int n, int avail, const int alloc[], const int need[]) {
  int done[3] = {0, 0, 0}, finished = 0;
  while (finished < n) {
    int found = 0;
    for (int i = 0; i < n; i++) {
      if (!done[i] && need[i] <= avail) {
        printf("P%d ", i);
        avail += alloc[i];
        done[i] = 1;
        finished++;
        found = 1;
      }
    }
    if (!found) {
      printf("-> unsafe\n");
      return 0;
    }
  }
  printf("-> safe\n");
  return 1;
}

int main(void) {
  int alloc[] = {5, 2, 2}, need[] = {5, 2, 7};
  safe(3, 3, alloc, need);
  int alloc2[] = {5, 2, 3}, need2[] = {5, 2, 6};
  safe(3, 2, alloc2, need2);
  return 0;
}
```

```output
P1 P0 P2 -> safe
P1 -> unsafe
```

> warn: An **unsafe** state is not the same as a deadlock. It only means the OS can no longer guarantee that everyone finishes; Banker's refuses to enter it to stay on the safe side.

> note: Placement interviews may ask "deadlock vs starvation" — deadlock is circular wait forever; starvation is one thread never scheduled.

?? Circular wait means? | Round Robin queue | Cycle in wait-for graph* | CPU full | Each process waits for the next one.
?? Banker algorithm checks? | Shortest job | Safe sequence exists* | Page faults | It is an avoidance method.
?? Total 12, allocated 5, 2 and 2. How many laptops are available? | 9 | 3* | 12 | Available = 12 − 9.

Q: Can deadlock happen with one mutex and one thread?
A: Not the classic circular-wait kind, which needs at least two holders/waiters. But with a non-recursive mutex, one thread locking it twice blocks on itself forever (self-deadlock).
T: Deadlock
