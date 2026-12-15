---
id: os-mini-print-queue
title: Mini case — print spooler queue
level: 3
minutes: 12
module: Part 4: Storage and cases
---
Lab scenario: many students **submit** print jobs; **one printer**. OS uses a **spooler queue** — producer/consumer pattern with a bounded buffer. The night before record submission, thirty students hit "Print" together; this case shows how the OS keeps that orderly, and it is the classic "bounded-buffer problem" asked in exams.

## Roles

| Role | Behaviour |
|---|---|
| Student app (producer) | Adds job when queue not full |
| Spooler (consumer) | Prints when printer idle |
| Mutex | One thread updates queue length |

## The three semaphores

| Semaphore | Starts at | Counts |
|---|---|---|
| `empty` | N (queue size) | Free slots |
| `full` | 0 | Jobs waiting to print |
| `mutex` | 1 | Lets one thread touch the queue at a time |

Producer: `wait(empty); wait(mutex); add job; signal(mutex); signal(full);`
Consumer: `wait(full); wait(mutex); remove job; signal(mutex); signal(empty);`

## State sketch

| Queue length | Event | Action |
|---|---|---|
| 2 | New job | Enqueue if < max 5 |
| 5 | New job | Block producer (wait) |
| 1 | Print done | Dequeue, signal waiting producer |

## Simulating a busy evening (queue size 3)

The program replays a fixed list of events: `+` is a student submitting a job, `-` is the printer finishing one. A blocked job enters as soon as a slot frees.

```c
#include <stdio.h>

#define N 3

int main(void) {
  const char *events = "++++-+----";
  char queue[N], waiting[4];
  int head = 0, count = 0, nwait = 0, wait_head = 0;
  char next_job = 'A';

  for (int i = 0; events[i]; i++) {
    if (events[i] == '+') {
      char job = next_job++;
      if (count < N) {
        queue[(head + count) % N] = job;
        count++;
        printf("job %c queued (%d/%d)\n", job, count, N);
      } else {
        waiting[nwait++] = job;
        printf("job %c blocked: queue full\n", job);
      }
    } else {
      char done = queue[head];
      head = (head + 1) % N;
      count--;
      printf("printed %c\n", done);
      if (wait_head < nwait) {
        char job = waiting[wait_head++];
        queue[(head + count) % N] = job;
        count++;
        printf("job %c unblocked, queued (%d/%d)\n", job, count, N);
      }
    }
  }
  printf("queue empty: %s\n", count == 0 ? "yes" : "no");
  return 0;
}
```

```output
job A queued (1/3)
job B queued (2/3)
job C queued (3/3)
job D blocked: queue full
printed A
job D unblocked, queued (3/3)
job E blocked: queue full
printed B
job E unblocked, queued (3/3)
printed C
printed D
printed E
queue empty: yes
```

## Semaphore values for the first five events

| Event | empty | full | Note |
|---|---|---|---|
| start | 3 | 0 | |
| A added | 2 | 1 | |
| B added | 1 | 2 | |
| C added | 0 | 3 | |
| D tries | −1 | 3 | wait(empty) makes empty −1, so D blocks (1 waiting) |
| A printed | 0 | 3 | signal(empty) raises empty to 0 and wakes D, which takes the freed slot; full goes 3 → 2 (printer took A) → 3 (D's signal(full)) |

Jobs print in submission order A, B, C, D, E — the queue is first-in, first-out.

> warn: A common exam slip is swapping the order to `wait(mutex); wait(empty);` in the producer. If the queue is full, the producer sleeps while **holding** the mutex, the consumer can never get in to free a slot, and the system deadlocks.

> tip: Real spoolers also store the file on disk so the producer can exit before printing finishes — **async I/O**.

?? Bounded buffer when full? | Producer runs faster | Producer blocks* | Printer stops forever | This is back-pressure.
?? Consumer in spooler is? | Student | Print daemon* | CPU scheduler | It takes jobs from the queue.
?? With queue size 5, what are the starting values of empty and full? | 0 and 5 | 5 and 0* | 1 and 1 | All 5 slots are free and no jobs are waiting.

Q: How is this case related to semaphores?
A: Empty and full counts track slots; mutex protects queue structure — classic bounded-buffer problem.
T: Mini case
