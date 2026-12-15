---
id: ja-agile
title: Agile in one page and where Jira fits
level: 1
minutes: 14
module: Part 1: Start here
---
If you finished **git** (or any GitHub workflow course), you already ship **commits** and **pull requests**. Agile adds the **why** and **when**: what should we build next, who owns it, and how do we know it is done? **Jira** is the room where Indian product teams and campus squads track that conversation—issues replace endless WhatsApp threads; boards show who is stuck.

## Agile in one page

**Agile** is not a certificate; it is a rhythm: small batches of work, frequent feedback, and adapting the plan when placement season or a fest deadline shifts. **Scrum** (common on campus) uses **sprints** (1–2 week timeboxes), a **product backlog** (ordered wish list), and ceremonies: planning, daily stand-up, review, retrospective. **Kanban** favours continuous flow and WIP limits without fixed sprints—many service teams in Bengaluru use it.

| Term | Plain meaning |
|---|---|
| Backlog | Prioritised list of work not yet done |
| Sprint | Short cycle with a committed slice of backlog |
| Increment | Potentially shippable outcome at sprint end |
| Definition of Done | Team agreement: “finished” means tested, reviewed, deployed |

Jira does not replace stand-ups; it **records** decisions so interns joining mid-sprint read history instead of guessing.

## Where Jira sits

**Atlassian Jira** is **SaaS issue tracking**: every story, bug, and task gets an ID (`PROJ-42`), fields (summary, assignee, status), and a **workflow** (To Do → In Progress → Done). It links to **Confluence** for specs and to **Bitbucket/GitHub** via commit messages. Your code lives in git; Jira answers “which ticket does this fix?”

## Under the hood (for vivas)

Jira stores **issues** (called **work items** in Jira Cloud since 2025; Data Center still says issues) in a **project** (now called a **space** in Jira Cloud); **boards** are views filtered by sprint or status. **Workflows** are state machines: only certain roles may move a bug from *In QA* to *Done*. Permissions are separate from git—merge rights on GitHub ≠ permission to close a production bug in Jira.

Indian capstone analogy: the backlog is your **viva topics list**; the sprint is **this week’s chapter**; Jira is the shared register the guide and team both trust.

```bash
# nocheck
# Typical commit message tie-in (team convention, not Jira magic)
git commit -m "PROJ-42: fix OTP timeout on login screen"
```

> warn: **Jira is not a chat app.** Long debates belong in comments or Confluence; if status says Done but code is not merged, you have process debt—not a tool problem.

> tip: After **git**, practise saying “issue key” aloud (`JA-101`). Interviewers map it to **traceability** from requirement → code → release.
## How it works

Jira persists **issues** in a database with project key, type, workflow state, and field schema. Boards query that data; changing status fires **validators** and **post-functions** (notifications, field updates). Agile ceremonies read the same index—stand-up walks the board filter, not a separate spreadsheet.

## When to use / when not

| Situation | Jira helps | Jira hurts |
|---|---|---|
| 5+ people shipping software | Single backlog truth | 50 fields nobody fills |
| Sprint with demo deadline | Sprint board + burndown | Waterfall gates labelled “Sprint 47” |
| Solo homework | Lightweight todo may suffice | Mandatory enterprise Jira for one file |

## Interview angle

Open with: “We use Jira for backlog and sprint tracking; git for version control.” Mention **one ceremony** you actually attended and **one field** you updated (assignee, story points). Freshers who describe a real campus project beat those who recite Scrum Guide chapter titles.

?? Jira’s primary job in a dev team? | Replace git | Track and prioritise work items* | Compile Java | Issue tracking complements source control.
?? A sprint is best described as? | Forever backlog | Timeboxed delivery cycle* | Only for managers | Fixed period with committed work.
?? Commit message with issue key mainly helps? | SEO | Link code change to tracked work* | Billing | Traceability for review and release notes.

Q: How is Agile different from “we use Jira”?
A: Agile is **values and rhythm** (feedback, small batches). Jira is **software** that supports Scrum/Kanban. Teams can misuse Jira with waterfall gates; process design matters.
T: Foundations