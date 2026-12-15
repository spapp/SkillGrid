---
id: gt-pr
title: Pull requests and code review
level: 2
minutes: 15
module: Part 5: Team workflow
---
A **pull request (PR)** asks maintainers to merge your branch into `main` (or `develop`). It is part **diff**, part **conversation**: description, reviewers, CI checks, labels. Internship day three is often “open a PR for this ticket”—campus teams that only push to `main` miss the social layer GitHub optimised for.

## Anatomy of a good PR

**Title**: clear imperative like feature title. **Body**: what changed, why, how to test (“`flutter run`, tap Register, expect OTP screen”). Link issue. Screenshot for UI. Small PRs (<400 lines) merge faster—mentors have limited bandwidth during placement season.

```bash
# nocheck
git push -u origin feature/scholarship-filter
# Open PR on GitHub: base main <- compare feature/scholarship-filter
```

## Review etiquette

Reviewer comments are about **code**, not character. Reply, push fixes to **same branch**—PR updates automatically. **Request changes** vs **approve** signals process. Resolve **conversation threads** when addressed.

| Reviewer asks | You do |
|---|---|
| Rename variable | Commit + push |
| Add test | Commit + push |
| Architectural change | Discuss before huge rewrite |

## Draft PRs

**Draft** mode signals work-in-progress—good for early feedback on fest architecture without ready-to-merge pressure.

## CI on PR

GitHub Actions (or org Jenkins) runs **lint/test build** on PR. Red X means fix before merge even if roommate approved verbally. Green + approval → **Squash and merge** or **Merge commit** per team policy.

> warn: **Merging your own PR** without review may be blocked by branch protection—good habit anyway; catches obvious bugs before demo.

> tip: Use **`git rebase main`** on feature branch before PR to linearise commits *only if team allows*—details in Part 6 rebase lesson.

## Indian student path

T&P capstone: faculty mentor as reviewer, one PR per weekly milestone. Viva slide “PR #7: payment integration” with link proves process—not only slides.

## Merge queue and auto-merge (awareness)

Large orgs use **merge queue** to serialise merges to green `main`; campus repos rarely need it. **Auto-merge** when approvals + CI pass saves click fatigue during hackathon integration hour—enable only if you trust tests.
## How it works

Hosting platforms compute a **three-dot diff** from merge-base to PR head for the review UI. New pushes update the PR ref; checks re-run on the latest SHA. Merge strategies (merge, squash, rebase) change history shape on `main`—squash collapses feature commits into one logical change.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Intern ticket | Small PR + tests in description | 3k-line “rest of semester” PR |
| UI change | Screenshot in body | “Works on my phone” only |
| Required review culture | Address comments in-thread | Force merge because CI is “flaky” |

## Interview angle

Describe PR lifecycle: branch → push → open PR → review → CI → merge → delete branch. Mention **code review benefits**: knowledge spread, fewer bugs, style consistency. Comment **nit** vs **blocker**: learn to label feedback severity like seniors do in open source.

?? PR primary purpose? | Replace Git | Propose and discuss merge into target branch* | Delete remote | Collaboration + review gate.
?? New commits on PR branch? | Need new PR | Update same PR automatically* | Close PR | Push updates diff.
?? Draft PR signals? | Ready to ship | Work in progress seeking early feedback* | Merged | Not merge-ready yet.

Q: What if reviewer and you disagree?
A: **Discuss trade-offs** in PR comment; escalate to tech lead or faculty mentor; document decision in thread—professional teams argue with data, not volume.
T: Team workflow