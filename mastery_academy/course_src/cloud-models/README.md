# Cloud & SaaS models — lesson sources

**Course id:** `cloud-models` · **Group:** Cloud & product · **Free:** yes · **13 lessons**, 6 parts.

## Artifact / export (no rebuild needed)

For a Claude or HTML artifact, concatenate in numeric order:

`010-cloud-start.md` → `130-practice.md`

Each file is self-contained (front matter + body). Do not hand-edit `assets/content/course-cloud-models.json`.

## Build

```bash
python3 tool/build_course.py --course cloud-models
python3 tool/check_samples.py --course cloud-models
```