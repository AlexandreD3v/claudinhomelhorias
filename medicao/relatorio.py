#!/usr/bin/env python3
# Destino de instalação: repo (medicao/relatorio.py). Fonte 066 (M4). Lê um ou mais CSV do
# avaliador (M3) e, opcional, o arquivo de eventos OTel do Collector (M8, OTLP JSON) para
# somar compactações e bloqueios por session.id. Mostra mediana (mín–máx) por braço e,
# contra a linha de base, vitórias/derrotas/empates por script, com um veredito sugerido.
# Sem p-valor: com N pequeno, a decisão é de quem lê. Só biblioteca padrão.
import argparse, csv, json, math, statistics as st, sys
from collections import defaultdict

def num(v):
    try: return float(v)
    except (TypeError, ValueError): return None

def med(xs):
    xs = [x for x in xs if x is not None]
    return st.median(xs) if xs else None

def fmt(x, d=2):
    return '—' if x is None else (f'{x:.{d}f}' if isinstance(x, float) and not x.is_integer() else str(int(x)) if isinstance(x, float) else str(x))

def attrs(lst):
    out = {}
    for a in lst or []:
        v = a.get('value', {})
        out[a.get('key')] = next(iter(v.values()), None) if v else None
    return out

def read_otel(path):
    """OTLP JSON (file exporter) -> {session_id: {compaction, blocks, skills}}"""
    agg = defaultdict(lambda: {'compaction': 0, 'blocks': 0, 'skills': 0})
    for line in open(path, encoding='utf-8'):
        line = line.strip()
        if not line: continue
        try: doc = json.loads(line)
        except ValueError: continue
        for rl in doc.get('resourceLogs', []):
            ra = attrs(rl.get('resource', {}).get('attributes'))
            for sl in rl.get('scopeLogs', []):
                for rec in sl.get('logRecords', []):
                    at = {**ra, **attrs(rec.get('attributes'))}
                    sid, ev = at.get('session.id'), str(at.get('event.name', ''))
                    if not sid: continue
                    ev = ev.replace('claude_code.', '')
                    if ev == 'compaction': agg[sid]['compaction'] += 1
                    elif ev == 'hook_execution_complete': agg[sid]['blocks'] += int(num(at.get('num_blocking')) or 0)
                    elif ev == 'skill_activated': agg[sid]['skills'] += 1
    return agg

def main():
    ap = argparse.ArgumentParser(description='Relatório A/B do kit de medição (fonte 066, M4).')
    ap.add_argument('csv', nargs='+')
    ap.add_argument('--baseline', default='A0')
    ap.add_argument('--otel', help='eventos.jsonl do Collector (M8)')
    ap.add_argument('--primary', default='cost_usd', help='métrica principal do veredito (padrão cost_usd)')
    ap.add_argument('--out')
    a = ap.parse_args()
    rows = [r for p in a.csv for r in csv.DictReader(open(p, encoding='utf-8'))]
    if not rows: sys.exit('CSV vazio')
    ot = read_otel(a.otel) if a.otel else {}
    for r in rows:
        o = ot.get(r.get('session_id'), {})
        r['compaction'] = o.get('compaction', 0) if a.otel else None
        r['blocks'] = o.get('blocks', 0) if a.otel else None
        ct = num(r.get('canary_total'))
        r['adherence'] = (num(r.get('canary_pass')) / ct) if ct else None
        tp, tf = num(r.get('tests_pass')), num(r.get('tests_fail'))
        r['tests_ok'] = (1.0 if tf == 0 else 0.0) if tp is not None and tf is not None else None
    arms = sorted({r['arm'] for r in rows}); scripts = sorted({r['script'] for r in rows})
    M = [('cost_usd', 'custo US$', 'low', 3), ('wall_ms', 'tempo ms', 'low', 0), ('nlapi_residual', 'nlapi residual', 'low', 1),
         ('adherence', 'aderência', 'high', 2), ('tests_ok', 'testes ok', 'high', 2), ('escaped_violations', 'violação escapou', 'low', 1)]
    if a.otel: M += [('compaction', 'compactações', 'low', 1), ('blocks', 'bloqueios', 'high', 1)]
    L = ['# Relatório de medição', '', '{n} execuções, {a} braços, {s} scripts. Células: mediana (mín–máx).'.format(n=len(rows), a=len(arms), s=len(scripts)), '',
         '| ' + 'braço' + ' | n | ' + ' | '.join(m[1] for m in M) + ' |', '| --- | --- |' + ' --- |' * len(M)]
    for arm in arms:
        rs = [r for r in rows if r['arm'] == arm]
        cells = []
        for k, _, _, d in M:
            vals = [num(r.get(k)) if not isinstance(r.get(k), (int, float)) else float(r.get(k)) for r in rs]
            vals = [v for v in vals if v is not None]
            cells.append('—' if not vals else f'{fmt(round(st.median(vals), d), d)} ({fmt(round(min(vals), d), d)}–{fmt(round(max(vals), d), d)})')
        L.append(f'| {arm} | {len(rs)} | ' + ' | '.join(cells) + ' |')
    if a.baseline in arms:
        L += ['', '## Contra {b} (por script: vitórias/derrotas/empates)'.format(b=a.baseline), '', '| ' + 'braço' + ' | ' + ' | '.join(m[1] for m in M) + ' | ' + 'veredito sugerido' + ' |', '| --- |' + ' --- |' * (len(M) + 1)]
        def per_script(arm, k):
            out = {}
            for s in scripts:
                v = [num(r.get(k)) if not isinstance(r.get(k), (int, float)) else float(r.get(k)) for r in rows if r['arm'] == arm and r['script'] == s]
                out[s] = med(v)
            return out
        for arm in arms:
            if arm == a.baseline: continue
            cells, quality_loss, primary_wins, comparable, primary_losses = [], False, 0, 0, 0
            for idx, (k, _, better, _) in enumerate(M):
                b, t = per_script(a.baseline, k), per_script(arm, k)
                w = l = e = 0
                for s in scripts:
                    if b[s] is None or t[s] is None: continue
                    if t[s] == b[s]: e += 1
                    elif (t[s] < b[s]) == (better == 'low'): w += 1
                    else: l += 1
                cells.append(f'{w}/{l}/{e}')
                if k in ('nlapi_residual', 'adherence', 'tests_ok', 'escaped_violations') and l > w: quality_loss = True
                if k == a.primary: primary_wins, comparable, primary_losses = w, w + l + e, l
            n = len(scripts)
            if quality_loss: v = 'piora'
            elif comparable and primary_wins >= math.ceil(0.75 * comparable): v = 'ajuda'
            elif comparable and primary_losses >= math.ceil(0.75 * comparable): v = 'piora'
            else: v = 'inconclusivo'
            L.append(f'| {arm} | ' + ' | '.join(cells) + f' | {v} |')
        L += ['', 'Regra sugerida: `piora` se alguma métrica de qualidade (nlapi, aderência, testes, violação) perde em mais scripts do que ganha; `ajuda` se a métrica principal ganha em ≥ 75 % dos scripts; senão `inconclusivo`. Confirme antes de registrar.']
    out = '\n'.join(L) + '\n'
    if a.out: open(a.out, 'w', encoding='utf-8').write(out)
    print(out)

if __name__ == '__main__':
    main()
