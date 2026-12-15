# SkillGrid — Jira & Atlassian teamwork

> **Artifact source** — paste/upload **this whole file** to Claude; do **not** regenerate lesson text.  
> **Built:** 2026-12-10 from `course_src/` via `tool/build_artifact_md.py`  
> **Path:** `docs/artifacts/artifact-05-jira-atlassian.md`

## Publish steps

1. Attach or paste this file into a Claude **Artifact** request.
2. Ask for **tabs/navigation only** (same structure as module map below).
3. Keep all lesson prose, tables, quiz lines, and Q&A verbatim.

6 tabs — Parts 3–5 = boards, workflow, suite

---

## Jira & Atlassian teamwork (`jira-atlassian`)

Issues, Scrum boards, sprints, workflows, Confluence and how product teams ship — gen2 intern depth

**Tabs:** 6 tabs — Parts 3–5 = boards, workflow, suite

### Part 1: Start here

- Agile in one page and where Jira fits — `ja-agile`
- Projects, spaces and permissions — `ja-projects`
- Stories, tasks, bugs and epics — `ja-types`
### Part 2: Issues

- Summary, description, acceptance criteria — `ja-fields`
- Create, assign, comment, link issues — `ja-lifecycle`
### Part 3: Boards and sprints

- Scrum board columns and WIP — `ja-board`
- Sprint planning, daily stand-up data — `ja-sprints`
- Backlog order, refinement, estimation intro — `ja-backlog`
### Part 4: Workflow

- Statuses, transitions, Done definition — `ja-workflow`
- Roles, who can move what — `ja-perms`
### Part 5: Atlassian suite

- Confluence pages and docs beside Jira — `ja-confluence`
- Links, email, Slack-style notifications — `ja-integrations`
### Part 6: Practice

- Intern and campus team scenarios — `ja-intern`
- Practice scenarios and Solutions — `ja-practice`

---

## Lessons


---

## [Part 1: Start here] Agile in one page and where Jira fits

If you finished **git** (or any GitHub workflow course), you already ship **commits** and **pull requests**. Agile adds the **why** and **when**: what should we build next, who owns it, and how do we know it is done? **Jira** is the room where Indian product teams and campus squads track that conversation—issues replace endless WhatsApp threads; boards show who is stuck.

## Agile in one page

**Agile** is not a certificate; it is a rhythm: small batches of work, frequent feedback, and adapting the plan when placement season or a fest deadline shifts. **Scrum** (common on campus) uses **sprints** (1–2 week timeboxes), a **product backlog** (ordered wish list), and ceremonies: planning, daily stand-up, review, retrospective. **Kanban** favours continuous flow and WIP limits without fixed sprints—many service teams in Bengaluru use it.

| Term | Plain meaning |
|---|---|
| Backlog | Prioritised list of work not yet done |
| Sprint | Short cycle with a committed slice of backlog |
| Increment | Potentially shippable outcome at sprint end |
| Definition of Done | Team agreement: “finished” means tested, reviewed, deployed |

Jira does not replace stand-ups; it **records** decisions so interns joining mid-sprint read history instead of guessing.

## Where Jira sits

**Atlassian Jira** is **SaaS issue tracking**: every story, bug, and task gets an ID (`PROJ-42`), fields (summary, assignee, status), and a **workflow** (To Do → In Progress → Done). It links to **Confluence** for specs and to **Bitbucket/GitHub** via commit messages. Your code lives in git; Jira answers “which ticket does this fix?”

## Under the hood (for vivas)

Jira stores **issues** in a **project**; **boards** are views filtered by sprint or status. **Workflows** are state machines: only certain roles may move a bug from *In QA* to *Done*. Permissions are separate from git—merge rights on GitHub ≠ permission to close a production bug in Jira.

Indian capstone analogy: the backlog is your **viva topics list**; the sprint is **this week’s chapter**; Jira is the shared register the guide and team both trust.

```bash
# nocheck
# Typical commit message tie-in (team convention, not Jira magic)
git commit -m "PROJ-42: fix OTP timeout on login screen"
```

> warn: **Jira is not a chat app.** Long debates belong in comments or Confluence; if status says Done but code is not merged, you have process debt—not a tool problem.

> tip: After **git**, practise saying “issue key” aloud (`JA-101`). Interviewers map it to **traceability** from requirement → code → release.
## How it works

Jira persists **issues** in a database with project key, type, workflow state, and field schema. Boards query that data; changing status fires **validators** and **post-functions** (notifications, field updates). Agile ceremonies read the same index—stand-up walks the board filter, not a separate spreadsheet.

## When to use / when not

| Situation | Jira helps | Jira hurts |
|---|---|---|
| 5+ people shipping software | Single backlog truth | 50 fields nobody fills |
| Sprint with demo deadline | Sprint board + burndown | Waterfall gates labelled “Sprint 47” |
| Solo homework | Lightweight todo may suffice | Mandatory enterprise Jira for one file |

## Interview angle

Open with: “We use Jira for backlog and sprint tracking; git for version control.” Mention **one ceremony** you actually attended and **one field** you updated (assignee, story points). Freshers who describe a real campus project beat those who recite Scrum Guide chapter titles.

?? Jira’s primary job in a dev team? | Replace git | Track and prioritise work items* | Compile Java | Issue tracking complements source control.
?? A sprint is best described as? | Forever backlog | Timeboxed delivery cycle* | Only for managers | Fixed period with committed work.
?? Commit message with issue key mainly helps? | SEO | Link code change to tracked work* | Billing | Traceability for review and release notes.

Q: How is Agile different from “we use Jira”?
A: Agile is **values and rhythm** (feedback, small batches). Jira is **software** that supports Scrum/Kanban. Teams can misuse Jira with waterfall gates; process design matters.
T: Foundations

---

## [Part 1: Start here] Projects, spaces and permissions

Before you create your first story, you need a **container**. In **Jira Cloud**, work lives in **projects** (team backlogs for software delivery). In **Confluence**, the parallel container is often called a **space** (documentation). Indian startups usually give interns access to **one project** plus a read-only Confluence space—knowing the boundary saves you from posting fest notes in the production roadmap.

## Projects in Jira

A **project** owns issue keys, workflows, boards, and components. **Company-managed** projects let admins customise workflows deeply; **team-managed** projects suit small squads with lighter admin. Your college lab might spin up `CAPSTONE-2025` with Scrum template: backlog, board, and sprint features appear on day one.

| Artifact | What it groups |
|---|---|
| Jira project | Issues, boards, versions/releases |
| Confluence space | Pages, meeting notes, PRDs |
| Atlassian site | Billing, org-wide users, SSO |

**Issue key prefix** comes from the project (`CAP-`, `MOB-`). Changing it later is painful—pick a short, memorable code at creation.

## Permissions (first pass)

**Roles** bundle abilities: browse project, create issues, transition workflow, administer. **Scheme** links roles to people and groups. You might **create** tasks but not **delete** them; only leads **move to Done** on production bugs. This mirrors git: you can push to a feature branch without admin on the org.

Guests and **external collaborators** are common in vendor–college partnerships—never assume every viewer can edit sprint scope.

**Archived** projects stay readable for portfolios but should not receive new issues—spin `CAPSTONE-2026` instead of polluting last year’s keys.

## Spaces beside projects

Product teams store **requirements in Confluence** and **execution in Jira**. A page titled “Login v2 PRD” links to epic `MOB-100` and child stories. Search across both from Atlassian’s bar once your account is on the same **site** (e.g. `yourcollege.atlassian.net`).

```bash
# nocheck
# No CLI required for basics — bookmark pattern:
# https://<site>.atlassian.net/jira/software/projects/<KEY>/boards/<id>
```

> warn: **Do not request Project Admin** to “fix a typo” in someone else’s ticket—you can break workflows for fifty users. Ask a lead or use comment @mention.

> tip: Screenshot your project **Settings → Details** (key, type, lead) for placement portfolio: proves you know **where** work is scoped, not only how to drag cards.
## How it works

A **project** owns issue key prefix (`SKILL` → `SKILL-12`), permission scheme, and workflow. **Company-managed** vs **team-managed** projects differ in admin flexibility—campus instances often use team-managed for student clubs. Components and versions slice reporting without duplicating projects.

## When to use / when not

| Situation | One project | Multiple projects |
|---|---|---|
| Single capstone app | Yes | — |
| Unrelated fest + thesis | — | Split keys for clarity |
| Shared admin churn | Template project | Ad-hoc project per WhatsApp group |

## Interview angle

Say: “I worked in project **X** with Scrum board; I had **developer** role—create/edit own issues, transition on board.” If asked about Confluence: “Specs in **space Y**, linked from epic description.”

?? Issue key prefix (e.g. MOB-12) comes from? | Random UUID | Jira project configuration* | Git branch | Project defines the prefix.
?? Confluence space vs Jira project? | Same thing | Docs vs tracked delivery work* | Only for HR | Complementary containers.
?? Safer than sharing admin for a small fix? | Delete project | Comment and ask lead to transition* | Change workflow | Least disruptive escalation.

Q: Why separate Jira project from Confluence space?
A: **Different lifecycles**: issues change status daily; pages version slowly as references. Linking keeps **single source of truth** for specs without cluttering the board.
T: Setup

---

## [Part 1: Start here] Stories, tasks, bugs and epics

Every card on a board has a **type**. Mixing them up is how campus teams end up with a 40-point “task” that was really a semester epic. Issue types encode **intent**: user value (story), engineering chore (task), defect (bug), or large initiative (epic). Jira templates ship defaults; your company may add **Spike** or **Sub-task**—read the legend before sprint planning.

## The core four

**Epic** groups many stories under one theme (“Payments v1”, “Campus map module”). Epics span multiple sprints; they rarely sit in Done after one week.

**Story** (user story) describes behaviour from a user’s view: “As a student, I can reset password via OTP.” Stories earn **story points** or hours in Indian teams that estimate.

**Task** is often internal: “Upgrade Flutter SDK”, “Rotate API keys”—may lack user-facing wording.

**Bug** tracks broken behaviour vs expected; severity and environment fields matter for triage.

| Type | Typical size | Board column |
|---|---|---|
| Epic | Weeks | Often on roadmap, not daily WIP |
| Story | Fits one sprint | To Do → In Progress |
| Task | Hours to few days | Same |
| Bug | Variable | May jump queue |

**Sub-tasks** split one parent issue (usually story/task) into assignable slices—design, API, UI—without inventing three unrelated keys.

## Hierarchy on campus projects

Capstone pattern: one **epic per module**; **stories** per screen or API; **sub-tasks** per teammate. Bugs filed against the story or standalone if found in QA. Product owner prioritises **stories and bugs**; tech lead may own **tasks** under the epic.

## Configuration reality

Admins map types to **workflows** and **screens** (which fields appear). A bug might require **Steps to reproduce**; a story might require **Acceptance criteria**—next lessons cover fields. Saying “we only use tasks” in an interview signals immature process unless the team truly runs Kanban chores only.

> warn: **Do not create an epic for every ticket**—epics lose meaning and burndown charts lie. Reserve epics for outcomes stakeholders name in reviews.

> tip: In vivas, contrast **story** (value) vs **task** (implementation). Link one story to a **git PR** you opened—that closes the loop interviewers want.
## How it works

Issue types map to **screens** (which fields appear) and **workflows** (which transitions allowed). Epic → Story → Task → Sub-task hierarchy rolls up progress on some boards; bugs may skip story points. Admins configure; developers experience type as “which buttons I can click.”

## When to use / when not

| Situation | Use | Avoid |
|---|---|---|
| User-facing feature | Story | 40 Tasks with no parent |
| Production defect | Bug with repro steps | Story titled “bug” without severity |
| Research spike | Task or Spike type if exists | Epic for one afternoon investigation |

## Interview angle

Narrate: “We broke the alumni portal into **epic** Authentication; my **story** was OTP login; I had **sub-tasks** for UI and API.” Mention one **bug** you reproduced with steps.

?? Which issue type best groups multi-sprint initiative? | Sub-task | Epic* | Bug | Epics span multiple sprints.
?? User-facing behaviour usually tracked as? | Task only | Story* | Epic only | Stories express user value.
?? Sub-tasks mainly help? | Replace epics | Split one parent into assignable pieces* | Delete backlog | Finer ownership without orphan keys.

Q: Story vs task in one sentence?
A: A **story** answers what the user gains; a **task** is work the team does, sometimes without a user narrative. Many teams still use tasks for pure engineering work.
T: Issue types

---

## [Part 2: Issues] Summary, description, acceptance criteria

A Jira issue is only as good as its **fields**. Interviewers and QA engineers read **summary** in notifications, **description** for context, and **acceptance criteria** to decide Done. Weak summaries (“fix bug”) waste stand-up time; missing criteria cause “it works on my laptop” disputes during campus demos.

## Summary and description

**Summary** is the one-line title—searchable, appears in Slack and email digests. Write **verb + object + context**: “Login: show Hindi error when OTP expires.”

**Description** holds details: user persona, links to Figma, API contract snippet, out-of-scope notes. Use headings and bullets; paste Confluence links instead of duplicating ten pages.

| Field | Audience | Good habit |
|---|---|---|
| Summary | Everyone glancing at board | Specific, under ~80 characters if possible |
| Description | Implementer + reviewer | Links, constraints, screenshots |
| Labels/components | Filters and reporting | `mobile`, `backend`, `fest-2025` |

**Assignee** owns delivery now; **reporter** filed it. **Priority** and **severity** (on bugs) guide triage—not substitutes for backlog order.

## Acceptance criteria

**Acceptance criteria** (AC) are testable conditions for stories: “Given valid OTP, user reaches home within 3s on 4G.” Many teams use **Given/When/Then** or a bullet checklist. AC belongs in the issue or linked test case—not only in verbal stand-up.

For bugs, swap AC for **expected vs actual** and **steps to reproduce**. One numbered path beats a paragraph of rage.

## Custom and system fields

**Story points** sit on stories for estimation; **Sprint** field ties issues to active sprint; **Fix version** maps to release tags. Admins add **dropdowns** (campus, city) for reporting—do not fight required fields; fill them or ask scrum master to fix screen scheme.

**Environment** field on bugs (`staging`, `prod`) prevents arguments about where reproduction failed—fill it before assigning to backend.

```bash
# nocheck
# Smart commit (if admin enabled) — illustrative only
# git commit -m "PROJ-55 #comment Added AC tests for OTP expiry"
```

> warn: **Never paste production passwords or Aadhaar test data** in description—Jira search indexes text; internships have lost offers over ticket leaks.

> tip: Mirror AC as **checkboxes** in description; move them in comments when QA verifies. Interview line: “Done meant all AC green plus code review.”
## How it works

Fields are typed columns in the issue table—text, select, user picker, date. **Required** fields block transitions; **screens** show subsets per issue type. Smart values and automation copy fields on clone; search (JQL) filters on indexed fields like summary and status.

## When to use / when not

| Situation | Rich description + AC | Minimal ticket |
|---|---|---|
| Story for dev + QA | Yes | — |
| Typo in comment text | — | Full bug template |
| Security incident | Structured severity/env | Pasting secrets into description |

## Interview angle

Offer one story you wrote with **three AC bullets** and how QA used them. Mention **traceability**: AC → test → PR → deployment note.

?? Summary field should be? | Empty | Clear one-line title of the work* | Whole essay | Titles appear everywhere notifications go.
?? Acceptance criteria must be? | Vague goals | Testable conditions for done* | Optional for all bugs | Criteria enable objective sign-off.
?? Sensitive prod credentials in Jira? | Fine if private project | Avoid — indexed and widely visible* | Only in summary | Security and compliance risk.

Q: Where do acceptance criteria live if Confluence has the PRD?
A: **Minimum AC on the story** for daily work; link PRD for depth. Board readers should not open five tools to know Done.
T: Fields

---

## [Part 2: Issues] Create, assign, comment, link issues

Daily Jira work is a loop: **create** when discovery finds work, **assign** so someone owns it, **comment** as facts change, **link** when tickets depend on each other. Git records *what changed in code*; Jira records *why and what is blocked*. Campus teams that skip linking duplicate “fix login” three times in one sprint.

## Create and assign

Create from **backlog**, **board**, or **+** in navigation. Pick **type**, write summary, set **reporter** (often you), leave assignee empty until planning—or self-assign for bugs you found in QA.

**Assignee** should match capacity; reassign in comment: “Handing to Priya for API half.” **Watchers** subscribe without owning—useful for tech leads and T&P coordinators on release tickets.

## Comments and @mentions

Comments are the **audit trail**: decisions, test results, links to PRs. `@mention` pings teammates; keep tone factual. Edit sparingly—history matters in postmortems.

Good comment pattern: **observation → action → link** (“Staging 500 on `/login`; reproduced on Android 14; PR #88 open.”).

## Linking issues

**Issue links** express relationships:

| Link | Meaning |
|---|---|
| blocks / is blocked by | Dependency chain |
| relates to | Loose association |
| duplicates | Close loser, keep canonical |
| clones | Template copy |

Link **bug** to **story** when regression traces to feature work. Link **story** to **epic** via parent field (epic link) where configured.

**Web links** attach CI builds, Figma, Grafana—visible on issue sidebar.

## Attachments and transitions

Screenshots and logs belong on the ticket, not only WhatsApp. Moving status (**transition**) may require fields—e.g. resolution on Done. Read dialog text before clicking; “Won’t Fix” needs reason for metrics.

## Clone and templates

**Clone** issue when opening repetitive chores (monthly dependency bump)—edit summary, reset sprint. Some projects offer **templates** with prefilled AC for “standard API endpoint”—saves refinement time if lead maintains them.

**Bulk change** (same component on ten bugs) is lead territory—interns should not mass-edit without pair review; mistakes scale badly.

> warn: **Do not transition to Done** without team Definition of Done—merged code, tests, deploy note. False Done destroys burndown trust.

> tip: Paste **PR URL** in comment and smart-link if Git integration exists—reviewers jump from Jira to GitHub in one click.
## How it works

Lifecycle = **workflow states** plus who may fire **transitions**. Moving to *In Progress* often sets assignee and starts SLA timers; *Done* may require resolution and linked PR. Automation rules listen for events (“issue transitioned”) and post to Slack or update fields.

## When to use / when not

| Situation | Honour workflow | Shortcut |
|---|---|---|
| Team with QA gate | Wait for QA transition | Mark Done before merge |
| Solo practice project | Simple To Do → Done | Fake five statuses nobody uses |
| Audit / internship | Comment why you moved state | Bulk drag without reading |

## Interview angle

Describe creating a **bug** with steps, linking it **blocks** release story, and closing after verify comment. Shows you understand **coordination**, not just dragging cards.

?? blocks link used when? | Random tagging | One issue must finish before another* | Duplicate titles | Dependencies between tickets.
?? Best use of comments? | Memes only | Timestamped decisions and evidence* | Delete daily | Audit trail for team and releases.
?? Done transition without merge is? | Ideal | Process smell — Definition of Done violated* | Required | Status should match reality.

Q: Why link issues instead of one mega-ticket?
A: **Smaller scope** enables parallel work, clearer ownership, and accurate metrics. Links preserve dependencies without unreadable descriptions.
T: Daily use

---

## [Part 3: Boards and sprints] Scrum board columns and WIP

The **Scrum board** is the visual face of Jira: columns map **workflow statuses**, cards are issues in the **active sprint**. Indian product offices tune columns beyond To Do / Doing / Done—*In Review*, *QA*, *Blocked*—so stand-ups expose bottlenecks without opening twenty tabs.

## Columns and status

Each column binds one or more **statuses**. Dragging a card **transitions** workflow—permissions may block illegal moves. **Board settings** (for leads) control which columns appear; developers still need to know what each column *means* for Done.

| Column (example) | Team meaning |
|---|---|
| To Do | Committed, not started |
| In Progress | Active development |
| In Review | PR open, awaiting review |
| QA / Test | On staging, tester owns |
| Done | Meets Definition of Done |

**Swimlanes** (by assignee, epic, priority) help capstone teams see who is overloaded before the guide asks awkward questions.

## WIP limits

**Work In Progress (WIP) limit** caps cards per column—classic Kanban hygiene on Scrum boards. If review column max is three and you are fourth, **finish reviews** before starting new code. WIP fights multitasking that slows internships.

Soft culture: saying “I will pull after QA clears” beats hiding work in personal branches while the board shows idle.

## Board vs backlog view

**Backlog** orders future work; **board** shows sprint commitment. Refinement happens in backlog; daily stand-up scans **board** left-to-right: anything stuck in QA, anyone blocked?

**Quick filters** (`only my issues`, `bugs`) keep stand-up under fifteen minutes—T&P mentors notice teams that ramble.

## Remote and hybrid stand-ups

Video calls from hostel rooms still use **same board**: share screen on *active sprint*, walk columns left to right. Async teams leave blockers in comments before 10 a.m. so scrum master aggregates—board stays single source.

**Card colour** by issue type (bug red) helps leads spot quality debt at a glance—enable in board card layout if admin allows.

```bash
# nocheck
# Stand-up prompt (team doc, not Jira command)
# For each card in In Progress: yesterday / today / blockers
```

> warn: **Columns are not vanity.** If Done includes untested cards, coaches disable trust in metrics—fix process before adding neon stickers.

> tip: Screenshot board mid-sprint for portfolio: shows **WIP**, **review column**, and realistic flow—not a fake all-Done demo.
## How it works

Scrum board columns map to **status categories** (To Do, In Progress, Done). The **active sprint** is a timebox filter; issues not in sprint sit on backlog. WIP limits (if configured) block dragging when column is full—Kanban sibling boards use continuous flow instead of sprint commitment.

## When to use / when not

| Situation | Scrum board | Kanban board |
|---|---|---|
| Fixed college demo date | Sprint commit | — |
| Support ticket queue | — | Flow by priority |
| Mixed without training | Pick one; document | Both on same team silently |

## Interview angle

Explain your team’s **column map** and one time **WIP** forced pairing on reviews. Tie to **flow efficiency**—faster feedback, fewer half-done stories.

?? Dragging card on Scrum board usually? | Deletes issue | Triggers workflow transition* | Creates epic | UI reflects status change.
?? WIP limit primary goal? | More cards | Reduce multitasking and bottlenecks* | Hide bugs | Limits improve flow.
?? Stand-up typically scans? | Only epics | Active sprint board* | Confluence only | Board shows current commitments.

Q: Extra column “In Review” — why bother?
A: Separates **coding** from **merge readiness**; makes review bottleneck visible. Without it, “In Progress” hides idle PRs.
T: Boards

---

## [Part 3: Boards and sprints] Sprint planning, daily stand-up data

**Sprints** timebox delivery. **Sprint planning** picks what fits; **daily stand-up** inspects progress; **review** and **retrospective** close the loop. Jira holds the **sprint object**: dates, goal, committed issues, burndown. Campus squads that skip sprint goal still benefit from a named sprint—“Week 3 fest hardening”—for accountability.

## Planning

Create sprint with **start/end** (often two weeks; one week near exams). **Sprint goal** is one sentence stakeholders remember: “OTP login shippable on staging.”

From backlog, **drag** stories until **capacity** fits—story points or hours from last velocity. Do not overfill because the guide wants “ambition”; under-commit and deliver.

| Ceremony | Jira artefact |
|---|---|
| Planning | Issues added to sprint, estimate set |
| Stand-up | Board columns, blockers in comments |
| Review | Done column, demo build tag |
| Retro | Confluence page; action items as tasks |

**Spillover**: unfinished work returns to backlog or next sprint—note why in retro, not by silent drag at midnight.

## Daily stand-up data

Stand-up is **not** status report to manager—it is coordination. Jira supplies facts: assignee per card, time in status, blocked links. Each person: what moved toward sprint goal, plan today, impediments.

Use **flag** or **impediment** field if enabled; else comment `blocked by MOB-9`. Scrum master updates **sprint report** for stakeholders who skip the call.

## Burndown and velocity

**Burndown chart** plots remaining work vs days—steep drop on last night suggests poor flow. **Velocity** averages completed points over sprints—planning hint, not performance weapon against interns.

## Exam-week compression

Many Indian teams run **one-week sprints** before internal marks. Shrink scope, keep sprint goal honest (“demo path only”), and move stretch goals back to backlog in planning—not on sprint end Sunday panic.

**Sprint report** PDF from Jira helps external guides who do not have seats—export after review, link from Confluence demo page.

> warn: **Never re-estimate finished work** to make charts pretty—metrics gaslighting erodes team trust and fails audits.

> tip: Link sprint goal in Jira **sprint description**; paste same line in stand-up doc. Interviewers love one coherent goal tied to three ticket keys.
## How it works

Starting a sprint **locks** the sprint goal and issue set for reporting; completing moves unfinished issues per team rule (roll or backlog). Velocity sums story points **completed**—not started. Burndown charts plot remaining work vs days left using issue updates and estimates.

## When to use / when not

| Situation | 1–2 week sprint | No sprints |
|---|---|---|
| Capstone with weekly guide review | Yes | — |
| Pure maintenance queue | — | Kanban |
| Exam week | Short sprint or freeze | Overcommit “hero” points |

## Interview angle

State sprint length, one **goal**, how you used **points**, and what you did when blocked. Mention **retro action** filed as Jira task—that shows maturity.

If asked about cancelled sprint: rare; document reason in sprint comment and return issues to backlog with rank preserved.

?? Sprint planning mainly decides? | Yearly roadmap | What team commits for this timebox* | HR ratings | Scope for current sprint.
?? Stand-up best focused on? | Individual blame | Progress toward sprint goal and blocks* | Only epics | Coordination not surveillance.
?? Burndown chart shows? | Git commits count | Remaining work over sprint days* | Salary | Work remaining trend.

Q: Unfinished story at sprint end — what happens?
A: **Negotiate** with product: split, carry over, or de-scope. Record decision; do not silently mark Done. Transparency beats demo theatre.
T: Sprints

---

## [Part 3: Boards and sprints] Backlog order, refinement, estimation intro

The **product backlog** is ordered work waiting for a sprint. **Refinement** (grooming) sharpens top items so planning is fast. **Estimation** expresses uncertainty—not a dare. Jira backlog view is where product owners drag priority; interns learn early that “urgent” WhatsApp does not auto-jump the queue unless someone reorders with intent.

## Ordering and priority

**Rank** matters more than arbitrary **Priority** dropdown (High/Medium/Low). Top items should be **ready**: clear summary, AC, dependencies linked. Lower items stay vague until they rise.

Indian fest apps often order by **risk first**: payment integration before mascot animation—refinement session documents that call.

| Signal | Backlog effect |
|---|---|
| User impact | Rises when demo date nears |
| Technical risk | Spike story may precede feature |
| Dependency | Blocked items flagged, not top-ranked |

**Epic** view groups stories for roadmap conversations without committing all to one sprint.

## Refinement rhythm

Weekly 30–60 minutes: clarify AC, split oversize stories, delete duplicates, attach designs. **Definition of Ready** might require AC and estimate before sprint pull.

Split story when **> half sprint capacity** or multiple testers needed in parallel. Create **spike** task when unknown exceeds two days—“research Razorpay webhook retries.”

## Estimation intro

**Story points** (Fibonacci: 1, 2, 3, 5, 8) measure **relative effort**, not hours—team calibration matters. **Planning poker** avoids anchoring; discuss divergence.

Hours work for fixed intern schedules; still avoid precision theatre (“37.5 hours”). Re-estimate only **before** sprint start when new facts appear.

## Stakeholder requests without chaos

When training and placement cell adds “urgent brochure link” mid-semester, product owner **inserts** it in rank with visible trade-off (“defer analytics story”). Jira comment documents decision—prevents quiet resentment in retro.

Use **components** (`web`, `android`) in backlog filters so mobile interns do not drown in unrelated backend spikes during planning.

```bash
# nocheck
# Team convention example — not universal Jira syntax
# "8-point story ≈ pair for most of sprint" — document locally
```

> warn: **Points are not KPIs for HR.** Misusing them to rank interns teaches gaming, not delivery.

> tip: Export top ten backlog lines before viva—explain **why order 1 beats order 5** in business terms.
## How it works

Backlog ordering is **stack rank**—top item should ship next if capacity allows. **Grooming** refines estimates, splits epics, and clarifies AC before planning. JQL saved filters power backlog views; drag-and-drop updates rank field when enabled.

## When to use / when not

| Situation | Groom weekly | Skip grooming |
|---|---|---|
| Team >3 with PM | Yes | — |
| Thrash every stand-up | — | Re-prioritise entire backlog daily |
| Intern first week | Read top 5 items | Rewrite backlog alone |

## Interview angle

Describe one **refinement** where you split a story after discovering API gap. Show you respect **backlog order** over loud stakeholders.

?? Backlog ordering primarily driven by? | Alphabetical keys | Product value and readiness* | Random | Rank reflects deliberate priority.
?? Refinement prepares items by? | Closing all epics | Clarifying AC and size before sprint* | Deleting sprints | Ready work plans faster.
?? Story points measure? | Hours exactly | Relative team effort* | Lines of code | Relative scale, not clock time.

Q: Difference between priority field and backlog rank?
A: **Rank** is explicit order in backlog; **priority** is a label. Teams can mark many items High—only rank decides what ships next. If top items are not refinement-ready, postpone planning rather than pull vague cards.
T: Backlog

---

## [Part 4: Workflow] Statuses, transitions, Done definition

**Workflow** is the rules engine behind board columns: **statuses** are states; **transitions** are allowed moves; **conditions** gate who/when. **Definition of Done (DoD)** is team policy for the *Done* status—not Jira’s factory default. Placement panels ask how you prevented “green board, red production” on internship projects.

## Statuses and transitions

Statuses like *Open*, *In Progress*, *In QA*, *Done* form a directed graph. Admins draw transitions with **validators** (resolution required?) and **post-functions** (auto-assign to QA pool).

| Element | Role |
|---|---|
| Status | Where issue lives now |
| Transition | Button or drag mapping |
| Screen | Fields shown on transition |
| Resolution | Why closed (Fixed, Won’t Fix) |

Illegal transitions fail silently or with error—interns learn by trying to skip QA. **Reopen** transition exists for escaped defects.

## Definition of Done

DoD is a **checklist agreement**: code reviewed, tests pass, docs updated, deployed to staging, AC verified. Post on Confluence; mirror summary in project readme. Jira **Done** should mean DoD met—not “I pushed to feature branch.”

Some teams add **status Done (Staging)** vs **Done (Prod)** for release trains—know your project’s map.

## Campus example

Capstone team maps *In Progress* → *PR Open* → *Merged* → *Demo OK* before *Done*. Skipping *Demo OK* caused viva embarrassment when UI diverged from story AC—workflow change fixed it without blaming Jira.

**Automation** can block Done when open sub-tasks remain—ask admin before building; interns should respect existing guards.

## Workflow vs board

One workflow can serve multiple boards with different column maps. **Bug workflow** may shortcut after hotfix approval. Read **project settings → Workflows** only if you are admin; otherwise ask lead for diagram.

Print workflow diagram for capstone wall (or Confluence)—new teammates onboard in one glance instead of experimental drags.

```bash
# nocheck
# DoD snippet teams paste in transition comment template
# Review OK | CI green | AC checked | Release notes N/A
```

Paste DoD checklist in team Confluence so workflow and written policy stay aligned when leads change after semester break.

> warn: **Won’t Fix** and **Duplicate** resolutions affect reporting—use honestly, with comment, not to avoid debate.

> tip: Memorise your team’s **three transitions you use daily**—interview answer beats reciting entire Atlassian docs.
## How it works

Workflow XML (behind the UI) lists **states**, **transitions**, **conditions** (role, field value), and **validators** (required fields). **Post-functions** assign users or fire webhooks. Scheme is attached per project/issue type—same status name can mean different things across projects if misconfigured.

## When to use / when not

| Situation | Custom workflow | Out-of-box |
|---|---|---|
| QA + staging gates | Add *In QA* | Three-state for hackathon |
| Compliance sign-off | Extra approval transition | Student team over-engineering |
| Interview explanation | Draw states on whiteboard | Memorise admin screen clicks only |

## Interview angle

Recite DoD bullets you lived by and one **transition** that required QA sign-off. Connect to **quality gate** thinking from software engineering courses.

?? Workflow transition represents? | Delete issue | Allowed move between statuses* | New project | State change with rules.
?? Definition of Done is? | Jira default | Team agreement for finished work* | Sprint length | Policy before marking complete.
?? Resolution field matters when? | Creating epic | Closing issue with reason* | Writing summary | Explains how/why work ended.

Q: Status Done but production broken — what failed?
A: **DoD or transition enforcement**, or bypass by admin. Fix process and add QA column or automation check—not blame tool. Retro should capture one concrete guardrail change, filed as a Jira task.
T: Workflow

---

## [Part 4: Workflow] Roles, who can move what

Jira **permissions** decide who browses, creates, edits, transitions, and administers. Workflow **conditions** can require **role** or **group** for specific transitions—e.g. only QA moves *In Test* → *Done*. This lesson is sketch-level for interns: enough to avoid privilege escalation and to answer “who can close a prod bug?”

## Roles and schemes

Common **project roles**: Administrators, Developers, Users, sometimes custom **QA**, **Product**. **Permission scheme** assigns abilities per role at project level.

| Permission (examples) | Typical holder |
|---|---|
| Browse project | Whole team |
| Create issues | Dev, QA, PO |
| Transition issues | Dev + QA (varies) |
| Administer project | Tech lead only |

**Application admin** sits above projects—can break every board; not granted to interns.

## Who can move what

Transitions attach **conditions**: “Only members of jira-qa group” or “Assignee only.” **Validators** ensure fields filled before move. Result: developer cannot self-mark production bug Done without QA even if they have generic transition right elsewhere.

**Issue security levels** restrict sensitive tickets (security findings) to subset of users—common in fintech Bangalore teams.

## Org vs project

**Atlassian Cloud** org admins manage SSO, domains, billing. **Project lead** manages versions and components, not company wallet. Request access via IT ticket, not sharing passwords.

Contrast **GitHub**: merge permission ≠ Jira admin. Align both in onboarding doc.

## Audit and placement narrative

Every transition records **who** moved a card—useful when a guide asks whether interns touched production bugs. Saying “I could not close it; I @mentioned QA” shows maturity. Admins export permission schemes before restructuring capstone teams after semester rollover.

**Group** membership (`jira-dev-interns-2025`) is how colleges bulk-add batches—leave the group when the internship ends so old students do not browse next year’s backlog.

> warn: **Never use shared intern account** “team@college” — audit trails fail and permissions become meaningless in investigations. Individual seats are free on many academic Atlassian plans—ask IT.

> tip: If transition blocked, read error dialog—it often names **missing role** or **required field**. Faster than Slack panic.

Request access with **project key** and **reason** in IT ticket—admins process hundreds of fresher joins each July; vague “need Jira” emails bounce.
## How it works

Permission schemes grant **Browse**, **Edit**, **Transition**, **Admin** per project role. Issue security levels can hide bugs from external reporters. Jira permissions ≠ Git—merging code does not auto-close issues unless automation links them.

## When to use / when not

| Situation | Least privilege | Everyone admin |
|---|---|---|
| Production project | Role per function | — |
| Campus sandbox | Relaxed for learning | — |
| Shared intern login | — | One account for whole batch |

## Interview angle

Answer: “I could transition through dev columns; **QA owned** final Done on bugs.” Mention **least privilege** parallel to cloud IAM courses—minimum rights to deliver.

?? Transition blocked message often indicates? | Internet down | Missing role, field, or condition* | Wrong git branch | Workflow guards.
?? Project Admin should usually be? | Every intern | Tech lead or designated maintainer* | Anonymous | Centralised workflow safety.
?? Shared login for whole team is bad because? | Slower UI | No individual audit trail* | More colours | Accountability and security suffer.

Q: Developer can merge PR but cannot close Jira ticket — normal?
A: Yes when **QA or PO** must verify. Separation enforces DoD; permissions implement policy. Ask for role change only after repeated legitimate need—not for one shortcut.
T: Permissions

---

## [Part 5: Atlassian suite] Confluence pages and docs beside Jira

**Confluence** is Atlassian’s wiki: long-form docs, retros, onboarding, API specs. **Jira** is execution. Indian product teams live in both—stand-up in Jira, architecture in Confluence. Placement stories improve when you say “I updated the runbook page after we changed OTP flow.”

## Pages and structure

**Spaces** hold **pages** in a tree: home, decision log, meeting notes. **Templates** seed retro, PRD, how-to. Version history beats emailing `final_v7_REALLY_FINAL.docx`.

| Content type | Better home |
|---|---|
| Sprint retro notes | Confluence |
| Single bug fix | Jira issue |
| System architecture | Confluence + diagram |
| Acceptance tests list | Jira AC + link to Confluence detail |

**@mention** people on pages; comments thread like docs review.

## Linking Jira and Confluence

From Jira issue: **link** Confluence page or embed with smart link. From Confluence: **Jira macro** lists issues filtered by epic or sprint—living dashboard for managers.

**Single source of truth**: PRD in Confluence; stories link upward; do not paste fifty-page spec into description.

## Macros and search

Macros show **TOC**, **info panels**, **code blocks**, **status badges**. Cross-space search finds “Razorpay” across fest and alumni spaces—if permissions allow.

Mobile Confluence app helps interns read runbooks on staging night; edits still need laptop for complex tables.

## Campus habits that scale

Treat Confluence like the **lab record** your external guide expects: date the decision, name the owner, link the Jira epic. When placement interviewers ask “how did you document API changes,” pointing to a page beats claiming “we discussed in class.” Export to PDF only for viva submission—living wiki stays canonical.

**Labels** on pages (`api`, `onboarding`) speed search when fifteen batches reuse one college Atlassian site—mirror labels you use in Jira where it helps reporting. Pin the sprint demo agenda page to space shortcut so stand-up never hunts URL. Review page permissions when guests join demo day.

> warn: **Do not store secrets** in Confluence either—API keys in a “private” page still leak via export and overly broad space permissions.

> tip: Create personal **“Week 1 onboarding”** page copy in campus labs—interview artifact showing documentation habit.
## How it works

Confluence stores **pages** in spaces with version history; macros embed Jira issue lists and charts. Linking `PROJ-1` on a page creates traceability from spec to ticket. Search indexes body text—same secret-leak rules as Jira apply.

## When to use / when not

| Situation | Confluence PRD + Jira stories | One giant Jira description |
|---|---|---|
| Multi-page spec | Yes | — |
| Single bug fix | — | Jira only |
| Fast-changing hackathon | Short page or README in git | 30-page Confluence nobody updates |

## Interview angle

Describe one **PRD page** you read and the **Jira epic** it spawned. Mention **retro actions** tracked as Jira tasks linked from retro page.

?? Long-lived architecture doc belongs in? | Random Jira comment | Confluence page* | Email thread | Wikis version and structure docs.
?? Jira macro on Confluence page can? | Replace git | Display filtered issue lists* | Pay invoices | Embeds live Jira data.
?? PRD should link to execution via? | Duplicate full text in every bug | Epic/story links to Confluence* | Only verbal | One spec, many tracked issues.

Q: When would you keep detail only in Jira?
A: **Ticket-specific** evidence—steps, logs, PR links. Shared knowledge still belongs in Confluence for discoverability. Page owners should review quarterly so docs do not contradict the board.
T: Confluence

---

## [Part 5: Atlassian suite] Links, email, Slack-style notifications

Jira rarely works alone. **Integrations** push updates to **email**, **Slack** or **Microsoft Teams**, **development tools**, and campus **CI**. Goal: right person sees **issue key, summary, change** without living inside Atlassian tabs—while avoiding notification fatigue during hackathon weekends.

## Development links

Connect **Bitbucket**, **GitHub**, or **GitLab**: PR titles with `PROJ-123` **smart-link**; branches show on development panel. **Build status** from Jenkins or GitHub Actions can gate transitions when admins configure **dev status** checks.

Commit discipline from **git** course pays off here—without keys, automation is blind.

## Email and chat notifications

**Watch** issue or **@mention** triggers email. Project **notification scheme** maps events (assigned, commented, transitioned) to roles. Slack apps post channel messages: “MOB-44 moved to In Review”—configure filters so `#general` is not spammed.

| Channel | Best for |
|---|---|
| Email | Formal audit, external partners |
| Slack/Teams | Fast dev coordination |
| Mobile push | On-call for sev-1 bugs |

Mute judiciously; subscribe to **your** sprint, not entire company.

## Webhooks and automation (awareness)

Admins use **Automation** rules: “When bug priority = Highest, page on-call.” **Webhooks** send JSON to internal tools—interns should know they exist, not build day one.

Indian startup reality: **WhatsApp** still happens—good teams paste Jira link back into chat to preserve traceability.

## CI and release comments

When pipeline turns green, comment **build number** and staging URL on the issue. Release managers filter `fixVersion = 2.1` without chasing individuals. Fest deployments benefit from the same habit—even if “production” is a professor’s laptop on hotspot.

**Bitbucket** smart commits can comment and transition—only use if your lead enabled them; wrong syntax spams the ticket.

```bash
# nocheck
# PR title convention — integrates with many tools
# PROJ-77 Add retry on payment webhook timeout
```

> warn: **Do not hook personal Slack to production project** without manager approval—leaks and noise violate policy.

> tip: In interviews, cite **one notification you relied on** (assigned bug) and **one you turned off** (all-company epic updates)—shows judgement.

**Microsoft Teams** equivalents mirror Slack—same discipline: channel per project, not per meme thread. Mute `@channel` bots during end-sem exams; re-enable when you join sprint as assignee.
## How it works

Integrations use **webhooks**, OAuth apps, or forge apps to react to Jira events. Smart commits parse messages like `PROJ-1 #comment` when admin enables Bitbucket/Git connector. Slack notifications batch issue updates—noise grows if every comment pings channel.

## When to use / when not

| Situation | Integrate | Manual |
|---|---|---|
| Team on Slack + GitHub | Issue key in commit | Paste links in WhatsApp |
| College without admin rights | Ask mentor to enable | Expect smart commits without setup |
| Security review | Scoped bot token | Personal PAT in CI logs |

## Interview angle

Explain traceability chain: **Jira issue → branch/PR → CI → deploy comment**. Mention reducing noise via **watch** only on active sprint.

?? Issue key in PR title helps? | Marketing | Dev panel linking and automation* | Licensing | Tools parse keys for linkage.
?? Notification scheme controls? | Git merge rules | Who gets email/alerts per event* | Story points | Event-to-audience mapping.
?? WhatsApp alone for bug reports risks? | Faster fixes | Lost audit trail — prefer Jira link* | Better SEO | Traceability and metrics suffer.

Q: Too many Jira emails — first step?
A: Adjust **personal notification settings** and **watches**; ask admin about scheme only if role-wide spam. Do not disable all project mail without lead input. Prefer digest mode during exams if your site offers it.
T: Integrations

---

## [Part 6: Practice] Intern and campus team scenarios

These scenarios mirror **first-month internship** and **final-year capstone** Jira use—not fantasy enterprise transformation. Read each, sketch what you would **create, assign, link, and transition**. Timebox five minutes per scenario; say answers aloud for placement mocks.

## Scenario 1 — Joining mid-sprint

You join `CAMP-` project Tuesday; sprint ends Friday. Board shows eight cards; two unassigned bugs in To Do. What do you read first, what do you *not* do in hour one?

## Scenario 2 — Fest app crunch

Product owner asks for “small UI tweak” Friday 6 p.m.—new festive banner on home. Backlog is frozen. How do you record work without secretly bypassing sprint?

## Scenario 3 — Duplicate bugs

QA files `CAMP-201` “OTP invalid”; you find `CAMP-188` same root cause. Steps?

## Scenario 4 — Blocked dependency

Your story needs API from teammate’s story still In Review. Stand-up in ten minutes. Jira actions?

## Scenario 5 — Guide wants proof

External guide asks for “what you shipped last two weeks.” Which Jira views or filters help without screenshot fraud?

## Scenario 6 — Confluence drift

PRD says three login methods; Jira story AC lists two. Demo Monday. Where do you fix truth?

## Scenario 7 — Remote intern

You work from Bhubaneswar; team in Pune. Daily stand-up is async on Confluence. How do you update Jira so leads trust your EOD status without spamming?

**Strong moves:** transition only your cards honestly; one EOD comment on active issue with PR link; flag blockers before noon IST.

## Scenario rubric

| Behaviour | Strong signal |
|---|---|
| Read sprint goal + board | Situational awareness |
| Link duplicates, comment evidence | Hygiene |
| Escalate scope via PO, not silent work | Process respect |
| Watch DoD before Done | Quality |

> tip: Pair with a classmate—one plays scrum master, one plays intern—for scenarios 2 and 4.

> warn: Scenarios assuming **admin** fixes are lazy; intern answers use **comment, link, ask lead**.
## How it works

Scenarios rehearse **ticket → branch → PR → transition Done** because internships grade **process literacy** alongside code. Jira state should reflect git reality—automation can close issues from merged PRs when configured, but humans still verify AC.

## When to use / when not

| Situation | Walk through scenario | Wing it |
|---|---|---|
| Day-one orientation | Read assigned issues first | Code without ticket |
| Blocked on API | Comment + flag in Jira | Silent for three days |
| Last day handover | Update status + doc link | Leave “In Progress” forever |

## Interview angle

Pick **one** scenario for a two-minute story: situation, Jira actions, outcome. Better than claiming “we used Agile” without verbs.

For scenario 7, acceptable answer: honest transitions, one consolidated blocker comment, link PR before EOD—no fake In Progress if you were blocked.

?? Mid-sprint join — first read? | Delete backlog | Sprint goal, board, assigned work* | Billing settings | Context before taking tasks.
?? Duplicate bugs should? | Both stay open | Link duplicate; consolidate on one* | Hide one | One canonical ticket.
?? PRD vs story AC conflict? | Ignore PRD | Align in refinement; update story + Confluence* | Only chat | Written single truth before demo.

Q: Fest “tiny” Friday request — ethical Jira path?
A: **New issue** with summary; PO **accepts or defers**; if urgent, **swap** scope with equal capacity—document in comment. No invisible Done cards. Same rule applies when a professor pings you directly—route through backlog.
T: Scenarios

---

## [Part 6: Practice] Practice scenarios and Solutions

Work these without reopening earlier lessons. Each mirrors a **5–10 mark** software project management question or **HR + tech** panel prompt on tools. Time yourself: six minutes per problem forces **issue type + field + transition + link**—not Agile buzzwords. You know **git**; here you must **govern work** in Jira with Indian campus realism.

## Problems

1. **Capstone kickoff:** Create hierarchy for “Alumni job board” module—epic, two stories, one spike. Which gets points?
2. **Bug triage:** Production login 502 on Jio network only. Fields and priority vs backlog rank?
3. **Board design:** Team skips review; bugs escape. Add column/workflow step—justify WIP.
4. **Sprint spill:** 5-point story at 80% Friday; demo Monday. Options in Jira + communication?
5. **Permissions:** Intern transitions bug to Done; policy says QA only. Fix without admin badge?
6. **Confluence:** Write retro with three actions—how appear in Jira next sprint?
7. **Integration:** PR merged without issue key. Repair traceability after fact.
8. **Estimation fight:** Senior says 2 points, you say 8 for same story. Healthy resolution?
9. **Epic misuse:** Twenty “epics” for each button. Restructure to one epic + stories?
10. **Interview tie-in:** Relate Jira Done to git **merge** and **tag**—three checks.

## Scenario rubric (self-marking)

| Skill tested | Look for |
|---|---|
| Issue types | Epic/story/task/bug/spike used correctly |
| Fields | Summary, AC, steps, assignee |
| Workflow | DoD, QA gate, resolutions |
| Links | blocks, duplicate, epic parent |
| Suite | Confluence link, PR key, notification sense |

> tip: Speak answers for **4**, **7**, and **10**—fluency beats silent recognition in T&P rooms.

> warn: Any solution that marks **Done without DoD** earns zero on quality rubric.

## Solutions

1. Epic **Alumni job board**; stories **Post job**, **Search jobs** with AC; spike **Research Elasticsearch vs DB search** (no user points or time-box 2 points). Stories get estimation; spike caps learning.
2. Bug type; summary specific; **steps**, environment, network; **High** severity; PO sets **backlog rank** for sprint pull—not “High” alone skipping queue.
3. Add **In Review** with WIP 2; transition from In Progress requires **PR link** comment; QA column before Done.
4. Comment status; split **done slice** as sub-task Done if shippable demo; else PO **splits story** or moves to next sprint—no fake Done; flag risk on sprint.
5. Reopen if wrongly Done; comment apology; **request QA transition**; learn validator message; never ask for admin for habit bypass.
6. Confluence retro page with action table; each action **Jira task** assigned, added to **next sprint backlog** top.
7. Comment on issue with PR URL; **smart-link** if integration supports manual link development panel; team rule enforced next time.
8. **Planning poker** discussion—compare tasks hidden; split story if scope unclear; agree reference story; SM facilitates not votes.
9. Close/convert micro-epics to **stories** under one epic **Job board UI**; epic count matches stakeholder milestones only.
10. Done means AC met + **PR merged to main** + **release tag or deploy note** on ticket—three independent checks.
## How it works

Practice ties **backlog rank → sprint → board move → AC check** into one narrative employers recognise. Each exercise uses the same issue key vocabulary as the git course (`PROJ-N`) so you describe end-to-end traceability in one breath at T&P interviews.

## When to use / when not

| Situation | Do exercises | Skip |
|---|---|---|
| Before Atlassian-heavy company interview | Full set with timer | Only Agile definitions |
| After git + jira lessons | Yes | Random tool tutorials on YouTube |
| Group capstone | Role-play SM + dev | Everyone admin in sandbox |

## Interview angle

Record 60-second answers for **5** and **10**—permission humility and DoD tying Jira to git appear in most product-company intern loops. Skip rereading solutions until you attempt problems cold.

?? QA-only Done transition enforces? | Faster coding | Quality gate before close* | More emails | Separation of dev verify.
?? Spike story purpose? | User feature | Time-boxed research/risk reduction* | Replace testing | Learning before commitment.
?? Missing issue key in PR fixed by? | Delete PR | Link in comment + team convention going forward* | Close project | Traceability repair and discipline.

Q: Summarise this course in four bullets for revision night.
A: (1) **Agile rhythm** in Jira projects with typed issues and ordered backlog. (2) **Boards, sprints, workflow** with DoD and WIP. (3) **Confluence + integrations** for docs and dev links. (4) **Permissions and honesty** on status—Jira matches reality.
T: Revision
