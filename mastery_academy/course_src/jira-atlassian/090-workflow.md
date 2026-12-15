---
id: ja-workflow
title: Statuses, transitions, Done definition
level: 2
minutes: 15
module: Part 4: Workflow
---
**Workflow** is the rules engine behind board columns: **statuses** are states; **transitions** are allowed moves; **conditions** gate who/when. **Definition of Done (DoD)** is team policy for the *Done* status—not Jira’s factory default. Placement panels ask how you prevented “green board, red production” on internship projects.

## Statuses and transitions

Statuses like *Open*, *In Progress*, *In QA*, *Done* form a directed graph. Admins draw transitions with **validators** (resolution required?) and **post-functions** (auto-assign to QA pool).

| Element | Role |
|---|---|
| Status | Where issue lives now |
| Transition | Button or drag mapping |
| Screen | Fields shown on transition |
| Resolution | Why closed (Fixed, Won’t Fix) |

Illegal transitions fail silently or with error—interns learn by trying to skip QA. **Reopen** transition exists for escaped defects.

## Definition of Done

DoD is a **checklist agreement**: code reviewed, tests pass, docs updated, deployed to staging, AC verified. Post on Confluence; mirror summary in project readme. Jira **Done** should mean DoD met—not “I pushed to feature branch.”

Some teams add **status Done (Staging)** vs **Done (Prod)** for release trains—know your project’s map.

## Campus example

Capstone team maps *In Progress* → *PR Open* → *Merged* → *Demo OK* before *Done*. Skipping *Demo OK* caused viva embarrassment when UI diverged from story AC—workflow change fixed it without blaming Jira.

**Automation** can block Done when open sub-tasks remain—ask admin before building; interns should respect existing guards.

## Workflow vs board

One workflow can serve multiple boards with different column maps. **Bug workflow** may shortcut after hotfix approval. Read **project settings → Workflows** only if you are admin; otherwise ask lead for diagram.

Print workflow diagram for capstone wall (or Confluence)—new teammates onboard in one glance instead of experimental drags.

```bash
# nocheck
# DoD snippet teams paste in transition comment template
# Review OK | CI green | AC checked | Release notes N/A
```

Paste DoD checklist in team Confluence so workflow and written policy stay aligned when leads change after semester break.

> warn: **Won’t Fix** and **Duplicate** resolutions affect reporting—use honestly, with comment, not to avoid debate.

> tip: Memorise your team’s **three transitions you use daily**—interview answer beats reciting entire Atlassian docs.
## How it works

Workflow XML (behind the UI) lists **states**, **transitions**, **conditions** (role, field value), and **validators** (required fields). **Post-functions** assign users or fire webhooks. Scheme is attached per project/issue type—same status name can mean different things across projects if misconfigured.

## When to use / when not

| Situation | Custom workflow | Out-of-box |
|---|---|---|
| QA + staging gates | Add *In QA* | Three-state for hackathon |
| Compliance sign-off | Extra approval transition | Student team over-engineering |
| Interview explanation | Draw states on whiteboard | Memorise admin screen clicks only |

## Interview angle

Recite DoD bullets you lived by and one **transition** that required QA sign-off. Connect to **quality gate** thinking from software engineering courses.

?? Workflow transition represents? | Delete issue | Allowed move between statuses* | New project | State change with rules.
?? Definition of Done is? | Jira default | Team agreement for finished work* | Sprint length | Policy before marking complete.
?? Resolution field matters when? | Creating epic | Closing issue with reason* | Writing summary | Explains how/why work ended.

Q: Status Done but production broken — what failed?
A: **DoD or transition enforcement**, or bypass by admin. Fix process and add QA column or automation check—not blame tool. Retro should capture one concrete guardrail change, filed as a Jira task.
T: Workflow