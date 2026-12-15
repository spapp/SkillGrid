---
id: cm-cloud-start
title: What cloud computing means
level: 1
minutes: 14
module: Part 1: Start here
---
Every placement paper and semester exam now mentions **cloud**. Campus drives expect you to explain elasticity and who fixes what at 2 a.m.—even for mobile roles, because your app’s backend almost certainly runs on rented infrastructure. The idea is simple: instead of buying servers in a college lab rack, you **rent** compute, storage and network over the internet and pay for what you use.

Most companies — from a local startup to a campus ERP vendor — start with an **account** on AWS, Azure or Google Cloud, or **SaaS** someone else hosts. Fest registration spikes and fee portals are everyday reasons elasticity beats buying metal months ahead.

## On-premise vs cloud

| | On-premise (traditional) | Cloud |
|---|---|---|
| Who owns the machines? | Your college / company | Provider (AWS, Azure, GCP, …) |
| Who fixes a dead disk at 2 a.m.? | Your IT team | Provider (for the hardware layer) |
| Scaling for fest day traffic | Buy more servers weeks ahead | Click or API to add capacity |
| Upfront cost | High (CAPEX) | Lower entry (OPEX, pay monthly) |
| Internet needed? | Optional for internal LAN | Yes for public cloud |

| Spending style | On-prem feel | Cloud feel |
|---|---|---|
| CAPEX | One big server purchase before placement season | Less common for students; colleges still do this |
| OPEX | Annual AMC to a local vendor | Monthly bill tied to usage; surprise if you forget to stop VMs |

> warn: **Cloud is not magic.** You still design apps, secure logins, and watch bills. The provider runs the **building and power**; you run **your application**. A weak password on an admin console can leak internal marks even when the data centre is world-class.

## Mental model: three layers you can rent

Think of a hostel mess:

1. **Rent the plot and building** — you bring kitchen, cooks, menus (like **IaaS**).
2. **Rent a kitchen with stoves** — you bring recipes and cooks (like **PaaS**).
3. **Buy a meal plan** — you only eat; someone else runs everything (like **SaaS**).

You will meet each layer in the next parts. This course labels **real products correctly** so you do not call Netflix and Gmail “the same kind of thing” in a viva.

## How it works

Providers run **regions** and **availability zones** so one site failure does not wipe every customer in a geography. Your “server” is usually a **hypervisor** slice of CPU and RAM, not a dedicated box. You create resources via console or API, pick a **region** (Mumbai for latency and data-residency talks), and tie identity and network policy to billing. Meters track storage, egress, and compute hours each month. The provider still does not patch your app or close ports you left open during a hackathon deploy.

## A tiny picture in words

When a student uploads an assignment PDF from the lab PC, the path might be: browser → college Wi‑Fi → internet → **object storage** (files) + **database** (marks metadata) + **app servers** (upload API). In cloud, those three are often separate services you rent and wire together. Placement officers downloading bulk résumés from the training portal trigger the same pattern at higher volume—object storage for PDFs, a search index, an app tier that must not collapse when fifty companies visit on the same afternoon.

## Interview angle

Open with a crisp definition, then one Indian scenario: fest spike, fee portal, or campus LMS during internals. Mention **elasticity** and **opex vs capex** before name-dropping vendors. Interviewers reward candidates who say what the college **still owns** (data, access control, compliance choices) after “moving to cloud.”

> tip: In interviews, say **“cloud is consumption of IT resources as a service, usually over the internet, with elasticity and shared infrastructure.”** That one sentence is enough to open a deeper answer.

?? What changes most when you move from on-prem to public cloud? | You stop writing code | You rent capacity and pay for usage* | Browsers stop working | Elasticity and billing model change; you still own application design.
?? Who typically replaces a failed physical server in public IaaS? | Your college lab assistant | The cloud provider at the hardware layer* | The student | Provider handles hardware; you may still reinstall or auto-heal VMs.

Q: Why do exams ask about cloud even for non-DevOps roles?
A: Because product and support roles must know whether a feature is “our bug” or “the vendor’s SLA”, and whether data lives in India or abroad. Cloud literacy is literacy about **who is responsible for what**.
T: Fundamentals