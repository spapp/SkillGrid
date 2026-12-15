---
id: nw-routing
title: Routing tables and default gateway
level: 2
minutes: 12
module: Part 3: Transport and applications
---
A **router** chooses the **next hop** toward destination IP using a **routing table**. Exams ask "which route matches this address" (longest prefix match) and "find shortest paths with Dijkstra"; in the lab, a wrong default gateway is why a PC reaches the printer but not the internet.

## Sample table (concept)

| Destination | Next hop | Interface |
|---|---|---|
| 192.168.1.0/24 | direct | Wi‑Fi |
| 0.0.0.0/0 | 192.168.1.1 | Wi‑Fi |

`0.0.0.0/0` is **default gateway** — traffic to internet goes to your router.

## Longest prefix match (worked)

When several entries match, the router picks the one with the **longest** prefix (the most specific).

| Destination | Next hop |
|---|---|
| 10.0.0.0/8 | R1 |
| 10.20.0.0/16 | R2 |
| 10.20.5.0/24 | R3 |
| 0.0.0.0/0 | ISP |

| Packet to | Matching entries | Chosen |
|---|---|---|
| 10.20.5.44 | /8, /16, /24, /0 | R3 (/24) |
| 10.20.9.1 | /8, /16, /0 | R2 (/16) |
| 10.99.1.1 | /8, /0 | R1 (/8) |
| 203.0.113.5 | /0 only | ISP |

```c
#include <stdio.h>

unsigned ip(unsigned a, unsigned b, unsigned c, unsigned d) {
  return (a << 24) | (b << 16) | (c << 8) | d;
}

int main(void) {
  unsigned net[] = {ip(10, 0, 0, 0), ip(10, 20, 0, 0), ip(10, 20, 5, 0), 0};
  int len[] = {8, 16, 24, 0};
  const char *hop[] = {"R1", "R2", "R3", "ISP"};
  unsigned dst[] = {ip(10, 20, 5, 44), ip(10, 20, 9, 1), ip(10, 99, 1, 1), ip(203, 0, 113, 5)};
  for (int d = 0; d < 4; d++) {
    int best = -1;
    for (int r = 0; r < 4; r++) {
      unsigned mask = len[r] ? 0xFFFFFFFFu << (32 - len[r]) : 0;
      if ((dst[d] & mask) == net[r] && (best < 0 || len[r] > len[best]))
        best = r;
    }
    printf("packet %d -> %s\n", d + 1, hop[best]);
  }
  return 0;
}
```

```output
packet 1 -> R3
packet 2 -> R2
packet 3 -> R1
packet 4 -> ISP
```

## Distance vector vs link state (one line each)

| Algorithm family | Idea |
|---|---|
| Distance vector (RIP) | Share whole table to neighbours — count hops |
| Link state (OSPF) | Map of topology — Dijkstra shortest path |

## Dijkstra on a tiny campus (worked)

Links with costs: A–B 4, A–C 1, C–B 2, B–D 5, C–D 8. Find shortest paths from A.

| Step | Fixed node | dist B | dist C | dist D |
|---|---|---|---|---|
| start | A (0) | 4 | 1 | ∞ |
| 1 | C (1) | min(4, 1+2) = 3 | 1 | 1+8 = 9 |
| 2 | B (3) | 3 | 1 | min(9, 3+5) = 8 |
| 3 | D (8) | 3 | 1 | 8 |

Shortest path A → D costs 8 via A–C–B–D, even though A–C–D has fewer hops.

**TTL** field in IP drops loops — decremented each hop.

> warn: **ICMP** “time exceeded” is how `traceroute` learns hops — mention in viva if asked about tools.

> tip: In Dijkstra questions, keep one row per step and circle the node you fix in that row. Examiners look for the "min(old, new)" updates, so write them out.

?? Default route sends unknown IPs to? | DNS | Gateway router* | Switch | That is the 0.0.0.0/0 entry.
?? TTL purpose? | Encrypt | Prevent infinite loop* | Speed up TCP | The packet is dropped when TTL reaches 0.
?? Routes 10.0.0.0/8 and 10.20.0.0/16 both match 10.20.9.1. Which is used? | 10.0.0.0/8 | 10.20.0.0/16* | Both alternately | The longest (most specific) prefix wins.

Q: Static vs dynamic routing?
A: Static = admin enters routes; dynamic = protocols (OSPF, BGP) learn changes — campus edge uses BGP to ISP.
T: Routing
