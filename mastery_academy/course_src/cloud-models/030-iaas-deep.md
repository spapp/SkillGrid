---
id: cm-iaas
title: IaaS — infrastructure you configure
level: 2
minutes: 16
module: Part 2: IaaS in depth
---
**Infrastructure as a Service (IaaS)** means you rent **fundamental computing resources**: virtual machines, virtual networks, block storage, public IP addresses, load balancers, and often object storage buckets. You assemble them like Lego; the provider runs the data centres. For many engineering colleges, the first hands-on cloud lab is IaaS—spinning a VM, installing MySQL, hosting a mini project portal—because it mirrors the mental model of “our server in the CS lab,” only the rack is in Mumbai or Hyderabad instead of the basement.

This is the model closest to **owning servers**, except the metal is shared and billed by the hour or second. Placement interviewers assume IaaS fluency when they say “design a three-tier app on AWS”: they expect you to name VPC, subnets, security groups, and where the database lives—even if you later argue for managed services.

## Why teams pick IaaS

- Full control: custom kernel modules, legacy .NET on Windows Server, odd ports.
- **Lift-and-shift**: move a college ERP VM from lab to cloud with minimal code change.
- Compliance: choose region (e.g. **Mumbai** `ap-south-1` on AWS) for data residency conversations.
- Training value: sysadmin skills (firewalls, SSH keys, disk resize) still matter for hybrid careers.

## What you still do

1. Choose instance size (2 vCPU, 4 GB RAM — like picking lab PC specs).
2. Open firewall ports (only 443, not every port — **watch out** in vivas).
3. Patch OS, install MySQL, configure backups.
4. Scale by adding VMs or bigger sizes; add a load balancer in front.

## Under the hood

The **hypervisor** maps your vCPU to physical cores, often **oversubscribing** because not every VM peaks together. Block storage replicates inside the DC, but you still need **application backups**. A **VPC** is your private routing domain; **security groups** are firewalls on NICs. Traffic from a hostel browser hits regional edge networks you chose at launch. Unpatched guest software on the VM remains **your** incident.

## Common IaaS building blocks (names you will hear)

| Service type | Typical AWS name | What it is |
|---|---|---|
| Virtual machine | EC2 | A computer in the cloud |
| Disk on VM | EBS | Persistent drive for EC2 |
| File/object store | S3 | Buckets for PDFs, images |
| Virtual network | VPC | Your private LAN in cloud |
| Public IP / DNS | Elastic IP, Route 53 | Reachability |

| Campus use case | Typical IaaS pieces |
|---|---|
| Project demo site | 1 small VM + HTTPS |
| Training portal PDFs | Object storage + CDN |
| Internal proctoring tool | VPC + private subnet + bastion SSH |

> tip: In **system design** interviews, IaaS is the default assumption when they say “design on AWS” unless they push you toward **managed** databases (PaaS-style).

## Mental model: fee payment server

A college hosts **fee payment APIs** on two EC2 instances behind a load balancer, MySQL on RDS (managed — blurring toward PaaS), PDF receipts in S3. The **app team** still deploys WAR files and tunes JVM heap. During fee day, autoscaled instances handle UPI webhooks; on ordinary Tuesdays, one instance might suffice if someone remembered to scale in.

```bash
# Illustration only — checks reachability (requires internet)
# nocheck
curl -sI https://aws.amazon.com | head -n 1
```

> warn: **Stopped VM still costs** for attached disks and IPs in many setups. Students blow project credits by leaving instances running after labs.

## Interview angle

Explain IaaS as **maximum flexibility, maximum ops**. Contrast with why you would add managed RDS instead of MySQL on the same VM—operations win, not mysticism. Mention **region choice** for Indian student data when asked about compliance at a high level.

?? In pure IaaS, who installs security updates on the Ubuntu VM? | AWS automatically | The student / your team* | The browser vendor | Guest OS is customer responsibility in the classic model.
?? Why might a team lift-and-shift to IaaS before refactoring to PaaS? | They hate clouds | Faster migration with less code change* | SaaS is illegal | Lift-and-shift reduces initial risk; optimize later.

Q: Is a managed database (e.g. RDS) IaaS or PaaS?
A: Interviewers accept **“managed service on top of IaaS”** or **PaaS-like**. What matters: **you do not patch the database engine’s host OS**, but you still design schema, backups, and connection strings.
T: IaaS