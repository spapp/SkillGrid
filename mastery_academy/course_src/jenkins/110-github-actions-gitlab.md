---
id: jk-compare-ci
title: GitHub Actions, GitLab CI and Jenkins
level: 2
minutes: 15
module: Part 5: Ecosystem
---
You will not use Jenkins everywhere—**GitHub Actions** and **GitLab CI** share the same mental model: **trigger → job → steps → artifacts**. Comparing them helps you read employer docs on day one and choose wisely for campus repos on github.com.

## Side-by-side

| Concept | Jenkins | GitHub Actions | GitLab CI |
|---|---|---|---|
| Config | Jenkinsfile (Groovy) | `.github/workflows/*.yml` | `.gitlab-ci.yml` |
| Runners | Agents | `runs-on` hosted/self-hosted | GitLab runners |
| Secrets | Credentials plugin | Repo/org secrets | CI variables masked |
| UI | Jenkins dashboard | Checks tab on PR | Pipelines in GitLab |
| Hosting | Self-hosted typical | GitHub SaaS | GitLab.com or self |

## Actions workflow sketch

```yaml
# nocheck
# .github/workflows/ci.yml
name: CI
on: [pull_request, push]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v5
      - run: npm ci && npm test
```

**Reusable workflows** and **caches** mirror Jenkins shared libraries and layer caching—syntax differs, idea same.

## How it works

Actions runners pull your repo, execute container or shell steps, report **check run** to PR. GitLab CI jobs map to stages with `needs:` DAG. Jenkins shines when **many plugins + on-prem agents + custom VPC** integrate; Actions shines for **OSS on GitHub** with zero server ops.

## When to use / when not

| Situation | Prefer | Reason |
|---|---|---|
| College project on github.com | Actions | Free tier, PR checks native |
| Company Jenkins already paid | Jenkins | Sunk ops knowledge |
| Self-hosted git on campus LAN | Jenkins or GitLab self-hosted | Network boundaries |

> warn: **Copy-paste workflow YAML** with tags like `@v5` risks supply-chain surprises—tags can move. In serious projects pin to the full 40-character commit SHA, e.g. `actions/checkout@<full-sha> # v5`.

> tip: Learn **one** CI deeply (Actions) plus **Jenkins vocabulary**—interviews often ask Jenkins even if team migrates away.

## Interview angle

Say: “Same pipeline stages; different config language and runner hosting.” Mention migrating freestyle Jenkins to Actions YAML as industry trend—not Jenkins bashing.

?? GitHub Actions config lives in? | Jenkins home XML | .github/workflows YAML* | Jira | Version-controlled workflows.
?? Jenkins typical strength? | Only mobile builds | On-prem agents + plugin ecosystem* | No UI | Enterprise self-hosted CI.
?? Concept shared by all CI? | Replace git | Automated stages on repo events* | Only Jenkins | Event-driven verification.

Q: Can Jenkins run GitHub Actions?
A: Different engines—some orgs **mirror** logic both places during migration; pick one source of truth per repo.
T: Ecosystem