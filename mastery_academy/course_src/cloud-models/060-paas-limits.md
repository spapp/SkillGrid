---
id: cm-paas-limits
title: PaaS limits and escape hatches
level: 2
minutes: 13
module: Part 3: PaaS in depth
---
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
?? Who fixes a security flaw in the platform's JVM/OpenJDK runtime on managed PaaS? | Student | Provider patches platform runtime* | End user | Platform team rolls out runtime updates.

Q: Why might a startup start on PaaS then move some services to IaaS/Kubernetes?
A: **Cost at scale**, need **sidecars**, **custom networking**, or **compliance** that PaaS abstractions fight against.
T: PaaS