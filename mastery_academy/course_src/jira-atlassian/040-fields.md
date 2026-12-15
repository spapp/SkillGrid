---
id: ja-fields
title: Summary, description, acceptance criteria
level: 2
minutes: 14
module: Part 2: Issues
---
A Jira issue is only as good as its **fields**. Interviewers and QA engineers read **summary** in notifications, **description** for context, and **acceptance criteria** to decide Done. Weak summaries (“fix bug”) waste stand-up time; missing criteria cause “it works on my laptop” disputes during campus demos.

## Summary and description

**Summary** is the one-line title—searchable, appears in Slack and email digests. Write **verb + object + context**: “Login: show Hindi error when OTP expires.”

**Description** holds details: user persona, links to Figma, API contract snippet, out-of-scope notes. Use headings and bullets; paste Confluence links instead of duplicating ten pages.

| Field | Audience | Good habit |
|---|---|---|
| Summary | Everyone glancing at board | Specific, under ~80 characters if possible |
| Description | Implementer + reviewer | Links, constraints, screenshots |
| Labels/components | Filters and reporting | `mobile`, `backend`, `fest-2025` |

**Assignee** owns delivery now; **reporter** filed it. **Priority** and **severity** (on bugs) guide triage—not substitutes for backlog order.

## Acceptance criteria

**Acceptance criteria** (AC) are testable conditions for stories: “Given valid OTP, user reaches home within 3s on 4G.” Many teams use **Given/When/Then** or a bullet checklist. AC belongs in the issue or linked test case—not only in verbal stand-up.

For bugs, swap AC for **expected vs actual** and **steps to reproduce**. One numbered path beats a paragraph of rage.

## Custom and system fields

**Story points** sit on stories for estimation; **Sprint** field ties issues to active sprint; **Fix version** maps to release tags. Admins add **dropdowns** (campus, city) for reporting—do not fight required fields; fill them or ask scrum master to fix screen scheme.

**Environment** field on bugs (`staging`, `prod`) prevents arguments about where reproduction failed—fill it before assigning to backend.

```bash
# nocheck
# Smart commit (if admin enabled) — illustrative only
# git commit -m "PROJ-55 #comment Added AC tests for OTP expiry"
```

> warn: **Never paste production passwords or Aadhaar test data** in description—Jira search indexes text; internships have lost offers over ticket leaks.

> tip: Mirror AC as **checkboxes** in description; move them in comments when QA verifies. Interview line: “Done meant all AC green plus code review.”
## How it works

Fields are typed columns in the issue table—text, select, user picker, date. **Required** fields block transitions; **screens** show subsets per issue type. Smart values and automation copy fields on clone; search (JQL) filters on indexed fields like summary and status.

## When to use / when not

| Situation | Rich description + AC | Minimal ticket |
|---|---|---|
| Story for dev + QA | Yes | — |
| Typo in comment text | — | Full bug template |
| Security incident | Structured severity/env | Pasting secrets into description |

## Interview angle

Offer one story you wrote with **three AC bullets** and how QA used them. Mention **traceability**: AC → test → PR → deployment note.

?? Summary field should be? | Empty | Clear one-line title of the work* | Whole essay | Titles appear everywhere notifications go.
?? Acceptance criteria must be? | Vague goals | Testable conditions for done* | Optional for all bugs | Criteria enable objective sign-off.
?? Sensitive prod credentials in Jira? | Fine if private project | Avoid — indexed and widely visible* | Only in summary | Security and compliance risk.

Q: Where do acceptance criteria live if Confluence has the PRD?
A: **Minimum AC on the story** for daily work; link PRD for depth. Board readers should not open five tools to know Done.
T: Fields