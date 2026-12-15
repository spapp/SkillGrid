# SkillGrid — Cloud computing (AWS, GCP, Azure)

> **Artifact source** — paste/upload **this whole file** to Claude; do **not** regenerate lesson text.  
> **Built:** 2026-12-11 from `course_src/` via `tool/build_artifact_md.py`  
> **Path:** `docs/artifacts/artifact-03-cloud-computing-aws-gcp-azure.md`

## Publish steps

1. Attach or paste this file into a Claude **Artifact** request.
2. Ask for **tabs/navigation only** (same structure as module map below).
3. Keep all lesson prose, tables, quiz lines, and Q&A verbatim.

**Artifact 3 of 3** — Hyperscaler platforms (AWS, GCP, Azure)

| Rule | Detail |
|---|---|
| Tabs | **6** — Part 1–2 shared; Part 3 AWS; Part 4 GCP; Part 5 Azure; Part 6 compare |
| Prerequisite | Course / artifact 2 (`cloud-models`) |
| Lessons | Verbatim under `## Lessons` |
| Diagrams | **Required** — render Mermaid D1–D8 in `## Visual diagrams` |
| Prompt | `docs/artifacts/publish-guide.md` § Artifact 3 |

---

## Cloud computing (AWS, GCP, Azure) (`cloud-computing`)

Regions, IAM, networking, core services and serverless on all three hyperscalers — exam and placement depth

**Tabs:** **Artifact 3 of 3** — Hyperscaler platforms (AWS, GCP, Azure)

### Part 1: Start here

- Start here — AWS, GCP and Azure — `cc-start`
- Regions, zones and edge — `cc-regions`
- Billing, free tier and alarms — `cc-billing`
### Part 2: Identity and network

- Identity — users, roles, policies — `cc-iam`
- VPCs, subnets and firewalls — `cc-vpc`
- DNS, load balancing and CDN — `cc-edge`
### Part 3: AWS in depth

- AWS accounts, CLI and naming — `cc-aws-intro`
- EC2, AMIs and EBS — `cc-aws-ec2`
- S3 storage classes and policies — `cc-aws-s3`
- RDS, Lambda and API Gateway — `cc-aws-managed`
### Part 4: Google Cloud

- GCP projects and gcloud — `cc-gcp-intro`
- Compute Engine and Cloud Storage — `cc-gcp-core`
- VPC and Cloud Run — `cc-gcp-run`
### Part 5: Microsoft Azure

- Azure subscriptions and CLI — `cc-azure-intro`
- VMs, Blob storage and Entra RBAC — `cc-azure-core`
- App Service and Azure Functions — `cc-azure-paas`
### Part 6: Compare and practice

- AWS vs GCP vs Azure matrix — `cc-compare`
- Practice scenarios — `cc-practice`

## Course briefing (artifact hero)

| | |
|---|---|
| **Course** | Cloud computing — AWS, GCP, Azure (`cloud-computing`) |
| **Depth** | gen1 platform literacy (~18 lessons) |
| **Prerequisite** | **`cloud-models`** (artifact 2) — you already know IaaS/PaaS/SaaS |
| **Free** | Yes · **Cloud & product** |

**What you will map across three consoles**

| Layer | AWS | Google Cloud | Azure |
|---|---|---|---|
| Account | AWS account | GCP project | Subscription |
| Identity | IAM | Cloud IAM | Microsoft Entra + RBAC |
| Network | VPC | VPC | Virtual network |
| Compute | EC2 | Compute Engine | Virtual Machines |
| Object store | S3 | Cloud Storage | Blob Storage |
| PaaS / serverless | Elastic Beanstalk / Lambda | Cloud Run / Functions | App Service / Functions |

**Tab map**

| Tab | Part | Content |
|---:|---|---|
| 1 | Start | Three clouds; regions; billing |
| 2 | Identity & network | IAM; VPC; DNS/CDN/LB |
| 3 | AWS | EC2, S3, RDS, Lambda sketch |
| 4 | Google Cloud | GCE, GCS, Cloud Run |
| 5 | Azure | VMs, Blob, App Service |
| 6 | Compare & practice | Matrix; scenarios + solutions |

**India region anchors (examples in lessons):** `ap-south-1` (Mumbai), `asia-south1`, Azure Central India.


## Visual diagrams (Claude: render Mermaid → SVG; place per tab)

### D1 — Region → AZ → resources (Tab 1)

```mermaid
flowchart TB
  REG[Region — e.g. Mumbai]
  AZ1[Availability Zone A]
  AZ2[Availability Zone B]
  VM1[VM / instance]
  VM2[Standby / replica]
  REG --> AZ1
  REG --> AZ2
  AZ1 --> VM1
  AZ2 --> VM2
```

### D2 — IAM request flow (Tab 2)

```mermaid
sequenceDiagram
  participant Dev as Developer / CLI
  participant Id as Identity service
  participant Pol as Policy engine
  participant API as Cloud API
  Dev->>Id: Present credentials
  Id->>Pol: Evaluate role + policy
  Pol-->>API: Allow or deny action
  API-->>Dev: Resource created or 403
```

### D3 — VPC topology (Tab 2; reference in 3–5)

```mermaid
flowchart TB
  IGW[Internet gateway]
  PUB[Public subnet — LB]
  PRIV[Private subnet — app / DB]
  IGW --> PUB
  PUB --> PRIV
```

### D4 — Classic web app on cloud (Tab 2, 3–5)

```mermaid
flowchart LR
  U[Users] --> CDN[CDN / edge]
  CDN --> LB[Load balancer]
  LB --> APP[App servers]
  APP --> DB[(Managed database)]
  APP --> OBJ[Object storage — static assets]
```

### D5 — Three-cloud naming map (Tab 1, 6)

```mermaid
mindmap
  root((Hyperscaler map))
    AWS
      IAM
      VPC
      EC2
      S3
      Lambda
    GCP
      Cloud IAM
      VPC
      Compute Engine
      GCS
      Cloud Run
    Azure
      Entra RBAC
      VNet
      VMs
      Blob
      App Service
```

### D6 — AWS slice (Tab 3)

```mermaid
flowchart LR
  subgraph aws["AWS account"]
    IAM2[IAM]
    VPC2[VPC]
    EC2[EC2 + EBS]
    S3[S3]
    RDS[RDS]
    L[Lambda]
  end
  IAM2 --> VPC2 --> EC2
  EC2 --> RDS
  EC2 --> S3
  L --> API[API Gateway]
```

### D7 — Serverless request path (Tab 3–5)

```mermaid
sequenceDiagram
  participant Client
  participant GW as API gateway / HTTP
  participant Fn as Function / Cloud Run
  participant DB as Database
  Client->>GW: HTTPS request
  GW->>Fn: Invoke
  Fn->>DB: Query
  DB-->>Fn: Rows
  Fn-->>Client: JSON response
```

### D8 — Cert / learning flow (Tab 6)

```mermaid
flowchart LR
  M[cloud-models] --> C[cloud-computing]
  C --> CP[AWS Cloud Practitioner style]
  C --> AZ[AZ-900 style]
  C --> GD[GCP Digital Leader style]
  C --> JOB[Internship console work]
```


---

## Lessons


---

## [Part 1: Start here] Start here — AWS, GCP and Azure

If you finished **SkillGrid cloud-models**, you already know IaaS, PaaS and SaaS. This course turns that vocabulary into **three consoles you will actually see** in internships: **Amazon Web Services (AWS)**, **Google Cloud (GCP)** and **Microsoft Azure**. Placement panels rarely ask “which is best”; they ask “what service does what” and “how would you host our fest app in Mumbai without breaking the budget.”

## Why three clouds matter

Indian colleges now run AWS Academy labs, Azure for Students credits, and GCP free-tier experiments in parallel clubs. Your first job might standardise on one vendor, but **interviews assume you can map concepts across all three**. A database is still a database; only the product names change.

| Concern | AWS (common label) | Google Cloud | Azure |
|---|---|---|---|
| Global share / mindshare | Largest catalogue | Strong data/ML story | Enterprise + Microsoft stack |
| Typical Indian entry | `ap-south-1` Mumbai | `asia-south1` Mumbai | `Central India` |
| CLI tool | `aws` | `gcloud` | `az` |
| Account container | AWS account | GCP project | Azure subscription |

## How hyperscalers are alike

Each provider sells **regions** (geography), **identity** (who can click what), **virtual networks** (private IP space), **compute** (VMs and serverless), **object storage** (files at scale), and **managed databases**. You create resources through a web console, REST APIs, or CLIs; **metering** turns every hour and gigabyte into a line item. None of them patch your application code or fix SQL you wrote at 3 a.m.—that stayed true in cloud-models and stays true here.

Think of the three clouds as **different supermarket chains** in the same city: aisles differ, but you still buy rice, dal and oil. Your job is to read labels, not memorise every SKU.

## Under the hood (shared ideas)

**Virtualisation** still sits beneath the console: your “machine” is usually a slice of a physical host. **API-first design** means everything you click can be scripted. **Isolation** between customers is enforced in software; a misconfigured bucket policy is still *your* leak.

## Indian student path

A third-year team building a placement tracker might: store résumé PDFs in **object storage**, run a Spring or Node API on a **small VM or PaaS**, and use a **managed database** so nobody on campus becomes a part-time DBA. Vendor choice is often **credits** and **who already has an account**—not theology.

```bash
# nocheck
# Sanity check: three CLIs installed (versions vary by lab)
aws --version
gcloud --version
az --version
```

> warn: **An account is not a toy.** Root or owner credentials on any cloud can bill real money and expose data. Use **student programmes**, **separate lab accounts**, and **never commit access keys** to a public GitHub repo—even for a hackathon fork.

> tip: Link mentally to cloud-models: **EC2 / Compute Engine / Azure VM = IaaS compute**; **Lambda / Cloud Run / Functions = upper layers** you will meet in later lessons. Say “layer” in vivas, product name in labs.

## Interview angle

Open with: “Three hyperscalers offer the same building blocks with different names.” Give **one Mumbai region** and **one mapping** (S3 ≈ Cloud Storage ≈ Blob). Pick based on **contracts**, **skills**, and **compliance**, not rankings.

?? Which is the best cloud for every Indian startup? | AWS always | Depends on skills, credits and compliance* | Azure only | No universal winner; context drives choice.
?? What did cloud-models teach that this course extends? | Only SaaS | Service models → vendor products* | Only networking | Models first, hyperscaler products second.
?? Root account keys in a public repo risk? | Faster deploys | Credential theft and bill shock* | Better SEO | Keys must stay out of version control.

Q: Why learn all three if most companies pick one?
A: Interviews test **concept transfer**. If you understand VPC once, reading GCP VPC and Azure VNet is faster than starting from zero. Product names expire from memory; patterns do not.
T: Fundamentals

---

## [Part 1: Start here] Regions, zones and edge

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

---

## [Part 1: Start here] Billing, free tier and alarms

Cloud-models taught **OPEX** and elasticity; hyperscaler bills are where that theory becomes a WhatsApp panic message: “Who left the GPU running?” Indian student labs mix **free tiers**, **education credits**, and personal cards linked for verification. **FinOps** is the grown-up name for “look at the invoice before parents do.”

## Why billing is a skill

A single forgotten **xlarge** VM or NAT gateway can exceed a month of hostel mess money. Companies hire specialists; as a junior you are expected to **right-size**, **tag resources**, and **set budgets** on day one. Placement case studies sometimes embed a trick: recommend architecture **and** monthly cost band.

| Billing unit | Typical meter | Student trap |
|---|---|---|
| Compute VM | Per second / hour per size | Leaving instances running |
| Object storage | Per GB-month + requests | Public egress to whole campus |
| Managed DB | Instance hours + storage | Multi-AZ when demo needs single-AZ |
| Serverless | Invocations + GB-seconds | Infinite loop in Lambda |

## How accounts charge

**AWS** consolidates under an account; **GCP** bills per project linked to a billing account; **Azure** uses subscriptions under an enrollment or pay-as-you-go. Free tiers are **not identical**: some services are always-free within caps; others are **12-month new account** promotions. Credits from Azure for Students or AWS Academy expire—calendar them like exam dates.

**Reserved capacity** and **committed use** lower rupee per hour when you run 24×7—but hackathon VMs should use **on-demand** or **spot/preemptible** with autoschedule shutdown instead.

## Under the hood

Providers sample API calls and hypervisor metrics into a **billing pipeline**; invoices lag hours to a day. **Cost allocation tags** (`env=lab`, `owner=rahul`) appear on CSV exports finance loves. **Blended vs unblended** rates matter in enterprise; for you, focus on **Cost Explorer**, **GCP Billing reports**, and **Azure Cost Management**.

## Indian lab hygiene

| Practice | What to do |
|---|---|
| Night shutdown | EventBridge / Cloud Scheduler / Automation runbook stopping non-prod VMs |
| Budget alert | Email at 80% of ₹500 lab cap |
| IAM guardrail | Students get power user, not billing admin |
| After fest | Delete load balancers first—they bill when idle |

```bash
# nocheck
aws budgets create-budget --account-id 123456789012 --budget file://budget.json
gcloud billing budgets create --billing-account=BILLING_ID --display-name="lab-cap"
az consumption budget create --budget-name lab-cap --amount 50 --time-grain Monthly
```

> warn: **Free tier ≠ free forever.** Exceeding caps or keeping resources after credits end charges the card on file. Read the “always free” vs “trial” footnotes per service.

> tip: Tie to cloud-models **OPEX**: cloud rewards small starts but punishes **forgotten always-on**. Say that pairing in interviews when asked about cost culture.

## Interview angle

When asked “how do you control cloud spend,” answer in layers: **architectural** (serverless vs idle VM), **operational** (schedules, right-sizing), **governance** (tags, budgets, alerts). Mention **one personal near-miss** from lab—authenticity beats theory.

?? First line of defence against student bill shock? | Bigger SSD | Budgets and billing alarms* | Dark mode console | Alerts before invoice surprise.
?? Spot / preemptible VMs best for? | Production ERP 24×7 | Fault-tolerant batch or labs* | Licensed dongle apps | Interruptible workloads tolerate loss.
?? Tagging resources helps primarily with? | TLS version | Cost allocation and ownership* | DNS TTL | Tags attribute spend to team or project.

Q: Who pays if AWS Academy credits expire mid-semester?
A: Whatever payment method is attached to the account—often the student or college finance. Credits are **time-boxed grants**, not unlimited education magic.
T: Operations

---

## [Part 2: Identity and network] Identity — users, roles, policies

Cloud-models reminded you that **shared responsibility** includes **who can log in**. **Identity and Access Management (IAM)** is the universal gate across AWS, GCP and Azure: humans, services, and temporary credentials all prove **who** they are, then policies decide **what** they may touch. One weak lab password has leaked more internal marks than any “advanced hacker tool” slide.

## Why IAM before networking

You cannot safely draw VPC diagrams if every intern shares `admin/admin`. Interviews ask for **least privilege**: the placement portal CI user may push containers but not read production database snapshots. Regulatory stories in India—who accessed scholarship records—start with **audit logs of IAM actions**.

| Concept | AWS | GCP | Azure |
|---|---|---|---|
| Human identity store | IAM users (prefer SSO) | Cloud Identity / Google accounts | Microsoft Entra ID (users) |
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

---

## [Part 2: Identity and network] VPCs, subnets and firewalls

After IAM comes **where packets may flow**. A **Virtual Private Cloud (VPC)** is your private address space in a public provider: subnets, routes, and firewalls model the same LAN design your CN syllabus drew on paper—except the wires are software-defined and mistakes become **SSH timeouts** five minutes before a viva demo.

## Why VPCs matter

Every serious workload—campus ERP API, ML batch job, database—sits in a network you control. Default VPCs get you started; production asks for **public subnets** (load balancers) and **private subnets** (databases without public IPs). Placement panels love “**three-tier architecture**” sketched in one minute.

| Piece | AWS | GCP | Azure |
|---|---|---|---|
| Virtual network | VPC | VPC network | Virtual Network (VNet) |
| Subdivision | Subnet per AZ | Subnet (regional) | Subnet |
| Instance firewall | Security Group (stateful) | VPC firewall rules | NSG (stateful) |
| Edge ACL | NACL (stateless, optional) | Hierarchy firewall policies | ASG + NSG combo |

## How it works

You pick a **CIDR** (e.g. `10.0.0.0/16`), carve **subnets** (`10.0.1.0/24` public, `10.0.2.0/24` private), attach an **internet gateway** or **Cloud NAT** for outbound-only private nodes, and attach **route tables** sending `0.0.0.0/0` to the right gateway.

**Security groups / firewall rules** allow least-open ports: `:443` to the world on the load balancer, `:5432` only from app subnet to RDS. Confusing **stateful** vs forgetting return traffic is the #1 lab bug when pinging a DB.

## Under the hood

Hypervisors implement **software bridges and overlays** (VXLAN-style) so your `10.0.x` never collides with another customer’s `10.0.x` on the same metal. **DNS hostnames** inside VPC resolve private instances for service discovery. **VPC peering / Private Service Connect / Private Link** join networks without public internet—common when a college SaaS talks to a partner’s payment VM.

Fest analogy: VPC is **the fenced ground**; subnets are **stall rows**; security groups are **bouncers at each stall** checking ticket type and port number.

```bash
# nocheck
aws ec2 describe-vpcs --query 'Vpcs[].{Id:VpcId,Cidr:CidrBlock}'
gcloud compute networks list
az network vnet list --query '[].{name:name, prefixes:addressSpace.addressPrefixes}'
```

> warn: **0.0.0.0/0 on SSH (port 22)** in a security group is a placement red flag and a real attack magnet. Use bastion, Session Manager, or VPN—and close the world.

> tip: Cloud-models **IaaS** reminder: you patch the OS **and** you design these routes; PaaS later hides some wires but not DNS or public exposure choices.

## Interview angle

Draw **public ALB → private app tier → private DB** in words. State which tier gets a public IP (usually none on DB). Mention **NAT** for private subnet updates without inbound internet.

?? Database subnet should usually? | Have public IP for convenience | Stay private; app tier connects* | Share password in Slack | No direct internet on data tier.
?? Stateful security group means? | Return traffic allowed for established sessions* | Blocks all egress | Replaces IAM | Tracks connection state for allow/deny.
?? NAT gateway role? | Host websites | Outbound internet from private subnets* | Replace DNS | Private instances initiate outbound without inbound.

Q: Why two subnet tiers for a simple college API?
A: **Defence in depth**: compromise of a web node should not expose database management ports to the entire internet. Exams reward the pattern even if scale is tiny.
T: Networking

---

## [Part 2: Identity and network] DNS, load balancing and CDN

Users type `fest.college.ac.in`—they do not type `10.0.4.27`. **DNS** resolves names; **load balancers** spread traffic across healthy app instances; **CDNs** cache static bytes at edge PoPs so a thousand students downloading timetables does not melt one origin server. Together they are the **front door** every cloud exam sketches after VPC basics.

## Why the edge layer

A single VM dies during judge demos; a load balancer routes around it. A brochure-heavy placement site needs **CDN** so Mumbai students hit a nearby cache. DNS is also your **failover knob**: point `api.` to a maintenance page without redeploying mobile apps—if TTL allows.

| Service | AWS | GCP | Azure |
|---|---|---|---|
| DNS | Route 53 | Cloud DNS | Azure DNS |
| L7 HTTP load balancer | ALB | HTTP(S) LB | Application Gateway |
| CDN | CloudFront | Cloud CDN | Azure CDN / Front Door |
| Health checks | Target group health | Backend health | Probe |

## How DNS works

**Registrar** holds your domain; **authoritative DNS** (often Route 53 hosted zone) answers queries with **A/AAAA/CNAME** records. **TTL** controls cache lifetime—low TTL for migrations, higher for stability. **Alias** records in AWS can point apex domains to load balancers elegantly.

Students often confuse **DNS name** with **SSL certificate name**—both must match `www` vs apex or browsers show warnings during hackathon HTTPS setup.

## Load balancing

Layer 4 balancers shuffle TCP; **layer 7** understands HTTP paths (`/api` vs `/static`). Attach instances or containers to **target groups**; health checks remove sick nodes. **Sticky sessions** help legacy apps but hurt stateless APIs—know the trade-off for semester projects using JWT instead.

## CDN behaviour

Origin (S3, Blob, or custom nginx) holds truth; **edge caches** store copies. **Cache-Control** headers decide freshness. Purge/invalidate when you fix a typo on the fest poster—otherwise students see yesterday’s date.

Indian traffic spike: **placement results day** is classic CDN + read-heavy object storage; dynamic marks still hit API and DB behind the balancer.

```bash
# nocheck
dig +short fest.example.edu IN A
aws cloudfront create-invalidation --distribution-id DIST_ID --paths "/posters/*"
```

> warn: **DNS propagation and certificate validation** can take minutes to hours—do not start HTTPS cutover five minutes before a national webinar demo.

> tip: Tie to **regions lesson**: CDN is global/edge; origin stays regional—billing for egress still matters when cache misses.

## Interview angle

Explain **three-hop path**: client → DNS → LB → app pool; static path: client → DNS → CDN → (miss) origin. Mention **health checks** and **single point of failure** if you only have one LB AZ—multi-AZ LB is the fix.

?? CDN reduces load on origin primarily for? | Write-heavy APIs | Cacheable static assets* | Database transactions | Images, JS, CSS, PDFs repeat across users.
?? CNAME at zone apex (bare domain) issue? | Always works | Often needs ALIAS/ANAME patterns* | Illegal in India | Apex CNAME restrictions vary; providers offer aliases.
?? Layer 7 LB advantage over layer 4? | Faster TCP only | Path/host-based routing and TLS* | Cheaper always | HTTP-aware routing rules.

Q: Why not point students directly at one EC2 public IP?
A: You lose **health-based failover**, **horizontal scale**, and **clean certificate management** on a stable hostname. Acceptable for a one-hour lab; unacceptable for production narrative in interviews.
T: Architecture

---

## [Part 3: AWS in depth] AWS accounts, CLI and naming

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

Most AWS Academy modules follow the same rhythm: sign in as **IAM user**, open **CloudShell** or local CLI, select **Mumbai region** in the console banner, then create resources inside the **default VPC** until the networking lesson clicks. Document every resource ID in your lab journal—vivas sometimes ask “how did you prove that instance was yours?” with tags or `describe` output screenshots.

When teammates pair-program, give each person an IAM user instead of sharing one password. Rotation becomes possible; CloudTrail shows **who** deleted the S3 bucket at midnight before submission.

## Interview angle

Know **shared responsibility** AWS table: provider patches hypervisor; you patch guest OS on EC2. Know **ap-south-1** as Mumbai. Know difference between **IAM user** and **role**. If asked “first three services you touch,” many teams answer **IAM, VPC, EC2**—identity, network, compute—in that order.

?? S3 bucket names are? | Per-account only | Globally unique across AWS* | Per-region | Bucket namespace is worldwide.
?? `aws sts get-caller-identity` shows? | VPC CIDR | Current principal and account* | S3 bill | Who your CLI credentials authenticate as.
?? Best daily driver credential for humans? | Root user | IAM user/SSO with MFA* | Public keys in repo | Root is break-glass only.

Q: Why ARNs in policies instead of only names?
A: Names collide across accounts; **ARNs** encode account, region, and resource path for unambiguous authorisation—exam and production requirement.
T: AWS

---

## [Part 3: AWS in depth] EC2, AMIs and EBS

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

Networking recap: instance gets **private IP** in subnet; optional **Elastic IP** maps public address—charges if unused. **IMDSv2** for role credentials—harden against SSRF homework stories.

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

---

## [Part 3: AWS in depth] S3 storage classes and policies

**Simple Storage Service (S3)** is object storage at web scale: keys, not folders, though consoles fake directories. Placement apps store résumé PDFs, fest sites host posters, ML clubs stash datasets—same S3 primitives, different buckets. Cloud-models “files over API” becomes **bucket policies, ACLs (legacy), and IAM** in practice.

## Object model

**Bucket** (global unique name) holds **objects** (`key`, body, metadata). **Versioning** keeps history when someone overwrites `results.pdf`. **Lifecycle rules** transition old logs to **Glacier** classes for cheap archival—think audit logs years after graduation.

| Storage class | When |
|---|---|
| S3 Standard | Frequent access |
| S3 Standard-IA | Infrequent, instant retrieve |
| Glacier Instant / Flexible / Deep Archive | Backup tiering |

## Access control

**Bucket policy** (resource-based JSON) can grant public read for static site—**dangerous** if mis-scoped. **Block Public Access** account settings save careers. **IAM policies** grant users `s3:GetObject` on prefixes. **Pre-signed URLs** time-limit downloads for private placement files.

**Encryption**: SSE-S3, SSE-KMS, or client-side—exams mention **KMS key policy** interactions.

## Static website hosting

Enable website hosting on bucket; front with **CloudFront** + ACM certificate for HTTPS. **Origin Access Control** stops direct bucket bypass.

## Under the hood

S3 is **strongly consistent** for read-after-write of new objects (modern behaviour—older exam caveats may linger). **Eleven nines** durability marketing means distributed erasure coding across facilities in a region—you still need **versioning and cross-region replication** for operator error.

```bash
# nocheck
aws s3 mb s3://skillgrid-lab-unique-2025 --region ap-south-1
aws s3 cp brochure.pdf s3://skillgrid-lab-unique-2025/public/
aws s3api put-bucket-versioning --bucket skillgrid-lab-unique-2025 \
  --versioning-configuration Status=Enabled
```

Indian compliance conversation: **where bucket lives** (`ap-south-1`) matters for data residency slides—even when legal nuance is for lawyers, engineers must know the region knob.

For static fest sites, students often enable **public read on objects** while keeping **ListBucket** private—understand exactly which statement in bucket policy does which. Examiners love asking whether a **CORS** rule on bucket enables browser fetches from your Flutter web demo domain—orthogonal to IAM but frequently confused in viva answers.

> warn: **Public `ListBucket`** plus guessing names has leaked billions of records globally—default deny public.

> tip: Contrast S3 with **EBS**: objects are **opaque blobs** addressed by HTTP API; block storage mounts to one instance at a time (mostly).

## Interview angle

Explain **event notifications** to Lambda for thumbnail pipelines. Explain **multipart upload** for large campus video. Know difference **bucket policy vs IAM policy**.

**S3 Intelligent-Tiering** auto-moves objects between access tiers—useful when training material PDFs are hot for two weeks then dormant until next batch intake. Mention it when interviewer asks “how reduce storage rupees without manual lifecycle scripts?”

?? Block Public Access account setting prevents? | All IAM | Accidental public buckets* | Encryption | Stops broad public exposure misconfigs.
?? Pre-signed URL use? | Permanent public link | Time-limited private download* | DNS failover | Delegate access without making object public.
?? Versioning helps recover from? | DDoS | Accidental overwrite/delete marker* | Region loss alone | Operator mistakes; not substitute for cross-region DR.

Q: Why not run PostgreSQL primary data files on S3?
A: S3 is **object** store with latency/consistency model unsuited for POSIX database pages—use **EBS** or **RDS** instead. Good trap question.
T: AWS

---

## [Part 3: AWS in depth] RDS, Lambda and API Gateway

Moving up from raw EC2, **managed services** shave operational toil—closer to cloud-models **PaaS**. **RDS** runs relational databases; **Lambda** runs event-sized code; **API Gateway** exposes HTTPS front doors. Together they host a **serverless placement API** that sleeps cheaply and spikes on results day without you sizing a 24×7 VM.

## Amazon RDS

**Relational Database Service** offers MySQL, PostgreSQL, MariaDB, Oracle, SQL Server. AWS patches the engine, manages backups, Multi-AZ failover. You still design schema, indexes, and connection limits.

| Choice | Note |
|---|---|
| Multi-AZ | Standby for failover, not read scale |
| Read replica | Scale reads, cross-region DR option |
| Parameter group | Tune `max_connections` etc. |

Put RDS in **private subnets**; security group allows only app tier. **Secrets Manager** rotates DB passwords—better than `.env` in Git.

## AWS Lambda

**Function-as-a-Service**: upload zip or container image; trigger on HTTP, S3 events, queues. Billing per **invoke + duration + memory**. **Cold start** latency matters for real-time games; less for overnight batch.

**Concurrency limits** protect account; **dead-letter queues** capture failures for debugging student code.

## API Gateway

**REST or HTTP APIs** map routes to Lambda (or HTTP backends). Handles **throttling**, API keys, JWT authorisers—exam mentions **usage plans** for partner integrations.

Architecture sketch: mobile app → API Gateway → Lambda → RDS Proxy → RDS. **RDS Proxy** pools connections so 5,000 concurrent Lambdas do not open 5,000 DB sockets.

## Under the hood

Lambda runs in **microVMs** reused when warm; **execution role** IAM permissions bound per function. VPC-attached Lambdas pay **ENI** cold-start tax—trade-off for private RDS access.

```bash
# nocheck
aws lambda create-function --function-name fest-entry --runtime python3.12 \
  --role arn:aws:iam::123456789012:role/lambda-basic --handler app.handler \
  --zip-file fileb://function.zip --region ap-south-1
```

Indian hackathon pattern: QR check-in API on Lambda + DynamoDB (alternative to RDS) when judges want zero server patching—mention SQL vs NoSQL choice honestly.

**CloudWatch Logs** and **X-Ray** tie into the same managed story: when invocations fail during demo, logs show stack traces without SSH into a box. That operational difference—from EC2 journal tailing to centralized function logs—is a legitimate interview contrast point beyond buzzwords.

> warn: **Lambda in VPC without NAT** cannot reach public npm mirrors—plan endpoints or NAT costs.

> tip: Position RDS as **managed IaaS/PaaS hybrid**—you do not patch OS, you do tune queries.

## Interview angle

Contrast **Lambda vs EC2**: operational overhead, cost curve, duration limits (15 min max), statelessness. Know when **monolithic EC2** still wins (long WebSocket sessions, legacy JNI).

For semester viva, sketch **API Gateway throttle** protecting RDS during anonymous traffic—429 responses beat crashed database every time. Mention **RDS automated backup window** aligned to low-traffic night in IST, not US-default console suggestion.

?? RDS Multi-AZ primary goal? | Read scaling | High availability failover* | Cheaper storage | Standby promotion on primary failure.
?? API Gateway sits best? | Inside RDS | In front of Lambda/HTTP backends* | On EBS volume | Edge HTTP routing to compute.
?? Unlimited Lambda concurrency risk? | Free compute | Account throttling and DB meltdown* | Auto MFA | Protect downstream with limits/proxy.

Q: Why RDS Proxy with Lambda?
A: Functions scale out fast; databases choke on connection storms—**proxy pools** reuse connections safely.
T: AWS

---

## [Part 4: Google Cloud] GCP projects and gcloud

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

---

## [Part 4: Google Cloud] Compute Engine and Cloud Storage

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
| Coldline / Archive | Years-retained audits |

**Uniform bucket-level access** simplifies IAM; avoid legacy ACL soup. **Lifecycle rules** move log exports to cheaper tiers after placement season ends.

**Signed URLs** and **IAM conditions** gate private downloads—same pattern as S3 pre-signs.

## Networking tie-in

VM **network tags** (`http-server`) attach firewall rules allowing `:80/:443`. Internal services sit on **private IP** only; **Cloud NAT** gives outbound internet from private subnets—parallel to AWS lesson.

```bash
# nocheck
gcloud compute instances create skillgrid-lab --zone=asia-south1-a \
  --machine-type=e2-micro --image-family=debian-12 --image-project=debian-cloud \
  --tags=http-server
gsutil mb -l asia-south1 gs://skillgrid-lab-bucket-unique/
gsutil cp syllabus.pdf gs://skillgrid-lab-bucket-unique/public/
```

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

---

## [Part 4: Google Cloud] VPC and Cloud Run

**Cloud Run** is GCP’s managed **container platform** scaling to zero—squarely in cloud-models **PaaS** territory. Pair it with a well-designed **VPC** so your fest API talks to **Cloud SQL** on private IP without exposing databases to the internet. AWS readers map this to **Lambda + Fargate vibes**; Azure readers think **Container Apps**—but GCP’s DX is famously `gcloud run deploy`.

## VPC recap on GCP

**VPC networks** are global; **subnets** are regional. **Firewall rules** are priority-ordered; **default deny ingress** unless allowed. **Serverless VPC Access connector** bridges Cloud Run into private RFC1918 space—critical exam diagram.

| Need | Tool |
|---|---|
| Private Cloud SQL | Private IP + VPC peering |
| Outbound to SaaS | Cloud NAT on subnet |
| Admin SSH to debug VM | IAP tunnel |

## Cloud Run model

Ship a **container image** (Artifact Registry); Cloud Run handles HTTPS URL, autoscaling, per-request billing. **Concurrency** per instance tunes cost vs latency. **CPU always allocated** option helps background threads—read docs before viva claims.

**IAM**: `roles/run.invoker` on service; public invoker only for truly public static JSON—else add identity tokens.

## Under the hood

Request path hits Google Front End, routes to revision, may **cold start** container. **Minimum instances** reduce cold starts at steady cost—placement demo trade-off. Connectors create **throughput ceiling**—size them from expected concurrent DB connections, not guesswork.

Traffic splits between **revisions** enable canary deploy: route ten percent to new container image before full cutover—safer than single SSH host manual swap during alumni registration hour.

```bash
# nocheck
gcloud run deploy fest-api --image=asia-south1-docker.pkg.dev/PROJECT/repo/api:v1 \
  --region=asia-south1 --allow-unauthenticated \
  --vpc-connector=projects/PROJECT/locations/asia-south1/connectors/run-conn \
  --set-env-vars=DB_HOST=10.20.0.5
```

Indian example: **state scholarship portal prototype**—Cloud Run scales on January rush; Cloud SQL PostgreSQL private; static assets on GCS + Cloud CDN.

Revision checklist: connector region must match service region; min instances cost money; **Artifact Registry** scanning catches vulnerable base images before deploy—one sentence in security interviews shows you think past `gcloud run deploy` glamour.

> warn: **`--allow-unauthenticated` on admin routes** is a grading disaster—split services or add IAM/IAP.

> tip: Contrast **Cloud Run (container)** vs **Cloud Functions (single-file)** when interviewer asks serverless on GCP.

## Interview angle

Explain **when Cloud Run beats GCE**: team knows Docker, traffic spiky, hate patching OS. Explain **when GCE wins**: licensed software, long-lived TCP, kernel modules.

Bring **cloud-models PaaS** wording: you ship container revision, platform scales HTTPS—no SSH session to `apt upgrade` Friday night before cultural fest traffic.

?? VPC connector purpose on Cloud Run? | Replace IAM | Reach private IPs in VPC* | Host static site | Serverless to private DB/network.
?? Cloud Run scales primarily on? | Manual ticket | Request traffic and concurrency settings* | EBS size | Per-request autoscaling metric.
?? Private Cloud SQL best exposed via? | Public IP whitelist 0.0.0.0/0 | Private IP in VPC* | Email attachment | Private networking only.

Q: Why not put Cloud SQL on public IP for simplicity?
A: Attack surface and compliance narratives explode; **private IP + authorised paths** is the professional answer students should default to.
T: GCP

---

## [Part 5: Microsoft Azure] Azure subscriptions and CLI

**Microsoft Azure** speaks enterprise fluency: **subscriptions** (billing and policy boundary), **resource groups** (lifecycle container), and tight **Microsoft Entra ID** identity. Colleges on Office 365 already have directory DNA—Azure for Students credits feel like extending the same campus login story. Cloud-models **SaaS vs IaaS** lines blur when teams deploy VMs beside **Microsoft 365**—your job is to name which layer each product lives in.

## Subscriptions and resource groups

| Object | Purpose |
|---|---|
| Subscription | Billing + RBAC scope |
| Resource group | Holds related resources (RG per app/env) |
| Management group | Hierarchy above subscriptions (rare in labs) |

Delete a resource group → **all contained resources go**—fast cleanup after lab, catastrophic if prod mis-tagged.

## Regions

**Central India** (Pune) and **South India** (Chennai) anchor latency stories. Pair with **paired regions** DR narratives in advanced exams.

## Azure CLI

Login via browser; set default subscription for scripts.

```bash
# nocheck
az login
az account list --output table
az account set --subscription "Azure for Students"
az group create --name rg-skillgrid-lab --location centralindia
az vm create --resource-group rg-skillgrid-lab --name lab-vm --image Ubuntu2204 --size Standard_B1s --admin-username azureuser --generate-ssh-keys
```

**Azure Cloud Shell** offers Bash/PowerShell with persistent storage drive—handy in webinars.

## Under the hood

**ARM (Azure Resource Manager)** templates every resource; **RBAC** binds roles at scope `/subscriptions/.../resourceGroups/...`. **Azure Policy** enforces tags and regions—finance loves `CostCenter` enforcement. Treat each `az` deploy as creating an ARM resource with a stable `resourceId` you will reference in policies and diagnostics.

**Entra ID** (formerly Azure AD) is identity plane; subscription is billing plane—do not conflate “Azure login” with “subscription owner.”

Indian placement cell hosting **SharePoint + custom .NET API** often lands in one subscription with separate RGs—hybrid Microsoft stack advantage in interviews.

**Azure Advisor** and **Cost Management** nudge you to resize underused VMs—parallel to AWS Cost Explorer habits. Naming convention `rg-{app}-{env}-{region}` survives beyond semester when interns return as full-time engineers and curse cryptic resource names from last year’s lab.

> warn: **Free credits expire**; default VMs left in `rg-lab` still charge storage if disks linger after VM delete—check orphaned disks.

> tip: Map AWS→Azure: **account≈subscription**, **EC2≈VM**, **S3≈Blob**, **IAM user≈Entra user + RBAC**.

## Interview angle

Mention **hybrid cloud** familiarity: on-prem Active Directory synced to Entra, lift-shift VM to Azure. Students without .NET background still win marks naming **Central India** and **resource group hygiene**.

PowerShell vs Bash both work in `az` examples—pick one in lab and stay consistent; examiners care about **subscription scope**, not shell religion.

?? Resource group primarily groups? | IAM users only | Resources for lifecycle and organisation* | DNS zones only | RG deletion removes contained resources.
?? `az account set` changes? | VM size | Active CLI subscription context* | Entra password | Default subscription for commands.
?? Entra ID provides? | Object storage | Identity and authentication* | GPU drivers | Directory for users/apps.

Q: Why separate resource groups per environment?
A: **Blast radius and RBAC**: dev interns get Contributor on `rg-dev` only; prod stays locked—standard enterprise pattern.
T: Azure

---

## [Part 5: Microsoft Azure] VMs, Blob storage and Entra RBAC

Azure’s **Virtual Machines** and **Blob Storage** cover the same IaaS object-and-compute ground as EC2/S3 and GCE/GCS—cloud-models **building + warehouse** again. What differs is **Entra ID** woven into **Role-Based Access Control (RBAC)**: assignments like `Storage Blob Data Contributor` on a scope, not only legacy account keys. Placement interviews at Microsoft-centric partners expect you to say **no shared keys in app config**.

## Azure VMs

Choose **size series** (B for burstable dev, D for general), **disk** (Premium SSD vs Standard), **availability set/zone** for SLA stories. **Extensions** install agents (monitoring, antivirus). **Managed identities** let VM fetch secrets without passwords on disk.

| Component | Note |
|---|---|
| NIC | Lives in subnet of VNet |
| NSG | Filters NIC traffic |
| Public IP | Optional; prefer LB front door |

**Azure Disk Encryption** and **ADE** extensions appear in security units—name-check for vivas.

## Blob storage

**Storage account** holds containers; containers hold blobs (block/page append). **Access tiers**: Hot, Cool, Archive. **Soft delete** and **versioning** recover fat-finger deletes during fest site updates.

**Azure AD auth** to data plane beats `AccountKey` in `web.config`. **SAS tokens** time-scope delegated access—parallel to S3 pre-signed URLs.

Static website hosting on `$web` container plus **Azure CDN** or **Front Door**—same architecture pattern as other clouds.

## Entra RBAC on storage

Assign roles at subscription, RG, or individual storage account. **Least privilege**: intern gets read-only on `rg-lab` blobs, not Owner on subscription.

```bash
# nocheck
az storage account create --name skillgridlabstore --resource-group rg-skillgrid-lab \
  --location centralindia --sku Standard_LRS
az storage container create --account-name skillgridlabstore --name resumes --auth-mode login
az role assignment create --assignee user@college.ac.in --role "Storage Blob Data Contributor" \
  --scope /subscriptions/SUB_ID/resourceGroups/rg-skillgrid-lab/providers/Microsoft.Storage/storageAccounts/skillgridlabstore
```

## Under the hood

Storage **replication** (LRS, ZRS, GRS) trades cost vs durability geography. **Throttling** appears if concurrency spikes—partition hot paths in high-volume log ingestion.

Indian scenario: training and placement office stores **anonymised practice test PDFs** in Cool tier; active week before drive moves hot copies via lifecycle policy.

**Availability zones** on VM and **ZRS** storage replication pair for DR answers when examiner asks “survive datacentre loss in India region”—name the trade-off in rupees vs uptime.

> warn: **Storage account keys rotate** but one leaked key bypasses RBAC until revoked—disable key usage where possible.

> tip: Link cloud-models **shared responsibility**: Microsoft patches hypervisor; you patch VM OS and **blob public access** settings (`allowBlobPublicAccess=false` default mindset).

## Interview angle

Contrast **management plane RBAC** (portal deploy) vs **data plane roles** (read blobs). Mention **managed identity** for VM → storage without secrets.

?? Managed identity on VM helps? | Faster CPU | Passwordless Azure resource auth* | Free bandwidth | Eliminates embedded credentials for Azure APIs.
?? Cool tier suits? | Minute-by-minute edits | Infrequent access with lower storage cost* | Primary SQL data | Cheaper for monthly retrieval patterns.
?? NSG applies to? | Entra users | Network interface traffic rules* | Blob objects | Virtual network traffic filtering.

Q: Why separate storage account per environment?
A: **Isolation and billing clarity**—dev script cannot wipe prod containers; finance tags per account.
T: Azure

---

## [Part 5: Microsoft Azure] App Service and Azure Functions

Azure **PaaS** sweet spots are **App Service** (managed web apps) and **Azure Functions** (event-driven serverless). They sit above raw VMs the way cloud-models described **rent the kitchen**—you bring code; platform handles runtime patching, scale knobs, and HTTPS endpoints. A .NET-heavy campus might host **training portal APIs** on App Service while **webhook processors** for payment callbacks land on Functions.

## App Service

Deploy **Node, Python, Java, .NET** via Git, ZIP, or container. **App Service Plan** (compute pool) defines CPU/RAM and cost—shared plan for demos, Premium for production SLAs. **Deployment slots** (`staging` → `production`) enable zero-downtime swaps before placement portal release night.

**Built-in authentication** integrates Entra ID for faculty logins without writing OAuth from scratch—popular in internal tools.

| Feature | Benefit |
|---|---|
| Autoscale | CPU/queue driven |
| Managed certificates | Free TLS for custom domain |
| VNet integration | Reach private databases |

## Azure Functions

Triggers: HTTP, timer, queue, blob events. **Consumption plan** scales to zero; **Premium** reduces cold starts. **Durable Functions** orchestrate multi-step workflows—advanced viva extra.

Bindings abstract SDK boilerplate (output to Blob, input from Queue)—fast hackathon velocity.

## Pairing with data

**Azure SQL** or **Cosmos DB** behind private endpoint; Function/App Service uses **managed identity** to connect. **Application Insights** traces failures when 500 students hammer login simultaneously.

```bash
# nocheck
az functionapp create --resource-group rg-skillgrid-lab --consumption-plan-location centralindia \
  --runtime python --functions-version 4 --name skillgrid-func-unique --storage-account skillgridlabstore
az webapp up --name skillgrid-web-unique --resource-group rg-skillgrid-lab --runtime "PYTHON:3.11"
```

## Under the hood

App Service runs on **hidden workers** in scale unit; Functions consumption on **dynamic workers** per invoke. **Always On** (paid plans) avoids idle sleep for WebJobs—know billing implication. **Kudu** console debugging is legend in campus labs; production issues still belong in Application Insights traces with correlation IDs.

Indian example: **alumni donation page** on App Service with Functions sending UPI webhook acknowledgements—scale on Giving Day without sizing a giant VM.

> warn: **Consumption Functions cold start** can blow SLA for sub-second QR validation—use Premium or App Service if demo demands it.

> tip: Position against AWS: **App Service ≈ Elastic Beanstalk / partial ECS vibe**; **Functions ≈ Lambda**—mapping scores interview half-marks.

## Interview angle

State **when VM still required**: custom kernel module, legacy EXE, GPU driver control. State **App Service limits**: long-running background compute better on **Container Apps** or VM.

Link **cloud-models**: App Service is textbook **PaaS**—runtime patched, you own application bugs and session secrets; Functions add **event granularity** similar to AWS Lambda placement questions.

?? Deployment slots mainly enable? | Cheaper storage | Staged release with swap* | DNS caching | Blue/green style releases.
?? Functions consumption plan billing? | Fixed monthly only | Per execution + consumption* | Per VM hour | Pay when code runs.
?? Entra auth on App Service reduces? | Need for HTTPS | Custom OAuth boilerplate for org users* | Blob cost | Built-in identity integration.

Q: App Service Plan vs Function Consumption—who picks what?
A: Steady always-on web → **App Service Plan**; spiky event glue code → **Functions Consumption**—cost and cold-start trade-offs drive choice.
T: Azure

---

## [Part 6: Compare and practice] AWS vs GCP vs Azure matrix

You started in **cloud-models** with service layers; this course named vendor products. Revision night needs one **translation table** in your head—examiners love “compare AWS/GCP/Azure for X” short notes worth five to eight marks. No religion: each hyperscaler wins deals on **existing stack**, **credits**, and **compliance**, not mascot preference.

## Core mapping matrix

| Capability | AWS | GCP | Azure |
|---|---|---|---|
| Account boundary | Account (+ Org) | Project (+ Billing acct) | Subscription |
| Linux VM | EC2 | Compute Engine | Virtual Machine |
| Object storage | S3 | Cloud Storage | Blob Storage |
| Managed SQL | RDS | Cloud SQL | Azure SQL Database |
| Serverless function | Lambda | Cloud Functions | Azure Functions |
| Container PaaS | ECS/Fargate/App Runner | Cloud Run | Container Apps |
| Identity | IAM + Identity Center | Cloud IAM + Identity | Entra ID + RBAC |
| India regions | ap-south-1 Mumbai | asia-south1 Mumbai | Central / South India |

## Networking vocabulary

| Idea | AWS | GCP | Azure |
|---|---|---|---|
| Private network | VPC | VPC network | VNet |
| Instance firewall | Security group | VPC firewall tag/rule | NSG |
| HTTPS LB | ALB | HTTP(S) LB | App Gateway / Front Door |
| DNS | Route 53 | Cloud DNS | Azure DNS |
| CDN | CloudFront | Cloud CDN | Azure CDN |

## How to compare in exams

Use **dimensions**, not fan blogs: **pricing model**, **managed vs DIY**, **regional presence**, **identity integration**, **team skill**. Indian college example: “Mumbai region for latency; pick Azure if Entra already hosts faculty mail; pick GCP if club standardises on BigQuery.”

## Under the hood (same physics)

All three run **regions/zones**, **virtualised compute**, **object stores with eventual management APIs**, and **IAM policy engines**. Differences are **control plane UX**, **default security posture**, and **enterprise bundles**—not fundamentally different physics.

> warn: **Product parity is approximate**—always check limits (Lambda timeout vs Function timeout, RDS engines vs Cloud SQL versions).

> tip: When stuck, answer with **category first** (“managed relational DB”) then **one name per cloud**—partial credit rescue.

## Interview angle

Deliver **two-sentence compare** + **one Indian constraint** (data residency, Microsoft campus agreement, startup credits). Admit **vendor lock-in** mitigations: containers, Terraform, Postgres portability.

Night-before flashcard drill: cover the **right column**, recite AWS then GCP then Azure aloud—muscle memory beats panic when the question only says “managed Kubernetes” and you must supply **EKS, GKE, AKS** without peeking.

?? Best universal interview strategy for vendor compare? | Pick winner forever | Category then map products* | Memorise 200 services | Pattern beats catalogue trivia.
?? Same IaaS layer across clouds implies? | Identical pricing | You still manage OS/patching on VMs* | No networking | Shared responsibility unchanged on VMs.
?? Mumbai-equivalent regions exist on? | AWS only | All three hyperscalers* | Azure only | Each has India region options.

Q: If a company is all-in on Office 365, which cloud gets frictionless SSO story?
A: **Azure + Entra ID**—identity gravity matters as much as VM pricing.
T: Revision

---

## [Part 6: Compare and practice] Practice scenarios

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
5. AWS: **IAM role** for CI with `s3:PutObject` on `arn:.../artifacts/*` only. GCP: **service account** with `roles/storage.objectCreator` on bucket prefix.
6. **Azure App Service** or **EC2/VM small + autoscale** for steady UX; **Functions/Lambda** poor alone for long export—use **batch job on queue** Sunday.
7. Lock-in fear real but **triple operational burden**; prefer **containers + Postgres** portable; multi-cloud for DR/active-active is expensive overkill for campus API; suggest **one primary cloud + IaC**.
8. **RDS** `ap-south-1`; **Cloud SQL** `asia-south1`; **Azure SQL** Central India—managed Postgres-compatible engines per vendor docs.
9. S3/GCS **object create event** → Lambda/Function → write thumbnail back to bucket; metadata in **private RDS/Cloud SQL** needs **VPC connector / VPC-attached function** and **NAT** if calling external APIs.
10. **SaaS** = use vendor’s finished app (M365); **App Service auth** = PaaS feature hosting **your** code—layer differs though both touch Entra logins.

## Interview angle

Record 60-second answers for **5** and **7**—policy intent and multi-cloud push-back appear repeatedly in senior mock panels.

Q: Summarise this course in four bullets for revision night.
A: (1) Three hyperscalers share regions, IAM, VPC, object storage, VMs, managed DB, serverless—names differ. (2) Place workloads in **India regions**; design **public/private tiers**. (3) **Guard bills** with tags, budgets, shutdown. (4) Map every product to **cloud-models layer** in vivas.
T: Revision
