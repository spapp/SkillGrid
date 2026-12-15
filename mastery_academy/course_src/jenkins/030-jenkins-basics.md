---
id: jk-jenkins-intro
title: Jenkins controller and UI
level: 1
minutes: 14
module: Part 2: Jenkins core
---
**Jenkins** is an open-source **automation server**—often the CI brain in companies that want **on-prem** control. You may meet Jenkins before GitHub Actions in internship orientations. Learning its vocabulary (controller, job, build, console log) transfers to any CI platform.

## Controller role

The **controller** (formerly “master”) schedules work, stores configuration, serves the web UI, and records build history. It should stay **lightly loaded**—heavy compilation runs on **agents** (workers). A single repurposed college lab PC can host a **controller + one agent** for practice; production separates them.

| UI area | What you do |
|---|---|
| Dashboard | See job health red/green |
| Job config | Triggers, SCM URL, steps |
| Build #N console | Read failing command output |
| Manage Jenkins | Plugins, credentials, nodes |

## Plugins and LTS

Jenkins extends via **plugins** (Git, Pipeline, Docker, Slack). Use **LTS** releases for stability; pin plugin updates before exam season demos. Broken plugin upgrades are a common campus outage story—“CI was green until we updated everything Sunday.”

## How it works

Configuration lives in `JENKINS_HOME` on disk—jobs as XML unless **Configuration as Code** (JCasC) is used. Trigger fires → controller allocates agent → agent executes steps → sends logs back → controller updates job badge. **Blue Ocean** is deprecated (security fixes only); use the **Pipeline Graph View** or **Pipeline: Stage View** plugins for pipeline visualization. Classic UI still appears in many enterprises.

## When to use / when not

| Situation | Jenkins | Hosted CI |
|---|---|---|
| Company data cannot leave VPC | On-prem Jenkins agents | — |
| Personal GitHub OSS capstone | — | GitHub Actions free minutes |
| Mixed Windows + Mac mobile builds | Labelled agents | Mac cloud minutes costly |

> warn: **Do not run production Jenkins without auth** on public internet—ransomware and crypto miners target open Jenkins.

> note: This course teaches **concepts** portable to Actions/GitLab; install Jenkins locally only if your laptop has RAM headroom (Docker compose is fine).

## Indian student path

If college provides Jenkins URL, **read one failed build log** before asking mentor—copy the last 20 lines and the stage name. Shows maturity in T&P workshops.

## Interview angle

Position Jenkins as **orchestrator + plugin ecosystem + self-hosted option**. Contrast with SaaS CI: you operate upgrades and agents; you gain VPN-friendly builds.

?? Jenkins controller mainly? | Compiles all code itself | Schedules jobs and stores config* | Hosts git | Orchestration hub.
?? Heavy compile should run on? | Controller only | Agents / workers* | Developer laptop only | Distributed load.
?? Build console log used for? | Design mocks | Find which command failed* | Billing | Debug CI failures.

Q: Jenkins vs Maven?
A: **Maven** builds Java projects; **Jenkins** runs Maven (or any command) on events. CI wraps build tools; it does not replace them.
T: Jenkins