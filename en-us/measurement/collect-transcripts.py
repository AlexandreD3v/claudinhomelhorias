#!/usr/bin/env python3
# Install destination: repo (en-us/measurement/collect-transcripts.py). Source 066 (M9). Cross-check
# only: the transcript format (~/.claude/projects/<project>/<session>.jsonl) is internal and may
# change (the docs say so). Sums tokens per session (dedups by message.id + requestId, like
# ccusage), counts assistant messages and tool calls. Times in America/Sao_Paulo.
# CSV output on stdout. Read-only; sends nothing.
import argparse, csv, json, sys
from collections import defaultdict
from datetime import datetime
from pathlib import Path
from zoneinfo import ZoneInfo

TZ = ZoneInfo('America/Sao_Paulo')
COLS = ['session_id', 'project', 'first_ts', 'last_ts', 'input', 'output', 'cache_read', 'cache_creation', 'assistant_msgs', 'tool_uses', 'models']

def local(ts):
    try: return datetime.fromisoformat(ts.replace('Z', '+00:00')).astimezone(TZ).strftime('%Y-%m-%d %H:%M:%S')
    except (ValueError, AttributeError): return ts or ''

def main():
    ap = argparse.ArgumentParser(description='Per-session summary of local transcripts (source 066, M9; cross-check only).')
    ap.add_argument('--dir', default=str(Path.home() / '.claude' / 'projects'))
    ap.add_argument('--project', default='', help='filters project folders containing this text')
    a = ap.parse_args()
    filt = getattr(a, 'project')
    S = defaultdict(lambda: {'input': 0, 'output': 0, 'cache_read': 0, 'cache_creation': 0, 'assistant_msgs': 0, 'tool_uses': 0, 'models': set(), 'ts': []})
    seen = set()
    for f in sorted(Path(a.dir).glob('*/*.jsonl')):
        if filt and filt not in f.parent.name: continue
        for line in f.open(encoding='utf-8', errors='replace'):
            try: e = json.loads(line)
            except ValueError: continue
            if not isinstance(e, dict): continue
            sid = e.get('sessionId') or f.stem
            s = S[(sid, f.parent.name)]
            if e.get('timestamp'): s['ts'].append(e['timestamp'])
            m = e.get('message') if isinstance(e.get('message'), dict) else {}
            u = m.get('usage')
            if not u: continue
            h = (m.get('id'), e.get('requestId'))
            if h != (None, None) and h in seen: continue
            seen.add(h)
            s['assistant_msgs'] += 1
            s['input'] += u.get('input_tokens', 0) or 0
            s['output'] += u.get('output_tokens', 0) or 0
            s['cache_read'] += u.get('cache_read_input_tokens', 0) or 0
            s['cache_creation'] += u.get('cache_creation_input_tokens', 0) or 0
            if m.get('model'): s['models'].add(m['model'])
            for c in m.get('content') or []:
                if isinstance(c, dict) and c.get('type') == 'tool_use': s['tool_uses'] += 1
    w = csv.DictWriter(sys.stdout, fieldnames=COLS); w.writeheader()
    for (sid, proj), s in sorted(S.items(), key=lambda kv: min(kv[1]['ts'] or [''])):
        if not s['assistant_msgs']: continue
        w.writerow({'session_id': sid, 'project': proj, 'first_ts': local(min(s['ts'])) if s['ts'] else '', 'last_ts': local(max(s['ts'])) if s['ts'] else '',
                    **{k: s[k] for k in ('input', 'output', 'cache_read', 'cache_creation', 'assistant_msgs', 'tool_uses')}, 'models': ' '.join(sorted(s['models']))})

if __name__ == '__main__':
    main()
