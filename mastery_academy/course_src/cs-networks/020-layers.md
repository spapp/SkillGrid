---
id: nw-layers
title: Layered models — OSI and TCP/IP
level: 1
minutes: 10
module: Part 2: Foundations
---
Networks use **layers** so each part can change without breaking everything — like floors in a hostel: electric, plumbing, rooms. "Explain the OSI model with functions of each layer" is a standard 10-mark question, and MCQs love "which layer does a router work at".

## OSI (7 layers) — names to recall

| # | Layer | PDU | Example |
|---|---|---|---|
| 7 | Application | Message | HTTP, DNS |
| 6 | Presentation | | TLS encryption |
| 5 | Session | | Login session |
| 4 | Transport | Segment | TCP, UDP |
| 3 | Network | Packet | IP, routers |
| 2 | Data link | Frame | MAC, switch |
| 1 | Physical | Bits | Cables, radio |

Memory aid, from layer 1 up: "**P**lease **D**o **N**ot **T**hrow **S**amosa **P**ieces **A**way".

## TCP/IP (4 layers) — practical stack

| TCP/IP | Maps roughly to |
|---|---|
| Application | OSI 5–7 |
| Transport | OSI 4 |
| Internet | OSI 3 |
| Link | OSI 1–2 |

**Encapsulation:** HTTP body → TCP segment → IP packet → Ethernet frame → bits.

## Encapsulation, step by step

Sending a 1000-byte form submission over wired Ethernet (minimum headers, no options):

| Layer adds | Bytes added | Unit size after |
|---|---|---|
| Application data | — | 1000 |
| TCP header | 20 | 1020 (segment) |
| IP header | 20 | 1040 (packet) |
| Ethernet header + trailer (CRC) | 14 + 4 | 1058 (frame) |

Overhead = 58 bytes out of 1058, about 5.5 %. At the receiver each layer strips its own header in reverse order (**decapsulation**).

```c
#include <stdio.h>
int main(void) {
  int data = 1000, tcp = 20, ip = 20, eth = 14 + 4;
  int frame = data + tcp + ip + eth;
  printf("frame %d bytes, overhead %.1f%%\n", frame, 100.0 * (frame - data) / frame);
  return 0;
}
```

```output
frame 1058 bytes, overhead 5.5%
```

## Who works at which layer

| Device or tool | Layer | Looks at |
|---|---|---|
| Hub, cable | 1 | Bits only |
| Switch | 2 | MAC addresses |
| Router | 3 | IP addresses |
| Browser, web server | 7 | HTTP messages |

> warn: Memorise **order** for MCQs; project work cares about **TCP/IP** names.

> tip: In a 10-mark answer, give each OSI layer three things: its main function, its PDU, and one protocol or device. A neat 7-row table like the one above scores well.

?? TCP segment lives at layer? | Network | Transport* | Physical | Transport handles end-to-end delivery.
?? Router works mainly at? | Data link | Network (IP)* | Application | It forwards packets using IP addresses.
?? 1000 bytes of data plus TCP (20), IP (20) and Ethernet (18) gives a frame of? | 1040 bytes | 1058 bytes* | 1000 bytes | 1000 + 20 + 20 + 18.

Q: Advantages of layering?
A: Modularity, easier troubleshooting (ping = network, curl = application), vendors can innovate per layer.
T: Layers
