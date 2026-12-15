---
id: cc-edge
title: DNS, load balancing and CDN
level: 2
minutes: 14
module: Part 2: Identity and network
---
Users type `fest.college.ac.in`—they do not type `10.0.4.27`. **DNS** resolves names; **load balancers** spread traffic across healthy app instances; **CDNs** cache static bytes at edge PoPs so a thousand students downloading timetables does not melt one origin server. Together they are the **front door** every cloud exam sketches after VPC basics.

## Why the edge layer

A single VM dies during judge demos; a load balancer routes around it. A brochure-heavy placement site needs **CDN** so Mumbai students hit a nearby cache. DNS is also your **failover knob**: point `api.` to a maintenance page without redeploying mobile apps—if TTL allows.

| Service | AWS | GCP | Azure |
|---|---|---|---|
| DNS | Route 53 | Cloud DNS | Azure DNS |
| L7 HTTP load balancer | ALB | Application Load Balancer | Application Gateway |
| CDN | CloudFront | Cloud CDN | Azure CDN / Front Door |
| Health checks | Target group health | Backend health | Probe |

## How DNS works

**Registrar** holds your domain; **authoritative DNS** (often Route 53 hosted zone) answers queries with **A/AAAA/CNAME** records. **TTL** controls cache lifetime—low TTL for migrations, higher for stability. **Alias** records in AWS can point apex domains to load balancers elegantly.

Students often confuse **DNS name** with **SSL certificate name**—both must match `www` vs apex or browsers show warnings during hackathon HTTPS setup.

## Load balancing

Layer 4 balancers shuffle TCP; **layer 7** understands HTTP paths (`/api` vs `/static`). Attach instances or containers to **target groups**; health checks remove sick nodes. **Sticky sessions** help legacy apps but hurt stateless APIs—know the trade-off for semester projects using JWT instead.

## CDN behaviour

Origin (S3, Blob, or custom nginx) holds truth; **edge caches** store copies. **Cache-Control** headers decide freshness. Purge/invalidate when you fix a typo on the fest poster—otherwise students see yesterday’s date.

Indian traffic spike: **placement results day** is classic CDN + read-heavy object storage; dynamic marks still hit API and DB behind the balancer.

```bash
# nocheck
dig +short fest.example.edu IN A
aws cloudfront create-invalidation --distribution-id DIST_ID --paths "/posters/*"
```

> warn: **DNS propagation and certificate validation** can take minutes to hours—do not start HTTPS cutover five minutes before a national webinar demo.

> tip: Tie to **regions lesson**: CDN is global/edge; origin stays regional—billing for egress still matters when cache misses.

## Interview angle

Explain **three-hop path**: client → DNS → LB → app pool; static path: client → DNS → CDN → (miss) origin. Mention **health checks** and **single point of failure** if you only have one LB AZ—multi-AZ LB is the fix.

?? CDN reduces load on origin primarily for? | Write-heavy APIs | Cacheable static assets* | Database transactions | Images, JS, CSS, PDFs repeat across users.
?? CNAME at zone apex (bare domain) issue? | Always works | Often needs ALIAS/ANAME patterns* | Illegal in India | Apex CNAME restrictions vary; providers offer aliases.
?? Layer 7 LB advantage over layer 4? | Faster TCP only | Path/host-based routing and TLS* | Cheaper always | HTTP-aware routing rules.

Q: Why not point students directly at one EC2 public IP?
A: You lose **health-based failover**, **horizontal scale**, and **clean certificate management** on a stable hostname. Acceptable for a one-hour lab; unacceptable for production narrative in interviews.
T: Architecture