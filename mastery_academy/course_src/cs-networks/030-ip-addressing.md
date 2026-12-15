---
id: nw-ip-addressing
title: IPv4 addresses and classes (basics)
level: 1
minutes: 10
module: Part 2: Foundations
---
An **IPv4** address is **32 bits**, written as four decimals **0–255** — your hostel LAN might give `192.168.1.24`. Before you can subnet, you must convert between dotted decimal and binary quickly; that skill alone is worth several marks in every CN paper.

## Parts

| Term | Meaning |
|---|---|
| Network part | Identifies LAN/campus |
| Host part | Identifies one device |
| Subnet mask | Divides network vs host bits |

Example: `192.168.1.24` mask `255.255.255.0` → network `192.168.1.0`, host `.24`.

## Decimal to binary (worked)

Each octet is 8 bits with place values 128, 64, 32, 16, 8, 4, 2, 1.

| Octet | Breakdown | Binary |
|---|---|---|
| 192 | 128 + 64 | 11000000 |
| 168 | 128 + 32 + 8 | 10101000 |
| 1 | 1 | 00000001 |
| 24 | 16 + 8 | 00011000 |

The mask 255.255.255.0 is 24 ones followed by 8 zeros, which is why it is written `/24`.

## Classful addressing (still asked in exams)

| Class | First octet | Default mask | Use |
|---|---|---|---|
| A | 1–126 | /8 | Very large networks |
| B | 128–191 | /16 | Medium networks |
| C | 192–223 | /24 | Small networks |
| D | 224–239 | — | Multicast |
| E | 240–255 | — | Reserved / experimental |

127 is missing from class A because 127.x.x.x is the loopback block. Modern networks use **CIDR** (any prefix length), but the class table is still a standard question.

## Private ranges (RFC 1918)

| Range | Prefix |
|---|---|
| 10.0.0.0 – 10.255.255.255 | 10.0.0.0/8 |
| 172.16.0.0 – 172.31.255.255 | 172.16.0.0/12 |
| 192.168.0.0 – 192.168.255.255 | 192.168.0.0/16 |

## Special addresses (exam)

| Address | Use |
|---|---|
| 127.0.0.1 | Loopback (this machine) |
| 0.0.0.0 | “Any” / not configured |
| 255.255.255.255 | Limited broadcast |

```c
#include <stdio.h>
int main(void) {
  unsigned char o1 = 192, o2 = 168, o3 = 1, o4 = 24;
  unsigned int ip = (o1 << 24) | (o2 << 16) | (o3 << 8) | o4;
  unsigned int mask = 0xFFFFFF00;
  unsigned int net = ip & mask;
  printf("network %u.%u.%u.%u\n", (net >> 24) & 255, (net >> 16) & 255, (net >> 8) & 255, net & 255);
  return 0;
}
```

```output
network 192.168.1.0
```

The router does exactly this: a bitwise **AND** of address and mask gives the network address.

```c
#include <stdio.h>
void bits(unsigned v) {
  for (int i = 7; i >= 0; i--)
    putchar((v >> i) & 1 ? '1' : '0');
}
int main(void) {
  unsigned octets[] = {192, 168, 1, 24};
  for (int k = 0; k < 4; k++) {
    bits(octets[k]);
    putchar(k < 3 ? '.' : '\n');
  }
  return 0;
}
```

```output
11000000.10101000.00000001.00011000
```

> warn: A common mistake is calling 172.32.5.1 private. The private 172 block is only 172.16 to 172.31; 172.32 onward is public.

> note: **IPv6** uses 128 bits (hex groups). Syllabus still drills IPv4 subnetting first.

?? 255.255.255.0 has how many host bits typically? | 32 | 8* | 16 | It is a /24 network.
?? 127.0.0.1 is? | Broadcast | Loopback* | Router default | It is used for local testing.
?? 150.10.4.2 belongs to which class? | A | B* | C | The first octet 150 lies in 128–191.

Q: Public vs private IP?
A: Private ranges (10.x, 172.16–31.x, 192.168.x) used inside campus; NAT translates to public on ISP side.
T: IP addressing
