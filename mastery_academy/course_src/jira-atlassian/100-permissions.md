---
id: ja-perms
title: Roles, who can move what
level: 3
minutes: 13
module: Part 4: Workflow
---
Jira **permissions** decide who browses, creates, edits, transitions, and administers. Workflow **conditions** can require **role** or **group** for specific transitions—e.g. only QA moves *In Test* → *Done*. This lesson is sketch-level for interns: enough to avoid privilege escalation and to answer “who can close a prod bug?”

## Roles and schemes

Common **project roles**: Administrators, Developers, Users, sometimes custom **QA**, **Product**. **Permission scheme** assigns abilities per role at project level.

| Permission (examples) | Typical holder |
|---|---|
| Browse project | Whole team |
| Create issues | Dev, QA, PO |
| Transition issues | Dev + QA (varies) |
| Administer project | Tech lead only |

**Application admin** sits above projects—can break every board; not granted to interns.

## Who can move what

Transitions attach **conditions**: “Only members of jira-qa group” or “Assignee only.” **Validators** ensure fields filled before move. Result: developer cannot self-mark production bug Done without QA even if they have generic transition right elsewhere.

**Issue security levels** restrict sensitive tickets (security findings) to subset of users—common in fintech Bangalore teams.

## Org vs project

**Atlassian Cloud** org admins manage SSO, domains, billing. **Project lead** manages versions and components, not company wallet. Request access via IT ticket, not sharing passwords.

Contrast **GitHub**: merge permission ≠ Jira admin. Align both in onboarding doc.

## Audit and placement narrative

Every transition records **who** moved a card—useful when a guide asks whether interns touched production bugs. Saying “I could not close it; I @mentioned QA” shows maturity. Admins export permission schemes before restructuring capstone teams after semester rollover.

**Group** membership (`jira-dev-interns-2025`) is how colleges bulk-add batches—leave the group when the internship ends so old students do not browse next year’s backlog.

> warn: **Never use shared intern account** “team@college” — audit trails fail and permissions become meaningless in investigations. Individual seats are free on many academic Atlassian plans—ask IT.

> tip: If transition blocked, read error dialog—it often names **missing role** or **required field**. Faster than Slack panic.

Request access with **project key** and **reason** in IT ticket—admins process hundreds of fresher joins each July; vague “need Jira” emails bounce.
## How it works

Permission schemes grant **Browse**, **Edit**, **Transition**, **Admin** per project role. Issue security levels can hide bugs from external reporters. Jira permissions ≠ Git—merging code does not auto-close issues unless automation links them.

## When to use / when not

| Situation | Least privilege | Everyone admin |
|---|---|---|
| Production project | Role per function | — |
| Campus sandbox | Relaxed for learning | — |
| Shared intern login | — | One account for whole batch |

## Interview angle

Answer: “I could transition through dev columns; **QA owned** final Done on bugs.” Mention **least privilege** parallel to cloud IAM courses—minimum rights to deliver.

?? Transition blocked message often indicates? | Internet down | Missing role, field, or condition* | Wrong git branch | Workflow guards.
?? Project Admin should usually be? | Every intern | Tech lead or designated maintainer* | Anonymous | Centralised workflow safety.
?? Shared login for whole team is bad because? | Slower UI | No individual audit trail* | More colours | Accountability and security suffer.

Q: Developer can merge PR but cannot close Jira ticket — normal?
A: Yes when **QA or PO** must verify. Separation enforces DoD; permissions implement policy. Ask for role change only after repeated legitimate need—not for one shortcut.
T: Permissions