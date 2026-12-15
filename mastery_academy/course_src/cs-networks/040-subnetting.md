---
id: nw-subnetting
title: Subnetting — hosts per network
level: 1
minutes: 13
module: Part 2: Foundations
---
**Subnetting** splits one network into smaller LANs — e.g. separate **CSE lab** and **library** Wi‑Fi. It is the most common CN numerical: "find the network, broadcast and host range" or "divide this /24 into N subnets". Learn the block-size method once and every variant becomes routine.

## CIDR quick idea

`/24` means **24 network bits**, **8 host bits** → \(2^8 - 2 = 254\) usable hosts (minus the network and broadcast addresses, which every ordinary IPv4 subnet reserves; /31 and /32 are special cases).

| Prefix | Mask (dotted) | Host bits | Block size | Usable hosts |
|---|---|---|---|---|
| /24 | 255.255.255.0 | 8 | 256 | 254 |
| /25 | 255.255.255.128 | 7 | 128 | 126 |
| /26 | 255.255.255.192 | 6 | 64 | 62 |
| /27 | 255.255.255.224 | 5 | 32 | 30 |
| /28 | 255.255.255.240 | 4 | 16 | 14 |

Block size = 256 − (last mask octet). For /26: 256 − 192 = 64.

## Worked example

Network `192.168.10.0/26`: block size 64 in the fourth octet (subnets .0, .64, .128, .192); this subnet is .0–.63, usable .1–.62 — **62** hosts.

All four /26 subnets of 192.168.10.0/24:

| Subnet | Network | First host | Last host | Broadcast |
|---|---|---|---|---|
| 1 | .0 | .1 | .62 | .63 |
| 2 | .64 | .65 | .126 | .127 |
| 3 | .128 | .129 | .190 | .191 |
| 4 | .192 | .193 | .254 | .255 |

Which subnet holds 192.168.10.100? 100 lies between 64 and 127, so subnet 2: network .64, broadcast .127.

```c
#include <stdio.h>
int main(void) {
  int prefix = 26;
  int block = 1 << (32 - prefix);
  for (int net = 0; net < 256; net += block)
    printf("192.168.10.%d  hosts .%d-.%d  bcast .%d\n", net, net + 1, net + block - 2, net + block - 1);
  printf("usable hosts per subnet %d\n", block - 2);
  return 0;
}
```

```output
192.168.10.0  hosts .1-.62  bcast .63
192.168.10.64  hosts .65-.126  bcast .127
192.168.10.128  hosts .129-.190  bcast .191
192.168.10.192  hosts .193-.254  bcast .255
usable hosts per subnet 62
```

## Worked example: six labs from one /24

Riverbend College has `192.168.20.0/24` and needs **6** lab subnets.

| Step | Working | Result |
|---|---|---|
| Bits to borrow | 2² = 4 is too few; 2³ = 8 ≥ 6 | borrow 3 bits |
| New prefix | 24 + 3 | /27 |
| Mask | 256 − 32 = 224 | 255.255.255.224 |
| Block size | 2⁵ | 32 |
| Usable hosts each | 32 − 2 | 30 |
| Subnets | .0, .32, .64, .96, .128, .160, .192, .224 | 8 (2 spare) |

If any lab needs more than 30 PCs, /27 is too small — check the host requirement too, not only the subnet count.

> warn: Some books exclude network+broadcast; always write **your formula** on the answer sheet.

> tip: Never convert the whole address to binary in the exam. Find the block size from the mask, list multiples of it in the interesting octet, and read off network and broadcast.

?? /26 leaves host bits? | 26 | 6* | 8 | 32 minus the prefix length.
?? Subnetting main benefit? | Faster CPU | Smaller broadcast domains* | No routers | It gives isolation and security too.
?? In 192.168.10.0/26, what is the broadcast address of the subnet containing .100? | 192.168.10.63 | 192.168.10.127* | 192.168.10.255 | 100 falls in the .64 block, which ends at .127.

Q: Why subtract 2 for usable hosts?
A: The all-zeros host address names the network and the all-ones host address is the broadcast; both are reserved in any subnet except /31 and /32.
T: Subnetting
