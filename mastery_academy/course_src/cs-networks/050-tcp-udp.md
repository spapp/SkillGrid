---
id: nw-tcp-udp
title: TCP vs UDP
level: 2
minutes: 12
module: Part 3: Transport and applications
---
**Transport** layer delivers data **end-to-end** using **port numbers** (80 for HTTP, 53 for DNS). "Compare TCP and UDP" and "draw the three-way handshake" are among the most asked CN questions in both semester papers and interviews; sequence-number numericals are the follow-up.

## Compare

| | TCP | UDP |
|---|---|---|
| Connection | Connection-oriented | Connectionless |
| Reliability | Ack, retransmit | Best effort |
| Order | In order | Not guaranteed |
| Overhead | Higher | Lower |
| Header size | 20–60 bytes | 8 bytes |
| Flow and congestion control | Yes | No |
| Examples | HTTP, SMTP | DNS queries, live class video (often) |

## Well-known ports

| Port | Protocol |
|---|---|
| 20/21 | FTP data / control |
| 22 | SSH |
| 25 | SMTP (mail) |
| 53 | DNS |
| 80 | HTTP |
| 443 | HTTPS |

## TCP handshake (3-way) — viva diagram

| Step | From | To | Flag |
|---|---|---|---|
| 1 | Client | Server | SYN |
| 2 | Server | Client | SYN-ACK |
| 3 | Client | Server | ACK |

Only after this does **HTTP** request flow (on same connection in HTTP/1.1).

## Worked example: sequence and acknowledgement numbers

Client's initial sequence number (ISN) is 1000, server's is 5000. A SYN uses up one sequence number. The client then sends two segments of 500 bytes each.

| Segment | From | seq | ack | Why |
|---|---|---|---|---|
| SYN | Client | 1000 | — | client ISN |
| SYN-ACK | Server | 5000 | 1001 | next byte expected after the SYN |
| ACK | Client | 1001 | 5001 | handshake done |
| Data, 500 B | Client | 1001 | 5001 | bytes 1001–1500 |
| ACK | Server | 5001 | 1501 | 1001 + 500 |
| Data, 500 B | Client | 1501 | 5001 | bytes 1501–2000 |
| ACK | Server | 5001 | 2001 | 1501 + 500 |

Rule: **ack = next byte the receiver expects** = seq + length.

```c
#include <stdio.h>
int main(void) {
  int seq = 1000 + 1;
  int lengths[] = {500, 500, 300};
  for (int i = 0; i < 3; i++) {
    printf("send seq %d len %d -> ack %d\n", seq, lengths[i], seq + lengths[i]);
    seq += lengths[i];
  }
  return 0;
}
```

```output
send seq 1001 len 500 -> ack 1501
send seq 1501 len 500 -> ack 2001
send seq 2001 len 300 -> ack 2301
```

## Closing a connection

TCP usually closes with four steps: FIN from one side, ACK, FIN from the other side, ACK — because each direction closes separately.

> warn: A common mistake is writing ack = seq + 1 for data segments. The "+1" applies only to SYN and FIN, which use one sequence number each; for data, add the number of bytes.

> tip: Say **UDP is fine when loss is acceptable** (streaming); **TCP when bytes must be correct** (fee payment JSON).

?? Port 80 usually? | DNS | HTTP* | FTP data | It is a well-known port.
?? TCP guarantees? | No delay | Reliable ordered byte stream* | Fixed path | Bandwidth is not guaranteed.
?? A segment has seq 3001 and carries 200 bytes. The receiver's ack is? | 3002 | 3201* | 3200 | The next byte expected is 3001 + 200.

Q: What is a socket?
A: (IP address, port, protocol) endpoint — programming API wraps TCP/UDP send/receive.
T: Transport
