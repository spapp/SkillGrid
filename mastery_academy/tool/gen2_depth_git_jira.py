#!/usr/bin/env python3
"""One-shot gen2 depth blocks for git + jira-atlassian (How it works + When to use)."""
import glob
import os
import re

APP = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(APP, "course_src")

# Insert before ## Interview angle, else before first ??
ANCHOR = re.compile(r"^(## Interview angle|^\?\? )", re.M)

BLOCKS = {
    "git/010-vcs-why.md": """
## How it works

Git stores **objects** (blobs, trees, commits) in `.git` and points branches at commit hashes. Your working directory is the editable layer; `add` stages into the index; `commit` snapshots the index. Remotes are another copy of the same object graph—push sends commits your peers fetch.

## When to use / when not

| Situation | Prefer Git | Avoid only-Git |
|---|---|---|
| Team project >1 week | Yes | Shared ZIP folders |
| Solo throwaway script | Optional local repo | Forcing Git on 10-line homework |
| Regulated audit trail | Commits + signed tags | Undated screenshots |
""",
    "git/020-install-config.md": """
## How it works

`git config` writes key-value pairs to `~/.gitconfig` (global) or `.git/config` (local). Git reads **local first**, then global, then system. Identity fields attach to every new commit object at creation time—they are not retroactive unless you rewrite history (avoid on shared repos).

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Personal laptop | `--global` name/email | One global email on all employer repos without review |
| College lab PC | Check existing global | Overwriting senior’s identity |
| HTTPS + 2FA on GitHub | Credential helper + PAT | Embedding PAT in remote URL in a pushed script |
""",
    "git/030-first-repo.md": """
## How it works

`git init` creates `.git/` with empty refs until the first commit. The first commit needs a resolved **user.name** and **user.email** or Git may block. `main` (or default branch) is just a pointer; until you commit, there is no snapshot—only an empty history graph ready to grow.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| New capstone from scratch | `git init` early | Week-4 init with mystery folders |
| Cloning existing template | `git clone` | Init inside downloaded ZIP duplicate |
| Upload to GitHub | `remote add` + push | Committing `.env` “for convenience” |
""",
    "git/040-status-diff.md": """
## How it works

`git status` compares **three trees**: last commit (HEAD), staging index, and working directory. `git diff` without flags shows unstaged edits; `--staged` shows what the next commit would record. This triple view is why “I saved the file but Git says nothing” means you have not **staged** yet.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Before every commit | `status` + `diff` | Blind `git add .` with secrets nearby |
| Reviewing teammate patch | `diff` on branch | Editing without checking what changed |
| Large binary dumps | Check status size | Adding build artifacts accidentally |
""",
    "git/050-staging-commit.md": """
## How it works

The **index** is a staging area between disk and commit. `git add` copies blob hashes into the index; `git commit` freezes the index into a commit object with parent pointer and metadata. Partial staging (`git add -p`) lets one file contribute two logical commits—essential for clean history before PR review.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Logical unit of work | One commit per fix/feature | “WIP” megacommit Friday night |
| Revert a mistake | Small commits | Mixed refactor + feature in one diff |
| Exam viva | Explain staged vs unstaged | Claiming “save equals commit” |
""",
    "git/060-log-undo.md": """
## How it works

Commits form a **DAG** (directed acyclic graph): each commit points to parent(s). `reset` moves the branch pointer; `revert` adds a child commit that inverts changes. `reflog` journals HEAD movements on your machine—even after reset—until garbage collection prunes unreachable objects.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Bad commit already on `main` remote | `git revert` | `reset --hard` + force push |
| Local typo before push | `reset --soft` / amend (solo) | Rewrite shared team history |
| “Where did my branch go?” | `reflog` | Re-cloning entire repo first |
""",
    "git/070-branches.md": """
## How it works

A branch name is a **file in `.git/refs/heads/`** storing a commit SHA. Creating a branch costs one file write—no full copy. `switch` updates HEAD and checks out tree objects into the working directory; Git refuses if that would overwrite uncommitted work without stash or commit.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Parallel features | Branch per task | Everyone on `main` |
| Hotfix during demo week | Short `fix/` branch | Month-old `feature` without merging `main` |
| Exploring old commit | Branch from hash | Commits in detached HEAD without saving |
""",
    "git/080-merge.md": """
## How it works

`git merge` finds the **common ancestor** of two branches and combines line changes. A **merge commit** has two parents when histories diverged; **fast-forward** simply moves the pointer when one branch is ahead. Git stops on conflicts when the same lines changed differently—markers in files until you resolve.

## When to use / when not

| Situation | Prefer merge | Prefer rebase (team allowing) |
|---|---|---|
| Shared `main` integration | Merge PR with merge commit | Rebasing public `main` |
| Feature branch before PR | Merge `main` into feature weekly | Let branch rot months |
| Clean linear history policy | Squash merge on GitHub | Many noisy merge commits |
""",
    "git/090-conflicts.md": """
## How it works

Conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`) appear where Git cannot auto-merge hunks. You edit to the intended final text, `git add` the resolved file, then complete merge or rebase with `git merge --continue` / `rebase --continue`. Only **staged resolution** tells Git the hunk is decided.

## When to use / when not

| Situation | Do | Don’t |
|---|---|---|
| Same function edited twice | Talk to teammate; merge intent | Pick random side to “finish fast” |
| `package-lock` / `pubspec.lock` | Regenerate from manifest | Hand-merge thousands of lines |
| Learning exercise | Resolve toy conflict once | Force push to skip resolution |
""",
    "git/100-remotes.md": """
## How it works

A **remote** is a named URL (usually `origin`) pointing at another clone. `fetch` downloads objects and updates remote-tracking branches (`origin/main`) without touching your local `main`. `push` sends your commits if fast-forward or allowed by server rules; tracking `-u` links local branch to upstream for `pull`.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Team hub on GitHub | `origin` → github | Two “sources of truth” USB + GitHub |
| Before starting work | `fetch` + merge/rebase | Coding without knowing remote moved |
| Fork workflow | `upstream` + `origin` | Pushing directly to stranger’s repo without PR |
""",
    "git/110-push-pull.md": """
## How it works

`pull` is **fetch + merge** (or fetch + rebase if configured). Push sends objects the remote lacks; rejected push means someone else advanced the branch—fetch, integrate, push again. Shallow clones speed CI but limit history depth; full clone is default for campus laptops with disk space.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Daily sync before class | `pull` on `main` | Push failing from never pulling |
| Feature branch | `push -u origin branch` | Pushing to wrong remote name |
| Large media files | Git LFS (later course) | Committing 500 MB videos raw |
""",
    "git/120-github-flow.md": """
## How it works

**GitHub Flow** keeps deployable `main`: branch → commit → PR → review → merge → deploy. Tags/releases mark versions; environments add approval gates. Branch protection enforces reviews and green CI before merge—policy stored on server, not in local Git alone.

## When to use / when not

| Situation | Prefer GitHub Flow | Heavier GitFlow |
|---|---|---|
| Campus web/app MVP | Short-lived branches | Long `release/` branches |
| Continuous deploy to staging | Merge to `main` triggers pipeline | Manual cherry-pick armies |
| Service with versioned SDK | Tags from `main` | Parallel maintenance branches |
""",
    "git/130-pull-requests.md": """
## How it works

Hosting platforms compute a **three-dot diff** from merge-base to PR head for the review UI. New pushes update the PR ref; checks re-run on the latest SHA. Merge strategies (merge, squash, rebase) change history shape on `main`—squash collapses feature commits into one logical change.

## When to use / when not

| Situation | Prefer | Avoid |
|---|---|---|
| Intern ticket | Small PR + tests in description | 3k-line “rest of semester” PR |
| UI change | Screenshot in body | “Works on my phone” only |
| Required review culture | Address comments in-thread | Force merge because CI is “flaky” |
""",
    "git/140-gitignore.md": """
## How it works

`.gitignore` patterns apply at **add** time—already tracked files stay tracked until `git rm --cached`. Rules use glob semantics; later lines can negate with `!`. Global ignore (`core.excludesfile`) keeps OS junk (`.DS_Store`) out of every repo on your machine.

## When to use / when not

| Situation | Ignore | Don’t ignore (track) |
|---|---|---|
| Build `build/`, `node_modules/` | Yes | Source and lockfiles you need |
| Local `.env` with secrets | Yes | `.env.example` without secrets |
| IDE settings debatable | Team policy | Shared formatter config sometimes yes |
""",
    "git/160-rebase.md": """
## How it works

`rebase` **replays** commits onto a new base, creating new commit SHAs (rewriting history). Interactive rebase (`-i`) reorders, squashes, or edits messages. It does not move remote branches until force-push—dangerous on shared branches because teammates’ history diverges.

## When to use / when not

| Situation | Prefer rebase | Prefer merge |
|---|---|---|
| Private feature before PR | Rebase onto latest `main` | — |
| Already pushed shared branch | Avoid force-push | Merge `main` into feature |
| Open-source contribution | Rebase + force-with-lease if maintainer asks | Surprise force-push to `main` |
""",
    "git/170-practice.md": """
## How it works

The drill chains **init → branch → commit → conflict → PR narrative** because placement interviews ask for stories, not isolated commands. Each step reuses objects from earlier lessons; muscle memory on `status`/`diff` prevents panic when CI fails on your PR.

## When to use / when not

| Situation | Do this lab | Skip |
|---|---|---|
| Before internship screening | Full timed run | Only reading lessons |
| After months without Git | Repeat practice lesson | Assuming you remember merge flags |
| With a friend | Pair conflict exercise | Solo only if no partner available |
""",
    "jira-atlassian/010-agile-jira.md": """
## How it works

Jira persists **issues** in a database with project key, type, workflow state, and field schema. Boards query that data; changing status fires **validators** and **post-functions** (notifications, field updates). Agile ceremonies read the same index—stand-up walks the board filter, not a separate spreadsheet.

## When to use / when not

| Situation | Jira helps | Jira hurts |
|---|---|---|
| 5+ people shipping software | Single backlog truth | 50 fields nobody fills |
| Sprint with demo deadline | Sprint board + burndown | Waterfall gates labelled “Sprint 47” |
| Solo homework | Lightweight todo may suffice | Mandatory enterprise Jira for one file |
""",
    "jira-atlassian/020-projects.md": """
## How it works

A **project** owns issue key prefix (`SKILL` → `SKILL-12`), permission scheme, and workflow. **Company-managed** vs **team-managed** projects differ in admin flexibility—campus instances often use team-managed for student clubs. Components and versions slice reporting without duplicating projects.

## When to use / when not

| Situation | One project | Multiple projects |
|---|---|---|
| Single capstone app | Yes | — |
| Unrelated fest + thesis | — | Split keys for clarity |
| Shared admin churn | Template project | Ad-hoc project per WhatsApp group |
""",
    "jira-atlassian/030-issue-types.md": """
## How it works

Issue types map to **screens** (which fields appear) and **workflows** (which transitions allowed). Epic → Story → Task → Sub-task hierarchy rolls up progress on some boards; bugs may skip story points. Admins configure; developers experience type as “which buttons I can click.”

## When to use / when not

| Situation | Use | Avoid |
|---|---|---|
| User-facing feature | Story | 40 Tasks with no parent |
| Production defect | Bug with repro steps | Story titled “bug” without severity |
| Research spike | Task or Spike type if exists | Epic for one afternoon investigation |
""",
    "jira-atlassian/040-fields.md": """
## How it works

Fields are typed columns in the issue table—text, select, user picker, date. **Required** fields block transitions; **screens** show subsets per issue type. Smart values and automation copy fields on clone; search (JQL) filters on indexed fields like summary and status.

## When to use / when not

| Situation | Rich description + AC | Minimal ticket |
|---|---|---|
| Story for dev + QA | Yes | — |
| Typo in comment text | — | Full bug template |
| Security incident | Structured severity/env | Pasting secrets into description |
""",
    "jira-atlassian/050-lifecycle.md": """
## How it works

Lifecycle = **workflow states** plus who may fire **transitions**. Moving to *In Progress* often sets assignee and starts SLA timers; *Done* may require resolution and linked PR. Automation rules listen for events (“issue transitioned”) and post to Slack or update fields.

## When to use / when not

| Situation | Honour workflow | Shortcut |
|---|---|---|
| Team with QA gate | Wait for QA transition | Mark Done before merge |
| Solo practice project | Simple To Do → Done | Fake five statuses nobody uses |
| Audit / internship | Comment why you moved state | Bulk drag without reading |
""",
    "jira-atlassian/060-scrum-board.md": """
## How it works

Scrum board columns map to **status categories** (To Do, In Progress, Done). The **active sprint** is a timebox filter; issues not in sprint sit on backlog. WIP limits (if configured) block dragging when column is full—Kanban sibling boards use continuous flow instead of sprint commitment.

## When to use / when not

| Situation | Scrum board | Kanban board |
|---|---|---|
| Fixed college demo date | Sprint commit | — |
| Support ticket queue | — | Flow by priority |
| Mixed without training | Pick one; document | Both on same team silently |
""",
    "jira-atlassian/070-sprints.md": """
## How it works

Starting a sprint **locks** the sprint goal and issue set for reporting; completing moves unfinished issues per team rule (roll or backlog). Velocity sums story points **completed**—not started. Burndown charts plot remaining work vs days left using issue updates and estimates.

## When to use / when not

| Situation | 1–2 week sprint | No sprints |
|---|---|---|
| Capstone with weekly guide review | Yes | — |
| Pure maintenance queue | — | Kanban |
| Exam week | Short sprint or freeze | Overcommit “hero” points |
""",
    "jira-atlassian/080-backlog.md": """
## How it works

Backlog ordering is **stack rank**—top item should ship next if capacity allows. **Grooming** refines estimates, splits epics, and clarifies AC before planning. JQL saved filters power backlog views; drag-and-drop updates rank field when enabled.

## When to use / when not

| Situation | Groom weekly | Skip grooming |
|---|---|---|
| Team >3 with PM | Yes | — |
| Thrash every stand-up | — | Re-prioritise entire backlog daily |
| Intern first week | Read top 5 items | Rewrite backlog alone |
""",
    "jira-atlassian/090-workflow.md": """
## How it works

Workflow XML (behind the UI) lists **states**, **transitions**, **conditions** (role, field value), and **validators** (required fields). **Post-functions** assign users or fire webhooks. Scheme is attached per project/issue type—same status name can mean different things across projects if misconfigured.

## When to use / when not

| Situation | Custom workflow | Out-of-box |
|---|---|---|
| QA + staging gates | Add *In QA* | Three-state for hackathon |
| Compliance sign-off | Extra approval transition | Student team over-engineering |
| Interview explanation | Draw states on whiteboard | Memorise admin screen clicks only |
""",
    "jira-atlassian/100-permissions.md": """
## How it works

Permission schemes grant **Browse**, **Edit**, **Transition**, **Admin** per project role. Issue security levels can hide bugs from external reporters. Jira permissions ≠ Git—merging code does not auto-close issues unless automation links them.

## When to use / when not

| Situation | Least privilege | Everyone admin |
|---|---|---|
| Production project | Role per function | — |
| Campus sandbox | Relaxed for learning | — |
| Shared intern login | — | One account for whole batch |
""",
    "jira-atlassian/110-confluence.md": """
## How it works

Confluence stores **pages** in spaces with version history; macros embed Jira issue lists and charts. Linking `PROJ-1` on a page creates traceability from spec to ticket. Search indexes body text—same secret-leak rules as Jira apply.

## When to use / when not

| Situation | Confluence PRD + Jira stories | One giant Jira description |
|---|---|---|
| Multi-page spec | Yes | — |
| Single bug fix | — | Jira only |
| Fast-changing hackathon | Short page or README in git | 30-page Confluence nobody updates |
""",
    "jira-atlassian/120-integrations.md": """
## How it works

Integrations use **webhooks**, OAuth apps, or forge apps to react to Jira events. Smart commits parse messages like `PROJ-1 #comment` when admin enables Bitbucket/Git connector. Slack notifications batch issue updates—noise grows if every comment pings channel.

## When to use / when not

| Situation | Integrate | Manual |
|---|---|---|
| Team on Slack + GitHub | Issue key in commit | Paste links in WhatsApp |
| College without admin rights | Ask mentor to enable | Expect smart commits without setup |
| Security review | Scoped bot token | Personal PAT in CI logs |
""",
    "jira-atlassian/130-intern-scenarios.md": """
## How it works

Scenarios rehearse **ticket → branch → PR → transition Done** because internships grade **process literacy** alongside code. Jira state should reflect git reality—automation can close issues from merged PRs when configured, but humans still verify AC.

## When to use / when not

| Situation | Walk through scenario | Wing it |
|---|---|---|
| Day-one orientation | Read assigned issues first | Code without ticket |
| Blocked on API | Comment + flag in Jira | Silent for three days |
| Last day handover | Update status + doc link | Leave “In Progress” forever |
""",
    "jira-atlassian/140-practice.md": """
## How it works

Practice ties **backlog rank → sprint → board move → AC check** into one narrative employers recognise. Each exercise uses the same issue key vocabulary as the git course (`PROJ-N`) so you describe end-to-end traceability in one breath at T&P interviews.

## When to use / when not

| Situation | Do exercises | Skip |
|---|---|---|
| Before Atlassian-heavy company interview | Full set with timer | Only Agile definitions |
| After git + jira lessons | Yes | Random tool tutorials on YouTube |
| Group capstone | Role-play SM + dev | Everyone admin in sandbox |
""",
}


def apply(rel, block):
    path = os.path.join(SRC, rel)
    text = open(path).read()
    if "## How it works" in text:
        return "skip", path
    m = ANCHOR.search(text)
    if not m:
        raise SystemExit(f"No anchor in {path}")
    idx = m.start()
    new = text[:idx].rstrip() + "\n" + block.strip() + "\n\n" + text[idx:]
    open(path, "w").write(new)
    return "ok", path


def main():
    for rel, block in BLOCKS.items():
        status, path = apply(rel, block)
        print(status, path)
    for cid in ("git", "jira-atlassian"):
        cj = os.path.join(SRC, cid, "course.json")
        meta = __import__("json").load(open(cj))
        meta["version"] = "gen2"
        if cid == "git":
            meta["subtitle"] = meta["subtitle"].replace("placement depth", "gen2 intern depth")
            if "gen2" not in meta["subtitle"]:
                meta["subtitle"] += " — gen2 depth"
        else:
            meta["subtitle"] = (
                "Issues, Scrum boards, sprints, workflows, Confluence and how product teams ship — gen2 intern depth"
            )
        __import__("json").dump(meta, open(cj, "w"), indent=2)
        open(cj, "a").write("\n")
        print("bumped", cj)


if __name__ == "__main__":
    main()