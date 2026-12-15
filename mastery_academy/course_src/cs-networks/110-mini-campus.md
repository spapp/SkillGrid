---
id: nw-mini-campus
title: Mini case — campus LAN to internet
level: 3
minutes: 13
module: Part 4: Campus network case
---
Trace one **assignment upload** from lab PC to cloud storage. This case ties every earlier lesson into one story, which is exactly how a 10-mark "explain with a diagram" question or an interviewer's "walk me through a request" question is framed.

## Path

| Hop | Device | Protocol highlight |
|---|---|---|
| 1 | Lab PC | HTTP POST over TCP |
| 2 | Switch | Ethernet frames by MAC |
| 3 | Department router | IP route to campus core |
| 4 | Campus firewall | Allow 443 outbound |
| 5 | ISP | BGP path to data centre |
| 6 | Server | TLS terminate, store file |

## The upload, step by step

1. The lab PC already has an IP from **DHCP** (10.20.5.44, gateway 10.20.5.1, DNS 10.20.0.53).
2. It asks the campus resolver for the storage site's IP (**DNS**, UDP 53).
3. The destination is outside 10.20.5.0/24, so the frame goes to the gateway's MAC (found with **ARP**).
4. Routers forward the packet hop by hop by **longest prefix match**, lowering **TTL** each time.
5. The campus edge **NAT**s 10.20.5.44 to the college's public IP and the **firewall** allows TCP 443.
6. **TCP** handshake, then **TLS**, then the **HTTP POST** carrying the file.
7. The server replies `201 Created` (or `200 OK`) and the browser shows "uploaded".

## Addressing sketch

| Location | IP type | Example |
|---|---|---|
| Lab PC | Private | 10.20.5.44 |
| Default gateway | Router LAN | 10.20.5.1 |
| DNS | Campus resolver | 10.20.0.53 |

## Bandwidth vs latency (vivas)

| Term | Student feels |
|---|---|
| Bandwidth (Mbps) | Large file download speed |
| Latency (ms RTT) | Video call lag |

```c
#include <stdio.h>
int main(void) {
  double size_mb = 40.0;
  double rate_mbps = 80.0;
  double seconds = (size_mb * 8.0) / rate_mbps;
  printf("download %.1f s\n", seconds);
  return 0;
}
```

```output
download 4.0 s
```

## Worked numerical: two kinds of delay for one packet

One 1500-byte packet crosses a 10 Mbps link to a data centre 2000 km away; signals travel at about 2 × 10⁸ m/s in fibre.

| Delay | Formula | Working | Result |
|---|---|---|---|
| Transmission | size in bits / bandwidth | 1500 × 8 / 10,000,000 s | 1.2 ms |
| Propagation | distance / speed | 2,000,000 m / 200,000,000 m/s | 10 ms |
| Total (ignoring queues) | sum | 1.2 + 10 | 11.2 ms |

```c
#include <stdio.h>
int main(void) {
  double bits = 1500 * 8.0, bw = 10e6;
  double dist = 2000e3, speed = 2e8;
  double tx = bits / bw * 1000, prop = dist / speed * 1000;
  printf("transmission %.1f ms, propagation %.1f ms, total %.1f ms\n", tx, prop, tx + prop);
  return 0;
}
```

```output
transmission 1.2 ms, propagation 10.0 ms, total 11.2 ms
```

A faster link shrinks only the transmission part; the 10 ms of distance stays. That is why buying more bandwidth does not fix video-call lag to a far-away server.

> warn: Do not mix up the two delays. Transmission delay depends on **packet size and bandwidth**; propagation delay depends on **distance and signal speed** and has nothing to do with bandwidth.

> tip: Draw this case in **90 seconds** in exams — layers + devices beats long prose.

?? Bottleneck at 80 Mbps for 40 MB file size math uses? | DNS | Size in bits / rate* | TTL | 40 × 8 / 80 seconds.
?? Private IP 10.x visible on internet? | Yes directly | No — NAT at edge* | Only on Wi‑Fi | It is an RFC 1918 private range.
?? Upgrading the link from 10 Mbps to 100 Mbps changes which delay? | Propagation | Transmission* | Both equally | Propagation depends only on distance and signal speed.

Q: Where would you troubleshoot “site works on phone data but not college Wi‑Fi”?
A: DNS, proxy, firewall blocking port, or captive portal — compare paths.
T: Mini case
