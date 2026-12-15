---
id: cm-saas-tenant
title: Multi-tenancy, pricing and data
level: 3
minutes: 15
module: Part 4: SaaS in depth
---
SaaS economics depend on **many customers on shared infrastructure** without leaking data. That design is **multi-tenancy**. One missing `WHERE tenant_id = ?` in a marks dashboard can expose another college’s internals—headline news you do not want before convocation.

Pricing ties directly to tenancy: per-seat LMS bills scale with every enrolled faculty login; usage-based SMS spikes during fest OTP blasts. Indian coaching centres feel this when they add fifty tutors before boards season. Placement cells negotiating “just ten CRM seats for volunteers” are learning the same unit economics giants use—only the rupee amounts differ.

## Tenancy patterns (depth for interviews)

| Pattern | Idea | Risk if wrong |
|---|---|---|
| Shared DB, shared schema, `tenant_id` column | Cheapest scale | One missing `WHERE tenant_id` → data leak |
| Shared DB, schema per tenant | Stronger isolation | Migration complexity |
| Database per tenant | Highest isolation | Ops cost |

## Pricing models you will name

| Model | Example | Learner note |
|---|---|---|
| Per seat / month | ₹499 × 200 staff | Common B2B |
| Tiered plans | Free / Pro / Enterprise | Feature gating |
| Usage-based | ₹ per SMS, per API call | Watch bill spikes |
| Freemium | Free tier + paid upgrade | Growth tactic |

| Campus example | Pricing story |
|---|---|
| LMS for 800 students | Seat or cohort tiers |
| Fest app SMS OTP | Usage meter |
| Club design tool | Freemium export limits |

## Under the hood

Request handling usually resolves **tenant context** first: subdomain, JWT claim, or header API key maps to configuration and database routing. Caches must include tenant in keys—otherwise College A’s fest schedule appears under College B’s CDN edge entry. Background jobs inherit the same context; a report generator without tenant filter is a compliance incident waiting for NAAC review. Enterprise tiers sometimes shift to dedicated databases or single-tenant deployments—same code, different isolation economics. Vendors monitor **noisy neighbour** CPU so one college’s hackathon load test does not starve others on shared compute.

Indian student angle: a coaching centre pays **per teacher seat** on a LMS SaaS; fest committee uses **free tier** until they need exports.

> warn: **Free SaaS for college projects** — read **data export** and **privacy policy**. Finals data stuck in a vendor is a real problem.

> tip: In system design sketches, draw **tenant id on every arrow** touching persistent storage—it impresses interviewers checking security thinking.

## SLA and downtime vocabulary

- **SLA:** vendor promise (e.g. 99.9% uptime).
- **Maintenance window:** Sunday 2–4 a.m. patch.
- **Status page:** `status.vendor.com` — cite in incident reports.

## Interview angle

Explain **why** shared-schema multi-tenancy wins economically, then **one failure mode** (cache key, SQL filter, batch job). Pair with **pricing vocabulary**—MRR, seats, usage—for product rounds.

?? One SQL bug forgetting tenant filter causes what? | Faster queries | Cross-tenant data leak* | Cheaper bill | Classic multi-tenant failure mode.
?? Per-seat pricing means what? | Pay per server CPU | Pay per user account* | Pay per download only | B2B SaaS standard.

Q: How is SaaS different from buying a boxed CD of software in 2005?
A: CD = **licence + you install + you patch**. SaaS = **vendor hosts + continuous updates + subscription**; you never “own” the binaries on your machine.
T: SaaS