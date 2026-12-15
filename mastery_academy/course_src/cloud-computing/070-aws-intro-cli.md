---
id: cc-aws-intro
title: AWS accounts, CLI and naming
level: 2
minutes: 15
module: Part 3: AWS in depth
---
**Amazon Web Services** is the reference dialect many Indian labs teach first. An **AWS account** is the billing and security boundary: everything from Mumbai EC2 to IAM users lives inside. If cloud-models gave you **IaaS vocabulary**, this part maps it to **EC2, S3, VPC, IAM**—the quartet behind half of AWS Academy syllabi.

## Account and organisation mental model

One email can own an account. Serious teams use **AWS Organizations** with **Organizational Units** for prod vs lab. Students usually get a **single sandbox account**—treat it like a shared hostel room: tag everything, shut down nightly.

| Object | Purpose |
|---|---|
| Account ID | 12-digit identifier in ARNs |
| Region | Where resources live (`ap-south-1`) |
| ARN | Globally unique resource name for policies |

## Naming and tags

Consistent names (`fest-api-prod-as1`) beat `test2-final-FINAL`. **Tags** power cost reports: `Project=SkillGrid`, `Owner=student-id`. S3 bucket names are **globally unique**—`college-fest-2025` is probably taken; add entropy.

## AWS CLI setup

Profiles separate college lab from personal experiments. **Never** paste access keys into Slack; use `aws configure` locally or environment variables in CI with secret stores.

```bash
# nocheck
aws configure list
export AWS_PROFILE=college-lab
aws sts get-caller-identity
aws ec2 describe-instances --region ap-south-1 --max-items 5
```

**Output formats**: `--output table` for humans, `--query` with JMESPath for scripts—handy when a script lists unstopped instances before bed check.

## Console vs IaC preview

Click-ops gets you through week one; **CloudFormation** or **Terraform** appear in internships. This course stays CLI-first so you recognise what consoles automate underneath.

## Under the hood

Every API call is signed with credentials; **IAM policy** evaluation happens in a central engine. Regional services (EC2) vs global (IAM) affect **where** CLI commands must set `--region`.

Indian student story: AWS Academy assignment “launch t3.micro in Mumbai” exercises account, VPC default, key pair, and security group—same primitives a startup uses before Series A.

> warn: **Default VPC wide-open SSH** is fine for five minutes of panic learning—lock it down before leaving the lab PC.

> tip: In interviews, pair **service** with **category**: “S3 object storage, EC2 compute IaaS”—echoes cloud-models layers.

## Campus lab workflow

Most AWS Academy modules follow the same rhythm: sign in through the **AWS Academy (Vocareum) lab button**, open **CloudShell** or local CLI, select **Mumbai region** in the console banner, then create resources inside the **default VPC** until the networking lesson clicks. Document every resource ID in your lab journal—vivas sometimes ask “how did you prove that instance was yours?” with tags or `describe` output screenshots.

When teammates pair-program, give each person their own **IAM Identity Center** user (or IAM user in a personal sandbox) instead of sharing one password. Rotation becomes possible; CloudTrail shows **who** deleted the S3 bucket at midnight before submission.

## Interview angle

Know **shared responsibility** AWS table: provider patches hypervisor; you patch guest OS on EC2. Know **ap-south-1** as Mumbai. Know difference between **IAM user** and **role**. If asked “first three services you touch,” many teams answer **IAM, VPC, EC2**—identity, network, compute—in that order.

?? S3 bucket names are? | Per-account only | Globally unique across AWS* | Per-region | Bucket namespace is worldwide.
?? `aws sts get-caller-identity` shows? | VPC CIDR | Current principal and account* | S3 bill | Who your CLI credentials authenticate as.
?? Best daily driver credential for humans? | Root user | IAM Identity Center (SSO) user with MFA* | Public keys in repo | Root is break-glass only.

Q: Why ARNs in policies instead of only names?
A: Names collide across accounts; **ARNs** encode account, region, and resource path for unambiguous authorisation—exam and production requirement.
T: AWS