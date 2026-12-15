---
id: os-synchronization
title: Critical section, mutex, semaphore
level: 2
minutes: 12
module: Part 3: Memory and coordination
---
When two threads update **shared** data (seat count, fee balance), you need **synchronization** so updates are not lost. Exams ask for the three requirements of a critical-section solution and for semaphore traces; interviews ask "what is a race condition and how do you fix it".

## Critical section problem

Only one thread at a time may execute the part that reads-modifies-writes shared state.

| Tool | Idea | Typical use |
|---|---|---|
| Mutex | Lock / unlock binary | Protect one variable |
| Semaphore | Integer count with wait/signal | N identical resources (N study rooms) |
| Monitor | Mutex + condition variables | Higher-level lang construct |

## Requirements (viva)

| Requirement | Meaning |
|---|---|
| Mutual exclusion | No overlap in critical section |
| Progress | Someone enters if section free |
| Bounded waiting | No starvation forever |

## How a race loses an update (worked trace)

`count++` looks like one step but the CPU does three: load, add, store. Start with `count = 5`; two threads each add 1, so the right answer is 7.

| Step | Thread A | Thread B | count in memory |
|---|---|---|---|
| 1 | load count → 5 | | 5 |
| 2 | | load count → 5 | 5 |
| 3 | add → 6 | | 5 |
| 4 | | add → 6 | 5 |
| 5 | store 6 | | 6 |
| 6 | | store 6 | 6 |

Final value 6, not 7: one increment is lost.

## Fixing it with a mutex

Two threads each add 1,00,000 attendance marks to a shared counter. With the lock around `count++`, the total is always exactly 2,00,000.

```c
#include <pthread.h>
#include <stdio.h>

long count = 0;
pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;

void *mark(void *arg) {
  (void)arg;
  for (int i = 0; i < 100000; i++) {
    pthread_mutex_lock(&lock);
    count++;
    pthread_mutex_unlock(&lock);
  }
  return NULL;
}

int main(void) {
  pthread_t a, b;
  pthread_create(&a, NULL, mark, NULL);
  pthread_create(&b, NULL, mark, NULL);
  pthread_join(a, NULL);
  pthread_join(b, NULL);
  printf("count = %ld\n", count);
  return 0;
}
```

```output
count = 200000
```

Remove the two lock/unlock lines and run it a few times: you will usually see totals below 2,00,000, and a different one each run.

## Semaphore trace: 3 study rooms, 4 students

Semaphore S starts at 3. `wait(S)`: decrement; if S becomes negative, block. `signal(S)`: increment; if anyone is blocked, wake one.

| Event | S after | Result |
|---|---|---|
| Anita wait | 2 | gets a room |
| Rohan wait | 1 | gets a room |
| Meera wait | 0 | gets a room |
| Kiran wait | −1 | blocks (1 waiting) |
| Anita signal | 0 | Kiran wakes and gets Anita's room |

A negative value tells you how many are waiting.

> warn: **Busy waiting** (spin lock) wastes CPU — use blocking locks in apps, understand spins for kernel/interview theory.

> tip: Keep the critical section as small as possible: lock, change the shared variable, unlock. Doing slow work such as printing or file I/O while holding the lock makes every other thread wait.

?? Mutex ensures? | Faster disk | One thread in critical section* | No deadlock | This is mutual exclusion.
?? Semaphore count 3 means? | 3 mutexes | Up to 3 holders of a resource* | 3 CPUs | It is a counting semaphore.
?? A counting semaphore has value −2. What does that mean? | 2 resources are free | 2 threads are blocked waiting* | It is an error | In this classic definition, a negative value counts the waiting threads.

Q: What is a race condition?
A: Outcome depends on interleaving of threads without proper sync — e.g. two withdrawals both read balance 100 and both write 50.
T: Synchronization
