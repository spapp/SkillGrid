---
id: cc-aws-ec2
title: EC2, AMIs and EBS
level: 2
minutes: 16
module: Part 3: AWS in depth
---
**Elastic Compute Cloud (EC2)** is AWS’s flagship **IaaS** VM: pick an **AMI** image, instance **type** (CPU/RAM), storage, security group, and you have a Linux or Windows host in minutes—same story as cloud-models “rent the building, bring the kitchen.” Indian labs love EC2 for Java/Python backends because it mirrors on-prem servers interns already imagine.

## Instance families (skim level)

| Family | Use hint |
|---|---|
| t* | Burstable dev/test |
| m* | General balanced |
| c* | CPU-heavy batch |
| r* | Memory-heavy DB cache |

**On-demand** pays per second; **Spot** discounts interruptible work; **Reserved** saves steady prod. For semester projects, **t3.micro/t3.small** in Mumbai with **auto-stop** beats heroic sizing.

## AMIs

An **Amazon Machine Image** is boot disk template: Amazon Linux, Ubuntu, Windows. You can snapshot golden images for hackathon nodes preloaded with Node and nginx. **User data** scripts run at first boot—cloud-init style package installs without manual SSH clicking.

## EBS volumes

**Elastic Block Store** attaches network disks to EC2. Root volume holds OS; add gp3 for database files. **Delete on termination** checkbox decides if disk survives instance death—classic exam trap when students lose project data.

Snapshots live in S3-backed infrastructure; copy snapshots across regions for DR drills your college may only simulate on paper.

## Under the hood

Nitro hypervisor isolates tenants; **instance store** (ephemeral) differs from EBS—know which loses data on stop. **Placement groups** matter for HPC, rarely for fest APIs.

Networking recap: instance gets **private IP** in subnet; optional **Elastic IP** maps public address—since Feb 2024 every public IPv4, including attached Elastic IPs, is billed hourly ($0.005/hr). **IMDSv2** for role credentials—harden against SSRF homework stories.

```bash
# nocheck
aws ec2 run-instances --image-id ami-0f5ee92e2d63afc01 --instance-type t3.micro \
  --subnet-id subnet-abc --security-group-ids sg-abc --key-name lab-key \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=skillgrid-lab}]' \
  --region ap-south-1
```

Indian example: training cell hosts **mock coding judge** on one EC2 with autoscaling group during inter-college contest—scale out when queue depth rises. Between contests, shrink to one **t3.small** so FinOps stays friendly—same instance families you will justify in placement case studies.

**Key pairs** prove SSH identity; `.pem` files belong in `chmod 400` territory, never in Telegram groups. If you lose the key, you snapshot data volumes, launch fresh instance, reattach EBS—recovery drill worth practising once in lab.

> warn: **Stopping vs terminating**—terminate deletes default root unless configured otherwise; students cry every semester.

> tip: Map **EBS ≈ attached disk**; **S3 ≈ files over HTTP**—different consistency and backup patterns.

## Interview angle

Describe boot flow: AMI → instance → EBS root → security group → key pair SSH. Mention **horizontal scaling** via ASG + ALB, not one giant VM.

?? Data on instance store (ephemeral)? | Persists after stop | Lost on stop/terminate* | Auto-backed up | Ephemeral for temp/cache only.
?? Spot instances suit? | Licensed ERP 24×7 | Batch/fault-tolerant workloads* | Primary DB | Interruptible with savings.
?? IMDS hardening prevents? | S3 overwrite | SSRF stealing instance role creds* | DNS loops | Metadata service abuse from apps.

Q: When choose EBS gp3 over instance store?
A: When you need **durable disk independent of instance lifecycle**—databases, project files, anything that must survive stop/start.
T: AWS