---
id: gt-push-pull
title: push, pull and fetch
level: 2
minutes: 14
module: Part 4: Remotes
---
**Push** publishes your commits; **pull** integrates teammates’ work. Simple until histories **diverge**—then order matters: fetch, understand, merge or rebase, test, push. Placement stories include “I force-pushed main” nightmares; this lesson keeps you out of that tabloid.

## Push basics

```bash
# nocheck
git push origin feature/alumni-form
```

First time: `git push -u origin feature/alumni-form`. Push sends **commits** reachable from your branch tip that remote lacks. Protected `main` on GitHub may **reject** direct push—PR only; that is policy, not Git failure.

## Pull basics

```bash
# nocheck
git pull origin main
```

Equivalent careful flow:

```bash
# nocheck
git fetch origin
git log HEAD..origin/main --oneline
git merge origin/main
```

Seeing incoming commits before merge prevents blind overwrites.

## Rejected push

“Updates were rejected because the remote contains work you do not have” → integrate first with **`git pull --no-rebase`** (or `git pull --rebase`, or fetch+merge), resolve conflicts, push again. A plain `git pull` with no `pull.rebase` config only fast-forwards and stops on diverged branches—set `pull.rebase` once to avoid that. **Never** `git push --force` on shared `main` unless team explicitly allows disaster recovery.

| Symptom | Likely fix |
|---|---|
| Push rejected non-fast-forward | Pull/merge then push |
| Permission denied | SSH key / token / org access |
| Large file rejected | Remove from history; use Git LFS |

## Fetch all remotes

```bash
# nocheck
git fetch --all --prune
```

`--prune` drops stale `origin/feature-old` refs after teammate deleted remote branch—cleaner `git branch -a` output.

> warn: **`git pull` on dirty working tree** can fail or produce messy merges—commit or stash before pull when possible.

> tip: Configure **`pull.ff only`** if you want Git to refuse accidental merge commits on pull—teams differ; ask mentor before changing globals.

## Indian student path

Hostel Wi‑Fi drops mid-push: Git may leave push incomplete; **`git status`** and retry push—usually safe. If duplicate commits confuse, fetch and compare with mentor rather than force-push group repo. Treat **push** like submitting exam booklet—only after you checked answers (`diff --staged`) and filled hall ticket (`branch -vv` tracks right remote).

## Tags and releases

Annotated tags mark versions (`v1.0-fest`). `git push origin v1.0-fest` publishes tag; `git push --tags` pushes all—use deliberately before demo freeze. Tags are not branches; hotfixes sometimes branch from tag for post-event patch.
## How it works

`pull` is **fetch + merge** (or fetch + rebase if configured); with `pull.rebase` unset, plain `git pull` only fast-forwards and stops when histories diverge, so pass `--no-rebase` / `--rebase` or set `pull.rebase` once. Push sends objects the remote lacks; rejected push means someone else advanced the branch—fetch, integrate, push again. Shallow clones speed CI but limit history depth; full clone is default for campus laptops with disk space.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Daily sync before class | `pull` on `main` | Push failing from never pulling |
| Feature branch | `push -u origin branch` | Pushing to wrong remote name |
| Large media files | Git LFS (later course) | Committing 500 MB videos raw |

## Interview angle

State difference **fetch vs pull** in one breath. Mention **protected branches** and PR as org layer on top of raw push—shows workplace awareness. Offline read-only mirror labs: you can commit locally; push queues until connectivity returns—know status will show **ahead** count.

?? Non-fast-forward push rejected means? | Remote broken | Remote has commits you lack locally* | No internet | Need integrate before push.
?? git fetch changes local main commits? | Always merges | No—updates remote-tracking refs* | Deletes work | Fetch alone non-destructive to HEAD work.
?? Safe before git pull? | force push | Commit or stash local WIP* | Delete .git | Clean or stash working tree.

Q: When is force push acceptable?
A: **Your solo feature branch** after rebase, if teammates agree—or amending unpushed commits. **Shared main**: essentially never in student and intern norms.
T: Remotes