---
id: jk-intern
title: Intern week CI scenarios
level: 2
minutes: 14
module: Part 6: Practice
---
First internship month repeats patterns: **red build on main**, **queued forever**, **passes locally fails CI**, **deploy without ticket**. These scenarios tie **Jira status**, **git branch**, and **Jenkins stage** together—the story employers expect when you say you “know DevOps basics.”

## Scenario A — main is red

Symptom: Slack says `main #184 failed`. Steps: open build → read **first error in console** (not last)—often compile, not deploy. Identify commit author via git blame; pair if needed. **Revert** bad merge or forward-fix with PR; do not silence tests.

## Scenario B — stuck in queue

Symptom: job pending 40 minutes. Check **agent offline**, **label mismatch**, **executor count**. Ping admin only after verifying label in Jenkinsfile matches available node. Campus parallel builds saturate one agent quickly.

## Scenario C — flaky test

Symptom: same commit passes on retry. Capture log; open ticket with **flakes** label; quarantine test or fix timing; avoid disabling entire stage. Mention in retro—Agile lesson from Jira course.

## Scenario D — release with Jira

Symptom: release `v2.3` tonight. Verify **fixVersion** issues closed, **changelog** from git tag range, **artifact** promoted from staging pipeline, **manual approval** stage signed. Update Confluence release page if team uses it.

## How it works

Each scenario exercises **feedback loop**: detect → localize stage → fix in git → CI green → Jira transition. Automation shortens detect/localize; humans still decide product risk.

## When to use / when not

| Situation | Follow runbook | Improvise |
|---|---|---|
| Production incident | Escalate + revert | Experiment on prod |
| Class project | Document in README | Hide red builds |
| Security alert in dependency scan | Patch + new build | Ignore CVE |

> warn: **Never disable branch protection** because CI is “annoying”—fix pipeline or tests.

> tip: Keep a personal **three-line template** Slack update: what failed, stage, next action.

## Interview angle

Tell **STAR** story: red build before demo, you read console, fixed dependency lockfile, PR merged, build green in 25 minutes—without blaming individuals.

?? First step on red main build? | Delete job | Read console for failing stage/command* | Reinstall OS | Localize failure.
?? Label mismatch symptom? | Instant fail | Job queued with no agent* | Green build | Waiting for matching worker.
?? Flaky test culture fix? | Retry forever | Fix or quarantine test* | Disable all tests | Restore trust in CI.

Q: Who owns CI failures?
A: **Entire team**—author fixes by default; on-call rotation in mature teams; faculty mentor in campus analogy.
T: Workplace