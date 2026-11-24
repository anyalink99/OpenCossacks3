"""Search the declaration order of local variables for compiled-but-unproved units.

    python tools/d7_lifter/permute.py WORKDIR LIFT.json[,LIFT.json ...] PROVED.json[,PROVED.json ...] [--max 24]

Delphi 7 assigns callee-saved registers to locals partly by declaration order, so a lift whose code
matches but whose registers are swapped often proves with the same locals declared in another order.
Every unit that compiled and did not prove (its probe result has `diff`) and declares 2..5 locals
gets up to --max reordered variants (unit renamed <unit>P<n>, same routine key). They are probed
together; the first proving variant of each routine is added to WORKDIR/winners.json.
Discovery only, like the lifters.
"""
import argparse, itertools, json, os, re, subprocess, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent; ROOT = HERE.parents[1]
PROBE_PY = os.environ.get('PROBE_PY', str(ROOT / '.local/recovery-venv/Scripts/python.exe'))
VAR = re.compile(r'\nvar ([^\n]*)\nbegin\n')


def variants(g, cap):
    m = VAR.search(g['text'])
    if not m:
        return []
    decls = [d.strip() + ';' for d in m[1].split(';') if d.strip()]
    if not 2 <= len(decls) <= 5:
        return []
    out = []
    for j, perm in enumerate(itertools.permutations(decls)):
        if j == 0:
            continue
        if len(out) >= cap:
            break
        u = f"{g['unit']}P{j}"
        t = g['text'].replace(m.group(0), '\nvar ' + ' '.join(perm) + '\nbegin\n', 1).replace(g['unit'], u)
        out.append(dict(g, unit=u, text=t, symbol=g['symbol'].replace(g['unit'], u), keep=g['keep']))
    return out


def main():
    ap = argparse.ArgumentParser(); ap.add_argument('work'); ap.add_argument('lifts'); ap.add_argument('proved')
    ap.add_argument('--max', type=int, default=24); a = ap.parse_args()
    work = Path(a.work); work.mkdir(parents=True, exist_ok=True)
    W = work / 'winners.json'; win = json.loads(W.read_text()) if W.exists() else {}
    lifts = {}
    for f in a.lifts.split(','):
        for g in json.loads(Path(f).read_bytes()):
            if g:
                lifts.setdefault(g['key'], g)
    failed = set()
    for f in a.proved.split(','):
        for r in json.loads(Path(f).read_bytes())['results']:
            if not r['ok'] and r.get('diff'):
                failed.add(r['key'])
    items = [v for k in sorted(failed) if k in lifts and k not in win for v in variants(lifts[k], a.max)]
    print('routines', len({v['key'] for v in items}), 'variants', len(items), flush=True)
    if not items:
        return
    tmp = work / 'perm-items.json'; tmp.write_text(json.dumps(items))
    subprocess.run([PROBE_PY, '-X', 'utf8', str(HERE / 'probe.py'), str(tmp)], cwd=str(ROOT), env=dict(os.environ, LIFT_OUT=str(work), OUTTAG=''))
    res = json.loads((work / f'proved-{tmp.name}').read_bytes())['results']
    by = {v['unit']: v for v in items}; n = 0
    for r in res:
        if r['ok'] and r['key'] not in win and r['unit'] in by:
            win[r['key']] = by[r['unit']]; n += 1
    W.write_text(json.dumps(win))
    print('new', n, 'total', len(win), sum(g['size'] for g in win.values()))


if __name__ == '__main__':
    main()
