---
id: os-start-here
title: Start here — why OS matters
level: 1
minutes: 7
module: Part 1: Start here
---
An **operating system (OS)** sits between your **apps** and **hardware**. It runs multiple college lab programs at once, shares one RAM chip fairly, and hides disk details behind files. In the semester paper OS carries some of the most scoring numericals, and in placements it is one of the three core subjects (with DBMS and Networks).

## What you will study

| Part | Exam topics |
|---|---|
| CPU | Processes, threads, scheduling |
| Memory | Paging, virtual memory, page replacement |
| Coordination | Mutex, semaphore, deadlock |
| Storage | Files, directories, allocation |

## One morning on your laptop

You open VS Code, a browser with lecture slides, and a music player. Behind the scenes the OS:

- creates a **process** for each app and gives each its own memory;
- switches the CPU between them many times a second (**scheduling**);
- moves rarely used pages of memory to disk when RAM is short (**virtual memory**);
- makes sure two apps saving the same file do not corrupt it (**synchronization**);
- turns "save notes.txt" into blocks on the SSD (**file system**).

Each bullet is one part of this course.

## See OS on your Mac (free)

| Command | Shows |
|---|---|
| `uname -s` | Kernel family (Darwin on Mac) |
| `ps -ax` | Processes running |
| Activity Monitor | CPU % and memory per app |

```bash
uname -s
```

```output
Darwin
```

## How OS numericals are marked

| Question type | What earns the marks |
|---|---|
| CPU scheduling | Gantt chart + waiting and turnaround table + average |
| Page replacement | Frame table per reference + fault count |
| Deadlock (Banker's) | Need matrix + safe sequence steps |
| Paging | Page number and offset split + physical address |

> warn: A common mistake is writing only the final average (say "3.67 ms") with no Gantt chart. An unsupported number earns little, while a correct chart with a small arithmetic slip still earns most of the step marks.

> tip: OS questions mix **definitions** with **numericals** (average waiting time, page faults). Always show Gantt chart or frame table in the answer sheet.

?? OS is mainly? | A compiler | Resource manager between apps and hardware* | Only Windows | It is the kernel plus services and drivers.
?? Multiprogramming means? | One program only | Several programs in memory taking turns on CPU* | No disk | It improves CPU utilisation.
?? Which OS part decides which app gets the CPU next? | File system | Scheduler* | Device driver | The scheduler picks the next process from the ready queue.

Q: Why learn OS if you will write Flutter or PHP apps?
A: You still depend on processes, threads, files, and memory limits. Interviews ask paging and deadlocks even for web roles.
T: Start here
