---
id: gt-branches
title: Branches and checkout
level: 2
minutes: 15
module: Part 3: Branching
---
A **branch** is a movable pointer to a commit. `main` stays deployable while you build **fest ticketing** on `feature/qr-scan` without breaking teammates on `main`. Branches are **cheap** in Git—unlike copying whole project folders named `copy_copy2`. Placement workflows assume you branch for every task, open a PR, merge, delete branch.

## Create and switch

Modern switch command:

```bash
# nocheck
git switch -c feature/hostel-notice
# work, commit...
git switch main
```

Classic equivalent: `git checkout -b feature/hostel-notice`. **`git branch`** lists locals; `-a` shows remotes after you fetch.

## What checkout really does

Moving to a branch updates your **working tree** to match that tip commit. Uncommitted changes can block switch—Git warns rather than silently mixing worlds. **Stash** or commit before switching when half-done.

```bash
# nocheck
git stash push -m "WIP notice UI"
git switch main
git stash list
git stash pop
```

## Naming conventions

Campus and industry converge on prefixes: `feature/`, `fix/`, `docs/`. Use lowercase and hyphens: `fix/placement-deadline-tz`. Avoid personal jokes in names—recruiters skim branch lists on forks.

| Pattern | Use |
|---|---|
| `feature/short-desc` | New capability |
| `fix/issue-desc` | Bug repair |
| `chore/deps` | Tooling only |

## Branch + remote preview

Later you will **`git push -u origin feature/...`** so GitHub opens PRs. Upstream `-u` links local branch to tracking remote—`git pull` knows where to merge from.

> warn: Long-lived branches **rot**—weekly merge `main` into feature branch reduces painful integration before SIH submission.

> tip: **`git switch -c fix/login main`** branches from `main` explicitly, not from wrong detached HEAD after browsing old commit.

## Indian student path

Split SIH roles: student A on `feature/maps`, B on `feature/admin-api`, both merge via PR after daily `git fetch`. Viva panel sees parallel work without USB wars.

## Detached HEAD (awareness)

Checking out a raw commit hash puts you in **detached HEAD**—commits made there can become orphaned if you switch away without branching. For viva: “I create a branch before experimenting on old hash.”

```bash
# nocheck
git switch --detach abc1234
git switch -c inspect-old-demo
```
## How it works

A branch name is a **file in `.git/refs/heads/`** storing a commit SHA. Creating a branch costs one file write—no full copy. `switch` updates HEAD and checks out tree objects into the working directory; Git refuses if that would overwrite uncommitted work without stash or commit.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Parallel features | Branch per task | Everyone on `main` |
| Hotfix during demo week | Short `fix/` branch | Month-old `feature` without merging `main` |
| Exploring old commit | Branch from hash | Commits in detached HEAD without saving |

## Interview angle

“Branch vs fork?” **Branch** lives inside same repo (team permission). **Fork** is your copy on GitHub of someone else’s repo—open source and college collaboration patterns differ; know both words. **`main` vs `master`**: naming policy only; behaviour identical once configured.

?? A Git branch is? | A full repo copy on disk | A pointer to a commit line* | A cloud only | Lightweight movable ref.
?? git switch -c name creates? | Remote only | New branch and checks it out* | Deleted branch | Create + checkout.
?? Uncommitted changes may block switch because? | Git is slow | Git protects inconsistent working tree* | Internet down | Prevent mixing unrelated edits.

Q: How many branches is too many?
A: **Stale** branches clutter—delete merged ones. Active branches per developer per task is normal; hundreds of forgotten `test-*` branches confuse everyone.
T: Branching