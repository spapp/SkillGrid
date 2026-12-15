---
id: cm-practice
title: Practice scenarios
level: 3
minutes: 18
module: Part 6: Build and career
---
Work these without peeking. Each is worth a 5–10 mark exam block or a short interview answer. Treat this as a mock paper the night before cloud units in OS & architecture, or before T&P mock interviews that slip in “how would you host this?”

Timing discipline matters: six minutes per scenario forces crisp model choice plus one Indian justification—not a ten-minute vendor brochure.

## Problems

1. **Mail server:** A 2,000-student engineering college wants official email without hiring a full-time mail admin. Recommend a model and two product examples.
2. **Fest app:** A 48-hour hackathon team builds a QR entry API in Node. Recommend deployment model and justify in three lines.
3. **Legacy:** A 2010 Java ERP runs on Windows Server with a USB licence dongle. The principal asks “put it in cloud next month.” What do you push back on?
4. **Labeling:** Classify each: (a) AWS Lambda (b) Spotify (c) Azure VMs (d) Notion (e) your own Flutter app you ship to Play Store.
5. **Leak:** A SaaS marks portal shows College A’s internals to College B after a deploy. Name the likely bug class.
6. **Bill shock:** A student leaves a 4xlarge EC2 instance running in a personal AWS account opened with their own card. Who pays and what two practices prevent this?
7. **Compare:** In two sentences, explain IaaS vs SaaS to a first-year student using a **hostel mess** analogy.
8. **Responsibility:** College stores scans of Aadhaar in a SaaS admission tool. List one provider duty and one college duty under shared responsibility.
9. **Hybrid:** Draw in words: SaaS mail + PaaS API + IaaS legacy VM in one organisation.
10. **SkillGrid:** Is SkillGrid “SaaS”? Write a precise two-line answer suitable for a viva.

## Scenario rubric (self-marking)

| Skill tested | Look for in your answer |
|---|---|
| Model pick | Names IaaS/PaaS/SaaS, not “cloud” alone |
| Indian context | College mail, fest, fees, placements |
| Responsibility | Who patches, who configures, who uploads data |
| Honest hybrid | More than one model in same org |

## How it works

Strong answers follow a **template**: restate the stakeholder goal in one line, state constraints (time, skill, legacy, compliance), commit to a model, name one product or building block, and mention one risk (bill, tenancy, sleep cold start). Examiners reward **push-back** on unrealistic timelines—dongle ERP in four weeks—when you propose phased migration. Interviewers reward **hybrid** honesty: SaaS mail does not forbid PaaS APIs for custom fest logic.

> tip: Time yourself — 6 minutes per problem for exam rehearsal.

> warn: Do not label every consumer app “SaaS” in solutions—use B2B vs consumer language from Part 4.

## Solutions

1. **SaaS** — **Google Workspace** or **Microsoft 365**; vendor runs mail, spam filtering, patching.
2. **PaaS** (or managed container) — e.g. Render/Railway/Cloud Run; team needs speed, not kernel access; `git push` deploy before demo.
3. **Push back:** dongle + Windows dependency → likely **IaaS VM** or stay on-prem; “next month” unrealistic without test migration; not SaaS.
4. (a) **FaaS/PaaS** serverless (b) **consumer subscription streaming**, not classic B2B SaaS (c) **IaaS** (d) **SaaS** (e) **mobile app product**, distributed via store — not the cloud delivery model term (unless you also host backend as SaaS).
5. **Missing tenant filter** in query or cache key mixing `tenant_id`.
6. The **account owner** pays (their card is charged); **billing budget alerts** and **scheduled auto-shutdown** of lab instances.
7. Sample: IaaS = rent kitchen space you fit out; SaaS = pay per meal, kitchen already runs — you only eat.
8. Provider: platform uptime + app security patches; College: **what** they upload, **who** has login, MFA, legal basis for storing Aadhaar.
9. Mail = external SaaS; custom API on PaaS; legacy ERP on a VPC VM connected to campus over site-to-site VPN — hybrid common.
10. SkillGrid is **ed-tech software** with **subscription**; SaaS-like delivery to learners, but classify by **purpose** in exams unless question is about **business models**.

## Interview angle

After solving on paper, record sixty-second spoken answers for problems 1, 4, and 7—fluency beats silent knowledge in T&P mocks.

?? After this course, best next SkillGrid track for deploy depth? | HTML only | DevOps* | Mobile design only | DevOps continues cloud operations story.
?? A question asks only IaaS/PaaS/SaaS — Netflix best used as? | Primary SaaS example | Contrast to B2B SaaS* | Definition of cloud | Consumer streaming vs business software.
?? Tenant isolation bug is primarily a risk in? | Static HTML page | Multi-tenant SaaS* | Local Notepad file | Shared app databases need strict tenant filters.

Q: Summarise this entire course in four bullets for revision night.
A: (1) Cloud = rent IT over internet with elasticity. (2) IaaS = VMs/network you manage up from OS. (3) PaaS = run your code, platform patched. (4) SaaS = use vendor’s app; know B2B examples and multi-tenancy; not every app is SaaS.
T: Revision