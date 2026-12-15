---
id: ja-projects
title: Projects, spaces and permissions
level: 1
minutes: 13
module: Part 1: Start here
---
Before you create your first story, you need a **container**. In Jira, work lives in **projects** (team backlogs for software delivery). **Jira Cloud now calls projects spaces**—same thing, and JQL still uses `project =`; Jira Data Center keeps the word *project*. **Confluence** has always called its container a **space** (documentation), so in Cloud both products say “space” for different things: a Jira space holds work items, a Confluence space holds pages. Indian startups usually give interns access to **one project** plus a read-only Confluence space—knowing the boundary saves you from posting fest notes in the production roadmap.

## Projects in Jira

A **project** (a **space** in Jira Cloud) owns issue keys, workflows, boards, and components. **Company-managed** projects let admins customise workflows deeply; **team-managed** projects suit small squads with lighter admin. Your college lab might spin up `CAPSTONE-2025` with Scrum template: backlog, board, and sprint features appear on day one.

| Artifact | What it groups |
|---|---|
| Jira project | Issues, boards, versions/releases |
| Confluence space | Pages, meeting notes, PRDs |
| Atlassian site | Billing, org-wide users, SSO |

**Issue key prefix** comes from the project (`CAP-`, `MOB-`). Changing it later is painful—pick a short, memorable code at creation.

## Permissions (first pass)

**Roles** bundle abilities: browse project, create issues, transition workflow, administer. **Scheme** links roles to people and groups. You might **create** tasks but not **delete** them; only leads **move to Done** on production bugs. This mirrors git: you can push to a feature branch without admin on the org.

Guests and **external collaborators** are common in vendor–college partnerships—never assume every viewer can edit sprint scope.

**Archived** projects stay readable for portfolios but should not receive new issues—spin `CAPSTONE-2026` instead of polluting last year’s keys.

## Confluence spaces beside Jira projects

Product teams store **requirements in Confluence** and **execution in Jira**. A page titled “Login v2 PRD” links to epic `MOB-100` and child stories. Search across both from Atlassian’s bar once your account is on the same **site** (e.g. `yourcollege.atlassian.net`).

```bash
# nocheck
# No CLI required for basics — bookmark pattern:
# https://<site>.atlassian.net/jira/software/projects/<KEY>/boards/<id>
```

> warn: **Do not request Project Admin** to “fix a typo” in someone else’s ticket—you can break workflows for fifty users. Ask a lead or use comment @mention.

> tip: Screenshot your project **Settings → Details** (key, type, lead) for placement portfolio: proves you know **where** work is scoped, not only how to drag cards.
## How it works

A **project** (called a **space** in Jira Cloud; JQL still says `project = SKILL`) owns issue key prefix (`SKILL` → `SKILL-12`), permission scheme, and workflow. **Company-managed** vs **team-managed** projects differ in admin flexibility—campus instances often use team-managed for student clubs. Components and versions slice reporting without duplicating projects.

## When to use / when not

| Situation | One project | Multiple projects |
|---|---|---|
| Single capstone app | Yes | — |
| Unrelated fest + thesis | — | Split keys for clarity |
| Shared admin churn | Template project | Ad-hoc project per WhatsApp group |

## Interview angle

Say: “I worked in project **X** with Scrum board; I had **developer** role—create/edit own issues, transition on board.” If asked about Confluence: “Specs in **space Y**, linked from epic description.”

?? Issue key prefix (e.g. MOB-12) comes from? | Random UUID | Jira project configuration* | Git branch | Project defines the prefix.
?? Confluence space vs Jira project? | Same thing | Docs vs tracked delivery work* | Only for HR | Complementary containers.
?? Safer than sharing admin for a small fix? | Delete project | Comment and ask lead to transition* | Change workflow | Least disruptive escalation.

Q: Why separate Jira project from Confluence space?
A: **Different lifecycles**: issues change status daily; pages version slowly as references. Linking keeps **single source of truth** for specs without cluttering the board.
T: Setup