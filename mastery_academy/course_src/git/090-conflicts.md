---
id: gt-conflicts
title: Merge conflicts resolved
level: 3
minutes: 15
module: Part 3: Branching
---
A **merge conflict** means Git cannot auto-combine edits to the **same lines**. It is not a bug—it is a **conversation forced into the file** until a human picks the correct logic. Placement interviews love “how would you handle conflict?” Calm process beats guessing `git merge --abort` every time.

## Conflict markers

Open the file; you will see:

```
<<<<<<< HEAD
return validateIndianMobile(phone);
=======
return validatePhoneE164(phone);
>>>>>>> feature/intl-login
```

**HEAD** is usually the branch you merged **into** (e.g. `main`). The other side is incoming branch. Delete markers; keep one solution or **blend both** intentionally; save; stage; commit.

## Workflow

```bash
# nocheck
git switch main
git merge feature/intl-login
# CONFLICT in lib/auth/phone.dart
git status
# edit file, remove markers
git add lib/auth/phone.dart
git commit   # completes the merge; editor opens with an auto-filled message
```

**`git merge --abort`** returns to pre-merge state if you started wrong branch war.

## Tools

VS Code merge editor, `git mergetool`, JetBrains three-pane view—all same job. **`git diff`** during conflict shows a combined diff; read the stages with `git show :1:path` (base), `git show :2:path` (ours), `git show :3:path` (theirs), and `git ls-files -u` lists them—advanced but useful viva depth.

| Step | Action |
|---|---|
| Identify | `git status` lists unmerged paths |
| Resolve | Edit content, no markers left |
| Stage | `git add` each resolved file |
| Finish | `git commit` merge |

## Prevention

Pull `main` into feature branch **often**; smaller PRs touch fewer lines; agree who owns **`constants.dart`** in hackathon team. Communication beats heroic Sunday conflict marathons.

> warn: **Committing conflict markers** (`<<<<<<<`) breaks builds and looks careless in review—search repo for `<<<<<<<` before push.

> tip: For generated files (`pubspec.lock`, `package-lock.json`), often **pick one side then regenerate** with `flutter pub get` / `npm install` instead of hand-merging JSON.

## Indian student path

Two states’ students edited **scholarship eligibility strings** in same JSON—merge conflict. Discuss in group chat, keep unified rules, one commit message documents decision for viva “team coordination.”

## Binary and rename conflicts

Images or PDFs in repo rarely merge by line—pick one version or store binaries outside Git (object storage). **Rename detection** may conflict when both sides move same file—read status carefully; `git mv` early reduces confusion in documentation repos for placement cell.
## How it works

Conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`) appear where Git cannot auto-merge hunks. You edit to the intended final text, `git add` the resolved file, then complete merge or rebase with `git merge --continue` / `rebase --continue`. Only **staged resolution** tells Git the hunk is decided.

## When to use / when not

| Situation | Do | Don’t |
|---|---|---|
| Same function edited twice | Talk to teammate; merge intent | Pick random side to “finish fast” |
| `package-lock` / `pubspec.lock` | Regenerate from manifest | Hand-merge thousands of lines |
| Learning exercise | Resolve toy conflict once | Force push to skip resolution |

## Interview angle

Say aloud: **stop, read both sides, test app, commit, push**. Mention you never force-push resolved `main`. Optional: **rerere** (`reuse recorded resolution`) for repeated conflicts—senior bonus. Pair programming during conflict: one reads, one types—reduces marker mistakes under fest deadline stress.

?? Conflict markers left in file cause? | Faster builds | Syntax errors and failed CI* | Auto merge | Broken source.
?? After editing conflicted file you must? | git push only | git add then commit merge* | git init | Stage to mark resolved.
?? merge --abort does? | Delete main | Cancel in-progress merge* | Push remote | Restore pre-merge state.

Q: Can two people avoid all conflicts?
A: No—parallel work guarantees some. **Process** (small PRs, frequent integration) keeps conflicts **small and understandable**.
T: Branching