---
id: gt-merge
title: Merge and fast-forward
level: 2
minutes: 14
module: Part 3: Branching
---
**Merge** joins branch histories so `main` includes your feature commits. Two familiar outcomes: **fast-forward** (linear pointer move) and **three-way merge** (merge commit with two parents). Campus GitHub UI does the same operations server-side when you click “Merge pull request”—CLI practice stops you from fearing the button.

## Fast-forward

When `main` did not advance while you worked on `feature`, Git can slide `main` forward to feature tip—no extra merge commit.

```bash
# nocheck
git switch main
git merge feature/event-rsvp
```

If output says **Fast-forward**, history stayed a straight line—ideal for small student projects.

## Three-way merge

Both branches gained commits? Git finds common **ancestor**, combines snapshots, creates **merge commit** if needed. Graph shows a fork and join—normal on teams.

```bash
# nocheck
git switch main
git merge feature/event-rsvp
git log --oneline --graph -8
```

## Merge strategies (awareness)

`--no-ff` forces merge commit even when fast-forward possible—some teams want explicit merge nodes for release tracking. Squash merge on GitHub collapses feature commits to one—cleaner `main`, loses granular history on default branch (trade-off panels sometimes debate).

| Result | Graph shape |
|---|---|
| Fast-forward | Straight line |
| Merge commit | Diamond join |
| Squash on host | One commit on main |

## After merge hygiene

Delete local feature branch:

```bash
# nocheck
git branch -d feature/event-rsvp
```

`-D` forces if Git thinks unmerged—only when you know branch is obsolete.

> warn: **Never merge blindly** if CI failed on PR—campus projects skip CI; at least run app once locally after merge.

> tip: Before merge, update feature branch with latest `main`: `git switch feature/... && git merge main`—reduces surprise conflicts on GitHub.

## Indian student path

Integrating **T&P dashboard** modules Friday night: each teammate merges via PR; one student resolves conflicts in `routes.dart` once instead of five people editing `main` directly. Record **which merge strategy** GitHub used in stand-up notes so viva slides match real history, not idealised diagrams.

## Octopus merges (skip unless asked)

Git can merge **more than two** parents in exotic cases; campus life is 99% two-branch merges. If log shows multiple parents, still read graph left-to-right—do not panic at vocabulary.
## How it works

`git merge` finds the **common ancestor** of two branches and combines line changes. A **merge commit** has two parents when histories diverged; **fast-forward** simply moves the pointer when one branch is ahead. Git stops on conflicts when the same lines changed differently—markers in files until you resolve.

## When to use / when not

| Situation | Prefer merge | Prefer rebase (team allowing) |
|---|---|---|
| Shared `main` integration | Merge PR with merge commit | Rebasing public `main` |
| Feature branch before PR | Merge `main` into feature weekly | Let branch rot months |
| Clean linear history policy | Squash merge on GitHub | Many noisy merge commits |

## Interview angle

Explain **fast-forward vs merge commit** in one sentence each. Add: “conflicts happen when same lines edited”—natural bridge to next lesson. **Abort merge** with `git merge --abort` if wrong branches combined before push—cheaper than cleaning shared remote.

?? Fast-forward merge possible when? | Any time | Target branch unchanged since feature branched* | Never on GitHub | No divergent commits on target.
?? Merge commit has? | One parent | Two parents (typical 3-way)* | Zero parents | Joins two lines of development.
?? git branch -d after merge? | Deletes remote | Deletes local branch ref* | Erases commits | Commits remain in graph.

Q: Why keep main linear with squash?
A: **Readable release history** on `main`; downside is harder per-commit debug on default branch—team policy choice, not universal law.
T: Branching