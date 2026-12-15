---
id: nw-http-dns
title: HTTP and DNS
level: 2
minutes: 12
module: Part 3: Transport and applications
---
**DNS** translates `college.ac.in` → IP. **HTTP** fetches web pages and APIs. "What happens when you type a URL and press Enter?" is the single most common networking interview question, and it is answered with exactly these two protocols plus TCP.

## DNS steps (simplified)

| Step | Who answers |
|---|---|
| 1 | Browser cache |
| 2 | OS resolver |
| 3 | Recursive resolver (ISP/college) |
| 4 | Root → TLD → authoritative |

## DNS record types

| Record | Maps | Example use |
|---|---|---|
| A | Name → IPv4 address | results.college.ac.in → 203.0.113.10 |
| AAAA | Name → IPv6 address | same name over IPv6 |
| CNAME | Name → another name (alias) | www → results.college.ac.in |
| MX | Domain → mail server | where college email is delivered |
| NS | Domain → its name servers | who is authoritative |

## HTTP request/response

| Method | Use |
|---|---|
| GET | Read page or API |
| POST | Submit form / create |
| PUT/PATCH | Update |
| DELETE | Remove |

| Status | Meaning |
|---|---|
| 200 | OK |
| 301/302 | Redirect |
| 404 | Not found |
| 500 | Server error |

An HTTP/1.1 request is plain text: a request line, headers, a blank line, then an optional body. The status line of the reply looks like this:

```bash
printf '%s\n' 'GET /results?roll=101 HTTP/1.1' 'Host: college.ac.in' '' 'HTTP/1.1 200 OK'
```

```output
GET /results?roll=101 HTTP/1.1
Host: college.ac.in

HTTP/1.1 200 OK
```

Real browser adds TLS on port **443** (`https://`).

## Typing a URL, step by step

1. Browser parses `https://college.ac.in/results`.
2. **DNS** lookup gives the server's IP (cache first, then resolvers).
3. **TCP** three-way handshake to port 443.
4. **TLS** handshake: certificate check, session keys.
5. Browser sends `GET /results` with a `Host` header.
6. Server replies `200 OK` with HTML; the browser then fetches CSS, JS and images, often on the same connection.
7. Browser renders the page.

## Worked numerical: first-visit delay

Assume DNS lookup 20 ms and round-trip time (RTT) 30 ms; TCP handshake costs 1 RTT, TLS 1.3 costs 1 RTT, and the HTTP request-reply costs 1 RTT.

| Phase | Time (ms) |
|---|---|
| DNS | 20 |
| TCP handshake | 30 |
| TLS 1.3 | 30 |
| HTTP GET → first byte | 30 |
| Total | 110 |

```bash
echo "first visit: $((20 + 30 + 30 + 30)) ms"
echo "second visit (DNS cached): $((30 + 30 + 30)) ms"
```

```output
first visit: 110 ms
second visit (DNS cached): 90 ms
```

> warn: **HTTPS** = HTTP inside **TLS** tunnel — content encrypted on the wire; still write “HTTP” when describing methods.

> tip: Students often say "DNS uses TCP". Ordinary queries use **UDP** port 53; DNS switches to TCP for large replies and zone transfers. Saying both earns the full mark.

?? DNS primary job? | Encrypt data | Name to IP address* | Route packets | It is an application-layer helper.
?? HTTP status 404 means? | Success | Resource not found* | Redirect | It is a client error.
?? Which DNS record makes www an alias of another name? | A | CNAME* | MX | CNAME means canonical name.

Q: Why not only use IP in the browser?
A: Humans remember names; IPs change when servers move. DNS is the phone book.
T: Application layer
