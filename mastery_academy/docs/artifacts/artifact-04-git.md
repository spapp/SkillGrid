# SkillGrid — Git & GitHub

> **Artifact source** — paste/upload **this whole file** to Claude; do **not** regenerate lesson text.  
> **Built:** 2026-12-10 from `course_src/` via `tool/build_artifact_md.py`  
> **Path:** `docs/artifacts/artifact-04-git.md`

## Publish steps

1. Attach or paste this file into a Claude **Artifact** request.
2. Ask for **tabs/navigation only** (same structure as module map below).
3. Keep all lesson prose, tables, quiz lines, and Q&A verbatim.

6 tabs — Part 1…6

---

## Git & GitHub (`git`)

Version control from first commit to branches, merges, pull requests and team workflow — gen2 intern depth

**Tabs:** 6 tabs — Part 1…6

### Part 1: Start here

- Why version control matters — `gt-vcs-why`
- Install Git and identity config — `gt-install`
- First repository and commit — `gt-first-repo`
### Part 2: Daily work

- status, diff and what changed — `gt-status`
- Staging area and good commits — `gt-staging`
- log, restore and revert basics — `gt-log-undo`
### Part 3: Branching

- Branches and checkout — `gt-branches`
- Merge and fast-forward — `gt-merge`
- Merge conflicts resolved — `gt-conflicts`
### Part 4: Remotes

- remotes and tracking branches — `gt-remotes`
- push, pull and fetch — `gt-push-pull`
- GitHub repo, clone, fork sketch — `gt-github`
### Part 5: Team workflow

- Pull requests and code review — `gt-pr`
- gitignore and secrets — `gt-gitignore`
### Part 6: Polish

- rebase vs merge (when and risks) — `gt-rebase`
- Practice scenarios — `gt-practice`

---

## Lessons


---

## [Part 1: Start here] Why version control matters

Your final-year project folder named `project_FINAL_v7_really_final` is a meme because **everyone** has lived it. **Version control** replaces that chaos with a **time machine for files**: who changed what, when, and why. For Indian campus teams—hackathons, SIH submissions, T&P capstones—Git is no longer optional. Placement interviews assume you can explain **commits**, **branches**, and **collaboration** even when the JD says only “familiarity with Git.”

## What breaks without VCS

Two teammates editing the same `api.dart` over WhatsApp leads to **silent overwrites**. Rolling back “the version that worked before demo day” means guessing which ZIP held truth. Auditors and viva panels ask **how you tracked requirements**; “we emailed files” scores poorly next to a clean history on GitHub.

| Pain without Git | What Git gives you |
|---|---|
| Lost good copy after bad edit | Checkout earlier commit |
| Parallel feature work | Branches |
| “Who broke login?” | `git blame` and log |
| Remote teamwork | Push/pull to shared repo |

## Git in the placement pipeline

Most companies host code on **GitHub**, **GitLab**, or **Bitbucket**. Internship tasks start with **clone**, **branch**, **pull request**. Even if your college stack is Java or Flutter, the **workflow** is identical: small commits, descriptive messages, review before merge. HR rarely tests `git rebase` on day one; they test whether you **panic when merge conflicts appear**—version control literacy prevents that panic.

## Mental model

Think of Git as **snapshots**, not “save as” copies. Each commit records a **full tree state** (efficiently stored). You move a pointer called **HEAD** through history. Branches are **cheap labels** on commits—essential when one student fixes UI while another wires Firebase.

```bash
# nocheck
# Not running Git yet—just the idea of named snapshots
echo "v1: login works"
echo "v2: add placement form"
echo "v3: revert broken validator"
```

> warn: **USB drives and Google Drive folders are not version control.** They sync files but rarely answer “what changed between Tuesday and Thursday?” or merge two peoples’ edits safely.

> tip: Link to your **SkillsGrid** workflow: every course repo you build should live in Git from lesson one—muscle memory beats cramming before interviews.

## Indian student path

A third-year team building a **campus bus tracker** should initialise Git before the first line of Kotlin. Commit after each working milestone (“map loads”, “ETA API wired”). When integration week hits, **merge** instead of pasting files in a group chat. Your README can say “see `main` branch”; recruiters can skim **real** history.
## How it works

Git stores **objects** (blobs, trees, commits) in `.git` and points branches at commit hashes. Your working directory is the editable layer; `add` stages into the index; `commit` snapshots the index. Remotes are another copy of the same object graph—push sends commits your peers fetch.

## When to use / when not

| Situation | Prefer Git | Avoid only-Git |
|---|---|---|
| Team project >1 week | Yes | Shared ZIP folders |
| Solo throwaway script | Optional local repo | Forcing Git on 10-line homework |
| Regulated audit trail | Commits + signed tags | Undated screenshots |

## Interview angle

When asked “Why Git?”, answer in **three beats**: history and rollback, parallel work via branches, and team collaboration with reviews. Mention **one disaster you avoided** (or would avoid) without naming a company—e.g. reverting a bad config before fest registration opened.

?? Version control primarily solves? | Faster Wi‑Fi | Tracked history and safe collaboration* | Only backups to pen drive | History + merge semantics.
?? Google Drive shared folder equals Git? | Yes identical | No—weak merge and commit model* | Only for images | Drive sync ≠ VCS.
?? Placement interviews often expect? | No tool knowledge | Clone, branch, PR basics* | Only Excel | Git workflow as hygiene.

Q: Is Git only for “big” companies?
A: No. **Any** project with more than one person—or more than one week of life—benefits. Solo developers use Git for **experiment branches** and **deployment rollback**; teams use it for **mandatory** code review culture.
T: Fundamentals

---

## [Part 1: Start here] Install Git and identity config

Before your first commit, Git must know **who you are** on this laptop. Installations differ—Windows Git for Windows, macOS Xcode CLT or Homebrew, Linux `apt`/`dnf`—but the **identity config** is universal. Campus lab machines often ship Git without your name set; commits then show `student@lab-pc`, which looks unprofessional on a **placement GitHub profile** reviewers actually open.

## Install check

After install, `git --version` should print **2.x** or newer. Ancient lab builds still work for basics, but update when possible—security fixes and better defaults matter on shared college PCs.

| Platform | Typical install |
|---|---|
| macOS | `xcode-select --install` or Homebrew `git` |
| Windows | Git for Windows (includes Git Bash) |
| Linux | `sudo apt install git` (Debian/Ubuntu family) |

## Global identity

Set **name** and **email** once per machine. Use the **same email** as your GitHub account if you want green contribution squares and correct attribution on PRs.

```bash
# nocheck
git --version
git config --global user.name "Priya Sharma"
git config --global user.email "priya.sharma@example.com"
git config --global init.defaultBranch main
```

`init.defaultBranch main` avoids surprise `master` defaults on older Git—aligns with modern hosting.

## Useful globals for students

**`core.editor`** — pick VS Code or nano so commit messages do not trap you in vim on day one unless you want vim practice. **`credential.helper`** on macOS (`osxkeychain`) or Windows saves HTTPS login sanely. **`pull.rebase false`** (default) keeps campus tutorials predictable until you explicitly learn rebase in Part 6.

View all settings: `git config --global --list`. Per-repo overrides live in `.git/config` without touching global—handy for **college project** vs **personal** email split.

## SSH vs HTTPS

GitHub accepts both. **HTTPS** plus credential helper is fastest for beginners. **SSH keys** (`ssh-keygen -t ed25519`) remove repeated password prompts once `~/.ssh/id_ed25519.pub` is added to GitHub **Settings → SSH keys**. Lab firewalls sometimes block SSH port 22; HTTPS falls back more often on hostel Wi‑Fi.

> warn: **Never commit passwords or PAT tokens** into any repo while practising config. Store personal access tokens in the credential helper or a password manager—not in `setup.sh` you push to GitHub.

> note: `user.email` on commits is **public metadata** in open-source history. Use a noreply GitHub address if you want privacy: `12345678+username@users.noreply.github.com`.

> tip: On shared lab PCs, consider **`git config --global`** only after confirming you are not overwriting a senior’s identity—run `git config --global user.name` first.
## How it works

`git config` writes key-value pairs to `~/.gitconfig` (global) or `.git/config` (local). Git reads **local first**, then global, then system. Identity fields attach to every new commit object at creation time—they are not retroactive unless you rewrite history (avoid on shared repos).

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Personal laptop | `--global` name/email | One global email on all employer repos without review |
| College lab PC | Check existing global | Overwriting senior’s identity |
| HTTPS + 2FA on GitHub | Credential helper + PAT | Embedding PAT in remote URL in a pushed script |

## Interview angle

“If Git is not configured?” → commits may be rejected or attributed wrongly; **`git config --list --show-origin`** debugs which file set a value. Mention **global vs local** scope—shows you understand multi-project laptops common in hostels.

?? First command to verify install? | git push | git --version* | git merge | Version check before config.
?? user.email should match GitHub when? | Never | For correct attribution on hosted repos* | Only on Windows | Same identity on host and commits.
?? init.defaultBranch main avoids? | Slower clones | Old default branch name surprises* | All conflicts | Modern default branch naming.

Q: Global or local config for a one-off college assignment email?
A: Use **`git config user.email`** inside that repo only—local scope overrides global for that project without polluting your internship identity elsewhere.
T: Setup

---

## [Part 1: Start here] First repository and commit

A **repository** is a project folder Git watches, plus the hidden **`.git`** directory that stores the entire history. Your first ritual—`git init`, add files, **commit**—is the same whether you are building a **placement portal** mock or a **DSA notes** repo. Hosting on GitHub comes later; local Git already gives you snapshots and rollback on your laptop.

## Initialise and inspect

`git init` creates `.git` in the current directory. That folder is sacred: do not zip it separately or delete it unless you mean to lose history. `git status` should say “On branch main” (or `master` on older defaults) and list **untracked** files.

```bash
# nocheck
mkdir skillgrid-demo && cd skillgrid-demo
git init
echo "# Campus event tracker" > README.md
git status
```

## The first commit

Git commits only what you **stage** with `git add`. Stage the README, then commit with a message that future you understands during viva prep.

```bash
# nocheck
git add README.md
git commit -m "Add README with project title"
git log --oneline
```

You should see one commit hash, author from your global config, and message. That hash is a **content address**—rename the branch later and history stays intact.

## Working tree states

Files sit in one of: **untracked**, **modified but unstaged**, **staged**, or **committed**. New interns lose hours fighting “Git did not save my work” when they never **`add`**ed before commit. Status output is the ground truth—read it before typing random commands from search results.

| Command | Effect |
|---|---|
| `git init` | Start tracking here |
| `git add <path>` | Stage changes |
| `git commit -m "..."` | Snapshot staged files |
| `git log` | Read history |

## `.gitignore` preview

Before your second commit, add a minimal `.gitignore` for your stack—Flutter `build/`, Node `node_modules/`, Python `__pycache__/`. You will deepen this in Part 5; skipping it on day one fills repos with garbage recruiters notice.

> warn: **`git add .` before reading status** can stage secrets if `.env` was not ignored yet. Init `.gitignore` early on any project touching APIs or Firebase keys.

> tip: First commit message habit: **imperative mood**—“Add README”, “Wire login screen”—matches open-source norms interviewers expect on your profile.

## Indian student path

Create a **public portfolio repo** today: README with your name, branch, stack goal (“Flutter + Firebase attendance app”). Even empty structure commits prove you understand init/add/commit before SIH registration asks for a GitHub link.
## How it works

`git init` creates `.git/` with empty refs until the first commit. The first commit needs a resolved **user.name** and **user.email** or Git may block. `main` (or default branch) is just a pointer; until you commit, there is no snapshot—only an empty history graph ready to grow.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| New capstone from scratch | `git init` early | Week-4 init with mystery folders |
| Cloning existing template | `git clone` | Init inside downloaded ZIP duplicate |
| Upload to GitHub | `remote add` + push | Committing `.env` “for convenience” |

## Interview angle

Explain **working directory vs staging vs repository** using the analogy of **exam answer sheet drafts**: desk pile (working), stack you will submit (staged), filed copy with dean stamp (committed). Three-area model clears many viva questions.

?? After git init, history lives in? | README only | .git directory* | Desktop recycle bin | Metadata in .git.
?? Commit records? | Only filename changes | Snapshot of staged content at a point in time* | Only remote copies | Local commit object graph.
?? Untracked file means? | Git deleted it | Git not yet tracking that path* | Already committed | Not in index yet.

Q: Can you commit without `git add`?
A: With **`git commit -a`** you can auto-stage **tracked** modified files, not brand-new untracked ones—beginners should prefer explicit `add` until the model is automatic.
T: Fundamentals

---

## [Part 2: Daily work] status, diff and what changed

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

Git stores **blobs** for file contents and **trees** for directory listings. `diff` compares blob hashes via your working tree and index—not file timestamps alone. That is why **renames** show as delete+add unless Git detects similarity (`git diff -M`).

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

---

## [Part 2: Daily work] Staging area and good commits

The **staging area** (index) is Git’s loading dock: you choose **exactly** which edits ride into the next commit. Mixed changes in one file—bugfix plus unrelated reformat—can be split with **`git add -p`** (patch mode). Campus teams that dump `git add .` every hour produce **archaeology-hostile** history; placement reviewers reading your GitHub see whether you commit like a professional.

## Why stage at all

Committing everything at once forces reviewers to untangle “login fix + hostel mess JSON + README typo.” Small, **logical commits** map to features and make **`git bisect`** possible when prod breaks before tech fest. Staging is the filter.

```bash
# nocheck
git add src/auth/login.dart
git add test/login_test.dart
git commit -m "Fix OTP validation on empty input"
```

## Patch staging

Interactive hunk pick:

```bash
# nocheck
git add -p
```

Say **y** to stage one hunk, **n** to skip, **s** to split large hunks. Essential when viva deadline looms but you must not commit half-broken experiments sitting in the same file.

## Unstaging and fixing commits

Mistake staged file?

```bash
# nocheck
git restore --staged path/to/file
```

Last commit message typo only, nothing pushed:

```bash
# nocheck
git commit --amend -m "Correct message"
```

> warn: **`git commit --amend` rewrites the last commit.** Safe on local branches; **dangerous after push** to shared `main`—teammates already pulled the old hash.

## Good commit messages

First line ~50 chars, imperative: **“Add branch filter to placement list”**. Body (optional) explains **why**, not what diff already shows. Reference ticket ids if your college uses them: `Fix #12 attendance sync`.

| Bad | Better |
|---|---|
| updated | Add server-side date filter for events |
| fix | Fix NPE when student id missing |
| WIP | Refactor DAO; no behaviour change |

## Under the hood

The index is a binary list of paths and blob hashes. `git commit` freezes that list into a **commit object** pointing to a tree. Understanding this explains why you can stage **half a file** but not commit the other half in the same commit without a second `commit` call—each commit is one index snapshot.
## How it works

The **index** is a staging area between disk and commit. `git add` copies blob hashes into the index; `git commit` freezes the index into a commit object with parent pointer and metadata. Partial staging (`git add -p`) lets one file contribute two logical commits—essential for clean history before PR review.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Logical unit of work | One commit per fix/feature | “WIP” megacommit Friday night |
| Revert a mistake | Small commits | Mixed refactor + feature in one diff |
| Exam viva | Explain staged vs unstaged | Claiming “save equals commit” |

## Interview angle

“Atomic commit” means **one logical change** revertable without side effects—not necessarily one file. Mention **`git add -p`** once; signals you know advanced staging without lecturing on internals. If asked about **signed commits**, note they are optional integrity extras on some org repos—not required for campus work unless security club mandates GPG.

> tip: **`git stash push -m "demo pause"`** clears the dock without committing—return after fest demo, pop stash, continue on clean commits.

?? Staging area sits between? | Remote and local | Working tree and repository commit* | Two remotes | Index bridges working tree to commit.
?? git add -p helps? | Delete branches | Stage partial file changes* | Push faster | Interactive hunk staging.
?? Amend after teammates pulled main? | Always fine | Risky—rewrites shared history* | Required | Rewriting published commits hurts collaborators.

Q: One commit or three for “UI + API + tests”?
A: **Three** if each part stands alone for review and revert; **one** only if they are useless separately—default to **split** on internship PRs.
T: Daily work

---

## [Part 2: Daily work] log, restore and revert basics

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

---

## [Part 3: Branching] Branches and checkout

A **branch** is a movable pointer to a commit. `main` stays deployable while you build **fest ticketing** on `feature/qr-scan` without breaking teammates on `main`. Branches are **cheap** in Git—unlike copying whole project folders named `copy_copy2`. Placement workflows assume you branch for every task, open a PR, merge, delete branch.

## Create and switch

Modern switch command:

```bash
# nocheck
git switch -c feature/hostel-notice
# work, commit...
git switch main
```

Classic equivalent: `git checkout -b feature/hostel-notice`. **`git branch`** lists locals; `-a` shows remotes after you fetch.

## What checkout really does

Moving to a branch updates your **working tree** to match that tip commit. Uncommitted changes can block switch—Git warns rather than silently mixing worlds. **Stash** or commit before switching when half-done.

```bash
# nocheck
git stash push -m "WIP notice UI"
git switch main
git stash list
git stash pop
```

## Naming conventions

Campus and industry converge on prefixes: `feature/`, `fix/`, `docs/`. Use lowercase and hyphens: `fix/placement-deadline-tz`. Avoid personal jokes in names—recruiters skim branch lists on forks.

| Pattern | Use |
|---|---|
| `feature/short-desc` | New capability |
| `fix/issue-desc` | Bug repair |
| `chore/deps` | Tooling only |

## Branch + remote preview

Later you will **`git push -u origin feature/...`** so GitHub opens PRs. Upstream `-u` links local branch to tracking remote—`git pull` knows where to merge from.

> warn: Long-lived branches **rot**—weekly merge `main` into feature branch reduces painful integration before SIH submission.

> tip: **`git switch -c fix/login main`** branches from `main` explicitly, not from wrong detached HEAD after browsing old commit.

## Indian student path

Split SIH roles: student A on `feature/maps`, B on `feature/admin-api`, both merge via PR after daily `git fetch`. Viva panel sees parallel work without USB wars.

## Detached HEAD (awareness)

Checking out a raw commit hash puts you in **detached HEAD**—commits made there can become orphaned if you switch away without branching. For viva: “I create a branch before experimenting on old hash.”

```bash
# nocheck
git switch --detach abc1234
git switch -c inspect-old-demo
```
## How it works

A branch name is a **file in `.git/refs/heads/`** storing a commit SHA. Creating a branch costs one file write—no full copy. `switch` updates HEAD and checks out tree objects into the working directory; Git refuses if that would overwrite uncommitted work without stash or commit.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Parallel features | Branch per task | Everyone on `main` |
| Hotfix during demo week | Short `fix/` branch | Month-old `feature` without merging `main` |
| Exploring old commit | Branch from hash | Commits in detached HEAD without saving |

## Interview angle

“Branch vs fork?” **Branch** lives inside same repo (team permission). **Fork** is your copy on GitHub of someone else’s repo—open source and college collaboration patterns differ; know both words. **`main` vs `master`**: naming policy only; behaviour identical once configured.

?? A Git branch is? | A full repo copy on disk | A pointer to a commit line* | A cloud only | Lightweight movable ref.
?? git switch -c name creates? | Remote only | New branch and checks it out* | Deleted branch | Create + checkout.
?? Uncommitted changes may block switch because? | Git is slow | Git protects inconsistent working tree* | Internet down | Prevent mixing unrelated edits.

Q: How many branches is too many?
A: **Stale** branches clutter—delete merged ones. Active branches per developer per task is normal; hundreds of forgotten `test-*` branches confuse everyone.
T: Branching

---

## [Part 3: Branching] Merge and fast-forward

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

---

## [Part 3: Branching] Merge conflicts resolved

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
git commit   # completes merge unless message auto-filled
```

**`git merge --abort`** returns to pre-merge state if you started wrong branch war.

## Tools

VS Code merge editor, `git mergetool`, JetBrains three-pane view—all same job. **`git diff`** during conflict shows stages: `:1` base, `:2` ours, `:3` theirs—advanced but useful viva depth.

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

---

## [Part 4: Remotes] remotes and tracking branches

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

**`git fetch`** downloads remote commits **without** merging into your work—safe inspection. **`git pull`** is fetch + merge (or rebase if configured). Interns should **`fetch` then `log origin/main`** before panicking “someone deleted my code.”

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

---

## [Part 4: Remotes] push, pull and fetch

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

“Updates were rejected because the remote contains work you do not have” → **pull first** (or fetch+merge), resolve conflicts, push again. **Never** `git push --force` on shared `main` unless team explicitly allows disaster recovery.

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

`pull` is **fetch + merge** (or fetch + rebase if configured). Push sends objects the remote lacks; rejected push means someone else advanced the branch—fetch, integrate, push again. Shallow clones speed CI but limit history depth; full clone is default for campus laptops with disk space.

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

---

## [Part 4: Remotes] GitHub repo, clone, fork sketch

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

---

## [Part 5: Team workflow] Pull requests and code review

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

---

## [Part 5: Team workflow] gitignore and secrets

**`.gitignore`** tells Git which paths to never track—build outputs, dependencies, OS junk, and **secrets**. One committed `.env` with Firebase or Razorpay test keys can end a placement conversation before it starts. Bots scan GitHub within minutes; college lectures on ethics cannot un-leak history.

## Writing gitignore

Patterns per line; `#` comments. Globs: `*.log`, `build/`, `.dart_tool/`. Negation `!important.lock` re-includes an exception.

```bash
# nocheck
cat >> .gitignore << 'EOF'
.env
.env.*
*.jks
node_modules/
build/
.dart_tool/
EOF
git status
```

Root `.gitignore` is standard; nested files ignore per subproject in monorepos.

## Secrets discipline

Never rely on “private repo” alone—repos become public, collaborators join, laptops steal. Use **environment variables** locally; document keys in README as “request from mentor”, not values. If leaked: **rotate key**, remove from history (`git filter-repo` or BFG)—advanced; prevention beats surgery.

| Track | Ignore |
|---|---|
| Source code | `build/`, `dist/` |
| `pubspec.yaml` | `.packages` lock caches where policy says |
| README | `.env`, `serviceAccount.json` |

## Templates

GitHub’s gitignore templates for **Node**, **Dart**, **Android** bootstrap sensible lists—customise for your stack. **Global gitignore** (`core.excludesfile`) for `.DS_Store` on personal Mac without per-repo noise.

> warn: **File already committed** stays tracked after adding to gitignore—use `git rm --cached secret.file` then commit removal.

> tip: Teams often add **pre-commit hooks** (e.g. Husky, `pre-commit` framework) to block commits containing `.env` or failing `flutter analyze`—lightweight convention that saves review time; ask mentor before enabling on shared repo, hooks run on every teammate’s machine after clone.

> note: **`.env.example`** with dummy values helps onboarding without real secrets—common pattern in campus full-stack projects.

## Indian student path

Hackathon API keys in WhatsApp screenshot already bad; keys in **public GitHub** worse. Pair programming rule: who adds gitignore **before** first push gets treated as hero, not nerd. Faculty audits sometimes run **`git log --all -- *.env`** on submission zip—empty result is silent marks you never see posted.

## Large files and LFS

Binaries above host size limit need **Git LFS** or external storage—common for ML weights or promo videos in college fest apps. Track pointer in gitignore patterns for local cache dirs LFS creates; read quota before viva demo video in repo.
## How it works

`.gitignore` patterns apply at **add** time—already tracked files stay tracked until `git rm --cached`. Rules use glob semantics; later lines can negate with `!`. Global ignore (`core.excludesfile`) keeps OS junk (`.DS_Store`) out of every repo on your machine.

## When to use / when not

| Situation | Ignore | Don’t ignore (track) |
|---|---|---|
| Build `build/`, `node_modules/` | Yes | Source and lockfiles you need |
| Local `.env` with secrets | Yes | `.env.example` without secrets |
| IDE settings debatable | Team policy | Shared formatter config sometimes yes |

## Interview angle

“If secret pushed?” → rotate, revoke, notify lead, history rewrite if required, post-mortem. Shows security maturity beyond syntax trivia. **`git check-ignore -v path`** explains which gitignore line matched—debugging “why still untracked?” in lab.

?? gitignore affects? | Remote only | Untracked paths Git will not add* | Committed history erase | Future adds only; not retroactive alone.
?? Secret already in last commit? | Only delete local | rm --cached + new commit; maybe history rewrite* | Ignore file enough | Removal + rotation required.
?? .env.example purpose? | Store production keys | Document required vars without secrets* | Replace gitignore | Onboarding template.

Q: Commit `pubspec.lock` for Flutter app team?
A: **Yes** for applications—reproducible builds; libraries differ—follow team policy; mention you know the debate.
T: Team workflow

---

## [Part 6: Polish] rebase vs merge (when and risks)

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

---

## [Part 6: Polish] Practice scenarios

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
10. Working tree = rough notes on desk; staging = stack you hand in; commit = filed stamped copy; **`git add`** moves chosen pages to stack; examnier sees you separate draft from submission.

## Interview angle

Record 60-second answers for **4** and **9**—secret handling and shared rollback appear repeatedly in senior mock panels.

Q: Summarise this course in four bullets for revision night.
A: (1) **Init → add → commit** with status/diff discipline. (2) **Branches + merge + conflicts** for parallel campus work. (3) **Remotes, push/pull, GitHub PR** for team flow. (4) **gitignore, review, rebase rules** for polish and safety.
T: Revision
