---
id: ja-types
title: Stories, tasks, bugs and epics
level: 1
minutes: 14
module: Part 1: Start here
---
Every card on a board has a **type**. Mixing them up is how campus teams end up with a 40-point “task” that was really a semester epic. Issue types encode **intent**: user value (story), engineering chore (task), defect (bug), or large initiative (epic). Jira templates ship defaults; your company may add **Spike** or **Sub-task**—read the legend before sprint planning.

> note: In **Jira Cloud** (2025+), issues are called **work items** and issue types **work types** (the search box says “Search work items”). Jira Data Center and older docs still say *issue*—same concept, so this course uses both words.

## The core four

**Epic** groups many stories under one theme (“Payments v1”, “Campus map module”). Epics span multiple sprints; they rarely sit in Done after one week.

**Story** (user story) describes behaviour from a user’s view: “As a student, I can reset password via OTP.” Stories earn **story points** or hours in Indian teams that estimate.

**Task** is often internal: “Upgrade Flutter SDK”, “Rotate API keys”—may lack user-facing wording.

**Bug** tracks broken behaviour vs expected; severity and environment fields matter for triage.

| Type | Typical size | Board column |
|---|---|---|
| Epic | Weeks | Often on roadmap, not daily WIP |
| Story | Fits one sprint | To Do → In Progress |
| Task | Hours to few days | Same |
| Bug | Variable | May jump queue |

**Sub-tasks** split one parent issue (usually story/task) into assignable slices—design, API, UI—without inventing three unrelated keys.

## Hierarchy on campus projects

Capstone pattern: one **epic per module**; **stories** per screen or API; **sub-tasks** per teammate. Bugs filed against the story or standalone if found in QA. Product owner prioritises **stories and bugs**; tech lead may own **tasks** under the epic.

## Configuration reality

Admins map types to **workflows** and **screens** (which fields appear). A bug might require **Steps to reproduce**; a story might require **Acceptance criteria**—next lessons cover fields. Saying “we only use tasks” in an interview signals immature process unless the team truly runs Kanban chores only.

> warn: **Do not create an epic for every ticket**—epics lose meaning and burndown charts lie. Reserve epics for outcomes stakeholders name in reviews.

> tip: In vivas, contrast **story** (value) vs **task** (implementation). Link one story to a **git PR** you opened—that closes the loop interviewers want.
## How it works

Issue types map to **screens** (which fields appear) and **workflows** (which transitions allowed). The hierarchy is Epic → Story / Task / Bug (same level) → Sub-task, and it rolls up progress on some boards; bugs may skip story points. Admins configure; developers experience type as “which buttons I can click.”

## When to use / when not

| Situation | Use | Avoid |
|---|---|---|
| User-facing feature | Story | 40 Tasks with no parent |
| Production defect | Bug with repro steps | Story titled “bug” without severity |
| Research spike | Task or Spike type if exists | Epic for one afternoon investigation |

## Interview angle

Narrate: “We broke the alumni portal into **epic** Authentication; my **story** was OTP login; I had **sub-tasks** for UI and API.” Mention one **bug** you reproduced with steps.

?? Which issue type best groups multi-sprint initiative? | Sub-task | Epic* | Bug | Epics span multiple sprints.
?? User-facing behaviour usually tracked as? | Task only | Story* | Epic only | Stories express user value.
?? Sub-tasks mainly help? | Replace epics | Split one parent into assignable pieces* | Delete backlog | Finer ownership without orphan keys.

Q: Story vs task in one sentence?
A: A **story** answers what the user gains; a **task** is work the team does, sometimes without a user narrative. Many teams still use tasks for pure engineering work.
T: Issue types