---
id: cc-iam
title: Identity — users, roles, policies
level: 2
minutes: 14
module: Part 2: Identity and network
---
Cloud-models reminded you that **shared responsibility** includes **who can log in**. **Identity and Access Management (IAM)** is the universal gate across AWS, GCP and Azure: humans, services, and temporary credentials all prove **who** they are, then policies decide **what** they may touch. One weak lab password has leaked more internal marks than any “advanced hacker tool” slide.

## Why IAM before networking

You cannot safely draw VPC diagrams if every intern shares `admin/admin`. Interviews ask for **least privilege**: the placement portal CI user may push containers but not read production database snapshots. Regulatory stories in India—who accessed scholarship records—start with **audit logs of IAM actions**.

| Concept | AWS | GCP | Azure |
|---|---|---|---|
| Human identity store | IAM Identity Center (SSO) users | Cloud Identity / Google accounts | Microsoft Entra ID (users) |
| Policy language | JSON IAM policy | IAM binding + role | Azure RBAC JSON |
| Machine identity | IAM role → EC2/Lambda | Service account | Managed identity |
| Federation | IAM Identity Center / SAML | Workforce / Workload Identity | Entra enterprise apps |

## How it works

Authentication proves identity (password, MFA, short-lived token). Authorisation asks: **on this resource, is action X allowed?** Policies attach to **users, groups, roles, or resources** depending on cloud. **Deny wins** over allow in AWS-style evaluation; GCP and Azure have similar explicit deny paths—exam favourite.

**Roles for workloads** beat long-lived keys: an app on a VM assumes a role; keys never sit in `config.json` on disk. When your Flutter app talks to cloud, the **backend** holds cloud credentials—not the APK.

## Under the hood

Policy documents list **effect, actions, resources, conditions** (IP, MFA present, tag value). **Permission boundaries** and **organization policies** cap what a sub-account can escalate—relevant in multi-college SaaS startups, not just Fortune 500. **CloudTrail / Audit Logs / Activity Log** record `AssumeRole`, `CreateUser`, `SetBucketPolicy`—your forensic trail.

Indian placement analogy: IAM is the **security desk at college fest**—wristband colour (role) determines stage, kitchen, and backstage; sharing wristbands is account sharing and gets you fired in real jobs.

```bash
# nocheck
aws sts get-caller-identity
gcloud auth list
az account show --query user
```

> warn: **Never use root or global admin for daily lab work.** Enable MFA on owner accounts; one phishing email against a professor’s admin login can delete every student bucket.

> tip: Link cloud-models **SaaS multi-tenancy**: IAM separates **customers** at infrastructure layer; your app must still filter `tenant_id` in SQL—two different locks on the same door.

## Interview angle

Structure answers: **identity** (who), **authentication** (proof), **authorisation** (policy), **auditing** (logs). Give example: “CI role can `s3:PutObject` only to `arn:.../build-artifacts/*`.”

?? Best practice for EC2 accessing S3? | Hard-code access keys on disk | Instance/task IAM role* | Public bucket | Roles rotate credentials without embedding keys.
?? Least privilege means? | Everyone is admin | Minimum permissions needed for job* | No MFA | Grant only required actions.
?? IAM fixes which class of leak? | SQL injection in app | Stolen cloud console/API access* | XSS in brochure site | Cloud credential misuse; app bugs still your code.

Q: Difference between authentication and authorisation?
A: Authentication verifies **who you are**; authorisation decides **what you may do** after identity is known. Vivas punish mixing the words.
T: Security