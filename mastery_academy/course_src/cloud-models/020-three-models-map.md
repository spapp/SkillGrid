---
id: cm-three-models
title: IaaS, PaaS and SaaS on one map
level: 1
minutes: 13
module: Part 1: Start here
---
Before memorising definitions, hold one map in your head: **how much of the stack does the vendor manage, and how much do you still run?** Campus vivas love trick questions that mix “we use Gmail” with “we deployed on EC2”—same word *cloud*, different **you vs vendor** split. Getting the map wrong sounds like you memorised acronyms without understanding responsibility.

The three acronyms are not three random products. They are **service models** on a spectrum from “you manage almost everything” to “you only use the app”. A placement team building a custom attendance API sits closer to PaaS or IaaS; a principal buying off-the-shelf admission software sits on SaaS. Your job in exams is to place **the scenario** on that spectrum, not to recite every AWS product name.

## The stack (bottom to top)

| Layer | You care about it because… |
|---|---|
| Physical servers, racks, power | Downtime and data centre location |
| Virtual machines, networks, disks | You SSH or deploy into them |
| OS patches, runtime (Java, Node) | Security and version drift |
| App code and data | Features, bugs, student records |
| Login, UI, business rules | What the user actually sees |

## Who manages what (classic diagram as a table)

| Layer | On-prem you | IaaS | PaaS | SaaS |
|---|---|---|---|---|
| Physical hardware | You / vendor | **Provider** | **Provider** | **Provider** |
| Virtual machines / network | You | **Provider** rents; **you** configure | Provider | Provider |
| OS + runtime | You | **You** (patch Linux, install Node) | **Provider** offers runtime | Provider |
| Application code | You | **You** | **You** deploy | **You** configure; vendor owns code |
| Data you store | You | **You** | **You** | **You** (often); vendor hosts |

| Question in a viva | If answer is “you” | Lean toward |
|---|---|---|
| Who patches the JVM version? | Platform team | PaaS boundary |
| Who provisions the VM? | You or Terraform | IaaS |
| Who ships UI redesign Friday night? | Vendor | SaaS |

## How it works

Service models are **contracts expressed as architecture**: invoices reflect who patches nightly. **IaaS** gives you VPCs and VMs you treat like remote lab machines. **PaaS** schedules your container or bundle on a pool you do not SSH into. **SaaS** serves one app to many tenants; you configure users and data, not binaries. Products stack—managed DB on hidden IaaS, SaaS vendors renting cloud underneath—but the map still answers **exam responsibility** when marketing blurs lines.

## Everyday anchors (Indian student context)

- **IaaS:** “I spun up a **virtual machine** on AWS EC2 for my final-year project server.”
- **PaaS:** “I deployed my Flask API to **Render / Railway / Azure App Service** without installing Linux patches myself.”
- **SaaS:** “Our college uses **Google Workspace** for mail; we log in, we do not install a mail server.”

When the computer society hosts a workshop, presenters often demo all three in one sentence—Workspace mail (SaaS), a student API on a PaaS host, and a database on a small VM (IaaS building block). Train your ear to separate **delivery model** from **product brand**.

> note: Real products blur lines. **AWS RDS** feels like PaaS on top of IaaS. Labels are for **exams and architecture talks**, not religious purity.

> warn: Do **not** list every app as SaaS. **SkillGrid** (this learning app) is **ed-tech software** with a subscription — you can mention it when discussing **pricing models**, not as the definition of SaaS.

## Interview angle

Draw the stack verbally: hardware up to UI. Pick one campus example per model. If unsure, ask yourself **“Do I SSH or only log in?”**—SSH-heavy implies IaaS; login-only consumer UI implies SaaS; `git push` deploy without patching Linux implies PaaS.

?? Which model leaves you responsible for patching the Linux kernel on a VM? | SaaS | PaaS | IaaS* | In IaaS you get a VM; guest OS patching is your job unless you buy a managed add-on.
?? Which model is closest to “log in and use Microsoft Teams”? | IaaS | PaaS | SaaS* | Teams is hosted software; you do not provision VMs for it.

Q: How do I remember IaaS vs PaaS vs SaaS in one line each?
A: **IaaS** = rent computers and networks. **PaaS** = rent a platform to run your code. **SaaS** = rent finished software over the internet.
T: Fundamentals