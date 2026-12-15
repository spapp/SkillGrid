---
id: ja-sprints
title: Sprint planning, daily stand-up data
level: 2
minutes: 15
module: Part 3: Boards and sprints
---
**Sprints** timebox delivery. **Sprint planning** picks what fits; **daily stand-up** inspects progress; **review** and **retrospective** close the loop. Jira holds the **sprint object**: dates, goal, committed issues, burndown. Campus squads that skip sprint goal still benefit from a named sprint—“Week 3 fest hardening”—for accountability.

## Planning

Create sprint with **start/end** (often two weeks; one week near exams). **Sprint goal** is one sentence stakeholders remember: “OTP login shippable on staging.”

From backlog, **drag** stories until **capacity** fits—story points or hours from last velocity. Do not overfill because the guide wants “ambition”; under-commit and deliver.

| Ceremony | Jira artefact |
|---|---|
| Planning | Issues added to sprint, estimate set |
| Stand-up | Board columns, blockers in comments |
| Review | Done column, demo build tag |
| Retro | Confluence page; action items as tasks |

**Spillover**: unfinished work returns to backlog or next sprint—note why in retro, not by silent drag at midnight.

## Daily stand-up data

Stand-up is **not** status report to manager—it is coordination. Jira supplies facts: assignee per card, time in status, blocked links. Each person: what moved toward sprint goal, plan today, impediments.

Use **flag** or **impediment** field if enabled; else comment `blocked by MOB-9`. Scrum master updates **sprint report** for stakeholders who skip the call.

## Burndown and velocity

**Burndown chart** plots remaining work vs days—steep drop on last night suggests poor flow. **Velocity** averages completed points over sprints—planning hint, not performance weapon against interns.

## Exam-week compression

Many Indian teams run **one-week sprints** before internal marks. Shrink scope, keep sprint goal honest (“demo path only”), and move stretch goals back to backlog in planning—not on sprint end Sunday panic.

Jira has no built-in PDF export of the **sprint report**—for external guides without seats, print the report page to PDF from the browser after review, or share a dashboard or saved filter, and link it from the Confluence demo page.

> warn: **Never re-estimate finished work** to make charts pretty—metrics gaslighting erodes team trust and fails audits.

> tip: Link sprint goal in Jira **sprint description**; paste same line in stand-up doc. Interviewers love one coherent goal tied to three ticket keys.
## How it works

Starting a sprint sets the **baseline** for reporting; issues can still be added or removed later, and they show up as **scope change** in the burndown and sprint report; completing moves unfinished issues per team rule (roll or backlog). Velocity sums story points **completed**—not started. Burndown charts plot remaining work vs days left using issue updates and estimates.

## When to use / when not

| Situation | 1–2 week sprint | No sprints |
|---|---|---|
| Capstone with weekly guide review | Yes | — |
| Pure maintenance queue | — | Kanban |
| Exam week | Short sprint or freeze | Overcommit “hero” points |

## Interview angle

State sprint length, one **goal**, how you used **points**, and what you did when blocked. Mention **retro action** filed as Jira task—that shows maturity.

If asked about cancelled sprint: rare; document reason in sprint comment and return issues to backlog with rank preserved.

?? Sprint planning mainly decides? | Yearly roadmap | What team commits for this timebox* | HR ratings | Scope for current sprint.
?? Stand-up best focused on? | Individual blame | Progress toward sprint goal and blocks* | Only epics | Coordination not surveillance.
?? Burndown chart shows? | Git commits count | Remaining work over sprint days* | Salary | Work remaining trend.

Q: Unfinished story at sprint end — what happens?
A: **Negotiate** with product: split, carry over, or de-scope. Record decision; do not silently mark Done. Transparency beats demo theatre.
T: Sprints