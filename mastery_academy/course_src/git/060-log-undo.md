---
id: gt-log-undo
title: log, restore and revert basics
level: 2
minutes: 14
module: Part 2: Daily work
---
History is useless if you cannot **read** or **safely undo** it. `git log` is your audit trail; `git restore` and `git revert` undo mistakes at different levels. Confusing them causes panic—“I deleted my project”—right before placement interviews. Learn **which command moves history** versus **which adds a new undo commit**.

## Reading git log

Compact graph for feature branches:

```bash
# nocheck
git log --oneline --graph -15
```

Rich view with author and date:

```bash
# nocheck
git log --pretty=format:"%h %an %s" -5
```

Follow one file’s story:

```bash
# nocheck
git log --oneline -- lib/main.dart
```

## Discard local edits (uncommitted)

Drop working tree changes to last commit:

```bash
# nocheck
git restore path/to/file
```

Entire tree (careful):

```bash
# nocheck
git restore .
```

> warn: **`git restore` on uncommitted work is destructive.** No undo unless IDE local history saved you—stash first if unsure.

## Undo commits safely on shared branches

**`git revert <commit>`** creates a **new commit** that negates an old one—safe on `main` everyone pulled. Use when bad login deploy reached shared remote.

```bash
# nocheck
git revert HEAD
```

**`git reset --hard <commit>`** moves branch pointer—**rewrites history** if commits were public. Reserve for local feature branches before push.

| Goal | Prefer |
|---|---|
| Uncommit, keep files staged | `git reset --soft HEAD~1` |
| Uncommit, keep files unstaged | `git reset HEAD~1` |
| Nuclear local branch | `git reset --hard origin/main` |

## recover from “oops”

Deleted file before commit? `git restore filename`. Committed then need old version? `git restore --source=HEAD~1 -- file`. **`git reflog`** lists where HEAD was—lifeline after wrong reset on laptop before push.

## Indian student path

Demo broke after midnight commit? `git log -3`, identify good hash, **`git revert`** bad one on branch, redeploy—explain calmly in morning stand-up; better than force-pushing chaos to group repo.

## Cherry-pick (awareness)

Copy one commit onto current branch without full merge:

```bash
# nocheck
git cherry-pick abc1234
```

Useful when hotfix landed on `main` and you need same patch on `release/demo` before college open day—skip deep dive until internship asks.
> tip: Pick the undo by where the commit is: not pushed yet → `git reset` is fine; already pushed to a shared branch → `git revert`, which adds a new commit instead of rewriting history.

## How it works

Commits form a **DAG** (directed acyclic graph): each commit points to parent(s). `reset` moves the branch pointer; `revert` adds a child commit that inverts changes. `reflog` journals HEAD movements on your machine—even after reset—until garbage collection prunes unreachable objects.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Bad commit already on `main` remote | `git revert` | `reset --hard` + force push |
| Local typo before push | `reset --soft` / amend (solo) | Rewrite shared team history |
| “Where did my branch go?” | `reflog` | Re-cloning entire repo first |

## Interview angle

Contrast **revert vs reset**: revert = public-friendly; reset = local cleanup. Mention **reflog** exists—shows depth without recommending reckless `--hard` on team repos. **`git restore --source`** is modern; older tutorials say `checkout -- file`—same idea, prefer restore in new answers.

?? git revert on shared main is preferred because? | It deletes history | Adds inverse commit; no rewrite* | It is slower | Safe for collaborators.
?? git restore file discards? | Remote changes | Uncommitted local changes to last commit* | All commits | Working tree reset for path.
?? reflog helps after? | git push | Mistaken reset before garbage collection* | git init | Recover lost branch tips locally.

Q: Revert a merge commit?
A: Needs **`-m 1`** parent flag—merge has two parents; pick mainline parent. Rare campus case but good senior-viva detail.
T: Daily work