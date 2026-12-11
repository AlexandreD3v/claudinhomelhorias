#!/usr/bin/env python3
# Destino de instalação: repo (medicao/avaliar-resultado.py; rode na sua máquina). Fonte 066 (M3).
# Avalia o arquivo convertido contra o gabarito: nlapi/nlobj residual (sem comentários),
# @NApiVersion 2.1, @NScriptType, regras-canário C1–C5, teste node --test (se houver),
# ESLint (se houver node_modules/.bin/eslint) e violação que escapou (2.1 com nlapi).
# Acrescenta uma linha ao CSV (colunas em inglês nos dois idiomas). Só biblioteca padrão.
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
        env = dict(os.environ, CORPUS_ARQUIVO=str(target))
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
    ap = argparse.ArgumentParser(description='Avalia uma conversão SuiteScript contra o gabarito (fonte 066, M3).')
    ap.add_argument('--dir', required=True, help='pasta com o arquivo convertido')
    ap.add_argument('--gabarito', required=True, help='gabarito.json da pasta do corpus (o teste é lido de lá, não da cópia)')
    ap.add_argument('--out', help='CSV para acrescentar a linha')
    ap.add_argument('--meta', nargs='*', default=[], help='k=v (run_id, arm, script, rep, exit, cost_usd, duration_ms, turns, wall_ms, session_id)')
    a = ap.parse_args()
    keyp = Path(getattr(a, 'gabarito'))
    key = json.loads(keyp.read_text(encoding='utf-8'))
    target = Path(a.dir) / key['file']
    if not target.exists():
        print(f'arquivo ausente: {target}', file=sys.stderr); r = {c: '' for c in COLS}; r['nlapi_residual'] = 'missing'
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
