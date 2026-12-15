---
id: cc-gcp-intro
title: GCP projects and gcloud
level: 2
minutes: 15
module: Part 4: Google Cloud
---
**Google Cloud Platform (GCP)** organises work in **projects** under **billing accounts**, not a single flat account like small AWS sandboxes. A campus AI club might run `fest-ml-2025` as one project and `shared-lab` as another so invoices and IAM boundaries stay legible. Cloud-models **PaaS** thinking maps cleanly to GCP’s opinionated defaults and strong **data analytics** story—even if your semester only touches Compute Engine and Cloud Storage.

## Projects and hierarchy

| Level | Role |
|---|---|
| Organization | College/university root (optional) |
| Folder | Department groupings |
| Project | Unit of billing, IAM, APIs |
| Resources | VMs, buckets, networks |

Enable **APIs** per project before `gcloud` calls succeed—`compute.googleapis.com`, `storage.googleapis.com`, etc.

## Identity

Humans use Google accounts; workloads use **service accounts** (emails like `svc@project.iam.gserviceaccount.com`). **Roles** are IAM bindings: `roles/viewer`, `roles/compute.admin`. Prefer **Workload Identity** over downloading JSON keys—same lesson as AWS roles.

## gcloud CLI

`gcloud config configurations` switch between college and personal. Set **default region/zone** `asia-south1-a` for Mumbai labs.

```bash
# nocheck
gcloud auth login
gcloud config set project fest-lab-2025
gcloud config set compute/region asia-south1
gcloud config set compute/zone asia-south1-a
gcloud projects list
gcloud services enable compute.googleapis.com storage.googleapis.com
```

**Cloud Shell** in browser gives ephemeral VM with gcloud preinstalled—great for viva when laptop Wi‑Fi fails.

## Under the hood

**Resource hierarchy** inherits IAM deny/allow policies downward; **organization policies** can block external IPs on VMs—admin guardrails students meet in internships.

Quota differs from billing cap: you can hit **CPU quota zero** until quota request form approved—plan hackathon capacity early.

Indian student angle: GCP credits via **Google Cloud Skills Boost** or faculty grants often fund **BigQuery** demos; even non-data roles should name **asia-south1** in interviews.

`gcloud compute ssh` uses OS Login or metadata keys—prefer **IAP tunnel** when VMs lack public IP, matching zero-trust stories campuses repeat during cyber awareness weeks. Billing export to BigQuery sounds advanced but is how startups explain “which project burned credits during fest week?” in one SQL chart.

> warn: **Service account JSON keys** on GitHub leak like AWS keys—use metadata server on GCE/Cloud Run instead.

> tip: Translate AWS mental map: **project ≈ tagged account slice**, **VPC ≈ VPC network**, **GCE ≈ EC2**, **GCS ≈ S3**.

## Interview angle

Contrast GCP **project-first** billing with AWS **account-first**. Mention **Shared VPC** when central IT hosts networking for multiple student projects—common in university setups.

Label picker habit: every `gcloud` command benefits from `--project` flags in scripts even if default is set—prevents accidental deploy to professor’s production project when you copied commands half-asleep before exam week.

?? Default compute zone setting affects? | Global IAM | Where zonal resources launch* | Credit card brand | Zone for GCE disks and VMs.
?? Enabling APIs first is required because? | Marketing | Services are disabled until enabled per project* | DNS | GCP gates client access to APIs.
?? Service accounts represent? | Students only | Machine/workload identities* | Domains only | Non-human principals for apps.

Q: Why folders under an organization?
A: To **delegate admin** and apply policies by department without merging all student projects into one flat list—governance scalability.
T: GCP