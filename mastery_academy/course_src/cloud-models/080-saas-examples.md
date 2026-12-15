---
id: cm-saas-examples
title: SaaS examples — labeled correctly
level: 2
minutes: 14
module: Part 4: SaaS in depth
---
Examiners punish **lazy lists**. Use a table with **category** and **why it counts (or not)**. Writing “Netflix, Spotify, everything” when the question wanted **B2B SaaS** is an easy half-mark loss—common in Indian university papers that separate “cloud service models” from “OTT entertainment business.”

Correct labeling also helps you in product interviews: integrations (OTP SMS, payment gateways, ticketing) are almost always **someone else’s SaaS** under your mobile app.

## Strong B2B / institutional SaaS examples

| Product | What users do | Why SaaS |
|---|---|---|
| Google Workspace | Mail, Docs, Drive | No mail server on campus |
| Microsoft 365 | Word online, Teams | Same |
| Slack / Teams | Chat, integrations | Vendor runs service |
| Zoom | Meetings | Vendor scales media |
| Salesforce / Zoho CRM | Sales pipeline | Multi-tenant CRM |
| Freshdesk / Zendesk | Support tickets | Shared app, your data partition |
| GitHub / GitLab.com | Git hosting, CI | Vendor ops (self-hosted GitLab is **not** SaaS) |

## Freemium and student life

| Product | SaaS? | Note |
|---|---|---|
| Notion personal | Yes | Workspace software |
| Figma | Yes | Design tool in browser |
| Canva | Yes | Templates + editor hosted |
| WhatsApp | Debatable | Consumer messaging; exams rarely ask |

## Usually **not** taught as SaaS (other models)

| Product | Better label |
|---|---|
| Flutter / React Native | **Developer frameworks** (not cloud delivery model) |
| AWS EC2 | **IaaS** |
| SkillGrid lessons app | **Ed-tech product**; uses **subscription** like SaaS businesses |

| Exam trap | Safer answer |
|---|---|
| “Classify Play Store app” | Mobile **distribution**; backend may be PaaS/IaaS |
| “Classify college static site” | Hosting / static content, not SaaS |
| “Self-hosted Moodle on college VM” | You operate software; not classic SaaS |

## How it works

Vendors market **categories** (CRM, ITSM, design) while your syllabus tests **delivery**. A SaaS CRM still runs on their cloud stack—likely IaaS plus internal platforms—with tenant routers sending your browser to shards that share ORM code but never share rows without `tenant_id`. Your college IT merely **provisions accounts** and SSO; they do not `kubectl` the vendor’s pods. When fest committees use Figma or Canva, they rent **editor capability** exactly like finance rents ledger capability in Zoho Books—finished software, metered seats.

## Integration pattern (why SaaS matters to engineers)

Even if you build mobile apps, they **call SaaS APIs**: payment gateway, SMS OTP vendor, email API (SendGrid). You integrate; you do not host their stack. A placement app might store résumés on your bucket while OTP rides a telecom SaaS and interview slots sync to a calendar SaaS—hybrid by design.

> tip: Phrase: **“SaaS describes how software is delivered and billed, not what the software does.”**

> warn: **Self-hosted** products (GitLab on your VM, Moodle on college metal) are **not** SaaS in strict vivas—even if they look like the same UI as the cloud version.

## Interview angle

Keep two mental lists: **B2B institutional** (lead here) and **consumer subscription** (contrast only). For Indian context, mention campus mail, LMS, or ticketing—not only US brand names.

?? Which is IaaS, not SaaS? | Zoom | AWS EC2* | Google Docs | EC2 sells VMs; Docs is finished software.
?? Self-hosted GitLab on college server — SaaS? | Yes | No* | Only on Sundays | You operate the instance; classic on-prem/private cloud.

Q: Why do companies buy SaaS instead of building internal tools?
A: **Time to value**, vendor expertise (security patches), and spreading cost across many customers — trade custom fit for speed and maintenance savings.
T: SaaS