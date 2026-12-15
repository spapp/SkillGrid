---
id: gt-status
title: status, diff and what changed
level: 2
minutes: 13
module: Part 2: Daily work
---
Daily Git is mostly **looking** before **leaping**: what did I change since the last commit? Did my teammate’s pull touch the same file? `git status` and `git diff` answer that without opening every file in VS Code. In internship week two, seniors expect you to paste a **sensible diff** in the PR description—not “fixed stuff.”

## git status

Run it constantly. Short status `git status -s` fits small terminals in lab rows. Output buckets: **staged** (green), **modified unstaged**, **untracked**. If status says `both modified` during merges, stop—resolve conflicts before new commits.

```bash
# nocheck
# Inside any existing repo
git status
git status -s
```

## git diff variants

**Unstaged changes** (working tree vs index):

```bash
# nocheck
git diff
```

**Staged changes** (index vs last commit):

```bash
# nocheck
git diff --staged
```

**One file** focus when a 40-file Flutter project overwhelms:

```bash
# nocheck
git diff -- lib/screens/login_screen.dart
```

Word-diff `git diff --word-diff` helps prose in README or assignment markdown.

## Reading diff hunk headers

Lines like `@@ -12,4 +12,6 @@` mean: old file from line 12, four lines; new file from line 12, six lines. Minus red removes; plus green adds. Interviewers sometimes flash a hunk and ask **what happened**—practice translating without panic.

| Situation | Command |
|---|---|
| See all local edits | `git diff` |
| Review before commit | `git diff --staged` |
| Compare to two commits ago | `git diff HEAD~2` |
| Name only changed files | `git diff --name-only` |

## Under the hood

Git stores **blobs** for file contents and **trees** for directory listings. `diff` compares blob hashes via your working tree and index—not file timestamps alone. Renames are detected by similarity: `diff.renames` defaults to true since Git 2.9, so porcelain `git diff` / `git log` show renames without `-M`; plumbing diff commands (`git diff-tree`, `diff-index`) still need `-M`.

> warn: **`git diff` does not show untracked files** by default. New secrets sitting untracked still leak if you `add .` blindly—status first, diff second.

> tip: Before every campus demo, run **`git diff --stat`** for a one-screen summary—“3 files, 47 insertions”—useful in stand-up when mentor asks “what’s ready?”

## Indian student path

Night-before viva: `git log -3 --oneline` plus `git diff HEAD~1` proves **what you actually built** this week versus slides that drifted from code. Honest diff beats inflated bullet points.
## How it works

`git status` compares **three trees**: last commit (HEAD), staging index, and working directory. `git diff` without flags shows unstaged edits; `--staged` shows what the next commit would record. This triple view is why “I saved the file but Git says nothing” means you have not **staged** yet.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Before every commit | `status` + `diff` | Blind `git add .` with secrets nearby |
| Reviewing teammate patch | `diff` on branch | Editing without checking what changed |
| Large binary dumps | Check status size | Adding build artifacts accidentally |

## Interview angle

“If `status` is clean but app behaves wrong?” → last commit might be wrong; use **`git bisect`** later, or check **uncommitted build artifacts** outside Git. Shows you separate **source control** from **deployed binary**.

?? git diff without flags shows? | Staged vs HEAD | Working tree vs index (unstaged)* | Remote vs local | Unstaged changes default.
?? git diff --staged compares? | Working vs remote | Index vs last commit* | Two branches | What will be committed.
?? Untracked files appear in? | git diff default | git status* | git log only | Status lists untracked.

Q: Why diff before commit on a team?
A: Catches **debug prints**, **commented API keys**, and **accidental package-lock** churn—cheaper than review round-trips and reputational damage on shared org repos.
T: Daily work