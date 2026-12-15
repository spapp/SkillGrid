---
id: gt-rebase
title: rebase vs merge (when and risks)
level: 3
minutes: 15
module: Part 6: Polish
---
**Rebase** replays your commits on top of another tip—history looks **linear**, as if you started work from latest `main`. **Merge** preserves exact fork/join graph. Neither is “more correct”; teams pick rules. Placement advanced questions probe whether you know **rebase rewrites commits** and when that hurts collaborators.

## Interactive rebase (local cleanup)

Squash WIP commits before PR:

```bash
# nocheck
git switch feature/internship-form
git rebase -i main
```

Editor lists commits—`pick`, `squash`, `reword`. Result: polished story for reviewers. Do **before** others base work on your branch.

## Update feature branch with main

```bash
# nocheck
git fetch origin
git switch feature/internship-form
git rebase origin/main
# fix conflicts per commit; git add; git rebase --continue
```

After rebase, push may need **`git push --force-with-lease`**—only on **your feature branch**, never shared `main`.

## Rebase vs merge (integration)

| | Merge | Rebase |
|---|---|---|
| History | Preserves branches | Rewrites feature commits |
| Safety on shared branch | High | Low if others pulled old commits |
| Readability | Diamonds | Straight line |

**Golden rule**: do not rebase commits **already pushed** that teammates may have pulled—unless team coordinates explicitly. When in doubt during internship week one, **ask in team chat** before rebasing anything visible on GitHub—five minutes of clarity beats afternoon repair.

> warn: **`git push --force`** without `--force-with-lease` can overwrite teammate’s push silently—lease checks remote moved unexpectedly.

> tip: **`git pull --rebase`** on personal feature sync reduces merge commits; confirm team default—some orgs ban rebase on shared branches entirely.

## When interviews want merge

Audit-heavy or release branches sometimes **require merge commits** for traceability. Say you would **ask team policy** rather than ideological rebase.

## Indian student path

Before campus recruiter day, rebase squashed “fix typo” commits into one **feature commit** on portfolio PR—cleaner graph when interviewer clicks Insights. If rebase feels scary, **merge main into feature** is equally valid when team bans rewrite—politeness beats dogma in mixed-experience college teams.

## Rerere and autosquash (names only)

**`rerere`** remembers conflict resolutions across rebases—enable if same file fights you every sprint. **`fixup!` commits** with autosquash tidy history during interactive rebase—optional campus luxury when PR noise matters to faculty reviewer.
## How it works

`rebase` **replays** commits onto a new base, creating new commit SHAs (rewriting history). Interactive rebase (`-i`) reorders, squashes, or edits messages. It does not move remote branches until force-push—dangerous on shared branches because teammates’ history diverges.

## When to use / when not

| Situation | Prefer rebase | Prefer merge |
|---|---|---|
| Private feature before PR | Rebase onto latest `main` | — |
| Already pushed shared branch | Avoid force-push | Merge `main` into feature |
| Open-source contribution | Rebase + force-with-lease if maintainer asks | Surprise force-push to `main` |

## Interview angle

One-liner: **“Rebase for private branch hygiene; merge for shared integration.”** Mention **force-with-lease** and conflict resolution **per replayed commit**—shows you used rebase, not only read blog posts. If interviewer conflates rebase with “always better,” answer diplomatically: **history aesthetics vs team safety trade-off**.

?? Rebase fundamentally? | Deletes main | Reapplies commits on new base* | Only for remotes | New commit hashes typically.
?? force-with-lease compared to force? | Slower only | Fails if remote advanced unexpectedly* | Identical | Safer force push.
?? Rebase shared pushed branch risk? | None | Others’ history diverges from yours* | Always illegal | Duplicate work and pain.

Q: Rebase abort?
A: **`git rebase --abort`** returns to state before rebase started—use when conflict storm not worth Friday night.
T: Polish