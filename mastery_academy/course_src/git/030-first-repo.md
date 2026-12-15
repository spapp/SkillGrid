---
id: gt-first-repo
title: First repository and commit
level: 1
minutes: 14
module: Part 1: Start here
---
A **repository** is a project folder Git watches, plus the hidden **`.git`** directory that stores the entire history. Your first ritual—`git init`, add files, **commit**—is the same whether you are building a **placement portal** mock or a **DSA notes** repo. Hosting on GitHub comes later; local Git already gives you snapshots and rollback on your laptop.

## Initialise and inspect

`git init` creates `.git` in the current directory. That folder is sacred: do not zip it separately or delete it unless you mean to lose history. `git status` should say “On branch main” (or `master`, still the default in Git 2.x unless `init.defaultBranch` is set; Git 3.0 switches to `main`) and list **untracked** files.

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