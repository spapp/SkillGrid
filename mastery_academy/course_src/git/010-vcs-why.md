---
id: gt-vcs-why
title: Why version control matters
level: 1
minutes: 14
module: Part 1: Start here
---
Your final-year project folder named `project_FINAL_v7_really_final` is a meme because **everyone** has lived it. **Version control** replaces that chaos with a **time machine for files**: who changed what, when, and why. For Indian campus teams—hackathons, SIH submissions, T&P capstones—Git is no longer optional. Placement interviews assume you can explain **commits**, **branches**, and **collaboration** even when the JD says only “familiarity with Git.”

## What breaks without VCS

Two teammates editing the same `api.dart` over WhatsApp leads to **silent overwrites**. Rolling back “the version that worked before demo day” means guessing which ZIP held truth. Auditors and viva panels ask **how you tracked requirements**; “we emailed files” scores poorly next to a clean history on GitHub.

| Pain without Git | What Git gives you |
|---|---|
| Lost good copy after bad edit | Checkout earlier commit |
| Parallel feature work | Branches |
| “Who broke login?” | `git blame` and log |
| Remote teamwork | Push/pull to shared repo |

## Git in the placement pipeline

Most companies host code on **GitHub**, **GitLab**, or **Bitbucket**. Internship tasks start with **clone**, **branch**, **pull request**. Even if your college stack is Java or Flutter, the **workflow** is identical: small commits, descriptive messages, review before merge. HR rarely tests `git rebase` on day one; they test whether you **panic when merge conflicts appear**—version control literacy prevents that panic.

## Mental model

Think of Git as **snapshots**, not “save as” copies. Each commit records a **full tree state** (efficiently stored). You move a pointer called **HEAD** through history. Branches are **cheap labels** on commits—essential when one student fixes UI while another wires Firebase.

```bash
# nocheck
# Not running Git yet—just the idea of named snapshots
echo "v1: login works"
echo "v2: add placement form"
echo "v3: revert broken validator"
```

> warn: **USB drives and Google Drive folders are not version control.** They sync files but rarely answer “what changed between Tuesday and Thursday?” or merge two peoples’ edits safely.

> tip: Link to your **SkillsGrid** workflow: every course repo you build should live in Git from lesson one—muscle memory beats cramming before interviews.

## Indian student path

A third-year team building a **campus bus tracker** should initialise Git before the first line of Kotlin. Commit after each working milestone (“map loads”, “ETA API wired”). When integration week hits, **merge** instead of pasting files in a group chat. Your README can say “see `main` branch”; recruiters can skim **real** history.
## How it works

Git stores **objects** (blobs, trees, commits) in `.git` and points branches at commit hashes. Your working directory is the editable layer; `add` stages into the index; `commit` snapshots the index. Remotes are another copy of the same object graph—push sends commits your peers fetch.

## When to use / when not

| Situation | Prefer Git | Avoid only-Git |
|---|---|---|
| Team project >1 week | Yes | Shared ZIP folders |
| Solo throwaway script | Optional local repo | Forcing Git on 10-line homework |
| Regulated audit trail | Commits + signed tags | Undated screenshots |

## Interview angle

When asked “Why Git?”, answer in **three beats**: history and rollback, parallel work via branches, and team collaboration with reviews. Mention **one disaster you avoided** (or would avoid) without naming a company—e.g. reverting a bad config before fest registration opened.

?? Version control primarily solves? | Faster Wi‑Fi | Tracked history and safe collaboration* | Only backups to pen drive | History + merge semantics.
?? Google Drive shared folder equals Git? | Yes identical | No—weak merge and commit model* | Only for images | Drive sync ≠ VCS.
?? Placement interviews often expect? | No tool knowledge | Clone, branch, PR basics* | Only Excel | Git workflow as hygiene.

Q: Is Git only for “big” companies?
A: No. **Any** project with more than one person—or more than one week of life—benefits. Solo developers use Git for **experiment branches** and **deployment rollback**; teams use it for **mandatory** code review culture.
T: Fundamentals