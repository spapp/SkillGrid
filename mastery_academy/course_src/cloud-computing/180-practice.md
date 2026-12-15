---
id: cc-practice
title: Practice scenarios
level: 3
minutes: 18
module: Part 6: Compare and practice
---
Work these without reopening earlier lessons. Each mirrors a **5–10 mark** cloud platforms question or a **T&P mock** “design on AWS/GCP/Azure” prompt. Time yourself: six minutes per scenario forces **service name + region + one risk**—not a vendor essay. You already know **IaaS/PaaS** from **cloud-models**; here you must **name hyperscaler products** and **defend Mumbai/India region** choices.

## Problems

1. **Fest QR API:** 48-hour hackathon; Node API; spikes on entry gate hour; tear down Monday. Pick **one cloud**, compute choice, and billing guardrail.
2. **Résumé vault:** Training cell stores 3,000 PDFs; moderators download weekly; students never public-list. Object storage design on **any** cloud—auth and encryption one line each.
3. **Three-tier web:** Draw in words: public LB, private app subnet, private DB subnet. Map **security group / firewall / NSG** wording for AWS.
4. **Bill shock:** NAT gateway + forgotten m5.large in `us-east-1` while team is in Bengaluru. Two fixes immediate, two practices long-term.
5. **IAM slip:** CI pipeline needs upload build artifacts only. Write **intent** of policy (not full JSON)—AWS vs GCP principal type.
6. **Serverless vs VM:** Alumni portal expects steady traffic 9–5 and large file exports on Sundays. Recommend Azure or AWS shape; justify cold start vs always-on.
7. **Multi-cloud trap:** Principal demands “use all three clouds for one monolith API to avoid lock-in.” Push back in four sentences.
8. **Compare matrix:** Fill verbally—managed Postgres on AWS, GCP, Azure; one India region code each.
9. **Cloud Run / Lambda:** Event thumbnail generator on upload to bucket. Sketch trigger flow and one VPC consideration if DB metadata stored privately.
10. **Exam tie-in:** Relate **cloud-models SaaS** to **Azure App Service auth**—what layer is each?

## Scenario rubric (self-marking)

| Skill tested | Look for |
|---|---|
| Product names | EC2/GCE/VM, S3/GCS/Blob, RDS/Cloud SQL/Azure SQL |
| Region sense | ap-south-1, asia-south1, centralindia |
| Security | Least privilege, private DB, no 0.0.0.0/0 SSH |
| Cost | Budgets, shutdown schedules, right-sizing |

> tip: Speak answers aloud for problems 1, 6, and 8—fluency beats silent recognition in interview rooms.

> warn: Do not recommend **root/admin keys in Git** in any solution—automatic zero marks in security-aware panels.

## How strong answers work

Template: **goal** one line, **constraints**, **architecture**, **one hyperscaler product per layer**, **one Indian justification**, **one risk** (cost, cold start, misconfigured public access). Push-back questions reward honesty—multi-cloud for one API rarely beats one well-run account.

?? Private DB subnet primarily blocks? | TLS | Direct internet exposure of database* | DNS | Network isolation for data tier.
?? Budget alarms belong to which literacy? | Typography | FinOps / cost governance* | Colour theory | Billing lesson ties to operations.
?? Mapping IaaS to EC2 is incomplete without mentioning? | Font size | You patch OS and security groups* | Browser | Shared responsibility on VMs.

## Solutions

1. **GCP Cloud Run** or **AWS Lambda + API Gateway** in **Mumbai region**; scale to near-zero after fest; **budget alert** at ₹500; delete resources Monday.
2. **Private bucket**; **SSE-KMS/SSE**; access via **IAM + pre-signed URL or SAS**; block public access; **Mumbai region** for residency narrative.
3. Internet → **ALB** in public subnets → EC2/ASG private → **RDS** private; **SG** allows 443 from world to ALB, app port from ALB SG only, DB port from app SG only.
4. **Stop/terminate** stray VM; remove **unused NAT/EIP**; set **default region ap-south-1**; **tags + budgets + nightly Lambda/scheduler stop**.
5. AWS: **IAM role** for CI with `s3:PutObject` on `arn:.../artifacts/*` only. GCP: **service account** with `roles/storage.objectCreator` on the bucket (or a managed folder / IAM Condition limiting to the `artifacts/` prefix).
6. **Azure App Service** or **EC2/VM small + autoscale** for steady UX; **Functions/Lambda** poor alone for long export—use **batch job on queue** Sunday.
7. Lock-in fear real but **triple operational burden**; prefer **containers + Postgres** portable; multi-cloud for DR/active-active is expensive overkill for campus API; suggest **one primary cloud + IaC**.
8. **Amazon RDS for PostgreSQL** `ap-south-1`; **Cloud SQL for PostgreSQL** `asia-south1`; **Azure Database for PostgreSQL – Flexible Server** `centralindia`—managed PostgreSQL per vendor (Azure SQL is SQL Server, not Postgres).
9. S3/GCS **object create event** → Lambda/Function → write thumbnail back to bucket; metadata in **private RDS/Cloud SQL** needs **VPC connector / VPC-attached function** and **NAT** if calling external APIs.
10. **SaaS** = use vendor’s finished app (M365); **App Service auth** = PaaS feature hosting **your** code—layer differs though both touch Entra logins.

## Interview angle

Record 60-second answers for **5** and **7**—policy intent and multi-cloud push-back appear repeatedly in senior mock panels.

Q: Summarise this course in four bullets for revision night.
A: (1) Three hyperscalers share regions, IAM, VPC, object storage, VMs, managed DB, serverless—names differ. (2) Place workloads in **India regions**; design **public/private tiers**. (3) **Guard bills** with tags, budgets, shutdown. (4) Map every product to **cloud-models layer** in vivas.
T: Revision