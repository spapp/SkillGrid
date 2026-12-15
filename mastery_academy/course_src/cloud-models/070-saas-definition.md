---
id: cm-saas-def
title: What SaaS is — and what it is not
level: 2
minutes: 16
module: Part 4: SaaS in depth
---
**Software as a Service (SaaS)** means you **use a complete application** over the internet, usually on a **subscription**, while the **vendor** hosts, updates, and operates the software. You configure org settings, users, and data — you do not deploy their codebase. Admissions offices, training cells, and club treasurers already live inside SaaS daily—even when they call it “the college portal” instead of “multi-tenant cloud delivery.”

Your opening definition for exams (memorise this block):

SaaS is cloud-hosted **application software** delivered over the internet, typically multi-customer, typically subscription-priced, with the provider responsible for uptime, updates, and the application layer.

> note: Say that paragraph word-for-word in a 2-mark definition question, then add one B2B example.

## What SaaS is **not**

| Myth | Reality |
|---|---|
| “Every website is SaaS” | A college **static timetable page** is just hosting, not SaaS |
| “Netflix is the same as Slack” | Netflix is **consumer streaming**; Slack is **B2B collaboration SaaS** |
| “Mobile apps cannot be SaaS” | Many SaaS products have mobile apps (Salesforce, Zoho) |
| “SaaS means no install” | Sometimes a **desktop sync agent** exists (Dropbox) |

## B2B SaaS vs consumer subscription

| | B2B SaaS (classic exam focus) | Consumer subscription |
|---|---|---|
| Buyer | Company / college IT | Individual / family |
| Example | Zoho CRM, Freshdesk | Netflix, Spotify |
| Multi-tenant org | Accounts for 500 staff | One household profile |
| Interview use | **Primary SaaS examples** | Mention as **contrast** |

| Role on campus | Typical SaaS touchpoint |
|---|---|
| Faculty | LMS quizzes, attendance SaaS |
| T&P cell | CRM for companies, mail |
| Students | Less often buyer; always user |

## How it works

SaaS vendors run **few deploy pipelines** serving **many tenants**. Your login hits identity services that issue a session tied to `org_id`. Application servers load configuration flags per tenant—branding, feature tiers, integration keys. Persistence layers almost always include **tenant scoping** in queries or separate schemas. Release trains push new builds to clusters worldwide; if something breaks, rollbacks are the vendor’s midnight war room, not your lab assistant reinstalling WAR files. Billing systems count seats or meter API calls, feeding invoices that finance pays while you worry about **whether export to CSV works before NAAC data asks**.

## How SaaS works behind the scenes (conceptual)

1. Vendor runs one **codebase** (or few shards) in their cloud.
2. Your login maps to **tenant id** `college_4821`.
3. Database rows carry `tenant_id` so Sunburn College never sees Riverdale College fees.
4. Vendor ships **Friday night updates**; you see new UI Monday.

> warn: In vivas, lead with **Slack, Salesforce, Google Workspace, Zoom, GitHub** — not Netflix — unless the question is explicitly “subscription business models.”

> tip: If asked “Is X SaaS?”, answer **delivery + who operates**, then give **buyer type** (B2B vs consumer).

## Interview angle

Lead with the memorised definition, then one institutional Indian example (Workspace for `@college.ac.in`, CRM for placement outreach). Separate **product category** (CRM, LMS) from **delivery model** (SaaS) when discussing mobile apps or ed-tech products.

?? Classic SaaS — who owns application bug fixes? | Your college developer | The SaaS vendor* | Students | Vendor ships product fixes.
?? Best viva example of B2B SaaS? | A personal blog on HTML | Salesforce CRM* | A C program on your laptop | CRM is hosted business software.

Q: Is Gmail SaaS?
A: **Yes** — Google hosts mail, filters spam, patches servers. Users consume the product. Free tier is still SaaS delivery; revenue may be ads or upsell to Workspace.
T: SaaS