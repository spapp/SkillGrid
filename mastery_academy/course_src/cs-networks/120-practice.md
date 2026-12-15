---
id: nw-practice
title: Practice — 10 network drills
level: 3
minutes: 25
module: Part 5: Practice
---
Suitable for internal marks and campus-placement technical panels. These ten cover the questions that repeat most in CN papers; attempt each one on paper, then compare with the worked solutions.

## Problems

1. List OSI layers 1–4 with one protocol each.
2. Convert mask `/28` to dotted decimal and count usable hosts (class convention).
3. Draw TCP 3-way handshake with SYN, SYN-ACK, ACK.
4. Why is UDP used for DHCP/DNS queries but TCP for HTTP?
5. Difference between hub and switch (two lines).
6. What does ARP do on a LAN?
7. Explain default gateway with a hostel Wi‑Fi example.
8. HTTP 301 vs 302 in one line each.
9. Purpose of TTL in IP header.
10. Viva: circuit switching vs packet switching.

## Hints

| # | Hint |
|---|---|
| 1 | Bits, frames, packets, segments |
| 2 | 32-28=4 host bits → 14 usable |
| 3 | Number each arrow and name the flag on it |
| 4 | Small request, speed; HTTP needs reliability |
| 5 | Who receives a frame? |
| 6 | IP known, MAC unknown |
| 7 | Where does a packet go when the destination is not on your LAN? |
| 8 | Permanent vs temporary |
| 9 | What happens in a routing loop? |
| 10 | Packet = shared links, statistical multiplexing |

> warn: In problem 2, students write 16 hosts. 2⁴ = 16 addresses, but the network and broadcast addresses are reserved, so only 14 are usable.

> tip: For "difference between" questions, answer in a two-column table. It is faster to write and examiners can award marks point by point.

## Solutions

**1.**

| Layer | Name | Protocol / example |
|---|---|---|
| 1 | Physical | Ethernet cable signalling, Wi‑Fi radio |
| 2 | Data link | Ethernet (MAC), ARP is often placed here |
| 3 | Network | IP, ICMP |
| 4 | Transport | TCP, UDP |

**2.** /28 = 28 ones then 4 zeros. Last octet 11110000 = 128 + 64 + 32 + 16 = 240, so the mask is **255.255.255.240**. Host bits = 32 − 28 = 4; addresses = 2⁴ = 16; usable = 16 − 2 = **14**; block size 256 − 240 = 16.

```c
#include <stdio.h>
int main(void) {
  int prefix = 28;
  int h = 32 - prefix;
  unsigned mask = 0xFFFFFFFFu << h;
  printf("mask %u.%u.%u.%u\n", mask >> 24, (mask >> 16) & 255, (mask >> 8) & 255, mask & 255);
  printf("usable %d\n", (1 << h) - 2);
  return 0;
}
```

```output
mask 255.255.255.240
usable 14
```

**3.**

| Step | Direction | Flags | Meaning |
|---|---|---|---|
| 1 | Client → Server | SYN, seq = x | "I want to connect; my numbers start at x" |
| 2 | Server → Client | SYN + ACK, seq = y, ack = x + 1 | "Agreed; mine start at y" |
| 3 | Client → Server | ACK, ack = y + 1 | "Got it" — connection established |

**4.** A DHCP or DNS query is a single small request and reply; setting up a TCP connection (one extra round trip) would cost more than the data itself, and the client simply retries if the reply is lost. DHCP also runs before the client has an IP address, when a TCP connection is not possible. HTTP pages and files must arrive complete and in order, which TCP guarantees.

**5.** A hub (layer 1) repeats every incoming signal out of all ports, so all PCs share one collision domain. A switch (layer 2) learns MAC addresses and forwards each frame only to the port of its destination.

**6.** ARP finds the MAC address for a known IP on the same LAN: the sender broadcasts "who has 10.20.5.1?", the owner replies with its MAC, and the sender caches the pair.

**7.** Your phone on hostel Wi‑Fi is 192.168.1.24/24 with default gateway 192.168.1.1 (the hostel router). To reach the results site, which is not in 192.168.1.0/24, the phone sends the packet to the gateway, and the router forwards it towards the internet.

**8.** 301 Moved Permanently: the resource has a new URL for good, and browsers and search engines should update to it. 302 Found: a temporary redirect, so clients should keep using the original URL next time.

**9.** TTL (time to live) is decremented by 1 at each router; when it reaches 0 the packet is dropped and an ICMP "time exceeded" is sent back. This stops packets circling forever in a routing loop; traceroute uses it to discover each hop.

**10.**

| | Circuit switching | Packet switching |
|---|---|---|
| Path | Dedicated path reserved for the whole call | No reservation; packets share links |
| Resources | Wasted when silent | Used only when sending (statistical multiplexing) |
| Delay | Setup delay, then steady | No setup, but variable queuing delay |
| Example | Old landline telephone | The internet |

?? Packet switching shares? | One dedicated wire per call | Link among many flows* | Only Wi‑Fi | This is statistical multiplexing.
?? ARP maps? | IP to MAC on LAN* | MAC to URL | Port to process | It resolves layer 3 addresses to layer 2.
?? What is the dotted mask for /28? | 255.255.255.224 | 255.255.255.240* | 255.255.255.248 | The last octet 11110000 is 240.

Q: One network skill to practice on a laptop?
A: `ping` for reachability, browser devtools Network tab for HTTP — ties layers to real debugging.
T: Practice
