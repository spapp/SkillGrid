# SkillGrid — Cloud & SaaS models

> **Artifact source** — paste/upload **this whole file** to Claude; do **not** regenerate lesson text.  
> **Built:** 2026-12-11 from `course_src/` via `tool/build_artifact_md.py`  
> **Path:** `docs/artifacts/artifact-02-cloud-saas-models.md`

## Publish steps

1. Attach or paste this file into a Claude **Artifact** request.
2. Ask for **tabs/navigation only** (same structure as module map below).
3. Keep all lesson prose, tables, quiz lines, and Q&A verbatim.

**Artifact 2 of 3** — SaaS & service models (separate Claude publish from artifact 3)

| Rule | Detail |
|---|---|
| Tabs | **6** — Part 1 … Part 6 + **briefing** section at top |
| Lessons | Verbatim under `## Lessons` |
| Diagrams | **Required** — render every Mermaid block in `## Visual diagrams` (D1–D6) in the tabs listed |
| Prompt | Copy from `docs/artifacts/publish-guide.md` § Artifact 2 |

---

## Cloud & SaaS models (`cloud-models`)

IaaS, PaaS and SaaS — what runs where, real examples, exams and interviews

**Tabs:** **Artifact 2 of 3** — SaaS & service models (separate Claude publish from artifa

### Part 1: Start here

- What cloud computing means — `cm-cloud-start`
- IaaS, PaaS and SaaS on one map — `cm-three-models`
### Part 2: IaaS in depth

- IaaS — infrastructure you configure — `cm-iaas`
- When IaaS wins (and when it does not) — `cm-iaas-when`
### Part 3: PaaS in depth

- PaaS — platform for your code — `cm-paas`
- PaaS limits and escape hatches — `cm-paas-limits`
### Part 4: SaaS in depth

- What SaaS is — and what it is not — `cm-saas-def`
- SaaS examples — labeled correctly — `cm-saas-examples`
- Multi-tenancy, pricing and data — `cm-saas-tenant`
### Part 5: Compare and secure

- Choose IaaS, PaaS or SaaS — `cm-compare`
- Shared responsibility and security — `cm-shared-resp`
### Part 6: Build and career

- Building a SaaS product (layers) — `cm-build-saas`
- Practice scenarios — `cm-practice`

## Course briefing (artifact hero — keep text; style in HTML only)

| | |
|---|---|
| **Course** | Cloud & SaaS models (`cloud-models`) |
| **Depth** | gen2 — mental models, tables, warn/tip, interview angle |
| **Lessons** | 13 in 6 parts |
| **Free** | Yes · group **Cloud & product** |
| **Prerequisite** | None (start here for cloud literacy) |
| **Next** | Artifact 3 / course `cloud-computing` (AWS, GCP, Azure consoles) |

**What you will explain after this course**

1. **IaaS / PaaS / SaaS** — who patches the OS, who runs your code, who owns the UI.
2. **Shared responsibility** — provider vs customer for security and compliance.
3. **SaaS reality** — real SaaS examples vs “any website” vs ed-tech products (SkillGrid is not a SaaS definition lesson).
4. **Multi-tenancy & pricing** — why one app serves many customers; subscription vs usage.
5. **Placement** — map fest/ERP/campus scenarios to the right service model without buzzword salad.

**Part map (tabs)**

| Tab | Part | Focus |
|---:|---|---|
| 1 | Start here | Cloud vs on-prem; three-layer mental model |
| 2 | IaaS | VMs, you manage guest OS |
| 3 | PaaS | Deploy code; provider runs runtime |
| 4 | SaaS | Finished software; tenant data boundaries |
| 5 | Compare & secure | Choose model; shared responsibility |
| 6 | Build & practice | SaaS product layers; scenario solutions |


## Visual diagrams (Claude: render Mermaid → inline SVG in listed tabs)

### D1 — Cloud service model stack (Tab 1 and 2–4 headers)

**Show:** User → your responsibility shrinks as you move up the stack.

```mermaid
flowchart BT
  subgraph onprem["On-premises — you manage all"]
    H1[Hardware]
    O1[OS & runtime]
    A1[Application]
  end
  subgraph iaas["IaaS — you manage OS up"]
    H2[Hardware — provider]
    O2[OS & runtime — you]
    A2[Application — you]
  end
  subgraph paas["PaaS — you manage app"]
    H3[Hardware — provider]
    O3[OS & runtime — provider]
    A3[Application — you]
  end
  subgraph saas["SaaS — you configure & use"]
    H4[Stack — provider]
    A4[Application UI — provider]
    U[Users & data — shared duty]
  end
  U --> saas
```

### D2 — Responsibility slide (who manages what) — Tab 1, 5

```mermaid
flowchart LR
  subgraph provider["Cloud provider"]
    P1[Physical security]
    P2[Hypervisor / region]
    P3[Managed runtime — if PaaS/SaaS]
  end
  subgraph customer["You — customer"]
    C1[App code & config]
    C2[Identity & access]
    C3[Data classification]
    C4[Guest OS patch — if IaaS]
  end
  provider -->|"varies by IaaS/PaaS/SaaS"| customer
```

### D3 — Decision flow: pick a service model (Tab 5)

```mermaid
flowchart TD
  start([New workload]) --> q1{Need full OS control?}
  q1 -->|Yes| iaas[IaaS — EC2 / GCE / VM]
  q1 -->|No| q2{Only deploy your code?}
  q2 -->|Yes| paas[PaaS — App Service / Cloud Run / Elastic Beanstalk]
  q2 -->|No| q3{Buy finished product?}
  q3 -->|Yes| saas[SaaS — Workspace / Salesforce / Jira Cloud]
  q3 -->|No| revisit[Revisit requirements]
```

### D4 — SaaS multi-tenant logical view (Tab 4)

```mermaid
flowchart TB
  subgraph tenantA["Tenant A — College A"]
    UA[Users A]
    DA[(Data A)]
  end
  subgraph tenantB["Tenant B — College B"]
    UB[Users B]
    DB[(Data B)]
  end
  APP[Single SaaS app version]
  UA --> APP
  UB --> APP
  APP --> DA
  APP --> DB
```

### D5 — Building a SaaS product layers (Tab 6)

```mermaid
flowchart TB
  UI[Web / mobile client]
  API[API & auth]
  BL[Business logic]
  DATA[(Database per tenant or pooled)]
  UI --> API --> BL --> DATA
  subgraph under["Often rented from cloud"]
    PaaS[PaaS / managed DB]
  end
  BL --> PaaS
```

### D6 — SkillGrid learning path (Tab 1 footer)

```mermaid
flowchart LR
  A1[Artifact 1 — 12 school courses] --> A2[Artifact 2 — SaaS models]
  A2 --> A3[Artifact 3 — AWS GCP Azure]
  A3 --> APP[SkillGrid app courses match]
```


---

## Lessons


---

## [Part 1: Start here] What cloud computing means

Every placement paper and semester exam now mentions **cloud**. Campus drives expect you to explain elasticity and who fixes what at 2 a.m.—even for mobile roles, because your app’s backend almost certainly runs on rented infrastructure. The idea is simple: instead of buying servers in a college lab rack, you **rent** compute, storage and network over the internet and pay for what you use.

Most companies — from a local startup to a campus ERP vendor — start with an **account** on AWS, Azure or Google Cloud, or **SaaS** someone else hosts. Fest registration spikes and fee portals are everyday reasons elasticity beats buying metal months ahead.

## On-premise vs cloud

| | On-premise (traditional) | Cloud |
|---|---|---|
| Who owns the machines? | Your college / company | Provider (AWS, Azure, GCP, …) |
| Who fixes a dead disk at 2 a.m.? | Your IT team | Provider (for the hardware layer) |
| Scaling for fest day traffic | Buy more servers weeks ahead | Click or API to add capacity |
| Upfront cost | High (CAPEX) | Lower entry (OPEX, pay monthly) |
| Internet needed? | Optional for internal LAN | Yes for public cloud |

| Spending style | On-prem feel | Cloud feel |
|---|---|---|
| CAPEX | One big server purchase before placement season | Less common for students; colleges still do this |
| OPEX | Annual AMC to a local vendor | Monthly bill tied to usage; surprise if you forget to stop VMs |

> warn: **Cloud is not magic.** You still design apps, secure logins, and watch bills. The provider runs the **building and power**; you run **your application**. A weak password on an admin console can leak internal marks even when the data centre is world-class.

## Mental model: three layers you can rent

Think of a hostel mess:

1. **Rent the plot and building** — you bring kitchen, cooks, menus (like **IaaS**).
2. **Rent a kitchen with stoves** — you bring recipes and cooks (like **PaaS**).
3. **Buy a meal plan** — you only eat; someone else runs everything (like **SaaS**).

You will meet each layer in the next parts. This course labels **real products correctly** so you do not call Netflix and Gmail “the same kind of thing” in a viva.

## How it works

Providers run **regions** and **availability zones** so one site failure does not wipe every customer in a geography. Your “server” is usually a **hypervisor** slice of CPU and RAM, not a dedicated box. You create resources via console or API, pick a **region** (Mumbai for latency and data-residency talks), and tie identity and network policy to billing. Meters track storage, egress, and compute hours each month. The provider still does not patch your app or close ports you left open during a hackathon deploy.

## A tiny picture in words

When a student uploads an assignment PDF from the lab PC, the path might be: browser → college Wi‑Fi → internet → **object storage** (files) + **database** (marks metadata) + **app servers** (upload API). In cloud, those three are often separate services you rent and wire together. Placement officers downloading bulk résumés from the training portal trigger the same pattern at higher volume—object storage for PDFs, a search index, an app tier that must not collapse when fifty companies visit on the same afternoon.

## Interview angle

Open with a crisp definition, then one Indian scenario: fest spike, fee portal, or campus LMS during internals. Mention **elasticity** and **opex vs capex** before name-dropping vendors. Interviewers reward candidates who say what the college **still owns** (data, access control, compliance choices) after “moving to cloud.”

> tip: In interviews, say **“cloud is consumption of IT resources as a service, usually over the internet, with elasticity and shared infrastructure.”** That one sentence is enough to open a deeper answer.

?? What changes most when you move from on-prem to public cloud? | You stop writing code | You rent capacity and pay for usage* | Browsers stop working | Elasticity and billing model change; you still own application design.
?? Who typically replaces a failed physical server in public IaaS? | Your college lab assistant | The cloud provider at the hardware layer* | The student | Provider handles hardware; you may still reinstall or auto-heal VMs.

Q: Why do exams ask about cloud even for non-DevOps roles?
A: Because product and support roles must know whether a feature is “our bug” or “the vendor’s SLA”, and whether data lives in India or abroad. Cloud literacy is literacy about **who is responsible for what**.
T: Fundamentals

---

## [Part 1: Start here] IaaS, PaaS and SaaS on one map

Before memorising definitions, hold one map in your head: **how much of the stack does the vendor manage, and how much do you still run?** Campus vivas love trick questions that mix “we use Gmail” with “we deployed on EC2”—same word *cloud*, different **you vs vendor** split. Getting the map wrong sounds like you memorised acronyms without understanding responsibility.

The three acronyms are not three random products. They are **service models** on a spectrum from “you manage almost everything” to “you only use the app”. A placement team building a custom attendance API sits closer to PaaS or IaaS; a principal buying off-the-shelf admission software sits on SaaS. Your job in exams is to place **the scenario** on that spectrum, not to recite every AWS product name.

## The stack (bottom to top)

| Layer | You care about it because… |
|---|---|
| Physical servers, racks, power | Downtime and data centre location |
| Virtual machines, networks, disks | You SSH or deploy into them |
| OS patches, runtime (Java, Node) | Security and version drift |
| App code and data | Features, bugs, student records |
| Login, UI, business rules | What the user actually sees |

## Who manages what (classic diagram as a table)

| Layer | On-prem you | IaaS | PaaS | SaaS |
|---|---|---|---|---|
| Physical hardware | You / vendor | **Provider** | **Provider** | **Provider** |
| Virtual machines / network | You | **Provider** rents; **you** configure | Provider | Provider |
| OS + runtime | You | **You** (patch Linux, install Node) | **Provider** offers runtime | Provider |
| Application code | You | **You** | **You** deploy | **You** configure; vendor owns code |
| Data you store | You | **You** | **You** | **You** (often); vendor hosts |

| Question in a viva | If answer is “you” | Lean toward |
|---|---|---|
| Who patches the JVM version? | Platform team | PaaS boundary |
| Who provisions the VM? | You or Terraform | IaaS |
| Who ships UI redesign Friday night? | Vendor | SaaS |

## How it works

Service models are **contracts expressed as architecture**: invoices reflect who patches nightly. **IaaS** gives you VPCs and VMs you treat like remote lab machines. **PaaS** schedules your container or bundle on a pool you do not SSH into. **SaaS** serves one app to many tenants; you configure users and data, not binaries. Products stack—managed DB on hidden IaaS, SaaS vendors renting cloud underneath—but the map still answers **exam responsibility** when marketing blurs lines.

## Everyday anchors (Indian student context)

- **IaaS:** “I spun up a **virtual machine** on AWS EC2 for my final-year project server.”
- **PaaS:** “I deployed my Flask API to **Render / Railway / Azure App Service** without installing Linux patches myself.”
- **SaaS:** “Our college uses **Google Workspace** for mail; we log in, we do not install an mail server.”

When the computer society hosts a workshop, presenters often demo all three in one sentence—Workspace mail (SaaS), a student API on a PaaS host, and a database on a small VM (IaaS building block). Train your ear to separate **delivery model** from **product brand**.

> note: Real products blur lines. **AWS RDS** feels like PaaS on top of IaaS. Labels are for **exams and architecture talks**, not religious purity.

> warn: Do **not** list every app as SaaS. **SkillGrid** (this learning app) is **ed-tech software** with a subscription — you can mention it when discussing **pricing models**, not as the definition of SaaS.

## Interview angle

Draw the stack verbally: hardware up to UI. Pick one campus example per model. If unsure, ask yourself **“Do I SSH or only log in?”**—SSH-heavy implies IaaS; login-only consumer UI implies SaaS; `git push` deploy without patching Linux implies PaaS.

?? Which model leaves you responsible for patching the Linux kernel on a VM? | SaaS | PaaS | IaaS* | In IaaS you get a VM; guest OS patching is your job unless you buy a managed add-on.
?? Which model is closest to “log in and use Microsoft Teams”? | IaaS | PaaS | SaaS* | Teams is hosted software; you do not provision VMs for it.

Q: How do I remember IaaS vs PaaS vs SaaS in one line each?
A: **IaaS** = rent computers and networks. **PaaS** = rent a platform to run your code. **SaaS** = rent finished software over the internet.
T: Fundamentals

---

## [Part 2: IaaS in depth] IaaS — infrastructure you configure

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

---

## [Part 2: IaaS in depth] When IaaS wins (and when it does not)

Choosing IaaS is a **trade-off**: control and familiarity versus operational work. Final-year teams love IaaS because it feels like “our server,” but faculty auditors ask who patches it before NAAC visits. Knowing **when** to insist on VMs—and when to walk past them toward PaaS or SaaS—separates architecture answers from acronym bingo in placements.

The decision is rarely ideological. A college ERP that only runs on an old Windows build is telling you the cloud shape; a greenfield fest QR app is telling you something else entirely.

## When IaaS is a good fit

| Situation | Reason |
|---|---|
| Legacy app needs specific OS | PaaS runtimes may not support it |
| You need root access | Install agents, custom firewall |
| Predictable long-running workloads | Reserved instances can save money |
| Hybrid cloud with on-prem VPN | VPC peering to college data centre |

## When to avoid staying on raw IaaS

| Situation | Better direction |
|---|---|
| Simple CRUD web app | PaaS (App Service, Cloud Run) |
| Team has no ops skills | PaaS or SaaS |
| Only static site | Object storage + CDN (still IaaS building blocks, less ops) |
| Email for whole org | SaaS (Workspace), not your own Postfix VM |

| Signal you hear in meetings | Likely direction |
|---|---|
| “USB dongle licence” | IaaS or stay on-prem first |
| “We have two devs and a demo Friday” | PaaS |
| “500 faculty need mail tomorrow” | SaaS |

## How it works

**Lift-and-shift** usually means exporting a disk image or reinstalling on a same-shaped VM, then re-pointing DNS—fast politically, expensive long-term if nobody refactors. **Right-sizing** starts with metrics: if CPU stays under ten percent, a smaller instance saves real rupees for a startup paying from placement stipends. **Reserved capacity** commits you to one or three years in exchange for lower hourly rates—sensible for a always-on alumni portal, wasteful for a hackathon prototype. Auto-scale groups watch load balancer health and add VMs when latency rises during fest registration; without scale-**in**, you pay for Sunday’s crowd all week. FinOps is not optional trivia—it is how principals interpret the cloud bill.

## Cost story (simplified)

Imagine a fest registration spike: 500 registrations in one hour, then idle for months.

- **On-prem:** Server sits idle; electricity + depreciation anyway.
- **IaaS:** Scale up for fest weekend; scale down Monday; pay for peak hours only — if you **automate** shutdown.

A training-and-placement cell running a résumé upload spike for one week each semester fits the same curve. The mistake is treating cloud as automatically cheaper; it is **more flexible**, and cost follows discipline.

> warn: Without auto-scaling and shutdown discipline, cloud bills can exceed on-prem. **FinOps** is a real job title.

> tip: In vivas, pair every “we chose IaaS” with **one constraint**—legacy OS, dongle, root access, or VPN to campus—not with “because AWS is popular.”

## Compare to hostel analogy

IaaS = you rented the **building block room** and brought your own furniture, Wi‑Fi router, and housekeeping schedule.

## Interview angle

Use a two-step answer: name the constraint, name the model. Offer a **phase-two** path (“VM now, containerize after fest”) to sound mature without over-engineering a 48-hour hackathon.

?? A monolithic Java 8 app with a licence dongle driver — likely first cloud step? | SaaS only | IaaS VM matching old OS* | Delete the app | Odd dependencies often force VM-style IaaS first.
?? Who should own patching in a two-person startup on EC2? | Nobody | The cloud CEO | Your team* | Small teams on IaaS are still responsible unless they buy managed layers.

Q: Name one Indian region benefit of IaaS for a college app storing student data.
A: Deploy in a **local region** (e.g. Mumbai) so latency is lower and data residency discussions are simpler with management and parents.
T: IaaS

---

## [Part 3: PaaS in depth] PaaS — platform for your code

**Platform as a Service (PaaS)** hands you a **runtime and deployment pipeline** so you focus on application code and data. You do not SSH into a VM to `apt upgrade` every week; you `git push` or upload a container and the platform runs it. For hackathons and final-year demos, PaaS is often the difference between a working URL for judges and a laptop-only project that dies when the presenter closes the lid.

PaaS matches how many student teams actually ship: one repo, one deploy hook, environment variables for the database URL, and a HTTPS endpoint you paste on the poster outside the fest arena. Training-and-placement portals that only need a thin API layer for résumé metadata often never need a single SSH session if the framework fits the platform runtime.

## What the platform usually includes

- Web server or container orchestration layer (hidden).
- Automatic HTTPS certificates on many offerings.
- Environment variables for secrets (still **your** job to set them safely).
- Logs and metrics hooks.
- Scaling rules (horizontal replicas).

## Mental model

You bring **recipe and ingredients** (code + dependencies). The kitchen (**platform**) provides stoves, gas safety, and health inspections (**runtime + patching**).

## Under the hood

When you deploy, the platform typically runs a **buildpack** or pulls your **container image**, then schedules it onto a shared worker fleet. Health checks hit `/health`; failing instances restart without you SSH-ing in. Routing layers map your hostname to the current replica set; rolling updates swap versions while keeping at least one live process for demos—unless your free tier sleeps. Logs aggregate to a stream you read in a dashboard; that is your substitute for `tail -f` on a VM. Autoscaling policies read CPU or request rate, but hobby tiers cap max replicas sharply. The hypervisor and OS beneath remain the provider’s problem; your **dependency versions** in `package.json` or `requirements.txt` are still yours when they introduce a CVE in *your* bundled library.

## Examples students actually touch

| Product | You deploy | You do not manage |
|---|---|---|
| Heroku-style hosts | Node/Python app | OS patches on dyno |
| Azure App Service | .NET / Node zip deploy | IIS/HTTP stack |
| Google Cloud Run | Container image | VM fleet |
| Vercel / Netlify (front-end) | Static + serverless functions | CDN edge ops |

| Student scenario | Why PaaS fits |
|---|---|
| Placement cell résumé API | Fast HTTPS, low ops |
| Fest ticket QR backend | Scale Saturday, sleep Monday |
| Workshop demo Flask app | No Linux admin lecture required |

> note: **Kubernetes** is often called **container orchestration** — some call managed Kubernetes (**EKS, GKE**) “IaaS++” or “PaaS”; in exams, stress **who patches the control plane** (provider) vs **your pods** (you).

## Simple deploy story (conceptual)

```bash
# nocheck
# Typical student PaaS flow (commands vary by vendor): git push → build → deploy URL
```

> warn: **Free tiers sleep** on many PaaS hosts. Demo URLs fail in viva if the instance is cold. Wake it before presentation.

> tip: Document your **env vars** (`DATABASE_URL`, `JWT_SECRET`) in a private README before campus Wi‑Fi drops mid-deploy—you will thank yourself at 11 p.m. before fest day.

## Interview angle

Position PaaS as **default for custom web backends** unless IaaS constraints appear. Mention **12-factor** habits (config in env, stateless processes) as signals you will not fight the platform.

?? What do you still write in PaaS? | Physical network cables | Application code and configuration* | CPU microcode | Code + env config; provider runs runtime.
?? Cold start on free PaaS — best fix before demo? | Buy a datacentre | Hit the URL to wake instance or use paid tier* | Reinstall Windows | Traffic wakes sleeping dynos; plan ahead.

Q: PaaS vs serverless (FaaS) — one difference?
A: **PaaS** often runs a long-lived web process; **FaaS** runs a function per request with automatic scale-to-zero. Both hide servers; billing and startup latency differ.
T: PaaS

---

## [Part 3: PaaS in depth] PaaS limits and escape hatches

PaaS trades freedom for speed. Interviewers ask **what breaks** when you outgrow it—because every product team eventually hits a wall where the platform’s opinions fight your placement-season traffic or your research lab’s CUDA dependency.

Knowing limits early saves you from promising the principal a GPU workload on a hobby dyno, or from baking proprietary config so deeply that you cannot port the fest app after graduation. Incubation mentors often ask “can this scale for five colleges?”—that question is really about PaaS ceilings, not Flutter widget count.

## Common limits

| Limit | Symptom | Escape hatch |
|---|---|---|
| Max request time | 30s HTTP timeout on hobby tier | Background job queue on IaaS |
| No arbitrary binaries | Cannot install custom kernel module | Move to IaaS or containers |
| Vendor lock-in APIs | Proprietary config files | Containerise and port |
| Region availability | Feature only in US | Pick provider with Mumbai region |

## When PaaS is the right default for student projects

- Hackathon API in **48 hours**.
- Placement portfolio: **deploy link** matters more than tuning kernel.
- Teaching **web frameworks** — not teaching **Linux sysadmin** in the same course.

## How it works

Platforms enforce limits through **sandboxes**: cgroup CPU caps, read-only filesystem except `/tmp`, blocked raw sockets, and curated buildpack versions. When you exceed request duration, the router returns **504** and kills the worker—your long-running report job must move to a **queue + worker** on a VM or managed worker tier. Escape hatches usually mean **lifting your container** to Kubernetes or running the same image on IaaS while you replace vendor-specific routing with your own load balancer. Migration pain correlates with how much logic lived in `app.yaml`-style manifests versus standard Docker + Postgres. Teams that log early metrics—p95 latency, queue depth, memory per request—spot PaaS strain before parents complain the fee portal “hangs.”

## Shared responsibility reminder

| You | Provider |
|---|---|
| Secure env vars (DB password) | Isolate other customers’ workloads |
| SQL injection in your code | Patch Node/Java runtime |
| Rate limiting login | Physical data centre security |

| Escalation trigger | Practical next step |
|---|---|
| Need sidecar proxy | Containers on IaaS/K8s |
| Sustained high RPS | Dedicated nodes + autoscale |
| Compliance audit wants disk encryption keys you control | IaaS or specific enterprise PaaS |

> tip: Mention **12-factor app** principles in interviews (config in env, logs as streams). It signals you understand PaaS-native design.

> warn: Treat **proprietary PaaS plugins** like technical debt—fine for demos, risky for a startup you want to sell after campus incubation.

## Interview angle

Answer “when leave PaaS?” with **metrics and constraints**, not snobbery about “real engineers use SSH.” Cite GPU drivers, long WebSocket sessions, or custom multicast—concrete beats vague.

?? A project needs a custom GPU driver for CUDA research — best fit? | Shared PaaS hobby tier | Raw IaaS or specialised GPU instance* | SaaS Gmail | PaaS rarely exposes custom drivers.
?? Who fixes a Log4j-style vulnerability in the Java runtime on managed PaaS? | Student | Provider patches platform runtime* | End user | Platform team rolls out runtime updates.

Q: Why might a startup start on PaaS then move some services to IaaS/Kubernetes?
A: **Cost at scale**, need **sidecars**, **custom networking**, or **compliance** that PaaS abstractions fight against.
T: PaaS

---

## [Part 4: SaaS in depth] What SaaS is — and what it is not

**Software as a Service (SaaS)** means you **use a complete application** over the internet, usually on a **subscription**, while the **vendor** hosts, updates, and operates the software. You configure org settings, users, and data — you do not deploy their codebase. Admissions offices, training cells, and club treasurers already live inside SaaS daily—even when they call it “the college portal” instead of “multi-tenant cloud delivery.”

Your opening definition for exams (memorise this block):

SaaS is cloud-hosted **application software** delivered over the internet, typically multi-customer, typically subscription-priced, with the provider responsible for uptime, updates, and the application layer.

> note: Say that paragraph word-for-word in a 2-mark definition question, then add one B2B example.

## What SaaS is **not**

| Myth | Reality |
|---|---|
| “Every website is SaaS” | A college **static timetable page** is just hosting, not SaaS |
| “Netflix is the same as Slack” | Netflix is **consumer streaming**; Slack is **B2B collaboration SaaS** |
| “Mobile apps cannot be SaaS” | Many SaaS products have mobile apps (Salesforce, Zoho) |
| “SaaS means no install” | Sometimes a **desktop sync agent** exists (Dropbox) |

## B2B SaaS vs consumer subscription

| | B2B SaaS (classic exam focus) | Consumer subscription |
|---|---|---|
| Buyer | Company / college IT | Individual / family |
| Example | Zoho CRM, Freshdesk | Netflix, Spotify |
| Multi-tenant org | Accounts for 500 staff | One household profile |
| Interview use | **Primary SaaS examples** | Mention as **contrast** |

| Role on campus | Typical SaaS touchpoint |
|---|---|
| Faculty | LMS quizzes, attendance SaaS |
| T&P cell | CRM for companies, mail |
| Students | Less often buyer; always user |

## How it works

SaaS vendors run **few deploy pipelines** serving **many tenants**. Your login hits identity services that issue a session tied to `org_id`. Application servers load configuration flags per tenant—branding, feature tiers, integration keys. Persistence layers almost always include **tenant scoping** in queries or separate schemas. Release trains push new builds to clusters worldwide; if something breaks, rollbacks are the vendor’s midnight war room, not your lab assistant reinstalling WAR files. Billing systems count seats or meter API calls, feeding invoices that finance pays while you worry about **whether export to CSV works before NAAC data asks**.

## How SaaS works behind the scenes (conceptual)

1. Vendor runs one **codebase** (or few shards) in their cloud.
2. Your login maps to **tenant id** `college_4821`.
3. Database rows carry `tenant_id` so Sunburn College never sees Riverdale College fees.
4. Vendor ships **Friday night updates**; you see new UI Monday.

> warn: In vivas, lead with **Slack, Salesforce, Google Workspace, Zoom, GitHub** — not Netflix — unless the question is explicitly “subscription business models.”

> tip: If asked “Is X SaaS?”, answer **delivery + who operates**, then give **buyer type** (B2B vs consumer).

## Interview angle

Lead with the memorised definition, then one institutional Indian example (Workspace for `@college.ac.in`, CRM for placement outreach). Separate **product category** (CRM, LMS) from **delivery model** (SaaS) when discussing mobile apps or ed-tech products.

?? Classic SaaS — who owns application bug fixes? | Your college developer | The SaaS vendor* | Students | Vendor ships product fixes.
?? Best viva example of B2B SaaS? | A personal blog on HTML | Salesforce CRM* | A C program on your laptop | CRM is hosted business software.

Q: Is Gmail SaaS?
A: **Yes** — Google hosts mail, filters spam, patches servers. Users consume the product. Free tier is still SaaS delivery; revenue may be ads or upsell to Workspace.
T: SaaS

---

## [Part 4: SaaS in depth] SaaS examples — labeled correctly

Examiners punish **lazy lists**. Use a table with **category** and **why it counts (or not)**. Writing “Netflix, Spotify, everything” when the question wanted **B2B SaaS** is an easy half-mark loss—common in Indian university papers that separate “cloud service models” from “OTT entertainment business.”

Correct labeling also helps you in product interviews: integrations (OTP SMS, payment gateways, ticketing) are almost always **someone else’s SaaS** under your mobile app.

## Strong B2B / institutional SaaS examples

| Product | What users do | Why SaaS |
|---|---|---|
| Google Workspace | Mail, Docs, Drive | No mail server on campus |
| Microsoft 365 | Word online, Teams | Same |
| Slack / Teams | Chat, integrations | Vendor runs service |
| Zoom | Meetings | Vendor scales media |
| Salesforce / Zoho CRM | Sales pipeline | Multi-tenant CRM |
| Freshdesk / Zendesk | Support tickets | Shared app, your data partition |
| GitHub / GitLab.com | Git hosting, CI | Vendor ops (self-hosted GitLab is **not** SaaS) |

## Freemium and student life

| Product | SaaS? | Note |
|---|---|---|
| Notion personal | Yes | Workspace software |
| Figma | Yes | Design tool in browser |
| Canva | Yes | Templates + editor hosted |
| WhatsApp | Debatable | Consumer messaging; exams rarely ask |

## Usually **not** taught as SaaS (other models)

| Product | Better label |
|---|---|
| Flutter / React Native | **Developer frameworks** (not cloud delivery model) |
| AWS EC2 | **IaaS** |
| SkillGrid lessons app | **Ed-tech product**; uses **subscription** like SaaS businesses |

| Exam trap | Safer answer |
|---|---|
| “Classify Play Store app” | Mobile **distribution**; backend may be PaaS/IaaS |
| “Classify college static site” | Hosting / static content, not SaaS |
| “Self-hosted Moodle on college VM” | You operate software; not classic SaaS |

## How it works

Vendors market **categories** (CRM, ITSM, design) while your syllabus tests **delivery**. A SaaS CRM still runs on their cloud stack—likely IaaS plus internal platforms—with tenant routers sending your browser to shards that share ORM code but never share rows without `tenant_id`. Your college IT merely **provisions accounts** and SSO; they do not `kubectl` the vendor’s pods. When fest committees use Figma or Canva, they rent **editor capability** exactly like finance rents ledger capability in Zoho Books—finished software, metered seats.

## Integration pattern (why SaaS matters to engineers)

Even if you build mobile apps, they **call SaaS APIs**: payment gateway, SMS OTP vendor, email API (SendGrid). You integrate; you do not host their stack. A placement app might store résumés on your bucket while OTP rides a telecom SaaS and interview slots sync to a calendar SaaS—hybrid by design.

> tip: Phrase: **“SaaS describes how software is delivered and billed, not what the software does.”**

> warn: **Self-hosted** products (GitLab on your VM, Moodle on college metal) are **not** SaaS in strict vivas—even if they look like the same UI as the cloud version.

## Interview angle

Keep two mental lists: **B2B institutional** (lead here) and **consumer subscription** (contrast only). For Indian context, mention campus mail, LMS, or ticketing—not only US brand names.

?? Which is IaaS, not SaaS? | Zoom | AWS EC2* | Google Docs | EC2 sells VMs; Docs is finished software.
?? Self-hosted GitLab on college server — SaaS? | Yes | No* | Only on Sundays | You operate the instance; classic on-prem/private cloud.

Q: Why do companies buy SaaS instead of building internal tools?
A: **Time to value**, vendor expertise (security patches), and spreading cost across many customers — trade custom fit for speed and maintenance savings.
T: SaaS

---

## [Part 4: SaaS in depth] Multi-tenancy, pricing and data

SaaS economics depend on **many customers on shared infrastructure** without leaking data. That design is **multi-tenancy**. One missing `WHERE tenant_id = ?` in a marks dashboard can expose another college’s internals—headline news you do not want before convocation.

Pricing ties directly to tenancy: per-seat LMS bills scale with every enrolled faculty login; usage-based SMS spikes during fest OTP blasts. Indian coaching centres feel this when they add fifty tutors before boards season. Placement cells negotiating “just ten CRM seats for volunteers” are learning the same unit economics giants use—only the rupee amounts differ.

## Tenancy patterns (depth for interviews)

| Pattern | Idea | Risk if wrong |
|---|---|---|
| Shared DB, shared schema, `tenant_id` column | Cheapest scale | One missing `WHERE tenant_id` → data leak |
| Shared DB, schema per tenant | Stronger isolation | Migration complexity |
| Database per tenant | Highest isolation | Ops cost |

## Pricing models you will name

| Model | Example | Learner note |
|---|---|---|
| Per seat / month | ₹499 × 200 staff | Common B2B |
| Tiered plans | Free / Pro / Enterprise | Feature gating |
| Usage-based | ₹ per SMS, per API call | Watch bill spikes |
| Freemium | Free tier + paid upgrade | Growth tactic |

| Campus example | Pricing story |
|---|---|
| LMS for 800 students | Seat or cohort tiers |
| Fest app SMS OTP | Usage meter |
| Club design tool | Freemium export limits |

## Under the hood

Request handling usually resolves **tenant context** first: subdomain, JWT claim, or header API key maps to configuration and database routing. Caches must include tenant in keys—otherwise College A’s fest schedule appears under College B’s CDN edge entry. Background jobs inherit the same context; a report generator without tenant filter is a compliance incident waiting for NAAC review. Enterprise tiers sometimes shift to dedicated databases or single-tenant deployments—same code, different isolation economics. Vendors monitor **noisy neighbour** CPU so one college’s hackathon load test does not starve others on shared compute.

Indian student angle: a coaching centre pays **per teacher seat** on a LMS SaaS; fest committee uses **free tier** until they need exports.

> warn: **Free SaaS for college projects** — read **data export** and **privacy policy**. Finals data stuck in a vendor is a real problem.

> tip: In system design sketches, draw **tenant id on every arrow** touching persistent storage—it impresses interviewers checking security thinking.

## SLA and downtime vocabulary

- **SLA:** vendor promise (e.g. 99.9% uptime).
- **Maintenance window:** Sunday 2–4 a.m. patch.
- **Status page:** `status.vendor.com` — cite in incident reports.

## Interview angle

Explain **why** shared-schema multi-tenancy wins economically, then **one failure mode** (cache key, SQL filter, batch job). Pair with **pricing vocabulary**—MRR, seats, usage—for product rounds.

?? One SQL bug forgetting tenant filter causes what? | Faster queries | Cross-tenant data leak* | Cheaper bill | Classic multi-tenant failure mode.
?? Per-seat pricing means what? | Pay per server CPU | Pay per user account* | Pay per download only | B2B SaaS standard.

Q: How is SaaS different from buying a boxed CD of software in 2005?
A: CD = **licence + you install + you patch**. SaaS = **vendor hosts + continuous updates + subscription**; you never “own” the binaries on your machine.
T: SaaS

---

## [Part 5: Compare and secure] Choose IaaS, PaaS or SaaS

Architecture interviews often show a scenario: **“College wants X — what model?”** Use a decision flow, not random guessing. Principals speak in outcomes—official mail, online fees, fest registration—while you translate to **buy vs build vs rent primitives**.

Wrong model choices waste lakhs: SaaS when you needed custom UPI rules, or raw IaaS when Workspace would have gone live in a week before placement season.

## Decision questions (in order)

1. **Can an existing vendor product do 80%?** → Try **SaaS** (LMS, CRM, mail).
2. **Do you only need to host your custom code?** → **PaaS**.
3. **Do you need OS-level control, legacy stack, or unusual networking?** → **IaaS** (or containers on top).
4. **Regulations forbid public cloud?** → On-prem or **private cloud** (still “cloud style” internally).

## Scenario table (exam style)

| Scenario | Likely choice | Why |
|---|---|---|
| Official college email | Google Workspace / M365 SaaS | Not run Postfix in lab |
| Final-year custom Android backend | PaaS or small IaaS | Your code, quick deploy |
| Lift old PHP ERP unchanged | IaaS VM | Strange extensions |
| Internal only AI notebook for 10 researchers | IaaS GPU VM | Custom CUDA stack |
| Issue tracker for dev club | Jira Cloud / GitHub Projects SaaS | Standard product |

| Stakeholder ask | First clarifying question |
|---|---|
| “Put ERP in cloud next month” | Dongle, OS, data volume? |
| “We need CRM for T&P” | Buy SaaS or custom fields? |
| “Student built an API” | Traffic, ops skills, deadline? |

## How it works

Good decisions document **constraints** and **reversible bets**. SaaS trials prove fit before procurement committees sign annual contracts in rupees per seat. PaaS prototypes validate APIs before anyone pays for reserved instances. IaaS migrations schedule parallel runs—cloud VM beside lab metal—until fee reconciliation matches. Hybrid architectures emerge naturally: mail stays SaaS, new microservices sit on PaaS, legacy reporting clings to a VPC VM peered to campus. Revisit the choice each release cycle; fest season success does not mean IaaS was forever correct.

## Hybrid reality

Large orgs mix all three: **SaaS** for mail, **PaaS** for microservices, **IaaS** for legacy. Diagram a **box labelled “company”** with arrows to each — interviewers like honesty about hybrids.

> tip: Say **“start SaaS if possible, PaaS for custom glue, IaaS only when forced”** — shows product thinking.

> warn: **“We will build our own LMS to save money”** often ignores years of maintenance—classic viva trap when SaaS exists.

## Interview angle

Narrate the **ordered questions** aloud, then commit. Offer hybrid diagram in words if the scenario is a whole college IT landscape.

?? Custom fee portal with unique UPI rules nobody sells off-the-shelf? | Buy random SaaS only | Build on PaaS/IaaS* | Only paper forms | Custom logic → your code → PaaS or IaaS.
?? 500-employee college wants @college.ac.in mail without hiring mail admins? | SaaS workspace* | Bare EC2 | Desktop-only Outlook files | Mail SaaS is textbook answer.

Q: Where does SkillGrid fit if a student asks “is this SaaS?”
A: It is a **learning app delivered over the internet with optional subscription** — SaaS-like **business model**. Pedagogically it belongs in **ed-tech**, not in a list next to **EC2** or **CRM**.
T: Architecture

---

## [Part 5: Compare and secure] Shared responsibility and security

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

- **MFA** on admin accounts (Workspace, AWS root — use IAM user instead of root).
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

---

## [Part 6: Build and career] Building a SaaS product (layers)

If you ever found a startup or join a product team, **building** SaaS is different from **using** SaaS. You are the vendor in the diagram. Campus incubation cells increasingly ask for **MRR**, tenant isolation, and export paths—not just a Flutter UI that works on your phone alone.

Understanding layers helps you split final-year team roles: who owns auth, who owns billing webhooks, who writes the migration that adds `tenant_id` before two pilot colleges connect. A coherent layer map also stops demo day panic when payments work in Postman but webhooks never update subscription status in Postgres.

## Minimum layers (conceptual architecture)

| Layer | Student project analogue |
|---|---|
| Web/mobile app | Flutter app you already learn |
| API + auth | Login, JWT, tenant id in token |
| Database | Postgres with `tenant_id` on rows |
| Billing | Razorpay subscription webhooks |
| Background jobs | Email receipts, report generation |
| Observability | Logs when payment fails |

| Layer | What breaks if ignored |
|---|---|
| Auth without tenant claim | Cross-college login bugs |
| Billing webhooks | Free premium forever |
| Jobs | Fee receipt never emailed |

## Under the hood

Shipping SaaS means operating **release pipelines** and **data migrations** for customers you do not control. Login issues a token carrying `tenant_id`; every API handler validates it before ORM calls. Webhooks from payment gateways must be **idempotent**—fest season double-clicks should not double-charge. Background workers dequeue export jobs so HTTP timeouts do not kill NAAC CSV generation. Feature flags let you pilot placement analytics with one university before everyone sees half-baked graphs. Observability ties user id and tenant id in structured logs so support can trace “payment failed” without screenshots from angry class reps.

## Multi-tenant from day one

Even a two-college pilot should pass **tenant id** on every query. Retrofitting tenancy later is expensive — interview talking point.

## Why this course does not dump full code

SkillGrid’s **Programming Basics** and **.NET/PHP** tracks teach syntax. Here you learn **product shape** so system-design and FDE answers sound grounded.

> note: Deeper build path later: pair with **system-design** (scaling) and **devops** (deploy). This lesson is the **map**.

## Pricing ethics (short)

- Show **real price** in rupees for students when you ship.
- **Trial** clarity — when card charges start.
- **Export** — can college leave with CSV?

> warn: Storing passwords in plain text in your “SaaS project” fails vivas and real life. Hash + salt always.

> tip: In demos to faculty, show **tenant switch** (two colleges, two dashboards)—proves isolation better than slides.

## Interview angle

Describe architecture top-down, then one tenancy bug you prevented. Investors care about **churn** and **MRR**; engineers care that you never ship without `tenant_id` in integration tests.

?? First SaaS schema mistake to avoid? | Too many colours in UI | No tenant isolation in data* | Using Flutter | Tenancy bugs are security incidents.
?? Who sends GST invoices in a B2B SaaS you build? | AWS | You / your company* | Gmail automatically | You are the vendor.

Q: Name three metrics investors ask a SaaS startup besides revenue.
A: **Churn** (customers leaving), **CAC** (cost to acquire customer), **MRR/ARR** (monthly/annual recurring revenue). Depth optional in placements.
T: Product

---

## [Part 6: Build and career] Practice scenarios

Work these without peeking. Each is worth a 5–10 mark exam block or a short interview answer. Treat this as a mock paper the night before cloud units in OS & architecture, or before T&P mock interviews that slip in “how would you host this?”

Timing discipline matters: six minutes per scenario forces crisp model choice plus one Indian justification—not a ten-minute vendor brochure.

## Problems

1. **Mail server:** A 2,000-student engineering college wants official email without hiring a full-time mail admin. Recommend a model and two product examples.
2. **Fest app:** A 48-hour hackathon team builds a QR entry API in Node. Recommend deployment model and justify in three lines.
3. **Legacy:** A 2010 Java ERP runs on Windows Server with a USB licence dongle. The principal asks “put it in cloud next month.” What do you push back on?
4. **Labeling:** Classify each: (a) AWS Lambda (b) Spotify (c) Azure VMs (d) Notion (e) your own Flutter app you ship to Play Store.
5. **Leak:** A SaaS marks portal shows College A’s internals to College B after a deploy. Name the likely bug class.
6. **Bill shock:** A student leaves 4xlarge EC2 running after AWS Academy lab. Who pays and what two practices prevent this?
7. **Compare:** In two sentences, explain IaaS vs SaaS to a first-year student using a **hostel mess** analogy.
8. **Responsibility:** College stores scans of Aadhaar in a SaaS admission tool. List one provider duty and one college duty under shared responsibility.
9. **Hybrid:** Draw in words: SaaS mail + PaaS API + IaaS legacy VM in one organisation.
10. **SkillGrid:** Is SkillGrid “SaaS”? Write a precise two-line answer suitable for a viva.

## Scenario rubric (self-marking)

| Skill tested | Look for in your answer |
|---|---|
| Model pick | Names IaaS/PaaS/SaaS, not “cloud” alone |
| Indian context | College mail, fest, fees, placements |
| Responsibility | Who patches, who configures, who uploads data |
| Honest hybrid | More than one model in same org |

## How it works

Strong answers follow a **template**: restate the stakeholder goal in one line, state constraints (time, skill, legacy, compliance), commit to a model, name one product or building block, and mention one risk (bill, tenancy, sleep cold start). Examiners reward **push-back** on unrealistic timelines—dongle ERP in four weeks—when you propose phased migration. Interviewers reward **hybrid** honesty: SaaS mail does not forbid PaaS APIs for custom fest logic.

> tip: Time yourself — 6 minutes per problem for exam rehearsal.

> warn: Do not label every consumer app “SaaS” in solutions—use B2B vs consumer language from Part 4.

## Solutions

1. **SaaS** — **Google Workspace** or **Microsoft 365**; vendor runs mail, spam filtering, patching.
2. **PaaS** (or managed container) — e.g. Render/Railway/Cloud Run; team needs speed, not kernel access; `git push` deploy before demo.
3. **Push back:** dongle + Windows dependency → likely **IaaS VM** or stay on-prem; “next month” unrealistic without test migration; not SaaS.
4. (a) **FaaS/PaaS** serverless (b) **consumer subscription streaming**, not classic B2B SaaS (c) **IaaS** (d) **SaaS** (e) **mobile app product**, distributed via store — not the cloud delivery model term (unless you also host backend as SaaS).
5. **Missing tenant filter** in query or cache key mixing `tenant_id`.
6. **Student/account owner** pays; **auto-shutdown alarms**, **billing budget alerts**, **right-sizing**.
7. Sample: IaaS = rent kitchen space you fit out; SaaS = pay per meal, kitchen already runs — you only eat.
8. Provider: platform uptime + app security patches; College: **what** they upload, **who** has login, MFA, legal basis for storing Aadhaar.
9. Mail = external SaaS; custom API on PaaS; legacy ERP in VPC VM peering to campus — hybrid common.
10. SkillGrid is **ed-tech software** with **subscription**; SaaS-like delivery to learners, but classify by **purpose** in exams unless question is about **business models**.

## Interview angle

After solving on paper, record sixty-second spoken answers for problems 1, 4, and 7—fluency beats silent knowledge in T&P mocks.

?? After this course, best next SkillGrid track for deploy depth? | HTML only | DevOps* | Mobile design only | DevOps continues cloud operations story.
?? A question asks only IaaS/PaaS/SaaS — Netflix best used as? | Primary SaaS example | Contrast to B2B SaaS* | Definition of cloud | Consumer streaming vs business software.
?? Tenant isolation bug is primarily a risk in? | Static HTML page | Multi-tenant SaaS* | Local Notepad file | Shared app databases need strict tenant filters.

Q: Summarise this entire course in four bullets for revision night.
A: (1) Cloud = rent IT over internet with elasticity. (2) IaaS = VMs/network you manage up from OS. (3) PaaS = run your code, platform patched. (4) SaaS = use vendor’s app; know B2B examples and multi-tenancy; not every app is SaaS.
T: Revision
