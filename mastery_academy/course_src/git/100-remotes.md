---
id: gt-remotes
title: remotes and tracking branches
level: 2
minutes: 14
module: Part 4: Remotes
---
**Remotes** are bookmarks for another copy of the repository—usually on GitHub, GitLab, or your college’s Gitea. `origin` is the default name after `git clone`. Local branches can **track** remote branches so `git pull` and `git status` show “ahead 2, behind 1” without guessing.

## Inspect remotes

```bash
# nocheck
git remote -v
git branch -vv
```

`-v` shows fetch/push URLs. `branch -vv` shows tracking: `main abc1234 [origin/main]` means local `main` follows `origin/main`.

## Add and rename

Created repo locally first, then GitHub empty repo:

```bash
# nocheck
git remote add origin https://github.com/youruser/campus-bus.git
git push -u origin main
```

`-u` sets upstream tracking on first push. Wrong URL? `git remote set-url origin <new-url>`.

## Fetch vs pull mindset

**`git fetch`** downloads remote commits **without** merging into your work—safe inspection. **`git pull`** is fetch + merge (or rebase if configured)—with `pull.rebase` unset it only fast-forwards and stops on diverged branches, so use `git pull --no-rebase` (or `--rebase`) or set `pull.rebase` once. Interns should **`fetch` then `log origin/main`** before panicking “someone deleted my code.”

| Command | Changes working tree? |
|---|---|
| `git fetch` | No |
| `git merge origin/main` | Yes, after fetch |
| `git pull` | Yes (fetch+integrate) |

## Remote-tracking branches

Names like `origin/main` are **read-only pointers** updated by fetch—you do not commit on them directly. You commit on local `main`, then push to update remote.

> warn: **Two remotes** (upstream + fork) confuse beginners—open-source flow uses `origin` as your fork and `upstream` as original project; know which you push to.

> tip: `git remote show origin` lists tracked branches and stale remote refs—good cleanup before placement profile audit. Mis-typed remote URL once? Fix with `set-url` instead of recloning five-gig monorepo on hostel bandwidth.

## Indian student path

SIH requires GitHub link: `clone` template, `remote` to team org repo, everyone pushes feature branches—mentor reviews `origin/main` as single source of truth for demo deploy. When laptop dies, **clone again** from same remote; your commits survive if you pushed—remotes are the shared backup classmates trust.

## Shallow clone (awareness)

`git clone --depth 1` saves bandwidth on huge repos—fine for quick hackathon template; full history needed for `bisect` or archaeology. Campus lab slow disk: shallow clone then `git fetch --unshallow` if mentor asks for old tags.
## How it works

A **remote** is a named URL (usually `origin`) pointing at another clone. `fetch` downloads objects and updates remote-tracking branches (`origin/main`) without touching your local `main`. `push` sends your commits if fast-forward or allowed by server rules; tracking `-u` links local branch to upstream for `pull`.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Team hub on GitHub | `origin` → github | Two “sources of truth” USB + GitHub |
| Before starting work | `fetch` + merge/rebase | Coding without knowing remote moved |
| Fork workflow | `upstream` + `origin` | Pushing directly to stranger’s repo without PR |

## Interview angle

Define **remote**, **tracking branch**, **ahead/behind**. Explain why **`fetch` alone** is safe in stand-up: “I will review upstream changes before merging.” **`origin` is convention**—remotes can be named `production` or `gitlab`; `git remote` lists truth.

?? Default remote name after clone? | main | origin* | upstream | Convention not law but standard.
?? git push -u sets? | Only tag | Upstream tracking for branch* | Git username | Links local branch to remote.
?? origin/main updated by? | Local commit directly | fetch or push from remote* | git init | Remote-tracking ref moves on fetch.

Q: HTTPS remote URL stopped working after password change?
A: Update **credential helper** or switch to **SSH** remote URL—common hostel support ticket after GitHub token rotation.
T: Remotes