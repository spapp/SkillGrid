---
id: jk-jobs
title: Freestyle jobs vs Pipeline jobs
level: 2
minutes: 13
module: Part 2: Jenkins core
---
Jenkins supports **Freestyle** jobs (UI-defined steps) and **Pipeline** jobs (`Jenkinsfile` in git). New projects should default to **Pipeline as code** so config is reviewed in PRs like application source. You still see Freestyle in legacy campus servers—know how to read both without fear.

## Freestyle snapshot

Configure SCM URL, branch, build triggers, then **Build Steps** (shell, Maven, Gradle). Fast to click together for a demo; hard to **version** and duplicate across repos. Good for one-off maintenance scripts under faculty admin.

## Pipeline snapshot

Pipeline job points at repo + `Jenkinsfile` path. Changes ride with feature branches—`Jenkinsfile` update can add a test stage in same PR as code. **Multibranch Pipeline** auto-discovers branches and PRs—matches GitHub Flow from the git course.

| Style | Pros | Cons |
|---|---|---|
| Freestyle | Quick UI setup | Drift, no PR review |
| Declarative Pipeline | Structured, readable | Groovy learning curve |
| Scripted Pipeline | Flexible loops | Easier to write unmaintainable Groovy |

## How it works

Freestyle stores XML in Jenkins home. Pipeline loads `Jenkinsfile` from SCM at run start—**Replay** and **Edit** in UI are escape hatches but bypass git audit if abused. Shared libraries factor common Groovy into `@Library` imports for enterprise DRY.

## When to use / when not

| Situation | Choose | Avoid |
|---|---|---|
| Capstone with team git reviews | Multibranch Pipeline | Secret freestyle on controller only |
| One-time data migration | Freestyle cron | Rewriting entire org in freestyle |
| Polyglot monorepo | Pipeline with parallel stages | 40 separate freestyle jobs manually synced |

> warn: **Editing Pipeline in UI** without committing trains bad habits—commit `Jenkinsfile` changes to git.

> tip: Compare to **Jira workflow**: Freestyle = admin clicks; Pipeline = workflow exported as code.

## Interview angle

Argue for **pipeline as code**: traceability, peer review, rollback. Mention you have read a failing **stage** block in `Jenkinsfile` and matched it to console output.

?? Pipeline as code means? | Jenkinsfile in git reviewed in PRs* | Only UI clicks | No versioning | Config travels with source.
?? Multibranch Pipeline auto? | Deletes git branches | Discovers branches/PRs to run* | Skips tests | SCM-driven job creation.
?? Freestyle best today for? | All greenfield apps | Legacy / one-off maintenance* | Mobile only | Quick non-versioned tasks.

Q: Declarative vs Scripted Pipeline?
A: **Declarative** enforces structure (`pipeline { stages { } }`)—preferred start. **Scripted** is full Groovy for complex control flow—use when declarative cannot express need.
T: Jenkins