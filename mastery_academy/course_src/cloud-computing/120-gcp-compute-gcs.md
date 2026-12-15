---
id: cc-gcp-core
title: Compute Engine and Cloud Storage
level: 2
minutes: 16
module: Part 4: Google Cloud
---
GCP’s **IaaS** backbone is **Compute Engine (GCE)** virtual machines plus **Cloud Storage (GCS)** buckets for objects. The pairing mirrors AWS EC2 + S3—your cloud-models **rent plot + file warehouse** story—with nuances: **persistent disks** are regional/zonal, **machine types** are customisable per vCPU/RAM, and **preemptible/Spot VMs** discount batch jobs across Indian university GPU experiments.

## Compute Engine essentials

Pick **machine family** (e2, n2, c2), **boot image** (Debian, Ubuntu, COS), **disk type** (pd-balanced, pd-ssd), **network tags** for firewall rules. **Startup scripts** automate package installs.

| Concept | GCP term |
|---|---|
| Auto scaling group | Managed Instance Group (MIG) |
| Elastic IP | External static IP (use sparingly) |
| User data | Startup script metadata |

**Live migration** during host maintenance reduces reboot surprises—nice interview trivia for managed hyperscaler ops.

## Cloud Storage classes

| Class | Pattern |
|---|---|
| Standard | Hot data |
| Nearline | Monthly access |
| Coldline | Quarterly access (90-day minimum) |
| Archive | Yearly-or-less, long-term audits (365-day minimum) |

**Uniform bucket-level access** simplifies IAM; avoid legacy ACL soup. **Lifecycle rules** move log exports to cheaper tiers after placement season ends.

**Signed URLs** and **IAM conditions** gate private downloads—same pattern as S3 pre-signs.

## Networking tie-in

VM **network tags** (`http-server`) attach firewall rules allowing `:80/:443`. Internal services sit on **private IP** only; **Cloud NAT** gives outbound internet from private subnets—parallel to AWS lesson.

```bash
# nocheck
gcloud compute instances create skillgrid-lab --zone=asia-south1-a \
  --machine-type=e2-micro --image-family=debian-12 --image-project=debian-cloud \
  --tags=http-server
gcloud storage buckets create gs://skillgrid-lab-bucket-unique --location=asia-south1
gcloud storage cp syllabus.pdf gs://skillgrid-lab-bucket-unique/public/
```

`gsutil` is legacy; use `gcloud storage` for new scripts.

## Under the hood

GCS **strong consistency** for list after upload simplifies exam answers vs historic eventual consistency folklore. **Persistent disk snapshots** incremental chain for backup; **regional disks** pair with regional MIG for HA narratives.

Indian workload: intra-college **proctoring log upload**—agents on GCE push evidence files to Nearline bucket; invigilator dashboard reads via signed URLs.

**Shielded VMs** and **OS patch management** appear in security electives; you do not need kernel details for placements but should admit **you** schedule reboots after critical CVEs—the same shared-responsibility line cloud-models drilled for IaaS.

> warn: **External IPs left on idle VMs** cost money and attract scanners—delete or stop instances; use IAP TCP forwarding for SSH.

> tip: Say **GCE + GCS** when interviewer asks “GCP equivalent of EC2 and S3”—fast mapping wins half the mark.

## Interview angle

Compare **S3 vs GCS** naming (buckets, projects), **IAM binding model** (`principal + role + resource`). Mention **committed use discounts** vs sustained use automatic discounts—cost culture.

**Inter-region egress** bill stings when Bengaluru club reads Mumbai bucket daily—keep compute and storage co-located unless DR story explicitly needs copy.

?? MIG provides primarily? | Object storage | Autoscaling groups of VMs* | DNS only | Replica pools behind autoscaler.
?? Nearline class suits? | Real-time OLTP | Monthly-access archives* | CDN edge | Infrequent access with low latency retrieve.
?? Network tags used for? | Billing tags only | Applying firewall rules to VM sets* | SSL certs | Tag-driven VPC firewall targeting.

Q: When pick custom machine type?
A: When bundled sizes waste RAM or CPU for your **exact** Django or Spring workload—pay for fit, not padding.
T: GCP