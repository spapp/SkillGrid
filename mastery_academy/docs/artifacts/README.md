# SkillGrid artifact sources (zero-regeneration publish)

Lesson text is built from `course_src/*.md`. Claude (or you) adds **tabs + layout + diagrams only**.

**Master guide:** [`publish-guide.md`](publish-guide.md) — three artifacts, copy-paste prompts.

## The three main artifacts (your plan)

| # | File | Claude tabs | Briefing + diagrams |
|---|------|-------------|---------------------|
| **1** | [`artifact-01-free-students-12-courses.md`](artifact-01-free-students-12-courses.md) | **12** (one course each) | Lessons only |
| **2** | [`artifact-02-cloud-saas-models.md`](artifact-02-cloud-saas-models.md) | **6** Parts | **Yes** — briefing table + **D1–D6 Mermaid** |
| **3** | [`artifact-03-cloud-computing-aws-gcp-azure.md`](artifact-03-cloud-computing-aws-gcp-azure.md) | **6** Parts | **Yes** — briefing + **D1–D8 Mermaid** |

**Separate publishes:** artifact 2 (SaaS/service models) and artifact 3 (AWS/GCP/Azure) must **not** be merged into one HTML page.

## Optional (Tools & workflow — same concat tool, no extra diagram pack yet)

| File | Tabs | Lessons |
|------|------|--------:|
| [`artifact-04-git.md`](artifact-04-git.md) | 6 | 16 |
| [`artifact-05-jira-atlassian.md`](artifact-05-jira-atlassian.md) | 6 | 14 |
| [`artifact-06-jenkins-ci.md`](artifact-06-jenkins-ci.md) | 6 | 14 |

## Regenerate

```bash
cd flutter/mastery_academy
python3 tool/build_artifact_md.py --artifact free          # artifact 01
python3 tool/build_artifact_md.py --artifact cloud-models    # artifact 02 + briefing + diagrams
python3 tool/build_artifact_md.py --artifact cloud-computing # artifact 03 + briefing + diagrams
python3 tool/build_artifact_md.py --artifact all
```

See [`artifact-roadmap.md`](artifact-roadmap.md).