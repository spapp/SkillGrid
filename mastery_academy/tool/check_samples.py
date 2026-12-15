#!/usr/bin/env python3
"""Check runnable samples in course_src/<course>/*.md.

  python3 tool/check_samples.py --course flutter
  python3 tool/check_samples.py --course c

Skips samples whose first line is // nocheck, # nocheck, or <!-- nocheck -->.
Reports checked / skipped / not-checked counts. C and C++ use clang with -Werror; stdout
is compared to the following ```output block when present.
"""
import argparse
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
APP = os.path.dirname(HERE)
SRC_ROOT = os.path.join(APP, 'course_src')

NOCHECK = re.compile(r'^\s*(//|#|<!--)\s*nocheck', re.I)
FENCE = re.compile(r'^```(\w*)\n(.*?)```', re.M | re.S)

LANG_CHECK = {
    'dart', 'c', 'cpp', 'php', 'html', 'css', 'bash', 'sh', 'csharp', 'sql',
    'javascript', 'js',
}


def dotnet_bin():
    home = os.path.expanduser('~/.dotnet/dotnet')
    if os.path.isfile(home):
        return home
    return 'dotnet'


def sample_lines(code: str, lang: str) -> bool:
    first = code.lstrip().split('\n', 1)[0] if code.lstrip() else ''
    if NOCHECK.match(first):
        return True
    if lang == 'html' and first.startswith('<!-- nocheck'):
        return True
    return False


def blocks_in_file(path):
    text = open(path).read()
    matches = list(FENCE.finditer(text))
    out = []
    for i, m in enumerate(matches):
        lang = m.group(1).strip() or 'text'
        code = m.group(2).rstrip('\n')
        expected = None
        if i + 1 < len(matches):
            nxt = matches[i + 1]
            if nxt.group(1).strip() == 'output':
                expected = nxt.group(2).rstrip('\n')
        if lang == 'output':
            continue
        out.append((lang, code, expected))
    return out


def run_cmd(cmd, cwd=None, timeout=5):
    try:
        return subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        return None


def check_c_family(lang, code, path, expected, errors):
    ext = 'c' if lang == 'c' else 'cpp'
    compiler = 'clang' if lang == 'c' else 'clang++'
    std = '-std=c17' if lang == 'c' else '-std=c++20'
    with tempfile.TemporaryDirectory() as td:
        src = os.path.join(td, f'main.{ext}')
        binf = os.path.join(td, 'prog')
        open(src, 'w').write(code)
        r = run_cmd([compiler, std, '-Wall', '-Wextra', '-Werror', '-o', binf, src], timeout=60)
        if r is None:
            errors.append(f'{path}: compile timed out')
            return
        if r.returncode != 0:
            errors.append(f'{path}: {r.stderr.strip() or r.stdout.strip()}')
            return
        r = run_cmd([binf], cwd=os.path.dirname(binf), timeout=5)
        if r is None:
            errors.append(f'{path}: run timed out')
            return
        if r.returncode != 0:
            errors.append(f'{path}: exit {r.returncode}: {r.stderr.strip()}')
            return
        out = r.stdout
        if expected is not None and out.rstrip('\n') != expected.rstrip('\n'):
            errors.append(f'{path}: stdout mismatch\nexpected:\n{expected!r}\ngot:\n{out!r}')


def check_php(code, path, expected, errors):
    with tempfile.TemporaryDirectory() as td:
        src = os.path.join(td, 'main.php')
        open(src, 'w').write(code)
        r = run_cmd(['php', '-l', src])
        if r.returncode != 0:
            errors.append(f'{path}: {r.stderr.strip()}')
            return
        r = run_cmd(['php', src], cwd=os.path.dirname(src), timeout=5)
        if r is None:
            errors.append(f'{path}: run timed out')
            return
        if r.returncode != 0:
            errors.append(f'{path}: {r.stderr.strip()}')
            return
        if expected is not None and r.stdout.rstrip('\n') != expected.rstrip('\n'):
            errors.append(f'{path}: stdout mismatch')


def check_javascript(code, path, expected, errors):
    if not shutil.which('node'):
        errors.append(f'{path}: node not installed')
        return
    with tempfile.NamedTemporaryFile('w', suffix='.mjs', delete=False) as f:
        f.write(code)
        src = f.name
    try:
        r = run_cmd(['node', src], timeout=5)
        if r is None:
            errors.append(f'{path}: timed out')
            return
        if r.returncode != 0:
            errors.append(f'{path}: {r.stderr.strip() or r.stdout.strip()}')
            return
        if expected is not None and r.stdout.rstrip('\n') != expected.rstrip('\n'):
            errors.append(f'{path}: stdout mismatch')
    finally:
        os.unlink(src)


def check_bash(code, path, expected, errors):
    with tempfile.NamedTemporaryFile('w', suffix='.sh', delete=False) as f:
        f.write(code)
        src = f.name
    try:
        r = run_cmd(['bash', src], cwd=os.path.dirname(src), timeout=5)
        if r is None:
            errors.append(f'{path}: timed out')
            return
        if r.returncode != 0:
            errors.append(f'{path}: {r.stderr.strip() or r.stdout.strip()}')
            return
        if expected is not None and r.stdout.rstrip('\n') != expected.rstrip('\n'):
            errors.append(f'{path}: stdout mismatch')
    finally:
        os.unlink(src)


def check_html(code, path, errors):
    from html.parser import HTMLParser

    class P(HTMLParser):
        def __init__(self):
            super().__init__()
            self.ok = True

        def handle_starttag(self, tag, attrs):
            pass

    try:
        P().feed(code)
    except Exception as e:
        errors.append(f'{path}: HTML parse: {e}')


def check_css(code, path, errors):
    depth = 0
    for i, ch in enumerate(code):
        if ch == '{':
            depth += 1
        elif ch == '}':
            depth -= 1
            if depth < 0:
                errors.append(f'{path}: extra }} at {i}')
                return
    if depth != 0:
        errors.append(f'{path}: unbalanced braces')


def check_dart_course(course_id, errors):
    tmp = os.path.join(APP, '.sample_check')
    shutil.rmtree(tmp, ignore_errors=True)
    os.makedirs(os.path.join(tmp, 'lib'))
    open(os.path.join(tmp, 'pubspec.yaml'), 'w').write(
        'name: sample_check\nenvironment:\n  sdk: ^3.13.0\ndependencies:\n  flutter:\n    sdk: flutter\n'
        '  flutter_riverpod: any\n  go_router: any\n  dio: any\n  shared_preferences: any\n'
        'dev_dependencies:\n  flutter_test:\n    sdk: flutter\n'
    )
    src = os.path.join(SRC_ROOT, course_id)
    count = 0
    for f in sorted(glob.glob(os.path.join(src, '*.md'))):
        if os.path.basename(f).lower() == 'readme.md':
            continue
        for n, (lang, code, _) in enumerate(blocks_in_file(f), 1):
            if lang != 'dart' or sample_lines(code, lang):
                continue
            name = f'{os.path.splitext(os.path.basename(f))[0].replace("-", "_")}_{n}.dart'.lower()
            name = re.sub(r'[^a-z0-9_.]', '_', name)
            if not re.search(r'^import ', code, re.M):
                code = "import 'package:flutter/material.dart';\n" + code
            open(os.path.join(tmp, 'lib', name), 'w').write(code)
            count += 1
    if count == 0:
        shutil.rmtree(tmp, ignore_errors=True)
        return 0
    subprocess.run(['flutter', 'pub', 'get'], cwd=tmp, capture_output=True)
    r = subprocess.run(['dart', 'analyze', '--no-fatal-warnings', 'lib'], cwd=tmp, capture_output=True, text=True)
    for l in r.stdout.split('\n'):
        if ' error ' in l or 'error •' in l:
            errors.append(l.strip())
    shutil.rmtree(tmp, ignore_errors=True)
    return count


def check_sql(code, path, expected, errors):
    if not shutil.which('sqlite3'):
        errors.append(f'{path}: sqlite3 not installed')
        return
    try:
        r = subprocess.run(
            ['sqlite3', ':memory:', '-batch'],
            input=code,
            capture_output=True,
            text=True,
            timeout=10,
        )
    except subprocess.TimeoutExpired:
        errors.append(f'{path}: sqlite3 timed out')
        return
    if r.returncode != 0:
        errors.append(f'{path}: {r.stderr.strip() or r.stdout.strip()}')
        return
    if expected is not None and r.stdout.rstrip('\n') != expected.rstrip('\n'):
        errors.append(f'{path}: stdout mismatch\nexpected:\n{expected!r}\ngot:\n{r.stdout!r}')


WEB_CS = re.compile(r'WebApplication|Microsoft\.AspNetCore|Microsoft\.Extensions\.')


def check_csharp(code, path, expected, errors):
    dotnet = dotnet_bin()
    with tempfile.TemporaryDirectory() as td:
        app = os.path.join(td, 'app')
        r = subprocess.run(
            [dotnet, 'new', 'web' if WEB_CS.search(code) else 'console', '-o', app, '--force'],
            capture_output=True,
            text=True,
            timeout=120,
        )
        if r.returncode != 0:
            errors.append(f'{path}: dotnet new failed: {r.stderr.strip()}')
            return
        open(os.path.join(app, 'Program.cs'), 'w').write(code)
        r = subprocess.run(
            [dotnet, 'build', app, '--verbosity', 'quiet', '--nologo'],
            capture_output=True,
            text=True,
            timeout=120,
        )
        if r.returncode != 0:
            errors.append(f'{path}: {r.stdout.strip() or r.stderr.strip()}')
            return
        r = subprocess.run(
            [dotnet, 'run', '--project', app, '--no-build', '--verbosity', 'quiet'],
            capture_output=True,
            text=True,
            timeout=60,
        )
        if r.returncode != 0:
            errors.append(f'{path}: {r.stderr.strip() or r.stdout.strip()}')
            return
        out = r.stdout
        if expected is not None and out.rstrip('\n') != expected.rstrip('\n'):
            errors.append(f'{path}: stdout mismatch\nexpected:\n{expected!r}\ngot:\n{out!r}')


def check_course(course_id):
    src = os.path.join(SRC_ROOT, course_id)
    if not os.path.isdir(src):
        print('missing', src)
        return 1
    errors = []
    checked = skipped = not_checked = 0
    dart_batch = course_id == 'flutter' or any(
        lang == 'dart' for f in glob.glob(os.path.join(src, '*.md')) for lang, _, _ in blocks_in_file(f)
    )
    dart_n = 0
    if dart_batch:
        dart_n = check_dart_course(course_id, errors)

    for f in sorted(glob.glob(os.path.join(src, '*.md'))):
        base = os.path.basename(f)
        if base.lower() == 'readme.md':
            continue
        for lang, code, expected in blocks_in_file(f):
            if lang in ('text', 'output', ''):
                continue
            if sample_lines(code, lang):
                skipped += 1
                continue
            if lang == 'dart':
                if dart_n:
                    checked += 1
                continue
            if lang not in LANG_CHECK:
                not_checked += 1
                continue
            label = f'{base} ({lang})'
            if lang == 'csharp':
                check_csharp(code, label, expected, errors)
                checked += 1
                continue
            if lang in ('c', 'cpp'):
                check_c_family(lang, code, label, expected, errors)
                checked += 1
            elif lang == 'php':
                check_php(code, label, expected, errors)
                checked += 1
            elif lang in ('bash', 'sh'):
                check_bash(code, label, expected, errors)
                checked += 1
            elif lang in ('javascript', 'js'):
                check_javascript(code, label, expected, errors)
                checked += 1
            elif lang == 'html':
                check_html(code, label, errors)
                checked += 1
            elif lang == 'css':
                check_css(code, label, errors)
                checked += 1
            elif lang == 'sql':
                check_sql(code, label, expected, errors)
                checked += 1
    if dart_n:
        checked = dart_n
    print(f'{course_id}: checked={checked} skipped={skipped} not_checked={not_checked} errors={len(errors)}')
    for e in errors:
        print(e)
    return 1 if errors else 0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--course', required=True)
    args = ap.parse_args()
    return check_course(args.course)


if __name__ == '__main__':
    sys.exit(main())