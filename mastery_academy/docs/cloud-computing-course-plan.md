# Cloud computing course plan (AWS, GCP, Azure)

**Status:** **Shipped (gen1)** · **Course id:** `cloud-computing` · **18 lessons** · Verified: `build_course`, `check_samples`, `prepare_content --public` · **Group:** Cloud & product · **Prerequisite:** `cloud-models` (IaaS/PaaS/SaaS literacy)

## Purpose

Teach **hands-on platform literacy** on the three hyperscalers students meet in placements and certifications—not repeat service models (that is `cloud-models`). Depth bar matches **`cloud-models` gen2** and **React Native** (~500–700 prose words/lesson, tables, warn+tip, interview angle, practice with solutions).

## Audience

Engineering students, early-career developers, anyone preparing for **AWS Cloud Practitioner**, **GCP Digital Leader / Associate**, or **Azure AZ-900** style questions (conceptual + service mapping, not full cert dumps).

## Scope

| In scope | Out of scope (other SkillGrid courses) |
|---|---|
| Regions, AZs, accounts, IAM, VPC, compute, object storage, managed DB overview, serverless intro per cloud | Full **DevOps** CI/CD, Kubernetes deep dive |
| AWS, Google Cloud, Microsoft Azure **parallel lessons** | Terraform/IaC bootcamp |
| Console + **CLI sketches** (`aws`, `gcloud`, `az`) with `nocheck` where needed | Employer-specific architectures |
| Billing alarms, free tiers, Mumbai/India regions | Multi-cloud mesh at scale |
| Compare table + cert paths + 10 scenario practice | |

## Structure — 18 lessons, 6 parts

| Part | Lessons | Topics |
|---|---|---|
| **1 Start** | 010–030 | Map after `cloud-models`; global infra; billing & FinOps |
| **2 Identity & network** | 040–060 | IAM/RBAC; VPC/VNet/subnets/SG; DNS, LB, CDN |
| **3 AWS** | 070–100 | Console/CLI; EC2/EBS; S3; RDS + Lambda sketch |
| **4 Google Cloud** | 110–130 | Projects/`gcloud`; GCE; GCS/IAM/VPC; Cloud Run/Functions |
| **5 Azure** | 140–160 | Subscriptions; VMs; Blob; Entra RBAC; App Service/Functions |
| **6 Compare & practice** | 170–180 | Hyperscaler matrix; certifications; 10 scenarios + **Solutions** |

## Lesson ids (`cc-` prefix)

| File | id | Title |
|---|---|---|
| 010 | cc-start | Start here — three clouds one map |
| 020 | cc-infra | Regions, zones and edge |
| 030 | cc-billing | Billing, free tier and alarms |
| 040 | cc-iam | Identity — users, roles, policies |
| 050 | cc-network | VPCs, subnets and firewalls |
| 060 | cc-edge | DNS, load balancing and CDN |
| 070 | cc-aws-intro | AWS accounts, CLI and naming |
| 080 | cc-aws-compute | EC2, AMIs and EBS |
| 090 | cc-aws-storage | S3 classes and bucket policy |
| 100 | cc-aws-managed | RDS, Lambda and API Gateway |
| 110 | cc-gcp-intro | GCP projects and gcloud |
| 120 | cc-gcp-core | Compute Engine and GCS |
| 130 | cc-gcp-serverless | VPC connector and Cloud Run |
| 140 | cc-azure-intro | Subscriptions and Azure CLI |
| 150 | cc-azure-core | VMs, Blob and Entra RBAC |
| 160 | cc-azure-paas | App Service and Functions |
| 170 | cc-compare | AWS vs GCP vs Azure matrix |
| 180 | cc-practice | Practice scenarios |

## Quality checklist (every lesson)

- YAML: `id`, `title`, `level` (1–3), `minutes`, `module: Part N: …`
- `> warn:` + `> tip:` or `> note:`
- ≥2 `??` quiz lines, 1 `Q:`/`A:`/`T:`
- Tables mapping **AWS | GCP | Azure** where applicable
- Indian context (Mumbai region, ₹ billing, college project)
- Runnable samples only with ```` ```output ```` or `# nocheck` CLI

## Build & verify

```bash
cd flutter/mastery_academy
python3 tool/build_course.py --course cloud-computing
python3 tool/check_samples.py --course cloud-computing
python3 tool/prepare_content.py --public
python3 tool/prepare_content.py --check
flutter analyze --no-pub
```

## Catalog

- `course.json`: `"after": "cloud-models"` so Learn order is models → platforms.
- `free: true` (same as literacy course).
- Icon/tint distinct from `cloud-models` (e.g. tint `#00897B`).

## Artifact export

Concatenate `course_src/cloud-computing/010-*.md` → `180-*.md` (add `README.md` with order list).