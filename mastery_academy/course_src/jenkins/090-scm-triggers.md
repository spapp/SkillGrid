---
id: jk-scm
title: SCM webhooks and branch policies
level: 2
minutes: 14
module: Part 4: SCM integration
---
Pipelines should run because **git events** happened—not because someone forgot to click Build. **Webhooks** notify Jenkins when you push or open a PR; **branch policies** on GitHub/GitLab require green checks before merge. This closes the loop between git, Jira, and CI.

## Triggers compared

| Trigger | Mechanism | Latency |
|---|---|---|
| Webhook | Host calls Jenkins URL on push | Seconds |
| SCM polling | Jenkins asks git every N minutes | Minutes |
| Manual | User clicks Build Now | On demand |
| cron | `H H * * *` nightly | Scheduled |

Prefer **webhooks**; polling wastes resources and delays feedback during hackathon crunch.

## Multibranch and PRs

**Multibranch Pipeline** scans repo, creates job per branch, discovers PRs via org credentials. `Jenkinsfile` on PR branch controls CI for that PR—policy: PR must update pipeline when adding new test folder.

```bash
# nocheck
# GitHub webhook delivery: push event payload includes commit SHA and ref
# Jenkins maps ref heads/feature/x to corresponding branch job
```

## How it works

Git host signs webhook (secret token); Jenkins plugin validates and enqueues build with parameters (`GIT_COMMIT`). **Lightweight checkout** reads just the Jenkinsfile via the SCM API before the build starts; a **shallow clone** (depth) speeds the real checkout. **Merge commit** builds for PRs simulate integration result—GitHub Actions `pull_request` similar.

## When to use / when not

| Situation | Webhook + required check | Polling only |
|---|---|---|
| Active team repo | Yes | — |
| Air-gapped lab | Scheduled poll if no inbound URL | — |
| Fork PR from internet | Restrict secrets; workflow-only tests | Full deploy keys |

> warn: **Expose Jenkins without authentication** to receive webhooks on public internet—use reverse proxy, auth, and IP allowlists where possible.

> tip: Put issue key in branch name `feature/PROJ-55-otp`—ties Jira, git, and CI build display name.

## Interview angle

Describe **required status checks** protecting `main`. Explain difference between **build on branch tip** vs **merge preview** for PRs.

?? Webhook vs polling? | Polling is always faster | Webhook pushes event to CI* | Same thing | Event-driven lower latency.
?? Multibranch Pipeline creates? | One job total | Jobs per branch/PR discovered* | No SCM | Dynamic job matrix.
?? Required GitHub check means? | Optional decoration | Merge blocked until CI success* | Deletes branch | Policy enforcement.

Q: Build every commit or squash merge only?
A: **CI on each push** to PR branch catches mistakes early; **main** builds after merge validate integrated line—teams often do both.
T: Integration