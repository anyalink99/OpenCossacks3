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


WITH_VAR = re.compile(r'(?<![A-Za-z_0-9.])([AB]|S[0-9]+|L[0-9A-F]+|T[0-9]+)\.')
WITH_MIN = int(os.environ.get('WITH_MIN', '2'))
SELF_FIELD = re.compile(r'(?<![A-Za-z_0-9.])(F[0-9A-F]+)(?![A-Za-z_0-9])')


def with_variants(g, cap):
    """`with V do begin ... end` around a run of consecutive statements reading V's members: the
    compiler keeps the with-object in a register of its own (Assign: with TX(Source) do ...)."""
    lines = g['text'].split(NL)
    try:
        start = max(i for i, l in enumerate(lines) if re.match(r'(procedure|function) TV[0-9A-F]{8}\.sub_', l))
    except ValueError:
        return []
    out = []
    simple = re.compile(r'[ \t]*[A-Za-z_][A-Za-z_0-9.\[\]()]* := .*;[ \t]*$|[ \t]*[A-Za-z_][A-Za-z_0-9.]*(\(.*\))?;[ \t]*$')
    # with TX(Self) do: a cast of Self is an expression too (its own register); Self's fields keep
    # their names inside the block
    tv = re.match(r'(?:procedure|function) (TV[0-9A-F]{8})\.', lines[start])
    i = start + 1
    while tv and i < len(lines):
        if simple.fullmatch(lines[i]) and SELF_FIELD.search(lines[i]):
            j = i
            while j < len(lines) and simple.fullmatch(lines[j]) and SELF_FIELD.search(lines[j]):
                j += 1
            if sum(len(SELF_FIELD.findall(l)) for l in lines[i:j]) >= 2:
                new = lines[:i] + [f'with {tv[1]}(Self) do begin'] + lines[i:j] + ['end;'] + lines[j:]
                u = f"{g['unit']}Z{len(out)}"
                out.append(dict(g, unit=u, text=NL.join(new).replace(g['unit'], u), symbol=g['symbol'].replace(g['unit'], u)))
            i = j
        else:
            i += 1
    for i in range(start, len(lines)):
        vs = set(WITH_VAR.findall(lines[i]))
        for v in vs:
            if i > start and v in set(WITH_VAR.findall(lines[i - 1])) and simple.fullmatch(lines[i - 1]):
                continue  # the run starts earlier
            j = i
            while j < len(lines) and simple.fullmatch(lines[j]) and v in set(WITH_VAR.findall(lines[j])):
                j += 1
            run = lines[i:j]
            if not run or sum(len(re.findall(r'(?<![A-Za-z_0-9.])' + v + r'\.', l)) for l in run) < WITH_MIN:
                continue
            # the with-object is a typecast of V (with TX(Source) do): an expression the compiler
            # evaluates into a register of its own, unlike V itself
            mt = re.search(r'(?<![A-Za-z_0-9])' + v + r': (T[WVD][0-9A-F]{8}(?:_[0-9]+)?)', NL.join(lines))
            if not mt:
                continue
            body = [SELF_FIELD.sub(lambda m: 'Self.' + m[1], l) for l in run]
            body = [re.sub(r'(?<![A-Za-z_0-9.])' + v + r'\.', '', l) for l in body]
            new = lines[:i] + [f'with {mt[1]}({v}) do begin'] + body + ['end;'] + lines[j:]
            u = f"{g['unit']}W{len(out)}"
            t = NL.join(new).replace(g['unit'], u)
            out.append(dict(g, unit=u, text=t, symbol=g['symbol'].replace(g['unit'], u)))
            if len(out) >= cap:
                return out
    # (a) a run spanning structured statements, balanced in begin/end, from a line reading V to the
    # last line reading V before the enclosing block ends
    depth_of = lambda l: len(re.findall(r'(?<![A-Za-z_0-9])begin(?![A-Za-z_0-9])', l)) - len(re.findall(r'(?<![A-Za-z_0-9])end(?![A-Za-z_0-9])', l))
    for i in range(start + 2, len(lines)):
        for v in set(WITH_VAR.findall(lines[i])):
            mt = re.search(r'(?<![A-Za-z_0-9])' + v + r': (T[WVD][0-9A-F]{8}(?:_[0-9]+)?)', NL.join(lines))
            if not mt or lines[i].lstrip().startswith(('end', 'begin')):
                continue
            d, best = 0, None
            for j in range(i, len(lines) - 2):
                d += depth_of(lines[j])
                if d < 0:
                    break
                if d == 0 and v + '.' in lines[j] and j > i:
                    best = j
            if best is None:
                continue
            run = lines[i:best + 1]
            if sum(len(re.findall(r'(?<![A-Za-z_0-9.])' + v + r'\.', l)) for l in run) < 2 or any(' := ' + v + ';' in l or '(' + v + ')' in l for l in run):
                continue
            body = [SELF_FIELD.sub(lambda m: 'Self.' + m[1], l) for l in run]
            body = [re.sub(r'(?<![A-Za-z_0-9.])' + v + r'\.', '', l) for l in body]
            new = lines[:i] + [f'with {mt[1]}({v}) do begin'] + body + ['end;'] + lines[best + 1:]
            u = f"{g['unit']}X{len(out)}"
            t = NL.join(new).replace(g['unit'], u)
            out.append(dict(g, unit=u, text=t, symbol=g['symbol'].replace(g['unit'], u)))
            if len(out) >= 2 * cap:
                return out
    # (b) a local assigned once from a pure expression whose members are read: with <expression> do
    m = VAR.search(g['text'])
    if m:
        for nm, ex in [c for c in _pure_locals(g)]:
            uses = [k for k, l in enumerate(lines) if re.search(r'(?<![A-Za-z_0-9.])' + re.escape(nm) + r'\.', l)]
            at = [k for k, l in enumerate(lines) if re.fullmatch(r'[ \t]*' + re.escape(nm) + r' := .*;[ \t]*', l)]
            if len(at) != 1 or len(uses) < 2 or any(re.search(r'(?<![A-Za-z_0-9.])' + re.escape(nm) + r'(?![A-Za-z_0-9.])', lines[k]) for k in range(at[0] + 1, len(lines)) if k not in uses):
                continue
            lo, hi = at[0], max(uses)
            if any(depth_of(lines[k]) for k in range(lo, hi + 1)) or not all(k in uses for k in range(lo + 1, hi + 1)):
                continue
            body = [SELF_FIELD.sub(lambda mm: 'Self.' + mm[1], l) for l in lines[lo + 1:hi + 1]]
            body = [re.sub(r'(?<![A-Za-z_0-9.])' + re.escape(nm) + r'\.', '', l) for l in body]
            new = lines[:lo] + [f'with {ex} do begin'] + body + ['end;'] + lines[hi + 1:]
            t = NL.join(new)
            t = re.sub(r'(?m)^var (.*)$', lambda mm: 'var ' + ' '.join(d + ';' for d in [d.strip() for d in mm[1].split(';') if d.strip()] if not d.startswith(nm + ':')) if mm[1] else mm[0], t, count=1).replace('\nvar \n', '\n')
            u = f"{g['unit']}Y{len(out)}"
            out.append(dict(g, unit=u, text=t.replace(g['unit'], u), symbol=g['symbol'].replace(g['unit'], u)))
    return out


def param_variants(g, cap):
    """A local renamed to a same-typed parameter that is not used after the local's first use: the
    source assigned to the (value) parameter instead of declaring a local, so no register more."""
    t = g['text']
    m = VAR.search(t)
    hm = re.search(r'\n(?:procedure|function) TV[0-9A-F]{8}\.sub_[0-9A-F]{8}\(([^)]*)\)', t)
    if not m or not hm:
        return []
    params = []
    for p in hm[1].split(';'):
        p = p.strip()
        if ':' in p and not p.startswith(('const ', 'var ')):
            n_, ty = [x.strip() for x in p.split(':', 1)]
            params.append((n_, ty))
    decls = [d.strip() for d in m[1].split(';') if d.strip()]
    body_at = m.end(); body = t[body_at:]
    out = []
    for d in decls:
        ln, lt = [x.strip() for x in d.split(':', 1)]
        lpos = [mm.start() for mm in re.finditer(WORD + re.escape(ln) + WEND, body)]
        if not lpos:
            continue
        for pn, pt in params:
            if pt != lt:
                continue
            ppos = [mm.start() for mm in re.finditer(WORD + re.escape(pn) + WEND, body)]
            if ppos and max(ppos) > min(lpos):
                continue  # the parameter is still read after the local starts
            keep = [x for x in decls if x != d]
            nb = re.sub(WORD + re.escape(ln) + WEND, pn, body)
            nt = t[:m.start()] + ((NL + 'var ' + ' '.join(x + ';' for x in keep)) if keep else '') + NL + 'begin' + NL + nb
            u = f"{g['unit']}R{len(out)}"
            out.append(dict(g, unit=u, text=nt.replace(g['unit'], u), symbol=g['symbol'].replace(g['unit'], u)))
            if len(out) >= cap:
                return out
    return out


def _pure_locals(g):
    """(name, expression) of locals assigned exactly once from a pure expression (inline mode's test)."""
    m = VAR.search(g['text'])
    if not m:
        return []
    body = g['text'][m.end():]
    res = []
    for d in [d.strip() for d in m[1].split(';') if d.strip()]:
        nm = d.split(':')[0].strip()
        assigns = re.findall(r'(?m)^[ \t]*' + re.escape(nm) + r' := (.*);[ \t]*$', body)
        if len(assigns) != 1:
            continue
        ex = assigns[0].strip()
        toks = re.findall(r'[A-Za-z_][A-Za-z_0-9.]*|\S', ex)
        if toks and all(PURE_TOKEN.fullmatch(t) for t in toks) and not any(t.startswith('dep_') or '.dep_' in t for t in toks):
            res.append((nm, ex))
    return res


def main():
    ap = argparse.ArgumentParser(); ap.add_argument('work'); ap.add_argument('lifts'); ap.add_argument('proved')
    ap.add_argument('--max', type=int, default=24); ap.add_argument('--mode', default='order', choices=('order', 'inline', 'with', 'param'))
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
    gen = {'order': variants, 'inline': inline_variants, 'with': with_variants, 'param': param_variants}[a.mode]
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
