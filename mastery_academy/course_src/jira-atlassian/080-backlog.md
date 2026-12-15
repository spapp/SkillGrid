---
id: ja-backlog
title: Backlog order, refinement, estimation intro
level: 2
minutes: 14
module: Part 3: Boards and sprints
---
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