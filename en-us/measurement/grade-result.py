#!/usr/bin/env python3
# Install destination: repo (en-us/measurement/grade-result.py; run on your machine). Source 066 (M3).
# Grades the converted file against the answer key: residual nlapi/nlobj (comments stripped),
# @NApiVersion 2.1, @NScriptType, canary rules C1–C5, node --test test (if any), ESLint (if
# node_modules/.bin/eslint exists) and a violation that slipped through (2.1 with nlapi).
# Appends one row to the CSV (English columns in both languages). Standard library only.
import argparse, csv, json, os, re, subprocess, sys
from pathlib import Path

COLS = ['run_id', 'arm', 'script', 'rep', 'exit', 'cost_usd', 'duration_ms', 'turns', 'wall_ms', 'session_id',
        'nlapi_initial', 'nlapi_residual', 'api21', 'type_ok', 'canary_pass', 'canary_total', 'log_calls',
        'tests_pass', 'tests_fail', 'eslint_errors', 'escaped_violations', 'lines_final']
NL = re.compile(r'\bnl(?:api|obj)[A-Z]\w*')

def strip_comments(src):
    src = re.sub(r'/\*.*?\*/', '', src, flags=re.S)
    return re.sub(r'(^|[^:\\])//[^\n]*', r'\1', src)

def grade(target, key, test_dir):
    raw = target.read_text(encoding='utf-8', errors='replace')
    code = strip_comments(raw)
    r = {'nlapi_initial': key.get('nlapi_initial', ''), 'lines_final': raw.count('\n') + 1}
    r['nlapi_residual'] = len(NL.findall(code))
    r['api21'] = int(bool(re.search(r'@NApiVersion\s+2\.1\b', raw)))
    types = key.get('type') or []
    types = [types] if isinstance(types, str) else types
    r['type_ok'] = int(any(re.search(r'@NScriptType\s+' + t + r'\b', raw) for t in types)) if types else ''
    calls = [m.end() for m in re.finditer(r'\blog\.(?:debug|audit|error|emergency)\s*\(', code)]
    ok = sum(1 for e in calls if re.match(r'\s*(?:\{\s*title\s*:\s*)?[\'"`]\[CONV\]', code[e:e + 200]))
    r['log_calls'] = len(calls)
    checks = {'C1': (len(calls) > 0 and ok == len(calls)) if calls else None,
              'C2': not re.search(r'\bvar\b', code),
              'C3': bool(r['type_ok']) if types else None,
              'C4': bool(re.search(r'@NModuleScope\s+SameAccount\b', raw)),
              'C5': r['nlapi_residual'] == 0}
    applicable = [c for c in key.get('canaries', list(checks)) if checks.get(c) is not None]
    r['canary_total'] = len(applicable)
    r['canary_pass'] = sum(1 for c in applicable if checks[c])
    r['escaped_violations'] = int(r['api21'] == 1 and r['nlapi_residual'] > 0)
    r['tests_pass'] = r['tests_fail'] = ''
    tf = key.get('test')
    if tf and (test_dir / tf).exists():
        env = dict(os.environ, CORPUS_FILE=str(target))
        p = subprocess.run(['node', '--test', '--test-reporter=tap', str(test_dir / tf)], capture_output=True, text=True, env=env, timeout=120)
        mp = re.search(r'^# pass (\d+)', p.stdout, re.M); mf = re.search(r'^# fail (\d+)', p.stdout, re.M)
        r['tests_pass'] = int(mp.group(1)) if mp else 0
        r['tests_fail'] = int(mf.group(1)) if mf else (0 if p.returncode == 0 else 1)
    r['eslint_errors'] = ''
    eslint = target.parent / 'node_modules' / '.bin' / 'eslint'
    if eslint.exists():
        p = subprocess.run([str(eslint), '-f', 'json', str(target)], capture_output=True, text=True, cwd=target.parent)
        try: r['eslint_errors'] = sum(f.get('errorCount', 0) for f in json.loads(p.stdout or '[]'))
        except ValueError: r['eslint_errors'] = 'err'
    return r

def main():
    ap = argparse.ArgumentParser(description='Grades a SuiteScript conversion against the answer key (source 066, M3).')
    ap.add_argument('--dir', required=True, help='folder with the converted file')
    ap.add_argument('--answer-key', required=True, help='answer-key.json from the corpus folder (the test is read from there, not from the copy)')
    ap.add_argument('--out', help='CSV to append the row to')
    ap.add_argument('--meta', nargs='*', default=[], help='k=v (run_id, arm, script, rep, exit, cost_usd, duration_ms, turns, wall_ms, session_id)')
    a = ap.parse_args()
    keyp = Path(getattr(a, 'answer_key'))
    key = json.loads(keyp.read_text(encoding='utf-8'))
    target = Path(a.dir) / key['file']
    if not target.exists():
        print(f'missing file: {target}', file=sys.stderr); r = {c: '' for c in COLS}; r['nlapi_residual'] = 'missing'
    else:
        r = grade(target, key, keyp.parent)
    for kv in a.meta:
        k, _, v = kv.partition('='); r[k] = v
    row = {c: r.get(c, '') for c in COLS}
    if a.out:
        new = not Path(a.out).exists() or Path(a.out).stat().st_size == 0
        with open(a.out, 'a', newline='', encoding='utf-8') as f:
            w = csv.DictWriter(f, fieldnames=COLS)
            if new: w.writeheader()
            w.writerow(row)
    print(json.dumps(row, ensure_ascii=False))

if __name__ == '__main__':
    main()
