---
id: cm-build-saas
title: Building a SaaS product (layers)
level: 3
minutes: 16
module: Part 6: Build and career
---
If you ever found a startup or join a product team, **building** SaaS is different from **using** SaaS. You are the vendor in the diagram. Campus incubation cells increasingly ask for **MRR**, tenant isolation, and export paths—not just a Flutter UI that works on your phone alone.

Understanding layers helps you split final-year team roles: who owns auth, who owns billing webhooks, who writes the migration that adds `tenant_id` before two pilot colleges connect. A coherent layer map also stops demo day panic when payments work in Postman but webhooks never update subscription status in Postgres.

## Minimum layers (conceptual architecture)

| Layer | Student project analogue |
|---|---|
| Web/mobile app | Flutter app you already learn |
| API + auth | Login, JWT, tenant id in token |
| Database | Postgres with `tenant_id` on rows |
| Billing | Razorpay subscription webhooks |
| Background jobs | Email receipts, report generation |
| Observability | Logs when payment fails |

| Layer | What breaks if ignored |
|---|---|
| Auth without tenant claim | Cross-college login bugs |
| Billing webhooks | Free premium forever |
| Jobs | Fee receipt never emailed |

## Under the hood

Shipping SaaS means operating **release pipelines** and **data migrations** for customers you do not control. Login issues a token carrying `tenant_id`; every API handler validates it before ORM calls. Webhooks from payment gateways must be **idempotent**—fest season double-clicks should not double-charge. Background workers dequeue export jobs so HTTP timeouts do not kill NAAC CSV generation. Feature flags let you pilot placement analytics with one university before everyone sees half-baked graphs. Observability ties user id and tenant id in structured logs so support can trace “payment failed” without screenshots from angry class reps.

## Multi-tenant from day one

Even a two-college pilot should pass **tenant id** on every query. Retrofitting tenancy later is expensive — interview talking point.

## Why this course does not dump full code

SkillGrid’s **Programming Basics** and **.NET/PHP** tracks teach syntax. Here you learn **product shape** so system-design and FDE answers sound grounded.

> note: Deeper build path later: pair with **system-design** (scaling) and **devops** (deploy). This lesson is the **map**.

## Pricing ethics (short)

- Show **real price** in rupees for students when you ship.
- **Trial** clarity — when card charges start.
- **Export** — can college leave with CSV?

> warn: Storing passwords in plain text in your “SaaS project” fails vivas and real life. Hash + salt always.

> tip: In demos to faculty, show **tenant switch** (two colleges, two dashboards)—proves isolation better than slides.

## Interview angle

Describe architecture top-down, then one tenancy bug you prevented. Investors care about **churn** and **MRR**; engineers care that you never ship without `tenant_id` in integration tests.

?? First SaaS schema mistake to avoid? | Too many colours in UI | No tenant isolation in data* | Using Flutter | Tenancy bugs are security incidents.
?? Who sends GST invoices in a B2B SaaS you build? | AWS | You / your company* | Gmail automatically | You are the vendor.

Q: Name three metrics investors ask a SaaS startup besides revenue.
A: **Churn** (customers leaving), **CAC** (cost to acquire customer), **MRR/ARR** (monthly/annual recurring revenue). Depth optional in placements.
T: Product