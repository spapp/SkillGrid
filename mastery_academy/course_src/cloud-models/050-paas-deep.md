---
id: cm-paas
title: PaaS — platform for your code
level: 2
minutes: 16
module: Part 3: PaaS in depth
---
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