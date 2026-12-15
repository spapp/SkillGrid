---
id: gt-practice
title: Practice scenarios
level: 3
minutes: 18
module: Part 6: Polish
---
Work these without reopening earlier lessons. Each mirrors a **5–10 mark** Git question or a **T&P mock** “what would you do Monday morning?” prompt. Time yourself: five minutes per scenario forces **command name + safety rule**—not a Git internals essay. You already staged commits and opened PRs in this course; here you must **choose merge vs revert vs stash** under pressure like hostel Wi‑Fi and demo day.

## Problems

1. **Midnight panic:** You committed broken OTP validation to local `main` only, not pushed. Keep code, undo commit, stay on `main`.
2. **Wrong branch:** Two hours of placement-form work committed on `main`; remote `main` protected. Safest path to get work into a feature branch and open PR.
3. **Merge mess:** After `git pull`, `routes.dart` shows conflict markers. Mentor on call in ten minutes. Minimal steps to finish merge.
4. **Secret slip:** `.env` with API key added and committed; push not done yet. Remove secret from history tip of branch before any push.
5. **Stale feature:** `feature/maps` is three weeks old; `main` moved 40 commits. Strategy before opening PR (merge or rebase—state team norm).
6. **Lost commit:** You ran `git reset --hard` on feature branch; push never happened. Recovery tool and concept.
7. **Review round:** PR approved but CI fails on `flutter test`. You have one typo fix locally unstaged. Correct sequence before merge.
8. **Fork sync:** Your fork’s `main` is behind upstream open-source template. Commands sketch to update fork without losing your `fix/i18n` branch.
9. **Demonstrate rollback:** Bad commit already on shared remote `main` (pushed). Command that avoids rewriting peers’ history.
10. **Exam tie-in:** Explain **staging area** to viva examiner using **exam answer sheet** analogy in four sentences.

## Scenario rubric (self-marking)

| Skill tested | Look for |
|---|---|
| Safety | revert not reset on shared main; no force push main |
| Hygiene | status/diff before add; gitignore for secrets |
| Collaboration | PR, small commits, branch naming |
| Recovery | stash, reflog, merge --abort |

> tip: Speak answers aloud for problems 2, 6, and 9—oral fluency beats silent recognition in interview rooms.

> warn: Do not recommend **`git push --force` on `main`** in any solution—automatic zero marks in security-aware panels.

## How strong answers work

Template: **situation** one line, **constraint** (pushed? shared?), **commands or UI steps**, **one risk avoided**. Push-back questions reward naming **`--force-with-lease`** only on solo feature branches.
## How it works

The drill chains **init → branch → commit → conflict → PR narrative** because placement interviews ask for stories, not isolated commands. Each step reuses objects from earlier lessons; muscle memory on `status`/`diff` prevents panic when CI fails on your PR.

## When to use / when not

| Situation | Do this lab | Skip |
|---|---|---|
| Before internship screening | Full timed run | Only reading lessons |
| After months without Git | Repeat practice lesson | Assuming you remember merge flags |
| With a friend | Pair conflict exercise | Solo only if no partner available |

?? Shared main bad commit already pushed—prefer? | reset --hard | git revert* | delete repo | New commit undoes without rewrite.
?? Secret in last local commit unpushed—first? | Push faster | Amend or reset + gitignore + rm cached* | Tweet key | Fix before publish.
?? git reflog helps recover from? | Slow network | Local reset removing unpushed commits* | merge conflict | Reachable lost tips locally.

## Solutions

1. **`git reset --soft HEAD~1`** — commit gone, changes stay staged; fix OTP, recommit; or `--mixed` if unstaged preferred.
2. **`git switch -c feature/placement-form`** from current state (or `branch` + reset `main` to `origin/main` if needed carefully); push feature; open PR; never force-push protected `main`.
3. Open `routes.dart`, remove `<<<<<<<` blocks, save, **`git add routes.dart`**, **`git commit`** (complete merge); run app once; push if required.
4. **`git rm --cached .env`**, add `.env` to **`.gitignore`**, amend or reset soft and recommit without secret; rotate key anyway; never push old hash.
5. **`git fetch origin`**, integrate **`git merge origin/main`** into feature (or rebase if team allows), fix conflicts, run tests, then push and open PR.
6. **`git reflog`** find pre-reset commit hash, **`git switch -c rescue <hash>`** or `branch rescue <hash>`; cherry-pick if needed.
7. Stage typo fix, commit, push to PR branch, wait **green CI**, then merge via UI; do not merge on red.
8. **`git fetch upstream`**, **`git switch main`**, **`git merge upstream/main`**, **`git push origin main`**; rebase or merge `main` into `fix/i18n` before PR.
9. **`git revert <bad-commit-sha>`** on `main`, push revert commit; teammates pull normally.
10. Working tree = rough notes on desk; staging = stack you hand in; commit = filed stamped copy; **`git add`** moves chosen pages to stack; examiner sees you separate draft from submission.

## Interview angle

Record 60-second answers for **4** and **9**—secret handling and shared rollback appear repeatedly in senior mock panels.

Q: Summarise this course in four bullets for revision night.
A: (1) **Init → add → commit** with status/diff discipline. (2) **Branches + merge + conflicts** for parallel campus work. (3) **Remotes, push/pull, GitHub PR** for team flow. (4) **gitignore, review, rebase rules** for polish and safety.
T: Revision