---
id: jk-practice
title: CI/CD practice lab
level: 2
minutes: 18
module: Part 6: Practice
---
Apply the toolchain end-to-end: **Jira ticket → branch → CI config → green check → Done**. Use a small Node, Python, or Flutter repo you already have from SkillGrid courses. Timed 90-minute drill builds interview confidence.

## Lab A — GitHub Actions baseline (recommended)

1. Create issue `SKILL-CI-1` on paper (or campus Jira sandbox): “Add CI workflow.”
2. Branch `feature/SKILL-CI-1-ci`.
3. Add `.github/workflows/ci.yml` running install + test + lint.
4. Open PR; verify check appears; fix intentional failure.
5. Squash merge; confirm `main` workflow runs.

## Lab B — Read a Jenkinsfile

Given a declarative file with Build/Test/Archive stages, answer: which stage fails if `npm test` exits 1? What does `post { always { cleanWs() } }` imply? No Jenkins install required—reading skill matters.

## Lab C — Traceability table

Fill for your repo:

| Jira key | Branch | Commit SHA | CI run URL | Artifact (if any) |
|---|---|---|---|---|
| SKILL-CI-1 | feature/... | abc1234 | (link) | — |

## Solutions

**Lab A sample workflow** (Node example):

```yaml
# nocheck
name: CI
on:
  pull_request:
  push:
    branches: [main]
jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v5
      - uses: actions/setup-node@v5
        with:
          node-version: "24"
      - run: npm ci
      - run: npm test
      - run: npm run lint --if-present
```

**Lab B answers:** Test stage fails; `always` post runs even on failure—workspace cleanup for next build.

**Lab C:** Any row linking ticket → merge commit → green check satisfies the exercise; mentor may ask verbally in viva.

> warn: Do not store **signing keys** in workflow files during lab—use mock build only.

> tip: Screenshot PR checks page for placement portfolio (redact repo name if private).

## How it works

Practice encodes **habit loops** recruiters probe: automation definition in git, failing forward, traceability. Repeated drills reduce “CI magic” anxiety in onboarding week.

## When to use / when not

| Situation | Complete lab | Defer |
|---|---|---|
| Before DevOps interview | A + C | — |
| No github account | Lab B on sample Jenkinsfile in repo | Actions-specific A |
| Team already has CI | Extend with one new stage | Rebuild from zero |

?? PR checks should run on? | Only main | Pull request and often main after merge* | Never | Catch bugs pre-merge.
?? Traceability table links? | Only git | Ticket, branch, SHA, CI run* | Only Jira | End-to-end story.
?? Test failure in CI should? | Merge anyway | Block merge until fixed* | Delete workflow | Quality gate.

Q: Jenkins required for this lab?
A: No—**Lab A uses Actions**; Jenkins lessons supply vocabulary for enterprises. Optional: import same stages into Jenkinsfile on local Docker Jenkins.
T: Practice

Q: Minimum viable CI for capstone?
A: **Install deps + static analysis + unit tests** on every PR—deploy staging optional second milestone.
T: Practice