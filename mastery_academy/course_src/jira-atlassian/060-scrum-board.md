---
id: ja-board
title: Scrum board columns and WIP
level: 2
minutes: 15
module: Part 3: Boards and sprints
---
The **Scrum board** is the visual face of Jira: columns map **workflow statuses**, cards are issues in the **active sprint**. Indian product offices tune columns beyond To Do / Doing / Done—*In Review*, *QA*, *Blocked*—so stand-ups expose bottlenecks without opening twenty tabs.

## Columns and status

Each column binds one or more **statuses**. Dragging a card **transitions** workflow—permissions may block illegal moves. **Board settings** (for leads) control which columns appear; developers still need to know what each column *means* for Done.

| Column (example) | Team meaning |
|---|---|
| To Do | Committed, not started |
| In Progress | Active development |
| In Review | PR open, awaiting review |
| QA / Test | On staging, tester owns |
| Done | Meets Definition of Done |

**Swimlanes** (by assignee, epic, priority) help capstone teams see who is overloaded before the guide asks awkward questions.

## WIP limits

**Work In Progress (WIP) limit** caps cards per column—classic Kanban hygiene on Scrum boards. If review column max is three and you are fourth, **finish reviews** before starting new code. WIP fights multitasking that slows internships.

Soft culture: saying “I will pull after QA clears” beats hiding work in personal branches while the board shows idle.

## Board vs backlog view

**Backlog** orders future work; **board** shows sprint commitment. Refinement happens in backlog; daily stand-up scans **board** left-to-right: anything stuck in QA, anyone blocked?

**Quick filters** (`only my issues`, `bugs`) keep stand-up under fifteen minutes—T&P mentors notice teams that ramble.

## Remote and hybrid stand-ups

Video calls from hostel rooms still use **same board**: share screen on *active sprint*, walk columns left to right. Async teams leave blockers in comments before 10 a.m. so scrum master aggregates—board stays single source.

**Card colour** by issue type (bug red) helps leads spot quality debt at a glance—enable in board card layout if admin allows.

```bash
# nocheck
# Stand-up prompt (team doc, not Jira command)
# For each card in In Progress: yesterday / today / blockers
```

> warn: **Columns are not vanity.** If Done includes untested cards, coaches disable trust in metrics—fix process before adding neon stickers.

> tip: Screenshot board mid-sprint for portfolio: shows **WIP**, **review column**, and realistic flow—not a fake all-Done demo.
## How it works

Scrum board columns map to **status categories** (To Do, In Progress, Done). The **active sprint** is a timebox filter; issues not in sprint sit on backlog. WIP limits (column constraints, if configured) highlight the column when it is over the limit; they do not block dragging—Kanban sibling boards use continuous flow instead of sprint commitment.

## When to use / when not

| Situation | Scrum board | Kanban board |
|---|---|---|
| Fixed college demo date | Sprint commit | — |
| Support ticket queue | — | Flow by priority |
| Mixed without training | Pick one; document | Both on same team silently |

## Interview angle

Explain your team’s **column map** and one time **WIP** forced pairing on reviews. Tie to **flow efficiency**—faster feedback, fewer half-done stories.

?? Dragging card on Scrum board usually? | Deletes issue | Triggers workflow transition* | Creates epic | UI reflects status change.
?? WIP limit primary goal? | More cards | Reduce multitasking and bottlenecks* | Hide bugs | Limits improve flow.
?? Stand-up typically scans? | Only epics | Active sprint board* | Confluence only | Board shows current commitments.

Q: Extra column “In Review” — why bother?
A: Separates **coding** from **merge readiness**; makes review bottleneck visible. Without it, “In Progress” hides idle PRs.
T: Boards