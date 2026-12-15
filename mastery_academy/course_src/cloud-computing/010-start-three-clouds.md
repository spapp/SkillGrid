---
id: cc-start
title: Start here — AWS, GCP and Azure
level: 1
minutes: 14
module: Part 1: Start here
---
If you finished **SkillGrid cloud-models**, you already know IaaS, PaaS and SaaS. This course turns that vocabulary into **three consoles you will actually see** in internships: **Amazon Web Services (AWS)**, **Google Cloud (GCP)** and **Microsoft Azure**. Placement panels rarely ask “which is best”; they ask “what service does what” and “how would you host our fest app in Mumbai without breaking the budget.”

## Why three clouds matter

Indian colleges now run AWS Academy labs, Azure for Students credits, and GCP free-tier experiments in parallel clubs. Your first job might standardise on one vendor, but **interviews assume you can map concepts across all three**. A database is still a database; only the product names change.

| Concern | AWS (common label) | Google Cloud | Azure |
|---|---|---|---|
| Global share / mindshare | Largest catalogue | Strong data/ML story | Enterprise + Microsoft stack |
| Typical Indian entry | `ap-south-1` Mumbai | `asia-south1` Mumbai | `Central India` |
| CLI tool | `aws` | `gcloud` | `az` |
| Account container | AWS account | GCP project | Azure subscription |

## How hyperscalers are alike

Each provider sells **regions** (geography), **identity** (who can click what), **virtual networks** (private IP space), **compute** (VMs and serverless), **object storage** (files at scale), and **managed databases**. You create resources through a web console, REST APIs, or CLIs; **metering** turns every hour and gigabyte into a line item. None of them patch your application code or fix SQL you wrote at 3 a.m.—that stayed true in cloud-models and stays true here.

Think of the three clouds as **different supermarket chains** in the same city: aisles differ, but you still buy rice, dal and oil. Your job is to read labels, not memorise every SKU.

## Under the hood (shared ideas)

**Virtualisation** still sits beneath the console: your “machine” is usually a slice of a physical host. **API-first design** means everything you click can be scripted. **Isolation** between customers is enforced in software; a misconfigured bucket policy is still *your* leak.

## Indian student path

A third-year team building a placement tracker might: store résumé PDFs in **object storage**, run a Spring or Node API on a **small VM or PaaS**, and use a **managed database** so nobody on campus becomes a part-time DBA. Vendor choice is often **credits** and **who already has an account**—not theology.

```bash
# nocheck
# Sanity check: three CLIs installed (versions vary by lab)
aws --version
gcloud --version
az --version
```

> warn: **An account is not a toy.** Root or owner credentials on any cloud can bill real money and expose data. Use **student programmes**, **separate lab accounts**, and **never commit access keys** to a public GitHub repo—even for a hackathon fork.

> tip: Link mentally to cloud-models: **EC2 / Compute Engine / Azure VM = IaaS compute**; **Lambda / Cloud Run / Functions = upper layers** you will meet in later lessons. Say “layer” in vivas, product name in labs.

## Interview angle

Open with: “Three hyperscalers offer the same building blocks with different names.” Give **one Mumbai region** and **one mapping** (S3 ≈ Cloud Storage ≈ Blob). Pick based on **contracts**, **skills**, and **compliance**, not rankings.

?? Which is the best cloud for every Indian startup? | AWS always | Depends on skills, credits and compliance* | Azure only | No universal winner; context drives choice.
?? What did cloud-models teach that this course extends? | Only SaaS | Service models → vendor products* | Only networking | Models first, hyperscaler products second.
?? Root account keys in a public repo risk? | Faster deploys | Credential theft and bill shock* | Better SEO | Keys must stay out of version control.

Q: Why learn all three if most companies pick one?
A: Interviews test **concept transfer**. If you understand VPC once, reading GCP VPC and Azure VNet is faster than starting from zero. Product names expire from memory; patterns do not.
T: Fundamentals