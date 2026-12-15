---
id: nw-start-here
title: Start here — networks around you
level: 1
minutes: 7
module: Part 1: Start here
---
Every **Wi‑Fi login**, **UPI payment**, and **online class** uses a **computer network**. This course matches semester **CN** units: layers, IP, TCP/UDP, HTTP, routing — without employer-specific jargon. CN numericals (subnetting, transfer time, CRC) are reliable marks, and the "what happens when you type a URL" question appears in almost every campus interview.

## What you will cover

| Part | Topics |
|---|---|
| Foundations | OSI/TCP model, links, switches |
| Internet | IP, subnetting, TCP, UDP |
| Applications | HTTP, DNS, sockets idea |
| Advanced | Routing, NAT, basics of security |

## One click, many protocols

When you open the results page of Riverbend College on hostel Wi‑Fi:

- **Wi‑Fi (802.11)** carries radio frames from your phone to the access point.
- **DHCP** gave your phone its IP address when it joined.
- **DNS** turns the site name into an IP address.
- **TCP** sets up a reliable connection to the server.
- **TLS** encrypts it, and **HTTP** asks for the page.

Each of those is a later lesson.

## Observe on your Mac (no coding required)

| Action | Teaches |
|---|---|
| Toggle Wi‑Fi off/on | Link up/down |
| Open a college site in browser | HTTP over TCP |
| System Settings → Network | IP address on LAN |

## Your first CN numerical: bits vs bytes

Internet plans are sold in **megabits** per second (Mbps); files are measured in **megabytes** (MB). 1 byte = 8 bits.

| Step | Working | Result |
|---|---|---|
| File size | 250 MB lecture video | 250 MB |
| Convert to bits | 250 × 8 | 2000 Mb |
| Divide by speed | 2000 / 50 Mbps | 40 s |

```c
#include <stdio.h>
int main(void) {
  double size_mb = 250.0, speed_mbps = 50.0;
  double megabits = size_mb * 8.0;
  printf("%.0f Mb at %.0f Mbps = %.0f s\n", megabits, speed_mbps, megabits / speed_mbps);
  return 0;
}
```

```output
2000 Mb at 50 Mbps = 40 s
```

This ignores protocol overhead and other users, so real downloads take a little longer.

> warn: The most common slip in CN numericals is mixing **MB** (megabytes) and **Mb** (megabits). Forgetting the × 8 makes your answer 8 times too small.

> tip: Draw a **box diagram** in exams: phone → Wi‑Fi → router → ISP → server. Label **protocol** at each arrow when asked.

?? Computer network connects? | Only printers | Devices that exchange data* | Only phones | Shared links plus agreed rules.
?? Protocol means? | Cable colour | Rules for message format and order* | Wi‑Fi password | Both sides must agree on them.
?? How long does a 100 MB file take at 20 Mbps (ignoring overhead)? | 5 s | 40 s* | 2000 s | 100 × 8 = 800 Mb, and 800 / 20 = 40 s.

Q: Why study networks before cloud or DevOps?
A: Every API call is packets, DNS, TLS, and timeouts — interviews still ask OSI and TCP handshake.
T: Start here
