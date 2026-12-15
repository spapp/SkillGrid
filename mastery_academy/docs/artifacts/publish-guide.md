# SkillGrid — three Claude artifacts (publish guide)

You publish **three separate** Claude artifacts. Lesson text always comes from local MD; Claude only builds **HTML + tabs + diagrams**.

| # | Local file | Tabs | Diagrams |
|---|------------|------|----------|
| **1** | `artifact-01-free-students-12-courses.md` | **12** (one per school course) | Optional course flowcharts only if already in lesson text |
| **2** | `artifact-02-cloud-saas-models.md` | **6** (Part 1–6) + briefing panel | **Required** — Mermaid in file § Visual diagrams |
| **3** | `artifact-03-cloud-computing-aws-gcp-azure.md` | **6** (Part 1–6) + briefing panel | **Required** — Mermaid in file § Visual diagrams |

Regenerate after edits:

```bash
cd flutter/mastery_academy
python3 tool/build_artifact_md.py --artifact free
python3 tool/build_artifact_md.py --artifact cloud-models
python3 tool/build_artifact_md.py --artifact cloud-computing
```

---

## Artifact 1 — Free for students (12 tabs)

**Source:** `artifact-01-free-students-12-courses.md`

**Claude prompt:**

```text
Single-page HTML artifact for SkillGrid.
- Exactly 12 top-level TABS matching TAB 1 … TAB 12 in the file (one tab per course).
- Do NOT rewrite, shorten, or paraphrase any lesson body, table, ?? quiz line, or Q&A.
- Per tab: course title, subtitle, Part/module list, then lessons in file order.
- Sticky tab bar, readable typography, dark/light, mobile scroll.
- No external CDN fetches for lesson content; use pasted file only.
- Diagrams: only render tables/code already in lessons; do not invent new lesson prose.
```

---

## Artifact 2 — Cloud & SaaS models (IaaS / PaaS / SaaS)

**Source:** `artifact-02-cloud-saas-models.md`  
**Depth:** gen2 (~545 words/lesson median)  
**Audience:** Exams, vivas, placement literacy — **not** every app is SaaS.

**Claude prompt:**

```text
Single-page HTML artifact — SkillGrid "Cloud & SaaS models".
- Briefing: use § Course briefing at top (hero or "Start" tab) — verbatim.
- 6 main TABS = Part 1 … Part 6 from the module map.
- Lesson sections: copy verbatim from ## Lessons (no AI rewrite).
- DIAGRAMS REQUIRED: render every Mermaid block in § Visual diagrams as inline SVG (or canvas) in the matching tab(s) listed per diagram.
- Add a collapsible "Diagram gallery" if helpful; labels D1–D6 must match the file.
- Tables and > warn / > tip callouts styled as cards.
- Mobile-friendly, print-friendly optional CSS.
```

---

## Artifact 3 — Cloud platforms (AWS, GCP, Azure)

**Source:** `artifact-03-cloud-computing-aws-gcp-azure.md`  
**Prerequisite:** Artifact 2 / course `cloud-models`  
**Depth:** gen1 platform detail (18 lessons); diagrams clarify cross-cloud mapping.

**Claude prompt:**

```text
Single-page HTML artifact — SkillGrid "Cloud computing (AWS, GCP, Azure)".
- Briefing: use § Course briefing at top — verbatim.
- 6 TABS = Part 1 … Part 6. Parts 3–5 are AWS, GCP, Azure — use subheadings inside those tabs.
- Lessons: verbatim from ## Lessons only.
- DIAGRAMS REQUIRED: render all Mermaid in § Visual diagrams (D1–D8) in the tabs indicated; include a "Three-cloud map" summary diagram on Part 1 or Briefing.
- Style service names as monospace; compare matrix from lessons stays a table (do not drop rows).
- No rewriting lesson prose; layout + navigation + diagrams only.
```

---

**Do not** merge artifacts 02 and 03 into one page — two publishes, two URLs, two gallery entries.