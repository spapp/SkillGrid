---
id: os-processes-threads
title: Processes and threads
level: 1
minutes: 11
module: Part 2: Processes and CPU
---
A **process** has its own **address space** (code, data, stack, heap). A **thread** is a light unit inside the process sharing that space but with its own stack and program counter. "Process vs thread" is asked in nearly every OS viva, and "how many times does this print after three `fork()` calls" is a favourite MCQ.

## Canteen analogy

| Idea | Mapping |
|---|---|
| Kitchen = process | One menu (code), one pantry (heap) |
| Cooks = threads | Same pantry, different tasks |

## Process vs thread

| | Process | Thread |
|---|---|---|
| Memory | Own address space | Shares the process's address space |
| Creation cost | High (new page tables) | Low |
| Communication | Pipes, sockets, shared memory | Plain shared variables |
| One crashes | Others keep running | Can bring down the whole process |

## PCB (Process Control Block)

| Field | Stores |
|---|---|
| Process id (PID) | Identity |
| Program counter | Next instruction |
| CPU registers | Snapshot on context switch |
| Memory limits | Page tables / segments |

## fork gives a copy, not a share

`fork()` creates a child that is a copy of the parent. Changing `x` in the child does not change the parent's `x`.

```c
#include <stdio.h>
#include <sys/wait.h>
#include <unistd.h>

int main(void) {
  int x = 10;
  pid_t pid = fork();
  if (pid < 0)
    return 1;
  if (pid == 0) {
    x += 5;
    printf("child x=%d\n", x);
    return 0;
  }
  wait(NULL);
  printf("parent x=%d\n", x);
  return 0;
}
```

```output
child x=15
parent x=10
```

## Threads share the same variable

A thread changing a global is seen by `main`, because both live in one address space.

```c
#include <pthread.h>
#include <stdio.h>

int marks = 70;

void *add_grace(void *arg) {
  (void)arg;
  marks += 5;
  return NULL;
}

int main(void) {
  pthread_t t;
  pthread_create(&t, NULL, add_grace, NULL);
  pthread_join(t, NULL);
  printf("marks=%d\n", marks);
  return 0;
}
```

```output
marks=75
```

## Worked numerical: counting fork

Each `fork()` doubles the number of processes, so n calls in a row give 2ⁿ processes.

| fork calls | Processes after | New child processes |
|---|---|---|
| 1 | 2 | 1 |
| 2 | 4 | 3 |
| 3 | 8 | 7 |

So three `fork()` calls followed by one `printf("hi\n")` print "hi" **8** times.

Threads share **heap**; two threads updating the same `balance` variable without protection causes a **race**.

> warn: Students often say "the child continues from the start of main". It does not — the child starts right after the `fork()` call, with a copy of every variable at that moment, and `fork()` returns 0 to it.

> note: **Context switch** saves old PCB, loads new PCB — pure CPU overhead; too many threads can slow the system even on an M-series Mac.

?? Threads in one process share? | Separate heaps | Code and heap; own stacks* | Nothing | They share the same address space.
?? PCB is needed because? | Compiler rule | OS must resume process after interrupt* | Disk format | It stores the CPU state.
?? How many processes exist after 4 consecutive fork() calls (starting with 1)? | 4 | 8 | 16* | Each call doubles the count: 2 to the power 4.

Q: Why use threads instead of many processes for a web server?
A: Sharing memory for caches and config is cheaper than duplicating a whole process; sync must be correct.
T: Processes
