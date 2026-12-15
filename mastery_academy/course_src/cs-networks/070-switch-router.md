---
id: nw-switch-router
title: Switches, hubs, and routers
level: 2
minutes: 11
module: Part 3: Transport and applications
---
**LAN** devices connect through **switches** (layer 2) and reach other networks via **routers** (layer 3). Exams ask you to count collision and broadcast domains in a diagram, and the lab network in your department is built from exactly these boxes.

## Device roles

| Device | Layer | Forwards using |
|---|---|---|
| Hub (legacy) | 1 | Broadcast — noisy |
| Switch | 2 | MAC address table |
| Router | 3 | IP routing table |

## MAC vs IP

| | MAC | IP |
|---|---|---|
| Scope | One LAN hop | End-to-end path |
| Changes | Fixed on NIC | Can change when you move Wi‑Fi |
| Size | 48 bits | 32 bits (IPv4) |

Switch learns: “port 3 has MAC aa:bb:…” by reading **source** MAC on incoming frames.

## Worked trace: how a switch learns

Three lab PCs: A on port 1, B on port 2, C on port 3. The MAC table starts empty.

| Frame | Learns | Destination known? | Action |
|---|---|---|---|
| A → B | A is on port 1 | No | Flood to ports 2, 3 |
| B → A | B is on port 2 | Yes (port 1) | Forward to port 1 only |
| C → A | C is on port 3 | Yes (port 1) | Forward to port 1 only |
| A → C | (already known) | Yes (port 3) | Forward to port 3 only |

```c
#include <stdio.h>

int table[26];

void frame(char src, int in_port, char dst) {
  table[src - 'A'] = in_port;
  int out = table[dst - 'A'];
  if (out)
    printf("%c->%c: forward to port %d\n", src, dst, out);
  else
    printf("%c->%c: flood (dest unknown)\n", src, dst);
}

int main(void) {
  frame('A', 1, 'B');
  frame('B', 2, 'A');
  frame('C', 3, 'A');
  frame('A', 1, 'C');
  return 0;
}
```

```output
A->B: flood (dest unknown)
B->A: forward to port 1
C->A: forward to port 1
A->C: forward to port 3
```

## Worked numerical: counting domains

Rule: every **switch port** is its own collision domain; every **router interface** is its own broadcast domain; a hub is one collision domain for all its ports.

| Network | Collision domains | Broadcast domains |
|---|---|---|
| 1 hub with 6 PCs | 1 | 1 |
| 1 switch with 6 PCs | 6 | 1 |
| Router with 2 interfaces, a 4-PC switch on each | 4 + 4 + 2 router-to-switch links = 10 | 2 |

## ARP in four steps

1. PC wants to send to 10.20.5.1 but knows only the IP.
2. It broadcasts "Who has 10.20.5.1?" to the whole LAN.
3. The owner replies by unicast with its MAC address.
4. The PC caches the IP → MAC pair and sends the frame.

> warn: A common mistake is saying "a switch separates broadcast domains". It does not — a broadcast frame still reaches every port. Only routers (or VLANs) split broadcast domains.

> note: Home **Wi‑Fi router** = access point + switch + router + NAT in one box.

?? Switch reduces? | IP addresses | Collisions in LAN by sending only to port* | HTTP latency | It is smarter than a hub.
?? Router connects? | Two PCs with cable only | Different IP networks* | Keyboards | It moves packets between subnets.
?? A 12-port switch with a PC on every port has how many broadcast domains? | 12 | 1* | 0 | A switch forwards broadcasts to all ports.

Q: Why both MAC and IP?
A: IP finds destination globally; MAC delivers on the local link hop — ARP maps IP→MAC on LAN.
T: Devices
