---
id: os-os-role
title: Kernel, user mode, and system calls
level: 1
minutes: 9
module: Part 2: Processes and CPU
---
The **kernel** runs in **privileged mode**: it can touch hardware timers, MMU, and disks. Your **C program** runs in **user mode** and must ask via a **system call** (e.g. `read`, `write`, `fork` on Unix). "What is a system call? Give examples" is a near-certain short question, and it explains why a buggy lab program crashes alone instead of taking the whole computer down.

## Layers (simple view)

| Layer | Example on Mac |
|---|---|
| Application | Browser, VS Code |
| OS libraries | libc `printf` → `write` |
| Kernel | Schedules processes, maps memory |
| Hardware | CPU, RAM, SSD |

## What the OS must manage

| Resource | Problem without OS |
|---|---|
| CPU | One app monopolises cores |
| Memory | Apps overwrite each other |
| I/O | Chaos on shared printer |

## What happens in one system call (step by step)

1. Your program calls a library function, e.g. `write(1, msg, len)`.
2. The library puts the system-call number and arguments in registers.
3. A special **trap** instruction switches the CPU from user mode to kernel mode.
4. The kernel checks the arguments (is this memory really yours?) and does the work.
5. The kernel puts the result in a register and returns to user mode.
6. Your program continues with the return value (bytes written, or −1 on error).

## System call categories (exam table)

| Category | Unix examples |
|---|---|
| Process control | `fork`, `exec`, `exit`, `wait` |
| File management | `open`, `read`, `write`, `close` |
| Device management | `ioctl`, `read`, `write` |
| Information | `getpid`, `time` |
| Communication | `pipe`, `socket`, `shmget` |

## Calling the kernel directly

`printf` buffers text inside libc and eventually calls `write`. Here we skip `printf` and call `write` ourselves; file descriptor 1 is standard output.

```c
#include <stdio.h>
#include <string.h>
#include <unistd.h>

int main(void) {
  const char *msg = "fee receipt printed\n";
  ssize_t n = write(1, msg, strlen(msg));
  if (n < 0)
    return 1;
  printf("write returned %zd bytes\n", n);
  return 0;
}
```

```output
fee receipt printed
write returned 20 bytes
```

Count it: "fee receipt printed" is 19 characters plus the newline = 20 bytes.

> warn: **Microkernel vs monolithic** appears in theory papers. Mac/iOS use hybrid XNU; Linux is mostly monolithic — know the trade-off (speed vs isolation), not phone trivia.

> note: Viva line: "a system call is the only controlled door from user mode into kernel mode; the trap switches the mode bit, and the return switches it back."

?? User-mode program cannot? | Call printf | Access raw disk without kernel* | Use variables | It needs a system call or an API that makes one.
?? System call is? | A C macro | Request from user to kernel* | A virus | It is a controlled entry to privileged code.
?? Which of these is a process-control system call? | read | fork* | open | fork creates a new process; read and open work on files.

Q: Difference between program and process?
A: A program is the file on disk; a **process** is that program **running** with its own memory, registers, and state.
T: OS role
