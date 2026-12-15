---
id: cm-shared-resp
title: Shared responsibility and security
level: 3
minutes: 14
module: Part 5: Compare and secure
---
Cloud security questions are really **who patches what** questions. After a campus scandal about leaked mark sheets or fest registration data, auditors do not care that “we use AWS”—they care **which console setting** was wrong and **who** had admin access.

Shared responsibility is the framework that keeps support engineers from blaming the provider for SQL injection and keeps cloud fans honest about misconfigured buckets. DPDP-era conversations on campus increasingly ask **where** copies of student ID scans live and **who** can delete them—those answers sit in the customer column for most SaaS admission tools.

## Shared responsibility model (simplified)

| Model | Provider secures | Customer secures |
|---|---|---|
| IaaS | Hardware, hypervisor, physical DC | OS, apps, data, network rules |
| PaaS | Runtime, platform | App code, auth, data |
| SaaS | App, platform, hardware | Strong passwords, MFA, **what data you upload** |

| Failure story | Model | Typical owner |
|---|---|---|
| Public bucket of hall tickets | IaaS/PaaS storage config | Customer |
| Vendor patches CRM XSS | SaaS | Provider patch; customer tests integrations |
| Weak dean password | SaaS / any | Customer identity practice |

## How it works

Providers publish **shared responsibility matrices** because law and contracts need clear lines. Physical security—guards, generators, disk destruction—stays with the vendor. Identity in the cloud starts at **your** directory: who may create VMs, who may read admission scans. Encryption offers **in transit** (TLS) and **at rest** (KMS-managed keys); turning them on is often a customer toggle. Logging must be **enabled**; default silence hides intrusions until parents complain. In SaaS, the vendor pentests the app, but you still choose **which fields** to store—uploading unmasked Aadhaar when a hash would suffice is a policy failure on campus, not a magic cloud fix.

## Student-friendly controls (name them in exams)

- **MFA** on admin accounts (Workspace, AWS root — enable MFA on root, then use IAM Identity Center (SSO) users instead of root).
- **Least privilege IAM** — lab role can only touch one bucket.
- **Encryption at rest** — disk / bucket encryption toggles.
- **Encryption in transit** — HTTPS only.
- **Audit logs** — who exported the placement database last week.

## Data location

For Indian institutions, ask: **which region** stores backups? Contracts may require **India** storage for student PII.

> warn: **“We moved to cloud so security is solved”** is false. **Misconfigured S3 bucket** exposing mark sheets is **your** mistake in IaaS/PaaS.

> tip: Memorise the phrase **security *of* the cloud vs security *in* the cloud**—it cleanly opens a 5-mark answer without rambling vendor names.

## Interview angle

Pick one Indian example (admission scans, fee receipts) and assign duties across provider vs college IT vs student developers. Mention MFA and least privilege even if the question sounds theoretical.

?? Leaked assignment PDFs in a public S3 bucket — whose fault in IaaS? | AWS CEO | Customer misconfiguration* | Internet provider | Customer owns bucket policy.
?? In SaaS CRM, who must enable MFA for sales staff? | Salesforce automatically for all | Customer admin* | Customers’ customers | Tenant admin configures identity.

Q: What is the difference between security **of** the cloud vs security **in** the cloud?
A: **Of** the cloud = provider protects infrastructure. **In** the cloud = **you** protect workloads, data, identities, and app bugs — model varies by IaaS/PaaS/SaaS.
T: Security