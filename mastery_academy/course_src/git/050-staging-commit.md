---
id: gt-staging
title: Staging area and good commits
level: 2
minutes: 14
module: Part 2: Daily work
---
The **staging area** (index) is Git’s loading dock: you choose **exactly** which edits ride into the next commit. Mixed changes in one file—bugfix plus unrelated reformat—can be split with **`git add -p`** (patch mode). Campus teams that dump `git add .` every hour produce **archaeology-hostile** history; placement reviewers reading your GitHub see whether you commit like a professional.

## Why stage at all

Committing everything at once forces reviewers to untangle “login fix + hostel mess JSON + README typo.” Small, **logical commits** map to features and make **`git bisect`** possible when prod breaks before tech fest. Staging is the filter.

```bash
# nocheck
git add src/auth/login.dart
git add test/login_test.dart
git commit -m "Fix OTP validation on empty input"
```

## Patch staging

Interactive hunk pick:

```bash
# nocheck
git add -p
```

Say **y** to stage one hunk, **n** to skip, **s** to split large hunks. Essential when viva deadline looms but you must not commit half-broken experiments sitting in the same file.

## Unstaging and fixing commits

Mistake staged file?

```bash
# nocheck
git restore --staged path/to/file
```

Last commit message typo only, nothing pushed:

```bash
# nocheck
git commit --amend -m "Correct message"
```

> warn: **`git commit --amend` rewrites the last commit.** Safe on local branches; **dangerous after push** to shared `main`—teammates already pulled the old hash.

## Good commit messages

First line ~50 chars, imperative: **“Add branch filter to placement list”**. Body (optional) explains **why**, not what diff already shows. Reference ticket ids if your college uses them: `Fix #12 attendance sync`.

| Bad | Better |
|---|---|
| updated | Add server-side date filter for events |
| fix | Fix NPE when student id missing |
| WIP | Refactor DAO; no behaviour change |

## Under the hood

The index is a binary list of paths and blob hashes. `git commit` freezes that list into a **commit object** pointing to a tree. Understanding this explains why you can stage **half a file** but not commit the other half in the same commit without a second `commit` call—each commit is one index snapshot.
## How it works

The **index** is a staging area between disk and commit. `git add` copies blob hashes into the index; `git commit` freezes the index into a commit object with parent pointer and metadata. Partial staging (`git add -p`) lets one file contribute two logical commits—essential for clean history before PR review.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Logical unit of work | One commit per fix/feature | “WIP” megacommit Friday night |
| Revert a mistake | Small commits | Mixed refactor + feature in one diff |
| Exam viva | Explain staged vs unstaged | Claiming “save equals commit” |

## Interview angle

“Atomic commit” means **one logical change** revertable without side effects—not necessarily one file. Mention **`git add -p`** once; signals you know advanced staging without lecturing on internals. If asked about **signed commits**, note they are optional integrity extras on some org repos—not required for campus work unless security club mandates GPG.

> tip: **`git stash push -m "demo pause"`** clears the dock without committing—return after fest demo, pop stash, continue on clean commits.

?? Staging area sits between? | Remote and local | Working tree and repository commit* | Two remotes | Index bridges working tree to commit.
?? git add -p helps? | Delete branches | Stage partial file changes* | Push faster | Interactive hunk staging.
?? Amend after teammates pulled main? | Always fine | Risky—rewrites shared history* | Required | Rewriting published commits hurts collaborators.

Q: One commit or three for “UI + API + tests”?
A: **Three** if each part stands alone for review and revert; **one** only if they are useless separately—default to **split** on internship PRs.
T: Daily work