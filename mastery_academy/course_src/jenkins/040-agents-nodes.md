---
id: jk-agents
title: Agents, labels and workspaces
level: 2
minutes: 14
module: Part 2: Jenkins core
---
**Agents** (nodes) are machines Jenkins uses to run builds. **Labels** route jobs: `docker && linux` for containerized backend, `macos && xcode15` for iOS archive jobs. Mislabelled jobs sit **queued forever**—a common internship “CI broken” ticket that is just wrong label expression.

## Permanent vs ephemeral agents

| Type | Behaviour | Good for |
|---|---|---|
| Static VM agent | Always connected | Dedicated build server |
| SSH agent | Controller connects on demand | Lab machines |
| Cloud agent (K8s/EC2) | Spin up per build | Cost control, scale |

Each build gets a **workspace** directory—usually wiped or unique per build to avoid dirty state. **Do not assume files survive** between builds except what you **archive** or push to artifact store.

## Agent mechanics

Either the controller connects to the agent over **SSH**, or an **inbound agent** (formerly JNLP) connects to the controller over TCP or WebSocket. Controller sends steps; agent streams log lines back. Tooling (JDK, Node, Flutter) must be **preinstalled** on agent or brought via Docker agent template—CI fails fast when `flutter: command not found`.

```bash
# nocheck
# Illustrative: agent must have tool on PATH or use container
which java
java -version
```

## How it works

Job declares `agent { label 'linux' }` (Declarative) or `node('linux')` (Scripted). Executor count limits parallel builds per agent—saturating executors queues other jobs. **Flyweight tasks** (some orchestration) run on controller; avoid heavy work there by policy.

## When to use / when not

| Situation | Label strategy | Anti-pattern |
|---|---|---|
| Android + backend monorepo | `android-sdk` vs `node-20` labels | One Windows XP agent for everything |
| Dockerized build | `docker` agent with image pin | Latest `:latest` image changing weekly |
| Secret signing keys | Dedicated locked-down agent | Keys on every shared lab PC |

> warn: **Shared agents with leftover files** cause flaky builds—use clean checkout or ephemeral workers.

> tip: Interview line: “We used labelled agents so mobile and API pipelines did not fight for the same JDK version.”

## Interview angle

Explain **executor queue**, **labels**, and **why clean workspace** matters. Mention **infrastructure as code** for agent images (Dockerfile) aligning with reproducible builds.

?? Agent labels used to? | Decorate UI | Route jobs to capable machines* | Encrypt logs | Match job requirements.
?? Workspace per build should be? | Shared forever | Isolated / cleaned for reproducibility* | Manual USB | Avoid cross-build pollution.
?? Job queued with no agent match? | Runs anyway | Waits until labelled agent free* | Deletes repo | Label mismatch blocks start.

Q: Can one machine be controller and agent?
A: Yes for **learning**; **production** separates roles so compile load does not take down the UI and scheduler.
T: Jenkins