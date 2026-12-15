---
id: os-process-states
title: Process states and scheduling queue
level: 1
minutes: 9
module: Part 2: Processes and CPU
---
A process moves between **states** as it competes for the CPU and waits for disk or network. The state diagram is a guaranteed 5-mark question, and the same ideas explain why your browser tab "freezes" while a big download saves to disk.

## Five-state model (exam diagram)

| State | Meaning |
|---|---|
| New | Created, not admitted yet |
| Ready | Can run, waiting for CPU |
| Running | On a core now |
| Waiting / Blocked | Waiting for I/O or event |
| Terminated | Finished |

```
New → Ready ⇄ Running → Terminated
         ↑        ↓
         └ Waiting ┘
```

When **Running** issues disk read → **Waiting**. When disk finishes → **Ready** (not Running) because another process may hold the CPU.

## Every arrow and its cause

| Transition | Caused by |
|---|---|
| New → Ready | OS admits the process (memory and PCB ready) |
| Ready → Running | Scheduler dispatches it |
| Running → Ready | Time quantum over, or higher-priority process arrives (preemption) |
| Running → Waiting | Process asks for I/O or waits for an event |
| Waiting → Ready | I/O completes (interrupt) |
| Running → Terminated | Process calls exit or is killed |

## Worked trace: one lab program

A program reads a marks file, computes the average, and prints it. Time quantum = 4 ms.

| Time (ms) | Event | State after |
|---|---|---|
| 0 | Program launched | New |
| 1 | Admitted | Ready |
| 2 | Dispatched | Running |
| 3 | Calls `read` on the marks file | Waiting |
| 9 | Disk interrupt: data arrived | Ready |
| 10 | Dispatched again | Running |
| 14 | Quantum (4 ms) used up | Ready |
| 15 | Dispatched | Running |
| 16 | Calls exit | Terminated |

Note that at 9 ms the process does **not** jump straight to Running — it goes back to the Ready queue first.

## Dispatcher vs scheduler

| Role | Job |
|---|---|
| Long-term scheduler | Admits New → Ready (controls how many jobs are in memory) |
| Short-term scheduler | Picks Ready → Running |
| Dispatcher | Actually switches context |

> warn: Students confuse **Ready** and **Waiting**. Waiting means blocked on I/O; Ready means runnable but not scheduled.

> tip: In the exam diagram, label every arrow with its cause (as in the transition table). Unlabelled arrows often lose half the marks.

?? After I/O completes process goes to? | Running directly | Ready queue* | New | The CPU may be busy with another process.
?? Terminated process still uses? | CPU | No CPU; resources reclaimed* | Kernel forever | Its PCB is cleaned up later.
?? A running process's time quantum expires. It moves to? | Waiting | Ready* | Terminated | It can still run; it just lost its turn.

Q: What causes a context switch besides time quantum?
A: I/O block, higher-priority process becoming ready, interrupt handling.
T: Process states
