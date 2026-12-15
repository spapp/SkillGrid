---
id: cc-gcp-run
title: VPC and Cloud Run
level: 3
minutes: 15
module: Part 4: Google Cloud
---
**Cloud Run** is GCP’s managed **container platform** scaling to zero—squarely in cloud-models **PaaS** territory. Pair it with a well-designed **VPC** so your fest API talks to **Cloud SQL** on private IP without exposing databases to the internet. AWS readers map this to **Lambda + Fargate vibes**; Azure readers think **Container Apps**—but GCP’s DX is famously `gcloud run deploy`.

## VPC recap on GCP

**VPC networks** are global; **subnets** are regional. **Firewall rules** are priority-ordered; **default deny ingress** unless allowed. **Direct VPC egress** (recommended) or a **Serverless VPC Access connector** bridges Cloud Run into private RFC1918 space—critical exam diagram.

| Need | Tool |
|---|---|
| Private Cloud SQL | Private IP + VPC peering |
| Outbound to SaaS | Cloud NAT on subnet |
| Admin SSH to debug VM | IAP tunnel |

## Cloud Run model

Ship a **container image** (Artifact Registry); Cloud Run handles HTTPS URL, autoscaling, per-request billing. **Concurrency** per instance tunes cost vs latency. **Instance-based billing** (formerly “CPU always allocated”) helps background threads—read docs before viva claims.

**IAM**: `roles/run.invoker` on service; public invoker only for truly public static JSON—else add identity tokens.

## Under the hood

Request path hits Google Front End, routes to revision, may **cold start** container. **Minimum instances** reduce cold starts at steady cost—placement demo trade-off. Connectors create **throughput ceiling**—size them from expected concurrent DB connections, not guesswork.

Traffic splits between **revisions** enable canary deploy: route ten percent to new container image before full cutover—safer than single SSH host manual swap during alumni registration hour.

```bash
# nocheck
gcloud run deploy fest-api --image=asia-south1-docker.pkg.dev/PROJECT/repo/api:v1 \
  --region=asia-south1 --allow-unauthenticated \
  --network=default --subnet=run-subnet \
  --set-env-vars=DB_HOST=10.20.0.5
```

That is Direct VPC egress; the older `--vpc-connector=...` flag uses a Serverless VPC Access connector instead.

Indian example: **state scholarship portal prototype**—Cloud Run scales on January rush; Cloud SQL PostgreSQL private; static assets on GCS + Cloud CDN.

Revision checklist: connector region must match service region; min instances cost money; **Artifact Registry** scanning catches vulnerable base images before deploy—one sentence in security interviews shows you think past `gcloud run deploy` glamour.

> warn: **`--allow-unauthenticated` on admin routes** is a grading disaster—split services or add IAM/IAP.

> tip: Contrast **Cloud Run (container)** vs **Cloud Run functions (formerly Cloud Functions)** when interviewer asks serverless on GCP.

## Interview angle

Explain **when Cloud Run beats GCE**: team knows Docker, traffic spiky, hate patching OS. Explain **when GCE wins**: licensed software, long-lived TCP, kernel modules.

Bring **cloud-models PaaS** wording: you ship container revision, platform scales HTTPS—no SSH session to `apt upgrade` Friday night before cultural fest traffic.

?? VPC connector purpose on Cloud Run? | Replace IAM | Reach private IPs in VPC* | Host static site | Serverless to private DB/network.
?? Cloud Run scales primarily on? | Manual ticket | Request traffic and concurrency settings* | EBS size | Per-request autoscaling metric.
?? Private Cloud SQL best exposed via? | Public IP whitelist 0.0.0.0/0 | Private IP in VPC* | Email attachment | Private networking only.

Q: Why not put Cloud SQL on public IP for simplicity?
A: Attack surface and compliance narratives explode; **private IP + authorised paths** is the professional answer students should default to.
T: GCP