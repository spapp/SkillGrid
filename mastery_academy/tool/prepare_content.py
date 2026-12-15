#!/usr/bin/env python3
"""Prepare the bundled course content for the Flutter app.

  python3 tool/prepare_content.py --full      everything (private build, for you)
  python3 tool/prepare_content.py --public    store build: drops every lesson and Q&A item that
                                              names an employer's private code or tools
  python3 tool/prepare_content.py --check     fails if assets/content still contains those names

Reads ../../content/build (never edited), writes assets/content/*.json and levels.json.
Levels: 1 beginner, 2 intermediate, 3 advanced. Where a course already carries level data
(lesson.level 1..N) it is mapped onto three tiers; elsewhere the lesson's position in the course
is used (first third, middle third, last third). It is a starting point for review, not a verdict.
"""
import glob
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
APP = os.path.dirname(HERE)
SRC = os.path.normpath(os.path.join(APP, '..', '..', 'content', 'build'))
OUT = os.path.join(APP, 'assets', 'content')

# Employer-specific names. "lumen" needs word boundaries (it is also a unit of light).
FLAGGED = re.compile(
    r'bigbasket|big basket|harmonix|bbinstant|bbdaily|bbnow|snowplow|moengage|nudgecore|bb_flutter|\blumen\b',
    re.I,
)


def flagged(obj) -> bool:
    return bool(FLAGGED.search(json.dumps(obj, ensure_ascii=False)))


def tier_by_ratio(r: float) -> int:
    return 1 if r < 0.3 else 2 if r < 0.7 else 3


def levels_for(course: dict) -> dict:
    lessons = [l for m in course['modules'] for l in m['lessons']]
    raw = [l.get('level', 0) or 0 for l in lessons]
    nonzero = [v for v in raw if v > 0]
    out = {}
    if len(nonzero) * 2 >= len(lessons) and len(set(nonzero)) > 1:
        lo, hi = min(nonzero), max(nonzero)
        for l, v in zip(lessons, raw):
            out[l['id']] = 1 if v == 0 else tier_by_ratio((v - lo) / (hi - lo))
    else:
        n = max(len(lessons), 1)
        for i, l in enumerate(lessons):
            out[l['id']] = 1 if i / n < 1 / 3 else 2 if i / n < 2 / 3 else 3
    return out


def prepare(public: bool) -> None:
    os.makedirs(OUT, exist_ok=True)
    for f in glob.glob(os.path.join(OUT, '*.json')):
        os.remove(f)
    catalog = json.load(open(os.path.join(SRC, 'catalog.json')))
    kept_courses, dropped_report, all_levels = [], {}, {}
    for entry in catalog['courses']:
        path = os.path.join(SRC, f"course-{entry['id']}.json")
        if not os.path.exists(path):
            continue
        course = json.load(open(path))
        dropped = []
        if public:
            for m in course['modules']:
                keep = []
                for l in m['lessons']:
                    if flagged(l):
                        dropped.append(l['id'])
                    else:
                        keep.append(l)
                m['lessons'] = keep
            course['modules'] = [m for m in course['modules'] if m['lessons']]
            qa_before = len(course['questions'])
            course['questions'] = [q for q in course['questions'] if not flagged(q)]
            dropped_qa = qa_before - len(course['questions'])
            course['resources'] = [r for r in course.get('resources', []) if not flagged(r)]
            if dropped or dropped_qa:
                dropped_report[entry['id']] = {'lessons': dropped, 'questions': dropped_qa}
        lessons = [l for m in course['modules'] for l in m['lessons']]
        if not lessons:
            continue
        json.dump(course, open(os.path.join(OUT, f"course-{entry['id']}.json"), 'w'), ensure_ascii=False, separators=(',', ':'))
        entry = dict(entry)
        entry['lessonCount'] = len(lessons)
        entry['questionCount'] = len(course['questions'])
        entry['quizCount'] = sum(len(l.get('quiz', [])) for l in lessons)
        entry['minutes'] = sum(l.get('minutes', 0) for l in lessons)
        if public and flagged(entry):
            entry['note'] = None
        kept_courses.append(entry)
        for lid, lv in levels_for(course).items():
            all_levels[f"{entry['id']}|{lid}"] = lv
    catalog['courses'] = kept_courses
    json.dump(catalog, open(os.path.join(OUT, 'catalog.json'), 'w'), ensure_ascii=False, separators=(',', ':'))
    json.dump(all_levels, open(os.path.join(OUT, 'levels.json'), 'w'), separators=(',', ':'))
    mode = 'PUBLIC' if public else 'FULL'
    counts = {t: sum(1 for v in all_levels.values() if v == t) for t in (1, 2, 3)}
    print(f"{mode}: {len(kept_courses)} courses, {len(all_levels)} lessons; levels beginner/intermediate/advanced = {counts[1]}/{counts[2]}/{counts[3]}")
    if public:
        total = sum(len(v['lessons']) for v in dropped_report.values())
        print(f"dropped {total} lessons and {sum(v['questions'] for v in dropped_report.values())} Q&A items from {len(dropped_report)} courses")
        for cid, v in dropped_report.items():
            print(f"  {cid}: {len(v['lessons'])} lessons, {v['questions']} questions")
        json.dump(dropped_report, open(os.path.join(HERE, 'dropped_for_public.json'), 'w'), indent=1)


def check() -> int:
    bad = []
    for f in sorted(glob.glob(os.path.join(OUT, 'course-*.json'))):
        c = json.load(open(f))
        n = sum(1 for m in c['modules'] for l in m['lessons'] if flagged(l))
        n += sum(1 for q in c['questions'] if flagged(q))
        if n:
            bad.append((os.path.basename(f), n))
    if flagged(json.load(open(os.path.join(OUT, 'catalog.json')))):
        bad.append(('catalog.json', 1))
    if bad:
        print('NOT SAFE for a public build. Employer names found in:')
        for name, n in bad:
            print(f'  {name}: {n} items')
        print('Run: python3 tool/prepare_content.py --public')
        return 1
    print('OK: no employer names in assets/content')
    return 0


if __name__ == '__main__':
    arg = sys.argv[1] if len(sys.argv) > 1 else ''
    if arg == '--full':
        prepare(False)
    elif arg == '--public':
        prepare(True)
        build = os.path.join(HERE, 'build_course.py')
        subprocess.run([sys.executable, build, '--all'], check=True)
    elif arg == '--check':
        sys.exit(check())
    else:
        print(__doc__)
        sys.exit(2)
