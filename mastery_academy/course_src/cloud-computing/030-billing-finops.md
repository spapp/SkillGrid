---
id: cc-billing
title: Billing, free tier and alarms
level: 1
minutes: 13
module: Part 1: Start here
---
Cloud-models taught **OPEX** and elasticity; hyperscaler bills are where that theory becomes a WhatsApp panic message: “Who left the GPU running?” Indian student labs mix **free tiers**, **education credits**, and personal cards linked for verification. **FinOps** is the grown-up name for “look at the invoice before parents do.”

## Why billing is a skill

A single forgotten **xlarge** VM or NAT gateway can exceed a month of hostel mess money. Companies hire specialists; as a junior you are expected to **right-size**, **tag resources**, and **set budgets** on day one. Placement case studies sometimes embed a trick: recommend architecture **and** monthly cost band.

| Billing unit | Typical meter | Student trap |
|---|---|---|
| Compute VM | Per second / hour per size | Leaving instances running |
| Object storage | Per GB-month + requests | Public egress to whole campus |
| Managed DB | Instance hours + storage | Multi-AZ when demo needs single-AZ |
| Serverless | Invocations + GB-seconds | Infinite loop in Lambda |

## How accounts charge

**AWS** consolidates under an account; **GCP** bills per project linked to a billing account; **Azure** uses subscriptions under an enrollment or pay-as-you-go. Free tiers are **not identical**. AWS accounts opened on or after 15 July 2025 start on a **Free plan**: up to **$200 credits** ($100 at sign-up + up to $100 for activities) for **6 months** or until used; the account then closes unless you upgrade, and nothing is charged while on the Free plan. **Azure** gives a 30-day credit plus 12 months of selected free services. All three also have **always-free** caps on some services. Credits from Azure for Students or AWS Academy expire—calendar them like exam dates.

**Reserved capacity** and **committed use** lower rupee per hour when you run 24×7—but hackathon VMs should use **on-demand** or **spot/preemptible** with autoschedule shutdown instead.

## Under the hood

Providers sample API calls and hypervisor metrics into a **billing pipeline**; invoices lag hours to a day. **Cost allocation tags** (`env=lab`, `owner=rahul`) appear on CSV exports finance loves. **Blended vs unblended** rates matter in enterprise; for you, focus on **Cost Explorer**, **GCP Billing reports**, and **Azure Cost Management**.

## Indian lab hygiene

| Practice | What to do |
|---|---|
| Night shutdown | EventBridge / Cloud Scheduler / Automation runbook stopping non-prod VMs |
| Budget alert | Email at 80% of ₹500 lab cap |
| IAM guardrail | Students get power user, not billing admin |
| After fest | Delete load balancers first—they bill when idle |

```bash
# nocheck
aws budgets create-budget --account-id 123456789012 --budget file://budget.json
gcloud billing budgets create --billing-account=BILLING_ID --display-name="lab-cap" --budget-amount=500INR
az consumption budget create --budget-name lab-cap --amount 50 --category cost --time-grain Monthly --start-date 2026-12-01 --end-date 2027-05-31
```

> warn: **Free tier ≠ free forever.** On a paid or upgraded account, exceeding caps or keeping resources after credits end charges the card on file. Read the “always free” vs “trial” footnotes per service.

> tip: Tie to cloud-models **OPEX**: cloud rewards small starts but punishes **forgotten always-on**. Say that pairing in interviews when asked about cost culture.

## Interview angle

When asked “how do you control cloud spend,” answer in layers: **architectural** (serverless vs idle VM), **operational** (schedules, right-sizing), **governance** (tags, budgets, alerts). Mention **one personal near-miss** from lab—authenticity beats theory.

?? First line of defence against student bill shock? | Bigger SSD | Budgets and billing alarms* | Dark mode console | Alerts before invoice surprise.
?? Spot / preemptible VMs best for? | Production ERP 24×7 | Fault-tolerant batch or labs* | Licensed dongle apps | Interruptible workloads tolerate loss.
?? Tagging resources helps primarily with? | TLS version | Cost allocation and ownership* | DNS TTL | Tags attribute spend to team or project.

Q: Who pays if AWS Academy credits expire mid-semester?
A: Nobody is billed—AWS Academy Learner Lab accounts have no card attached. When credits run out or the course ends, the lab is disabled and its resources are deleted, so export your work early. A personal account opened with your own card is different: that card is charged.
T: Operations