---
id: gt-github
title: GitHub repo, clone, fork sketch
level: 2
minutes: 15
module: Part 4: Remotes
---
**GitHub** hosts Git repositories with a web UI: issues, actions, discussions, and permissions. **Clone** copies a remote to your machine; **fork** copies someone else’s repo to **your account** so you can propose changes without write access to original. T&P cells increasingly ask for **GitHub profile links**—empty profile hurts like blank résumé.

## Create and clone

New repo on GitHub (README optional): then locally:

```bash
# nocheck
git clone https://github.com/youruser/placement-tracker.git
cd placement-tracker
git remote -v
```

Clone includes full history and default `origin`. **SSH clone** URL works once key is added.

## Fork workflow (sketch)

Contributing to open-source lab template or external tutorial:

1. **Fork** on GitHub (your copy).
2. `git clone` your fork.
3. Add **upstream** remote pointing to original.
4. Branch, commit, push to **your fork**.
5. Open **pull request** from fork to upstream.

```bash
# nocheck
git remote add upstream https://github.com/org/campus-template.git
git fetch upstream
git switch -c fix/readme-typo
# edit, commit
git push -u origin fix/readme-typo
```

## README and visibility

**Public** repos showcase projects; **private** for pre-publish SIH until rules allow public. README: problem statement, stack, how to run, screenshot—recruiters spend **seconds** here.

| Action | Where it lives |
|---|---|
| Clone | Your laptop |
| Fork | Your GitHub account copy |
| Upstream PR | Original maintainer reviews |

## Issues and project board

Even solo students benefit: issues = task list; **Projects** kanban mirrors sprint boards in internships. Link commits with `Fixes #4` for traceability in viva.

> warn: **Public repo** means **secrets scan** bots and humans see history forever—rotate keys if you ever pushed `.env`.

> tip: Enable **branch protection** on team org `main` for SIH—requires PR + one review; mimics industry before placement.

## Indian student path

Fork official **hackathon starter**, customise for state language UI, keep `upstream` to pull bugfixes from organisers—demonstrates open-source hygiene in interviews without claiming false employment.

## Licences and collaborators

Add teammates as **collaborators** on private SIH repo instead of sharing one login. Pick **MIT/Apache** licence if judges expect open submission—licence file is its own commit. **CODEOWNERS** file auto-requests review from module owner—optional polish for resume.
## How it works

**GitHub Flow** keeps deployable `main`: branch → commit → PR → review → merge → deploy. Tags/releases mark versions; environments add approval gates. Branch protection enforces reviews and green CI before merge—policy stored on server, not in local Git alone.

## When to use / when not

| Situation | Prefer GitHub Flow | Heavier GitFlow |
|---|---|---|
| Campus web/app MVP | Short-lived branches | Long `release/` branches |
| Continuous deploy to staging | Merge to `main` triggers pipeline | Manual cherry-pick armies |
| Service with versioned SDK | Tags from `main` | Parallel maintenance branches |

## Interview angle

Distinguish **clone vs fork vs duplicate template** on GitHub UI. Mention **upstream sync**: `fetch upstream`, merge into your `main`, push `origin`. **GitHub Classroom** assignments clone with special permissions—same Git commands underneath different wrapper UI.

?? Fork creates? | Branch on same repo | Copy under your GitHub user* | Local folder only | Your remote copy of theirs.
?? upstream remote used to? | Push your main | Fetch original project updates* | Delete fork | Track source repo.
?? git clone brings? | Only latest file zip | Full Git history and origin remote* | Issues only | Complete repo metadata.

Q: Why not share one GitHub password in team?
A: **Individual accounts** preserve audit trail; use org **collaborators** or teams instead of shared login—security and academic integrity.
T: Remotes