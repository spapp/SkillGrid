---
id: ja-lifecycle
title: Create, assign, comment, link issues
level: 2
minutes: 14
module: Part 2: Issues
---
Daily Jira work is a loop: **create** when discovery finds work, **assign** so someone owns it, **comment** as facts change, **link** when tickets depend on each other. Git records *what changed in code*; Jira records *why and what is blocked*. Campus teams that skip linking duplicate “fix login” three times in one sprint.

## Create and assign

Create from **backlog**, **board**, or **+** in navigation. Pick **type**, write summary, set **reporter** (often you), leave assignee empty until planning—or self-assign for bugs you found in QA.

**Assignee** should match capacity; reassign in comment: “Handing to Priya for API half.” **Watchers** subscribe without owning—useful for tech leads and T&P coordinators on release tickets.

## Comments and @mentions

Comments are the **audit trail**: decisions, test results, links to PRs. `@mention` pings teammates; keep tone factual. Edit sparingly—history matters in postmortems.

Good comment pattern: **observation → action → link** (“Staging 500 on `/login`; reproduced on Android 14; PR #88 open.”).

## Linking issues

**Issue links** express relationships:

| Link | Meaning |
|---|---|
| blocks / is blocked by | Dependency chain |
| relates to | Loose association |
| duplicates | Close loser, keep canonical |
| clones | Template copy |

Link **bug** to **story** when regression traces to feature work. Link **story** to **epic** via parent field (epic link) where configured.

**Web links** attach CI builds, Figma, Grafana—visible on issue sidebar.

## Attachments and transitions

Screenshots and logs belong on the ticket, not only WhatsApp. Moving status (**transition**) may require fields—e.g. resolution on Done. Read dialog text before clicking; “Won’t Fix” needs reason for metrics.

## Clone and templates

**Clone** issue when opening repetitive chores (monthly dependency bump)—edit summary, reset sprint. Some projects offer **templates** with prefilled AC for “standard API endpoint”—saves refinement time if lead maintains them.

**Bulk change** (same component on ten bugs) is lead territory—interns should not mass-edit without pair review; mistakes scale badly.

> warn: **Do not transition to Done** without team Definition of Done—merged code, tests, deploy note. False Done destroys burndown trust.

> tip: Paste **PR URL** in comment and smart-link if Git integration exists—reviewers jump from Jira to GitHub in one click.
## How it works

Lifecycle = **workflow states** plus who may fire **transitions**. Moving to *In Progress* often sets assignee and starts SLA timers; *Done* may require resolution and linked PR. Automation rules listen for events (“issue transitioned”) and post to Slack or update fields.

## When to use / when not

| Situation | Honour workflow | Shortcut |
|---|---|---|
| Team with QA gate | Wait for QA transition | Mark Done before merge |
| Solo practice project | Simple To Do → Done | Fake five statuses nobody uses |
| Audit / internship | Comment why you moved state | Bulk drag without reading |

## Interview angle

Describe creating a **bug** with steps, linking it **blocks** release story, and closing after verify comment. Shows you understand **coordination**, not just dragging cards.

?? blocks link used when? | Random tagging | One issue must finish before another* | Duplicate titles | Dependencies between tickets.
?? Best use of comments? | Memes only | Timestamped decisions and evidence* | Delete daily | Audit trail for team and releases.
?? Done transition without merge is? | Ideal | Process smell — Definition of Done violated* | Required | Status should match reality.

Q: Why link issues instead of one mega-ticket?
A: **Smaller scope** enables parallel work, clearer ownership, and accurate metrics. Links preserve dependencies without unreadable descriptions.
T: Daily use