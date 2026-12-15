#!/usr/bin/env python3
"""Regenerate docs/artifacts/*.md from course_src (concat only, no AI).

  python3 tool/build_artifact_md.py
  python3 tool/build_artifact_md.py --artifact free|cloud-models|cloud-computing
"""
import argparse
import glob
import json
import os
import re
from datetime import date

APP = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(APP, "docs", "artifacts")
SRC = os.path.join(APP, "course_src")

FREE_ORDER = [
    "basics", "c", "html", "css", "cpp", "bootstrap", "php", "dotnet",
    "cs-dbms", "cs-os", "cs-networks", "cs-oop",
]

ARTIFACT_01_HINT = """**Artifact 1 of 3** — full publish prompts: `docs/artifacts/publish-guide.md`

| Rule | Detail |
|---|---|
| Tabs | **12** — `TAB 1` … `TAB 12` (one per free school course) |
| Lessons | Verbatim from this file; no AI rewrite |
| Diagrams | Only what already exists in lesson tables/code; do not invent lesson prose |"""

ARTIFACT_02_HINT = """**Artifact 2 of 3** — SaaS & service models (separate Claude publish from artifact 3)

| Rule | Detail |
|---|---|
| Tabs | **6** — Part 1 … Part 6 + **briefing** section at top |
| Lessons | Verbatim under `## Lessons` |
| Diagrams | **Required** — render every Mermaid block in `## Visual diagrams` (D1–D6) in the tabs listed |
| Prompt | Copy from `docs/artifacts/publish-guide.md` § Artifact 2 |"""

ARTIFACT_03_HINT = """**Artifact 3 of 3** — Hyperscaler platforms (AWS, GCP, Azure)

| Rule | Detail |
|---|---|
| Tabs | **6** — Part 1–2 shared; Part 3 AWS; Part 4 GCP; Part 5 Azure; Part 6 compare |
| Prerequisite | Course / artifact 2 (`cloud-models`) |
| Lessons | Verbatim under `## Lessons` |
| Diagrams | **Required** — render Mermaid D1–D8 in `## Visual diagrams` |
| Prompt | `docs/artifacts/publish-guide.md` § Artifact 3 |"""

CLOUD_MODELS_BRIEFING = """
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

"""

CLOUD_MODELS_DIAGRAMS = """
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

"""

CLOUD_COMPUTING_BRIEFING = """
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

"""

CLOUD_COMPUTING_DIAGRAMS = """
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

"""


def lesson_files(cid):
    return sorted(
        f for f in glob.glob(os.path.join(SRC, cid, "*.md"))
        if os.path.basename(f).lower() != "readme.md"
    )


def strip_frontmatter(text):
    if text.startswith("---"):
        m = re.match(r"^---\n.*?\n---\n", text, re.S)
        if m:
            return text[m.end():].lstrip()
    return text


def meta(cid):
    return json.load(open(os.path.join(SRC, cid, "course.json")))


def module_map(cid):
    from collections import OrderedDict
    od = OrderedDict()
    for f in lesson_files(cid):
        t = open(f).read()
        mod = re.search(r"^module:\s*(.+)$", t, re.M)
        title = re.search(r"^title:\s*(.+)$", t, re.M)
        lid = re.search(r"^id:\s*(\S+)", t, re.M)
        key = mod.group(1).strip() if mod else "?"
        od.setdefault(key, []).append(
            (title.group(1).strip() if title else os.path.basename(f),
             lid.group(1) if lid else "?",
             os.path.basename(f))
        )
    return od


def artifact_header(path, title, subtitle, instructions):
    rel = os.path.relpath(path, APP)
    return f"""# {title}

> **Artifact source** — paste/upload **this whole file** to Claude; do **not** regenerate lesson text.  
> **Built:** {date.today().isoformat()} from `course_src/` via `tool/build_artifact_md.py`  
> **Path:** `{rel}`

## Publish steps

1. Attach or paste this file into a Claude **Artifact** request.
2. Ask for **tabs/navigation only** (same structure as module map below).
3. Keep all lesson prose, tables, quiz lines, and Q&A verbatim.

{instructions}

---

"""


def write_free():
    sections = ["## Track: Free for students (12 courses)\n\n"]
    total = 0
    sections.append("| # | id | Title | Lessons |\n|---:|---|---|---:|\n")
    for i, cid in enumerate(FREE_ORDER, 1):
        m = meta(cid)
        n = len(lesson_files(cid))
        total += n
        sections.append(f"| {i} | `{cid}` | {m['title']} | {n} |\n")
    sections.append(f"\n**Total lessons:** {total}\n\n**Artifact UI:** 12 tabs — TAB 1…12 below.\n\n---\n")
    for i, cid in enumerate(FREE_ORDER, 1):
        m = meta(cid)
        sections.append(f"\n# TAB {i} — {m['title']} (`{cid}`)\n\n**{m['subtitle']}**\n\n")
        sections.append("## Module map\n\n")
        for mod, rows in module_map(cid).items():
            sections.append(f"### {mod}\n\n")
            for title, lid, fn in rows:
                sections.append(f"- {title} — `{lid}` (`{fn}`)\n")
            sections.append("\n")
        sections.append("## Lessons\n\n")
        for f in lesson_files(cid):
            t = open(f).read()
            title = re.search(r"^title:\s*(.+)$", t, re.M)
            sections.append(f"\n---\n\n## {title.group(1) if title else os.path.basename(f)}\n\n")
            sections.append(strip_frontmatter(t) + "\n")
    path = os.path.join(OUT, "artifact-01-free-students-12-courses.md")
    with open(path, "w", encoding="utf-8") as f:
        f.write(artifact_header(
            path, "SkillGrid — Free for students (12 courses)",
            "190 lessons · Artifact 1 of 3", ARTIFACT_01_HINT,
        ))
        f.write("".join(sections))
    return path


def write_single(cid, filename, art_title, art_sub, instructions, extra_blocks="", tabs_label=""):
    m = meta(cid)
    tabs = tabs_label or instructions.splitlines()[0][:80]
    sections = [f"## {m['title']} (`{cid}`)\n\n{m['subtitle']}\n\n**Tabs:** {tabs}\n\n"]
    for mod, rows in module_map(cid).items():
        sections.append(f"### {mod}\n\n")
        for title, lid, fn in rows:
            sections.append(f"- {title} — `{lid}`\n")
    sections.append(extra_blocks)
    sections.append("\n---\n\n## Lessons\n\n")
    for f in lesson_files(cid):
        t = open(f).read()
        title = re.search(r"^title:\s*(.+)$", t, re.M)
        mod = re.search(r"^module:\s*(.+)$", t, re.M)
        sections.append(f"\n---\n\n## [{mod.group(1) if mod else '?'}] {title.group(1) if title else ''}\n\n")
        sections.append(strip_frontmatter(t) + "\n")
    path = os.path.join(OUT, filename)
    with open(path, "w", encoding="utf-8") as f:
        f.write(artifact_header(path, art_title, art_sub, instructions))
        f.write("".join(sections))
    return path


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument(
        "--artifact",
        choices=(
            "free", "cloud-models", "cloud-computing", "git", "jira-atlassian", "jenkins", "all"
        ),
        default="all",
    )
    args = ap.parse_args()
    os.makedirs(OUT, exist_ok=True)
    if args.artifact in ("free", "all"):
        print("wrote", write_free())
    if args.artifact in ("cloud-models", "all"):
        print("wrote", write_single(
            "cloud-models", "artifact-02-cloud-saas-models.md",
            "SkillGrid — Cloud & SaaS models",
            "13 lessons · gen2 depth · Artifact 2 of 3",
            ARTIFACT_02_HINT,
            CLOUD_MODELS_BRIEFING + CLOUD_MODELS_DIAGRAMS,
            tabs_label="6 tabs — Part 1…6 · briefing · diagrams D1–D6",
        ))
    if args.artifact in ("cloud-computing", "all"):
        print("wrote", write_single(
            "cloud-computing", "artifact-03-cloud-computing-aws-gcp-azure.md",
            "SkillGrid — Cloud computing (AWS, GCP, Azure)",
            "18 lessons · Artifact 3 of 3",
            ARTIFACT_03_HINT,
            CLOUD_COMPUTING_BRIEFING + CLOUD_COMPUTING_DIAGRAMS,
            tabs_label="6 tabs — Parts 3–5 AWS/GCP/Azure · briefing · diagrams D1–D8",
        ))
    if args.artifact in ("git", "all"):
        print("wrote", write_single(
            "git", "artifact-04-git.md",
            "SkillGrid — Git & GitHub", "16 lessons · gen2",
            "6 tabs — Part 1…6", tabs_label="6 tabs — Part 1…6"))
    if args.artifact in ("jira-atlassian", "all"):
        print("wrote", write_single(
            "jira-atlassian", "artifact-05-jira-atlassian.md",
            "SkillGrid — Jira & Atlassian teamwork", "14 lessons · gen2",
            "6 tabs — Parts 3–5 = boards, workflow, suite",
            tabs_label="6 tabs — Parts 3–5 = boards, workflow, suite",
        ))
    if args.artifact in ("jenkins", "all"):
        print("wrote", write_single(
            "jenkins", "artifact-06-jenkins-ci.md",
            "SkillGrid — Jenkins & CI/CD", "14 lessons · gen2",
            "6 tabs — Part 1…6", tabs_label="6 tabs — Part 1…6",
        ))


if __name__ == "__main__":
    main()