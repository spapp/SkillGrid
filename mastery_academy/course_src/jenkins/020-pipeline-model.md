---
id: jk-pipeline-model
title: Pipeline stages and quality gates
level: 1
minutes: 13
module: Part 1: Start here
---
A **pipeline** is not one shell script thrown together—it is **stages** with clear inputs, outputs, and **quality gates** (must pass to continue). Placement interviewers sketch this on whiteboards: Checkout → Build → Test → Scan → Publish. Understanding stages helps you read Jenkins logs and GitHub Actions YAML without panic.

## Typical stage chain

| Stage | Purpose | Fail if |
|---|---|---|
| Checkout | Clone exact commit | SCM auth missing |
| Build | Compile / bundle | Compiler error |
| Unit test | Fast automated tests | Assertion fail |
| Static analysis | Lint, security scan | Policy threshold |
| Package | `.apk`, `.jar`, docker image | Packaging script error |
| Deploy staging | Push to test env | Health check fail |

**Gates** stop the line: failed unit tests should not publish a store build. Teams mark stages **parallel** when independent (lint + unit tests) to save minutes—important when hostel bandwidth is slow but CI runs in cloud.

## Mental model

Data flows **forward**; logs flow **backward** to developers. Artifact repository (or workflow storage) holds binaries **immutable by commit SHA**—rollback means redeploy old artifact, not rebuild from memory.

```groovy
// nocheck
// Declarative idea (Jenkins-style), not a full file
pipeline {
  agent any
  stages {
    stage('Build') { steps { sh 'npm run build' } }
    stage('Test')  { steps { sh 'npm test' } }
  }
}
```

## How it works

Orchestrators schedule **steps** on agents with labels (`linux`, `docker`, `windows`). Each stage runs in a workspace; **post** blocks run `always`/`failure` hooks for Slack or ticket updates. Declarative pipelines enforce structure; scripted Groovy allows loops—campus teams should start declarative for readability.

## When to use / when not

| Situation | Multi-stage pipeline | Single script |
|---|---|---|
| Mobile app + backend monorepo | Yes — matrix or parallel | — |
| One-file static site | `npm run build` in one job | Overkill Jenkins cluster |
| Regulated releases | Manual approval stage | Auto deploy prod on every green |

> warn: **Skipping tests to green the pipeline** teaches the wrong habit—fix flakes instead of `|| true` everywhere.

> tip: Map each stage to a **Jira status** mentally: Build fail → keep ticket In Progress; deploy staging → Ready for QA.

## Interview angle

Describe **fast feedback**: unit tests early, heavy integration later. Mention **artifact immutability** and **environment parity** (staging should mirror prod topology at smaller scale).

?? Quality gate means? | Optional log | Step that must pass before later stages* | Only for managers | Block promotion on failure.
?? Parallel stages help when? | Steps depend on each other | Independent checks can run together* | Never | Wall-clock time reduction.
?? Artifact tied to commit SHA helps? | Marketing | Roll back by redeploying known binary* | Nothing | Traceable releases.

Q: What is a flaky test?
A: Test that **passes and fails without code change**—often timing or shared state. CI culture fixes or quarantines flakes; ignoring them erodes trust in red builds.
T: Fundamentals