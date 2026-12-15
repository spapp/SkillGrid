---
id: cc-regions
title: Regions, zones and edge
level: 1
minutes: 13
module: Part 1: Start here
---
When you rented “a server” in cloud-models, you implicitly picked **where** it lived. Geography controls **latency**, **disaster recovery**, and increasingly **data residency** conversations in Indian college projects tied to Aadhaar-adjacent workflows or state-government MoUs. Regions and zones are the map every console hides behind a dropdown.

## Why geography matters

A fest ticketing API hosted only in `us-east-1` feels sluggish on Jio Wi‑Fi in Pune. A training cell storing alumni data may need a **explicit India region** argument for their audit checklist—even when law nuances are beyond your semester syllabus, **you** must know the knob exists.

| Term | AWS | GCP | Azure |
|---|---|---|---|
| Geography unit | Region (e.g. `ap-south-1`) | Region (e.g. `asia-south1`) | Region (e.g. Central India) |
| Isolated datacentre cluster | Availability Zone (AZ) | Zone | Availability Zone |
| Edge / CDN POP | CloudFront PoP | Cloud CDN / Media CDN | Azure Front Door / CDN |

## How it works

A **region** is a labeled area (often a country or part of one) made of multiple **zones**: separate buildings with independent power and networking. You place VMs and databases in specific zones; spreading across two zones is the textbook answer for “survive one fire.” **Edge locations** cache static files closer to users—think placement brochure PDFs downloaded thousands of times during drive week.

Not every service is **regional** vs **global** in the same way: IAM in AWS is global to the account; an S3 bucket name is global; a VM is zonal. Mixing these rules causes exam traps and real outages when students clone a lab template into the wrong dropdown.

## Under the hood

Backbone links connect zones inside a region with low latency. Cross-region traffic costs more and adds milliseconds—relevant when your **primary DB** is in Mumbai but a mis-clicked **backup bucket** lands in Singapore. Providers publish **SLAs per product**; multi-AZ RDS-style setups buy you uptime stories at extra rupees.

Indian analogy: regions are **metro cities**; zones are **campus blocks** within one city; edge caches are **food stalls near the venue** so the main kitchen is not overwhelmed.

## Practical picks for students

| Workload | Sensible default | Why |
|---|---|---|
| College demo API | Single zone in India region | Cheapest; acceptable if lab tears down nightly |
| Hackathon finalist | Multi-zone if free tier allows | Survives single AZ blip during judge demo |
| Static fest site | Object storage + CDN | Edge serves posters; origin stays in one region |

```bash
# nocheck
aws ec2 describe-regions --region ap-south-1 --query 'Regions[].RegionName' --output table
gcloud compute regions list --filter="name~asia-south"
az account list-locations --output table
```

> warn: **Deleting the wrong region’s resource** does not undo another region’s bill. Tag resources with `project=fest-2025` and set **default region** in your CLI profile to avoid orphan VMs abroad.

> tip: In interviews say **“place users and data close, place redundancy across zones, place static assets on CDN.”** Three phrases beat memorising seventeen region codes.

## Interview angle

Expect: “What is the difference between region and AZ?” Answer with **one failure scenario**—single AZ down, app still serving from second AZ—and mention **Mumbai regions** by name for Indian credibility.

?? Best pattern for surviving one datacentre failure in same city? | Two regions only | Two+ zones in one region* | One zone, bigger VM | Zonal redundancy within region.
?? CDN mainly improves? | Database joins | Latency for cached static content* | IAM policy size | Edge caches popular assets near users.
?? Data residency discussions usually start with? | Font choice | Which region stores primary data* | IDE theme | Region choice anchors compliance talks.

Q: Can you rely on a single availability zone for a production fee portal?
A: Only if stakeholders accept downtime when that zone fails. Exams expect you to know **multi-AZ** as the default serious answer, with cost trade-off stated honestly.
T: Architecture