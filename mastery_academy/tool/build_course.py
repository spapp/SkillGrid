#!/usr/bin/env python3
"""Build a course from course_src/<id>/*.md and course.json into assets/content.

Run:
  python3 tool/build_course.py --course flutter
  python3 tool/build_course.py --all

Lesson format is documented in the docstring of the former build_flutter_course.py (same markdown rules).
A ```output fence immediately after a runnable code block becomes a separate block with language \"output\".
"""
import argparse
import glob
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
APP = os.path.dirname(HERE)
SRC_ROOT = os.path.join(APP, 'course_src')
OUT = os.path.join(APP, 'assets', 'content')

# Published SkillGrid course artifacts on claude.ai (public). The 12 free-track
# courses share one page (artifact 1); the two cloud courses have their own.
_FREE_ARTIFACT = 'https://claude.ai/artifact/EmiC4xuc6FHeko2x17oaNy'
ARTIFACT_URLS = {
    'basics': _FREE_ARTIFACT, 'c': _FREE_ARTIFACT, 'html': _FREE_ARTIFACT, 'css': _FREE_ARTIFACT,
    'cpp': _FREE_ARTIFACT, 'bootstrap': _FREE_ARTIFACT, 'php': _FREE_ARTIFACT, 'dotnet': _FREE_ARTIFACT,
    'cs-dbms': _FREE_ARTIFACT, 'cs-os': _FREE_ARTIFACT, 'cs-networks': _FREE_ARTIFACT, 'cs-oop': _FREE_ARTIFACT,
    'cloud-models': 'https://claude.ai/artifact/ShASM4JfnPEf3on98tq17o',
    'cloud-computing': 'https://claude.ai/artifact/1XhsEvnKVEie2c7MwCWCci',
}


def parse_front(text):
    m = re.match(r'^---\n(.*?)\n---\n(.*)$', text, re.S)
    if not m:
        raise ValueError('missing front matter')
    meta = {}
    for line in m.group(1).split('\n'):
        k, _, v = line.partition(':')
        meta[k.strip()] = v.split('#')[0].strip() if k.strip() in ('level', 'minutes') else v.strip()
    return meta, m.group(2)


def parse_body(body, lesson_id, qa, default_code_lang='text'):
    blocks, quiz = [], []
    lines = body.split('\n')
    i, para = 0, []

    def flush():
        if para:
            blocks.append({'type': 'text', 'text': ' '.join(p.strip() for p in para).strip()})
            para.clear()

    qa_cur = {}
    while i < len(lines):
        ln = lines[i]
        if ln.startswith('```'):
            flush()
            lang = ln[3:].strip() or default_code_lang
            i += 1
            code = []
            while i < len(lines) and not lines[i].startswith('```'):
                code.append(lines[i])
                i += 1
            blocks.append({'type': 'code', 'language': lang, 'code': '\n'.join(code).rstrip()})
        elif ln.startswith('## '):
            flush()
            blocks.append({'type': 'heading', 'text': ln[3:].strip()})
        elif re.match(r'^(- |\d+\. )', ln):
            flush()
            ordered = bool(re.match(r'^\d+\. ', ln))
            items = []
            while i < len(lines) and re.match(r'^(- |\d+\. )', lines[i]):
                items.append(re.sub(r'^(- |\d+\. )', '', lines[i]).strip())
                i += 1
            i -= 1
            blocks.append({'type': 'list', 'ordered': ordered, 'items': items})
        elif ln.startswith('> '):
            flush()
            m = re.match(r'^> (tip|warn|note|question): ?(.*)$', ln)
            if not m:
                raise ValueError(f'{lesson_id}: bad callout line: {ln}')
            blocks.append({
                'type': 'callout',
                'style': m.group(1),
                'title': {'tip': 'Tip', 'warn': 'Watch out', 'note': 'Note', 'question': 'Check yourself'}[m.group(1)],
                'text': m.group(2).strip(),
            })
        elif ln.startswith('|'):
            flush()
            rows = []
            while i < len(lines) and lines[i].startswith('|'):
                cells = [c.strip() for c in lines[i].strip().strip('|').split('|')]
                if not all(re.fullmatch(r'-+', c) for c in cells):
                    rows.append(cells)
                i += 1
            i -= 1
            blocks.append({'type': 'table', 'headers': rows[0], 'rows': rows[1:]})
        elif ln.startswith('?? '):
            flush()
            raw = ln[3:].strip()
            if raw.endswith('|'):
                raw = raw[:-1].strip()
            parts = [p.strip() for p in raw.split(' | ')]
            if len(parts) < 4:
                raise ValueError(f'{lesson_id}: quiz line needs question | option | option* | explanation: {ln}')
            q, why, opts = parts[0], parts[-1], parts[1:-1]
            ans = [k for k, o in enumerate(opts) if o.endswith('*')]
            if len(ans) != 1 or len(opts) < 2:
                raise ValueError(f'{lesson_id}: quiz needs 2+ options and exactly one *: {ln}')
            quiz.append({'q': q, 'options': [o.rstrip('*').strip() for o in opts], 'answer': ans[0], 'why': why})
        elif ln.startswith('Q: '):
            flush()
            qa_cur = {'q': ln[3:].strip()}
        elif ln.startswith('A: ') and qa_cur:
            qa_cur['a'] = ln[3:].strip()
        elif ln.startswith('T: ') and qa_cur:
            qa_cur['topic'] = ln[3:].strip()
            qa.append(qa_cur)
            qa_cur = {}
        elif ln.strip() == '':
            flush()
        else:
            para.append(ln)
        i += 1
    flush()
    return blocks, quiz


def load_meta(course_id):
    path = os.path.join(SRC_ROOT, course_id, 'course.json')
    if not os.path.isfile(path):
        raise FileNotFoundError(path)
    return json.load(open(path))


def build_one(course_id):
    meta = load_meta(course_id)
    if meta['id'] != course_id:
        raise ValueError(f'course.json id {meta["id"]!r} != folder {course_id!r}')
    src = os.path.join(SRC_ROOT, course_id)
    files = sorted(
        f for f in glob.glob(os.path.join(src, '*.md'))
        if os.path.basename(f).lower() != 'readme.md'
    )
    if not files:
        print(f'no lessons in {src}')
        return 1
    prefix = meta['idPrefix']
    qprefix = meta.get('questionIdPrefix', prefix)
    modules, order, qa, seen = [], {}, [], set()
    levels = {}
    for f in files:
        lesson_meta, body = parse_front(open(f).read())
        lid = lesson_meta['id']
        if lid in seen:
            raise ValueError('duplicate id ' + lid)
        seen.add(lid)
        blocks, quiz = parse_body(body, lid, qa, meta.get('defaultCodeLang', 'text'))
        lesson = {
            'id': lid,
            'title': lesson_meta['title'],
            'minutes': int(lesson_meta.get('minutes', 5)),
            'level': int(lesson_meta['level']),
            'blocks': blocks,
            'quiz': quiz,
        }
        mod = lesson_meta['module']
        if mod not in order:
            order[mod] = len(modules)
            modules.append({
                'id': f'{prefix}-m{len(modules) + 1}',
                'title': mod,
                'summary': '',
                'tag': '',
                'lessons': [],
            })
        modules[order[mod]]['lessons'].append(lesson)
        levels[lid] = int(lesson_meta['level'])
    topic_default = meta.get('questionTopic', meta['title'])
    for n, q in enumerate(qa, 1):
        q.setdefault('topic', topic_default)
        q['id'] = f'{qprefix}q{n}'
        q['level'] = ''
        q['points'] = []
    course = {
        'schemaVersion': 1,
        'id': meta['id'],
        'title': meta['title'],
        'subtitle': meta['subtitle'],
        'version': meta.get('version', 'gen1'),
        'modules': modules,
        'questions': qa,
        'resources': [],
    }
    os.makedirs(OUT, exist_ok=True)
    json.dump(
        course,
        open(os.path.join(OUT, f"course-{meta['id']}.json"), 'w'),
        ensure_ascii=False,
        separators=(',', ':'),
    )
    lessons = [l for m in modules for l in m['lessons']]
    cat_path = os.path.join(OUT, 'catalog.json')
    if os.path.isfile(cat_path):
        cat = json.load(open(cat_path))
    else:
        cat = {'schemaVersion': 1, 'courses': []}
    entry = None
    for c in cat['courses']:
        if c['id'] == meta['id']:
            entry = c
            break
    counts = {
        'lessonCount': len(lessons),
        'questionCount': len(qa),
        'quizCount': sum(len(l['quiz']) for l in lessons),
        'minutes': sum(l['minutes'] for l in lessons),
        'subtitle': meta['subtitle'],
        'version': meta.get('version', 'gen1'),
        'note': None,
    }
    if entry is None:
        entry = {
            'id': meta['id'],
            'title': meta['title'],
            'subtitle': meta['subtitle'],
            'icon': meta.get('icon', 'book'),
            'tint': meta.get('tint', '#3B4CCA'),
            'group': meta.get('group', 'Other'),
            'status': 'available',
            'artifactURL': ARTIFACT_URLS.get(meta['id']),
            'note': None,
            'version': meta.get('version', 'gen1'),
            'web': None,
            'free': bool(meta.get('free', False)),
            **{k: counts[k] for k in ('lessonCount', 'questionCount', 'quizCount', 'minutes')},
        }
        if meta.get('free'):
            cat['courses'].insert(0, entry)
        else:
            cat['courses'].append(entry)
    else:
        entry.update(counts)
        entry['free'] = bool(meta.get('free', entry.get('free', False)))
        if meta.get('icon'):
            entry['icon'] = meta['icon']
        if meta.get('tint'):
            entry['tint'] = meta['tint']
        if meta.get('group'):
            entry['group'] = meta['group']
        entry['artifactURL'] = ARTIFACT_URLS.get(meta['id'], entry.get('artifactURL'))
    rank = free_order()
    cat['courses'].sort(key=lambda c: (0, rank.get(c['id'], 999)) if c.get('free') else (1, 0))
    place_after(cat['courses'])
    json.dump(cat, open(cat_path, 'w'), ensure_ascii=False, separators=(',', ':'))
    lv_path = os.path.join(OUT, 'levels.json')
    lv = {k: v for k, v in json.load(open(lv_path)).items() if not k.startswith(f"{meta['id']}|")} if os.path.isfile(lv_path) else {}
    lv.update({f"{meta['id']}|{k}": v for k, v in levels.items()})
    json.dump(lv, open(lv_path, 'w'), separators=(',', ':'))
    cnt = {t: sum(1 for v in levels.values() if v == t) for t in (1, 2, 3)}
    print(
        f"{meta['id']}: {len(lessons)} lessons in {len(modules)} modules, {len(qa)} Q&A, "
        f'{sum(len(l["quiz"]) for l in lessons)} quiz questions; beginner/intermediate/advanced = {cnt[1]}/{cnt[2]}/{cnt[3]}'
    )
    return 0


def free_order():
    """Learning-path position of each free course, from `order` in its course.json."""
    rank = {}
    for name in course_ids():
        meta = json.load(open(os.path.join(SRC_ROOT, name, 'course.json')))
        if 'order' in meta:
            rank[meta['id']] = meta['order']
    return rank


def place_after(courses):
    """Move a course right after the one named by `after` in its course.json."""
    for name in course_ids():
        meta = json.load(open(os.path.join(SRC_ROOT, name, 'course.json')))
        ids = [c['id'] for c in courses]
        if meta.get('after') in ids and meta['id'] in ids:
            entry = courses.pop(ids.index(meta['id']))
            courses.insert([c['id'] for c in courses].index(meta['after']) + 1, entry)


def course_ids():
    out = []
    if not os.path.isdir(SRC_ROOT):
        return out
    for name in sorted(os.listdir(SRC_ROOT)):
        if os.path.isfile(os.path.join(SRC_ROOT, name, 'course.json')):
            out.append(name)
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--course', help='course folder name under course_src/')
    ap.add_argument('--all', action='store_true', help='build every course_src/*/course.json')
    args = ap.parse_args()
    if args.all:
        rc = 0
        for cid in course_ids():
            rc = build_one(cid) or rc
        return rc
    if not args.course:
        ap.print_help()
        return 2
    return build_one(args.course)


if __name__ == '__main__':
    sys.exit(main())