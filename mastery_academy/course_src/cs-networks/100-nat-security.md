---
id: nw-nat-security
title: NAT, firewalls, and HTTPS
level: 3
minutes: 12
module: Part 4: Campus network case
---
Home and college networks hide many private IPs behind **NAT**. **Firewalls** filter traffic; **TLS** protects content. These three explain why 2,000 hostel students share a handful of public IPs, why the lab cannot reach an old telnet server, and why the fee portal shows a padlock — all common viva questions.

## NAT (Network Address Translation)

| Inside | Outside world sees |
|---|---|
| 192.168.1.10:5000 | ISP public IP : translated port |

Many devices share one public IP — saves IPv4 addresses.

## NAT table, worked

The hostel router's public IP is 203.0.113.7. Two students open the same results site (203.0.113.80, port 443).

| Private source | Public source after NAT | Destination |
|---|---|---|
| 192.168.1.10:5000 | 203.0.113.7:40001 | 203.0.113.80:443 |
| 192.168.1.22:5000 | 203.0.113.7:40002 | 203.0.113.80:443 |

Both students happened to pick port 5000, so NAT must give them **different public ports**. When a reply arrives at 203.0.113.7:40002, the router looks up the table and sends it to 192.168.1.22:5000. This port-based form is called **PAT** or NAT overload.

Rough capacity: port numbers are 16 bits, so one public IP has at most 65,536 ports, minus reserved ones — tens of thousands of simultaneous connections, not unlimited.

## Firewall rules (idea)

| Rule | Action |
|---|---|
| Allow outbound TCP 443 | Students browse HTTPS |
| Block inbound telnet 23 | Old insecure admin |

Rules are checked **top to bottom**; the first match decides, and a final "deny everything else" rule is common.

## TLS handwave

| Step | Purpose |
|---|---|
| Certificate | Server proves name |
| Key exchange | Shared secret |
| Symmetric encrypt | Fast data transfer |

## Symmetric vs asymmetric

| | Symmetric | Asymmetric |
|---|---|---|
| Keys | One shared secret key | Public key + private key |
| Speed | Fast | Slow |
| Used in TLS for | Bulk data (AES) | Key exchange and certificates |

## Toy cipher (not secure!)

A Caesar shift shows the idea of a shared key: both sides know "shift by 3".

```c
#include <stdio.h>

void shift(const char *in, char *out, int k) {
  int i = 0;
  for (; in[i]; i++)
    out[i] = (char)('A' + (in[i] - 'A' + k + 26) % 26);
  out[i] = '\0';
}

int main(void) {
  char enc[16], dec[16];
  shift("FEESPAID", enc, 3);
  shift(enc, dec, -3);
  printf("cipher %s, back to %s\n", enc, dec);
  return 0;
}
```

```output
cipher IHHVSDLG, back to FEESPAID
```

With only 25 possible keys, anyone can break this by trying them all. Real TLS uses AES with 128- or 256-bit keys, far beyond brute force.

> warn: **VPN** encrypts a tunnel; **HTTPS** encrypts one site — different use cases (whole device vs browser tab).

> tip: NAT is not a security feature by design, but it blocks unsolicited inbound connections as a side effect. Say "NAT saves addresses; the firewall enforces policy" in the viva.

?? NAT rewrites? | DNS names | IP addresses and ports* | MAC only | It happens at the router.
?? HTTPS protects? | CPU speed | Data on the wire from eavesdroppers* | Routing table | It gives confidentiality and integrity.
?? Why does NAT change the source port as well as the IP? | To speed up TCP | So replies to devices sharing one public IP reach the right device* | Because ports are encrypted | The public port is the key the router uses to look up the private address.

Q: Symmetric vs asymmetric crypto in TLS?
A: Asymmetric for safe key setup; symmetric (AES) for bulk data speed after handshake.
T: Security
