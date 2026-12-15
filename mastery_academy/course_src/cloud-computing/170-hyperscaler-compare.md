---
id: cc-compare
title: AWS vs GCP vs Azure matrix
level: 2
minutes: 14
module: Part 6: Compare and practice
---
You started in **cloud-models** with service layers; this course named vendor products. Revision night needs one **translation table** in your head—examiners love “compare AWS/GCP/Azure for X” short notes worth five to eight marks. No religion: each hyperscaler wins deals on **existing stack**, **credits**, and **compliance**, not mascot preference.

## Core mapping matrix

| Capability | AWS | GCP | Azure |
|---|---|---|---|
| Account boundary | Account (+ Org) | Project (+ Billing acct) | Subscription |
| Linux VM | EC2 | Compute Engine | Virtual Machine |
| Object storage | S3 | Cloud Storage | Blob Storage |
| Managed SQL | RDS | Cloud SQL | Azure SQL Database |
| Serverless function | Lambda | Cloud Run functions (formerly Cloud Functions) | Azure Functions |
| Container PaaS | ECS/Fargate (ECS Express Mode); App Runner closed to new customers since 30 Apr 2026 | Cloud Run | Container Apps |
| Identity | IAM + Identity Center | Cloud IAM + Identity | Entra ID + RBAC |
| India regions | ap-south-1 Mumbai | asia-south1 Mumbai | Central / South India |

## Networking vocabulary

| Idea | AWS | GCP | Azure |
|---|---|---|---|
| Private network | VPC | VPC network | VNet |
| Instance firewall | Security group | VPC firewall tag/rule | NSG |
| HTTPS LB | ALB | Application Load Balancer | App Gateway / Front Door |
| DNS | Route 53 | Cloud DNS | Azure DNS |
| CDN | CloudFront | Cloud CDN | Azure CDN |

## How to compare in exams

Use **dimensions**, not fan blogs: **pricing model**, **managed vs DIY**, **regional presence**, **identity integration**, **team skill**. Indian college example: “Mumbai region for latency; pick Azure if Entra already hosts faculty mail; pick GCP if club standardises on BigQuery.”

## Under the hood (same physics)

All three run **regions/zones**, **virtualised compute**, **strongly consistent object stores**, and **IAM policy engines**. Differences are **control plane UX**, **default security posture**, and **enterprise bundles**—not fundamentally different physics.

> warn: **Product parity is approximate**—always check limits (Lambda timeout vs Function timeout, RDS engines vs Cloud SQL versions).

> tip: When stuck, answer with **category first** (“managed relational DB”) then **one name per cloud**—partial credit rescue.

## Interview angle

Deliver **two-sentence compare** + **one Indian constraint** (data residency, Microsoft campus agreement, startup credits). Admit **vendor lock-in** mitigations: containers, Terraform, Postgres portability.

Night-before flashcard drill: cover the **right column**, recite AWS then GCP then Azure aloud—muscle memory beats panic when the question only says “managed Kubernetes” and you must supply **EKS, GKE, AKS** without peeking.

?? Best universal interview strategy for vendor compare? | Pick winner forever | Category then map products* | Memorise 200 services | Pattern beats catalogue trivia.
?? Same IaaS layer across clouds implies? | Identical pricing | You still manage OS/patching on VMs* | No networking | Shared responsibility unchanged on VMs.
?? Mumbai-equivalent regions exist on? | AWS only | All three hyperscalers* | Azure only | Each has India region options.

Q: If a company is all-in on Office 365, which cloud gets frictionless SSO story?
A: **Azure + Entra ID**—identity gravity matters as much as VM pricing.
T: Revision