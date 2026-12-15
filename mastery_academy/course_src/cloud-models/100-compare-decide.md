---
id: cm-compare
title: Choose IaaS, PaaS or SaaS
level: 2
minutes: 15
module: Part 5: Compare and secure
---
Architecture interviews often show a scenario: **“College wants X — what model?”** Use a decision flow, not random guessing. Principals speak in outcomes—official mail, online fees, fest registration—while you translate to **buy vs build vs rent primitives**.

Wrong model choices waste lakhs: SaaS when you needed custom UPI rules, or raw IaaS when Workspace would have gone live in a week before placement season.

## Decision questions (in order)

1. **Can an existing vendor product do 80%?** → Try **SaaS** (LMS, CRM, mail).
2. **Do you only need to host your custom code?** → **PaaS**.
3. **Do you need OS-level control, legacy stack, or unusual networking?** → **IaaS** (or containers on top).
4. **Regulations forbid public cloud?** → On-prem or **private cloud** (still “cloud style” internally).

## Scenario table (exam style)

| Scenario | Likely choice | Why |
|---|---|---|
| Official college email | Google Workspace / M365 SaaS | Not run Postfix in lab |
| Final-year custom Android backend | PaaS or small IaaS | Your code, quick deploy |
| Lift old PHP ERP unchanged | IaaS VM | Strange extensions |
| Internal only AI notebook for 10 researchers | IaaS GPU VM | Custom CUDA stack |
| Issue tracker for dev club | Jira Cloud / GitHub Projects SaaS | Standard product |

| Stakeholder ask | First clarifying question |
|---|---|
| “Put ERP in cloud next month” | Dongle, OS, data volume? |
| “We need CRM for T&P” | Buy SaaS or custom fields? |
| “Student built an API” | Traffic, ops skills, deadline? |

## How it works

Good decisions document **constraints** and **reversible bets**. SaaS trials prove fit before procurement committees sign annual contracts in rupees per seat. PaaS prototypes validate APIs before anyone pays for reserved instances. IaaS migrations schedule parallel runs—cloud VM beside lab metal—until fee reconciliation matches. Hybrid architectures emerge naturally: mail stays SaaS, new microservices sit on PaaS, legacy reporting clings to a VPC VM connected to campus over site-to-site VPN. Revisit the choice each release cycle; fest season success does not mean IaaS was forever correct.

## Hybrid reality

Large orgs mix all three: **SaaS** for mail, **PaaS** for microservices, **IaaS** for legacy. Diagram a **box labelled “company”** with arrows to each — interviewers like honesty about hybrids.

> tip: Say **“start SaaS if possible, PaaS for custom glue, IaaS only when forced”** — shows product thinking.

> warn: **“We will build our own LMS to save money”** often ignores years of maintenance—classic viva trap when SaaS exists.

## Interview angle

Narrate the **ordered questions** aloud, then commit. Offer hybrid diagram in words if the scenario is a whole college IT landscape.

?? Custom fee portal with unique UPI rules nobody sells off-the-shelf? | Buy random SaaS only | Build on PaaS/IaaS* | Only paper forms | Custom logic → your code → PaaS or IaaS.
?? 500-employee college wants @college.ac.in mail without hiring mail admins? | SaaS workspace* | Bare EC2 | Desktop-only Outlook files | Mail SaaS is textbook answer.

Q: Where does SkillGrid fit if a student asks “is this SaaS?”
A: It is a **learning app delivered over the internet with optional subscription** — SaaS-like **business model**. Pedagogically it belongs in **ed-tech**, not in a list next to **EC2** or **CRM**.
T: Architecture