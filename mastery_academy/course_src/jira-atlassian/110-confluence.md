---
id: ja-confluence
title: Confluence pages and docs beside Jira
level: 2
minutes: 14
module: Part 5: Atlassian suite
---
**Confluence** is Atlassian’s wiki: long-form docs, retros, onboarding, API specs. **Jira** is execution. Indian product teams live in both—stand-up in Jira, architecture in Confluence. Placement stories improve when you say “I updated the runbook page after we changed OTP flow.”

## Pages and structure

**Spaces** hold **pages** in a tree: home, decision log, meeting notes. **Templates** seed retro, PRD, how-to. Version history beats emailing `final_v7_REALLY_FINAL.docx`.

| Content type | Better home |
|---|---|
| Sprint retro notes | Confluence |
| Single bug fix | Jira issue |
| System architecture | Confluence + diagram |
| Acceptance tests list | Jira AC + link to Confluence detail |

**@mention** people on pages; comments thread like docs review.

## Linking Jira and Confluence

From Jira issue: **link** Confluence page or embed with smart link. From Confluence: **Jira macro** lists issues filtered by epic or sprint—living dashboard for managers.

**Single source of truth**: PRD in Confluence; stories link upward; do not paste fifty-page spec into description.

## Macros and search

Macros show **TOC**, **info panels**, **code blocks**, **status badges**. Cross-space search finds “Razorpay” across fest and alumni spaces—if permissions allow.

Mobile Confluence app helps interns read runbooks on staging night; edits still need laptop for complex tables.

## Campus habits that scale

Treat Confluence like the **lab record** your external guide expects: date the decision, name the owner, link the Jira epic. When placement interviewers ask “how did you document API changes,” pointing to a page beats claiming “we discussed in class.” Export to PDF only for viva submission—living wiki stays canonical.

**Labels** on pages (`api`, `onboarding`) speed search when fifteen batches reuse one college Atlassian site—mirror labels you use in Jira where it helps reporting. Pin the sprint demo agenda page to space shortcut so stand-up never hunts URL. Review page permissions when guests join demo day.

> warn: **Do not store secrets** in Confluence either—API keys in a “private” page still leak via export and overly broad space permissions.

> tip: Create personal **“Week 1 onboarding”** page copy in campus labs—interview artifact showing documentation habit.
## How it works

Confluence stores **pages** in spaces with version history; macros embed Jira issue lists and charts. Linking `PROJ-1` on a page creates traceability from spec to ticket. Search indexes body text—same secret-leak rules as Jira apply.

## When to use / when not

| Situation | Confluence PRD + Jira stories | One giant Jira description |
|---|---|---|
| Multi-page spec | Yes | — |
| Single bug fix | — | Jira only |
| Fast-changing hackathon | Short page or README in git | 30-page Confluence nobody updates |

## Interview angle

Describe one **PRD page** you read and the **Jira epic** it spawned. Mention **retro actions** tracked as Jira tasks linked from retro page.

?? Long-lived architecture doc belongs in? | Random Jira comment | Confluence page* | Email thread | Wikis version and structure docs.
?? Jira macro on Confluence page can? | Replace git | Display filtered issue lists* | Pay invoices | Embeds live Jira data.
?? PRD should link to execution via? | Duplicate full text in every bug | Epic/story links to Confluence* | Only verbal | One spec, many tracked issues.

Q: When would you keep detail only in Jira?
A: **Ticket-specific** evidence—steps, logs, PR links. Shared knowledge still belongs in Confluence for discoverability. Page owners should review quarterly so docs do not contradict the board.
T: Confluence