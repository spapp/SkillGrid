---
id: nw-error-congestion
title: Errors, checksums, and congestion
level: 2
minutes: 13
module: Part 3: Transport and applications
---
Bits flip on noisy links; networks detect errors and **TCP** also recovers from loss. A CRC division and a congestion-window trace are two of the most common CN numericals, and both explain why a video call on crowded hostel Wi‑Fi stutters instead of simply failing.

## Link-layer error detection

| Technique | Idea | Detects |
|---|---|---|
| Parity | Count of 1-bits even/odd | Any odd number of flipped bits |
| Checksum | Add data words, send the complement | Many errors; used in IP, TCP, UDP headers |
| CRC | Polynomial remainder — strong | All burst errors no longer than the generator degree; used in Ethernet |

## Simple even parity (teaching)

```c
#include <stdio.h>
int main(void) {
  unsigned char data = 0b10110010;
  int ones = 0;
  for (int i = 0; i < 8; i++)
    if ((data >> i) & 1)
      ones++;
  int parity = ones % 2;
  printf("parity bit %d\n", parity);
  return 0;
}
```

```output
parity bit 0
```

The data has four 1s, already even, so the parity bit is 0. If two bits flip, the count stays even and parity misses the error.

## CRC worked example

Data `1101011011`, generator `10011` (degree 4, so append four 0s). Divide using XOR (no carries):

| Step | Working |
|---|---|
| 1 | Message with zeros: 11010110110000 |
| 2 | Long-divide by 10011, XOR at each step where the leading bit is 1 |
| 3 | Remainder (4 bits) = 1110 |
| 4 | Transmit data + remainder: 11010110111110 |

The receiver divides the received 14 bits by 10011; a remainder of 0000 means no error was detected.

```c
#include <stdio.h>
#include <string.h>

int main(void) {
  char msg[32] = "1101011011";
  const char *gen = "10011";
  int g = (int)strlen(gen), n = (int)strlen(msg);
  for (int i = 0; i < g - 1; i++)
    msg[n + i] = '0';
  msg[n + g - 1] = '\0';
  char work[32];
  strcpy(work, msg);
  for (int i = 0; i < n; i++)
    if (work[i] == '1')
      for (int j = 0; j < g; j++)
        work[i + j] = (work[i + j] == gen[j]) ? '0' : '1';
  printf("remainder %s\n", work + n);
  printf("sent %.*s%s\n", n, msg, work + n);
  return 0;
}
```

```output
remainder 1110
sent 11010110111110
```

## Congestion

When routers overflow queues, packets **drop**. TCP backs off (**congestion window**) — UDP does not unless app handles it.

| Signal | Who reacts |
|---|---|
| Packet loss | TCP retransmit |
| ECN bit | TCP slows (if enabled) |

## Congestion window trace (worked)

Window in segments (MSS), threshold starts at 8. **Slow start** doubles each RTT until the threshold, then **congestion avoidance** adds 1 per RTT. A loss at window 12 halves the threshold to 6.

| RTT | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 (after loss) |
|---|---|---|---|---|---|---|---|---|---|
| cwnd | 1 | 2 | 4 | 8 | 9 | 10 | 11 | 12 | Tahoe: 1, Reno (3 dup ACKs): 6 |
| Phase | slow start | slow start | slow start | reaches threshold | linear | linear | linear | loss here | new threshold 6 |

> warn: Students often keep doubling after the threshold. Once cwnd reaches ssthresh, growth becomes **linear** (+1 per RTT) — that is the "additive increase" in AIMD.

> tip: Distinguish **flow control** (receiver buffer) vs **congestion control** (network capacity).

?? CRC mainly detects? | Routing loops | Bit errors* | DNS typos | It sits in the frame trailer.
?? TCP on congestion? | Drops app | Reduces send rate* | Uses UDP | AIMD and modern variants back off.
?? With generator 10011, how many 0s are appended before dividing? | 5 | 4* | 1 | Append as many zeros as the generator's degree, which is length minus 1.

Q: Why checksum at multiple layers?
A: Each layer protects its header+payload scope; only what that layer processes.
T: Reliability
