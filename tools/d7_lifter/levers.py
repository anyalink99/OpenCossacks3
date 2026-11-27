"""Search source levers for a near-miss Pascal unit: generate variants, probe them in parallel, rank by similarity.

    python tools/d7_lifter/levers.py ITEM.json [--edits EDITS.txt] [--auto] [--workers 2] [--out DIR]

ITEM.json is one probe item (a list with one object, as the agents save best units). Variants come from
  --auto   the catalogue of generic dcc32 levers that tonight's waves found effective on register-allocation
           blockers, applied to the routine named by the item's `symbol`:
             self       `Self := Self;` as the first statement (methods);
             label@k    a dead-goto label: `if False then goto L777;` first, `L777:` before statement k (k = 1..);
             repeat     the whole body inside `repeat .. until True`;
  --edits  a file of hand edits: blocks separated by a line `@@`, old and new text separated by a line `=>>`
           (each block is one variant; a block may hold several old/new pairs separated by `&&`).
Each variant is compiled and compared by the DEBUG probe (scale1/dbgprobe.py, tolerant decode, never a proof): the
compiled and native instruction streams with addresses masked are scored with difflib. The best variants are written
to DIR (default ./levers-<key>) and listed; re-run the official probe.py on a winner before crediting it.
"""
import concurrent.futures
import difflib
import json
import os
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
PY = ROOT / '.local/recovery-venv/Scripts/python.exe'
DBGPROBE = ROOT / '.local/agents/scale1/dbgprobe.py'


def norm(stream):
    out = []
    for i in stream.split(' ; '):
        i = i.strip()
        i = re.sub(r'^(call|j\w+) 0x[0-9a-f]+', r'\1 X', i)
        i = re.sub(r'push 0x[0-9a-f]{5,}', 'push X', i)
        i = re.sub(r'\[0x[0-9a-f]{5,}\]', '[X]', i)
        out.append(i)
    return out


def score(text):
    c = n = None
    for line in text.splitlines():
        s = line.strip()
        if s.startswith('C:'):
            c = s[2:]
        elif s.startswith('N:'):
            n = s[2:]
    if c is None or n is None:
        return 0.0
    return difflib.SequenceMatcher(None, norm(c), norm(n), autojunk=False).ratio()


def routine_body(text, symbol):
    """(start, end) line indices of the statements of the routine named by the probe symbol, or None."""
    parts = symbol.split('.')[1:]
    name = '.'.join(parts)
    lines = text.split('\n')
    head = next((i for i, l in enumerate(lines)
                 if re.match(r'(class )?(procedure|function|constructor|destructor) ' + re.escape(name) + r'\b', l)), None)
    if head is None:
        return None, lines
    begin = next((i for i in range(head + 1, len(lines)) if lines[i].strip().lower() == 'begin' and not lines[i].startswith(' ')), None)
    if begin is None:
        return None, lines
    end = next((i for i in range(begin + 1, len(lines)) if lines[i].rstrip().lower() == 'end;'), None)
    return ((head, begin, end) if end else None), lines


def statements(lines, begin, end):
    """Indices of lines that start a top-level statement of the body (indent of two spaces, not continuations)."""
    out = []
    for i in range(begin + 1, end):
        l = lines[i]
        if re.match(r'  \S', l) and not re.match(r'  (end|else|until|except|finally|do|then|of)\b', l.strip() and '  ' + l.strip()):
            out.append(i)
    return out


def auto_variants(text, symbol):
    span, lines = routine_body(text, symbol)
    if span is None:
        return []
    head, begin, end = span
    out = []
    if '.' in '.'.join(symbol.split('.')[1:]):
        v = lines[:begin + 1] + ['  Self := Self;'] + lines[begin + 1:]
        out.append(('self', '\n'.join(v)))
    stm = statements(lines, begin, end)
    for k, at in enumerate(stm[1:], 1):
        v = list(lines)
        v[at] = '  L777: ' + v[at].lstrip()
        v.insert(begin + 1, '  if False then goto L777;')
        v.insert(begin, 'label L777;')
        out.append((f'label@{k}', '\n'.join(v)))
    v = lines[:begin + 1] + ['  repeat'] + ['  ' + l for l in lines[begin + 1:end]] + ['  until True;'] + lines[end:]
    out.append(('repeat', '\n'.join(v)))
    return out


def edit_variants(text, path):
    out = []
    for n, block in enumerate(Path(path).read_text(encoding='utf-8').split('\n@@\n')):
        if not block.strip():
            continue
        t = text
        for pair in block.split('\n&&\n'):
            old, new = pair.split('\n=>>\n')
            old, new = old.strip('\n'), new.strip('\n')
            if old not in t:
                t = None
                break
            t = t.replace(old, new, 1)
        if t is not None:
            out.append((f'edit{n}', t))
    return out


def run(item, tag, text, out):
    it = dict(item, text=text)
    path = out / f'v_{tag.replace("@", "_")}.json'
    path.write_text(json.dumps([it], indent=1), encoding='utf-8')
    env = dict(os.environ, PROBE_CACHE='0', OUTTAG='lv' + re.sub(r'\W', '', tag) + item['key'], DBG=item['key'],
               PYTHONPATH=str(ROOT / 'tools/d7_lifter'))
    r = subprocess.run([str(PY), '-X', 'utf8', str(DBGPROBE), str(path)], env=env, capture_output=True, text=True,
                       encoding='utf-8', errors='replace', cwd=out)
    text_out = r.stdout + r.stderr
    (out / f'dbg_{tag.replace("@", "_")}.txt').write_text(text_out, encoding='utf-8')
    ok = 'OK 1 ' in text_out
    return tag, (1.0 if ok else score(text_out)), ok


def main(argv):
    item = json.loads(Path(argv[0]).read_text(encoding='utf-8'))
    item = item[0] if isinstance(item, list) else item
    workers = int(argv[argv.index('--workers') + 1]) if '--workers' in argv else 2
    out = Path(argv[argv.index('--out') + 1] if '--out' in argv else f'levers-{item["key"]}').resolve()
    out.mkdir(parents=True, exist_ok=True)
    variants = [('base', item['text'])]
    if '--auto' in argv:
        variants += auto_variants(item['text'], item['symbol'])
    if '--edits' in argv:
        variants += edit_variants(item['text'], argv[argv.index('--edits') + 1])
    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
        results = list(pool.map(lambda v: run(item, v[0], v[1], out), variants))
    results.sort(key=lambda r: -r[1])
    (out / 'ranking.json').write_text(json.dumps(results, indent=1), encoding='utf-8')
    for tag, s, ok in results[:12]:
        print(f'{s:.4f} {"OK" if ok else "  "} {tag}')


if __name__ == '__main__':
    main(sys.argv[1:])
