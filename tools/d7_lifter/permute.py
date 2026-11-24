"""Search source shapes of local variables for compiled-but-unproved units.

    python tools/d7_lifter/permute.py WORKDIR LIFT.json[,LIFT.json ...] PROVED.json[,PROVED.json ...] [--max 24] [--mode order|inline]

--mode order (default): Delphi 7 assigns callee-saved registers to locals partly by declaration
order, so a lift whose code matches but whose registers are swapped often proves with the same
locals declared in another order. Every unit that compiled and did not prove (its probe result has
`diff`) and declares 2..5 locals gets up to --max reordered variants (unit renamed <unit>P<n>, same
routine key).

--mode inline: a local assigned exactly once from a pure expression (fields, globals, parameters,
arithmetic; no calls) is replaced by that expression at every use, one variant per local and one with
all of them (unit renamed <unit>I<n>), for units that keep one register more than the native.

The variants are probed together; the first proving variant of each routine is added to
WORKDIR/winners.json. Discovery only, like the lifters.
"""
import argparse, itertools, json, os, re, subprocess, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent; ROOT = HERE.parents[1]
PROBE_PY = os.environ.get('PROBE_PY', str(ROOT / '.local/recovery-venv/Scripts/python.exe'))
NL = chr(10)
VAR = re.compile(r'\nvar ([^\n]*)\nbegin\n')
WORD = r'(?<![A-Za-z_0-9.])'      # identifier start (also not a field after a dot)
WEND = r'(?![A-Za-z_0-9])'
PURE_TOKEN = re.compile(r'[A-Za-z_][A-Za-z_0-9]*(?:\.[A-Za-z_][A-Za-z_0-9]*)*|[-+*() ]|[0-9]+')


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
        t = g['text'].replace(m.group(0), NL + 'var ' + ' '.join(perm) + NL + 'begin' + NL, 1).replace(g['unit'], u)
        out.append(dict(g, unit=u, text=t, symbol=g['symbol'].replace(g['unit'], u), keep=g['keep']))
    return out


def inline_variants(g, cap):
    m = VAR.search(g['text'])
    if not m:
        return []
    decls = [d.strip() for d in m[1].split(';') if d.strip()]
    names = [d.split(':')[0].strip() for d in decls]
    body = g['text'][m.end():]
    cands = []
    for nm in names:
        assigns = re.findall(r'(?m)^[ \t]*' + re.escape(nm) + r' := (.*);[ \t]*$', body)
        if len(assigns) != 1:
            continue
        ex = assigns[0].strip()
        toks = re.findall(r'[A-Za-z_][A-Za-z_0-9.]*|\S', ex)
        if any(t.endswith(('.Create', '.Free')) for t in toks):
            continue
        if toks and all(PURE_TOKEN.fullmatch(t) for t in toks) and not any(t.startswith('dep_') or '.dep_' in t for t in toks):
            cands.append((nm, ex))
            continue
        # a call result used once, in the very next statement: G(F()) instead of L := F(); G(L)
        lines = body.split(NL)
        at = [j for j, l in enumerate(lines) if re.fullmatch(r'[ \t]*' + re.escape(nm) + r' := .*;[ \t]*', l)]
        uses = len(re.findall(WORD + re.escape(nm) + WEND, body))
        if at and uses == 2 and at[0] + 1 < len(lines) and re.search(WORD + re.escape(nm) + WEND, lines[at[0] + 1]):
            cands.append((nm, ex))
    out = []

    def make(sel, tag):
        t = g['text']; bm = VAR.search(t); head, rest = t[:bm.start()], t[bm.end():]
        drop = {nm for nm, _ in sel}
        keep = [d for d in decls if d.split(':')[0].strip() not in drop]
        for nm, ex in sel:
            rest = re.sub(r'(?m)^[ \t]*' + re.escape(nm) + r' := .*;[ \t]*\n', '', rest, count=1)
            rest = re.sub(WORD + re.escape(nm) + WEND, lambda _m: '(' + ex + ')', rest)
        u = f"{g['unit']}I{tag}"
        nt = head + ((NL + 'var ' + ' '.join(d + ';' for d in keep)) if keep else '') + NL + 'begin' + NL + rest
        out.append(dict(g, unit=u, text=nt.replace(g['unit'], u), symbol=g['symbol'].replace(g['unit'], u)))
    for j, c in enumerate(cands[:cap]):
        make([c], j)
    if len(cands) > 1:
        make(cands, 'A')
    if 3 <= len(cands) <= 6:
        for j, pair in enumerate(itertools.combinations(cands, 2)):
            make(list(pair), f'B{j}')
    return out


def main():
    ap = argparse.ArgumentParser(); ap.add_argument('work'); ap.add_argument('lifts'); ap.add_argument('proved')
    ap.add_argument('--max', type=int, default=24); ap.add_argument('--mode', default='order', choices=('order', 'inline'))
    a = ap.parse_args()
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
    gen = variants if a.mode == 'order' else inline_variants
    items = [v for k in sorted(failed) if k in lifts and k not in win for v in gen(lifts[k], a.max)]
    print('routines', len({v['key'] for v in items}), 'variants', len(items), flush=True)
    if not items:
        return
    tmp = work / f'{a.mode}-items.json'; tmp.write_text(json.dumps(items))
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
