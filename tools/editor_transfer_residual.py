"""Residual game -> editor transfer: unplaced game functions, bad placements, TLS / RTL / label-entry profiles.

tools/editor_transfer_prove.py and tools/editor_transfer_profiles.py prove Act 1 game bodies G byte-exact in
editor.exe (G -> E with the unchanged Act 1 provers). This tool works on what they leave over, importing them
(and the Act 1 profile modules) unchanged:

1. Placement repair. A census of the external data pairs of every placed body (editor_transfer_prove.pairs, else
   editor_transfer_profiles.census) finds game data addresses bound to several editor addresses. Unproved bodies on the
   minority side of such a conflict are bad placements (a structurally identical body of another unit) and are
   demoted to unplaced.
2. Unplaced game functions (transfer.json editor_va null, plus demoted). The editor window between the editor ends of
   the nearest placed game neighbours (else the neighbour-delta prediction) is searched for masked-equal bodies
   (editor_transfer_map.Image masking) and for unowned catalog functions of the same size; each candidate is proved with
   the body's Act 1 profile (editor_transfer_profiles.prove / default_diag). Rounds repeat while new placements make
   callees resolvable.
3. Data bindings: those of transfer_proofs.json and transfer_proofs_profiles.json, plus new pairs admitted only if
   one-to-one over the census of all placed bodies, disjoint from the existing bindings, and consistent with every
   body proved here.
4. Profiles pinned to game runtimes are used with the editor values set on the imported modules at run time (no module
   edited): d7_tls_link.GETTLS_NATIVE := editor @GetTls (the transfer image of game 0x407D4C), the exception runtimes
   of d7_basm_label_entry / d7_rtl_except_handler(_v2) := editor @HandleAnyException/@HandleOnException/@HandleFinally.
   TLS displacements are bound like data: game TLS offset -> editor TLS offset, one-to-one over every TLS site of
   the bodies attempted, the editor offset inside the editor TLS template.
5. Bodies that still do not prove get their best editor candidate (instruction-sequence similarity inside the window)
   and a diff classification in .local/ed2/changed_functions.json, for editing the Act 1 source to the editor
   version.

Every receipt is checked like editor_transfer_profiles.finish: G with the recorded fields written equals E.

    python tools/editor_transfer_residual.py

Output (local): .local/ed2/transfer_proofs_residual.json (shape of transfer_proofs_profiles.json),
                .local/ed2/changed_functions.json
"""
import bisect
import collections
import difflib
import json
import re
import sys
import time
import traceback
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
import editor_transfer_map as M  # noqa: E402
import editor_transfer_prove as T  # noqa: E402
import editor_transfer_profiles as P  # noqa: E402

al, W = T.al, T.W
# Act 1 profiles editor_transfer_profiles.PROFILES does not list (same call styles; modules imported unchanged)
P.PROFILES.update({
    'd7-except-near-finally-v5': ('d7_except_near_finally', 'prove', P.EXCEPT),
    'd7-except-compiler-tail-dead-done-v1': ('d7_except_tail_dead_done', 'prove', P.EXCEPT),
    'd7-except-pop-leave-v1': ('d7_except_pop_leave', 'prove', P.EXCEPT),
    'd7-3ds-material-typed-except-finally-v1': ('d7_material_typed_link', 'prove', P.CASE),
    'd7-basm-indirect-condjump-v1': ('d7_basm_indirect_condjump', 'prove', P.CASE),
})
MAX_CATALOG_STARTS = 400
LOCAL = ROOT / '.local/ed2'
G_GETTLS = 0x407D4C
G_EXCEPT = (0x404A68, 0x404B94)  # game @HandleAnyException, @HandleOnException
WINDOW_SLACK = 8192


def hx(v):
    return '%08X' % v


# ------------------------------------------------------------------------------------------------ state

class State:
    def __init__(self):
        T.init()
        self.tmap = json.loads((LOCAL / 'transfer.json').read_text(encoding='utf-8'))['map']
        base = json.loads((LOCAL / 'transfer_proofs.json').read_text(encoding='utf-8'))
        prof = json.loads((LOCAL / 'transfer_proofs_profiles.json').read_text(encoding='utf-8'))
        self.proofs_before = {v['game_va']: v for v in list(base['proofs'].values()) + list(prof['proofs'].values())}
        self.prof_failures = {int(k, 16): v for k, v in prof['failures'].items()}
        self.base_bindings = {int(k, 16): int(v, 16) for k, v in base['data_bindings'].items()}
        self.base_bindings.update({int(k, 16): int(v, 16) for k, v in prof['new_data_bindings'].items()})
        self.bind = dict(self.base_bindings)
        self.taken = set(self.bind.values())
        self.new_bind = {}
        self.place = {int(k, 16): [v['size'], v['editor_va']] for k, v in self.tmap.items() if v.get('editor_va')}
        self.size = {int(k, 16): v['size'] for k, v in self.tmap.items()}
        self.rows = P.load_rows()
        W['lp'] = {k: {kk: vv for kk, vv in v.items() if kk in ('link_proof', '_source', '_routine', 'name', 'unit')}
                   for k, v in self.rows.items()}
        W['data'] = self.bind
        W['new'] = set()
        cat = json.loads((LOCAL / 'catalog.json').read_text(encoding='utf-8'))['items']
        self.cat = sorted((i['va'], i['size'], i) for i in cat if i['kind'] == 'function')
        self.bounds = sorted({i['va'] for i in cat} | {i['va'] + i['size'] for i in cat})
        self.cat_va = [c[0] for c in self.cat]
        self.game = M.Image(str(T.GAME), M.GAME_SHA)
        self.editor = M.Image(str(T.EDITOR), M.EDITOR_SHA)
        self.sync()

    def sync(self):
        rows = sorted((g, s, e) for g, (s, e) in self.place.items())
        W['rows'] = rows
        W['starts'] = [r[0] for r in rows]
        self.pg = W['starts']
        # editor ranges owned by proofs (before or here) and by placements
        self.owned = sorted((v['editor_va'], v['editor_va'] + v['size']) for v in self.proofs_before.values())
        self.owned_va = [o[0] for o in self.owned]

    def is_owned(self, eva, size):
        i = bisect.bisect_right(self.owned_va, eva + size - 1) - 1
        return i >= 0 and self.owned[i][1] > eva

    def profile(self, gva):
        r = self.rows.get(gva)
        return (r.get('link_proof') or {}).get('cfg_profile', 'default') if r else 'no_layer_row'


# ------------------------------------------------------------------------------------------------ census

def body_pairs(gva, size, eva):
    """External data pairs of one placement (editor_transfer_prove.pairs, else relocated-cell census)."""
    _, why, data = T.pairs((gva, size, eva))
    if not why:
        return data or []
    if why == 'code_target_disagrees_with_transfer_map':
        pass
    _, pr = P.census((gva, size, eva))
    return pr or []


def census(st):
    t0 = time.time()
    per = {}
    for gva, (size, eva) in st.place.items():
        per[gva] = body_pairs(gva, size, eva)
    print('census %d bodies %.1fs' % (len(per), time.time() - t0), flush=True)
    return per


def conflicts(per):
    g2e = collections.defaultdict(collections.Counter)
    e2g = collections.defaultdict(collections.Counter)
    for gva, pr in per.items():
        for g, e in set(pr):
            g2e[g][e] += 1
            e2g[e][g] += 1
    return g2e, e2g


def demote(st, per):
    """Unproved bodies on the minority side of a conflicting data target: placements of another unit's body."""
    g2e, e2g = conflicts(per)
    proved = set(st.proofs_before)
    out = {}
    for g, c in g2e.items():
        if len(c) < 2:
            continue
        (best, n1), (_, n2) = c.most_common(2)
        if n1 == n2:
            continue
        for gva, pr in per.items():
            if gva in proved:
                continue
            if any(gg == g and e != best for gg, e in pr):
                out.setdefault(gva, []).append('%08X->%08X (majority %08X x%d)' % (
                    g, next(e for gg, e in pr if gg == g), best, n1))
    return out


# ------------------------------------------------------------------------------------------------ candidates

def neighbours(st, gva):
    i = bisect.bisect_left(st.pg, gva)
    prev = W['rows'][i - 1] if i > 0 else None
    nxt = W['rows'][i] if i < len(W['rows']) and W['rows'][i][0] != gva else (
        W['rows'][i + 1] if i + 1 < len(W['rows']) else None)
    return prev, nxt


def windows(st, gva, size):
    prev, nxt = neighbours(st, gva)
    out = []
    if prev and nxt:
        lo, hi = prev[2] + prev[1], nxt[2]
        game_gap = nxt[0] - (prev[0] + prev[1])
        if 0 <= hi - lo <= 4 * game_gap + WINDOW_SLACK:
            out.append((lo, hi))
    if not out:
        for n in (prev, nxt):
            if n:
                d = n[2] - n[0]
                out.append((gva + d - WINDOW_SLACK, gva + d + size + WINDOW_SLACK))
    return out


def catalog_in(st, lo, hi):
    i = bisect.bisect_left(st.cat_va, lo)
    while i > 0 and st.cat[i - 1][0] + st.cat[i - 1][1] > lo:
        i -= 1
    out = []
    while i < len(st.cat) and st.cat[i][0] < hi:
        out.append(st.cat[i])
        i += 1
    return out


def masked_hits(st, gva, size, lo, hi):
    g, e = st.game, st.editor
    s = gva - g.code_va
    if s < 0 or s + size > len(g.m):
        return []
    needle = g.m[s:s + size]
    lo, hi = max(0, lo - e.code_va), min(len(e.m), hi - e.code_va)
    out, j = [], e.m.find(needle, lo, hi)
    while j >= 0 and len(out) < 16:
        if e.mask[j:j + size] == g.mask[s:s + size]:
            out.append(e.code_va + j)
        j = e.m.find(needle, j + 1, hi)
    return out


def ends_at_boundary(st, end):
    """``end`` is a catalog item boundary, or alignment filler runs from it to one."""
    i = bisect.bisect_left(st.bounds, end)
    if i < len(st.bounds) and st.bounds[i] == end:
        return True
    if i == len(st.bounds) or st.bounds[i] - end > 16:
        return False
    gap = al.image_bytes(W['e'], end, st.bounds[i] - end)
    return P.filler_run(gap, 0) == len(gap)


def candidates(st, gva, size):
    out, seen = [], set()
    wins = windows(st, gva, size)
    if gva in st.base_bindings:  # callers proved before bound this unmapped code address (one-to-one)
        e = st.base_bindings[gva]
        seen.add(e)
        out.append((e, 'caller_binding'))
    for lo, hi in wins:
        for e in masked_hits(st, gva, size, lo, hi):
            if e not in seen:
                seen.add(e)
                out.append((e, 'masked_equal'))
    for lo, hi in wins:
        for va, sz, _ in catalog_in(st, lo, hi):
            if sz == size and va not in seen:
                seen.add(va)
                out.append((va, 'catalog_same_size'))
    v = st.tmap.get(hx(gva), {})
    for e in v.get('candidates', []):
        if e not in seen:
            seen.add(e)
            out.append((e, 'map_candidate'))
    # catalog functions of another size starting in the window: the catalog may split or merge editor routines
    starts = []
    for lo, hi in wins:
        starts += [va for va, sz, _ in catalog_in(st, lo, hi) if va not in seen and lo <= va < hi]
    starts = sorted(set(starts), key=lambda va: min(abs(va - lo) for lo, _ in wins))
    for va in starts[:MAX_CATALOG_STARTS]:
        seen.add(va)
        if ends_at_boundary(st, va + size):
            out.append((va, 'catalog_start'))
    return [(e, how) for e, how in out if not st.is_owned(e, size)], wins


# ------------------------------------------------------------------------------------------------ proving

def admissible(st, pr, g2e, e2g):
    """New data pairs of one body, or None if a pair conflicts."""
    new = {}
    for g, e in pr:
        if g in st.bind:
            if st.bind[g] != e:
                return None
            continue
        if e in st.taken or set(g2e.get(g, {})) - {e} or set(e2g.get(e, {})) - {g}:
            return None
        if new.setdefault(g, e) != e:
            return None
    if len(set(new.values())) != len(new):
        return None
    return new


def editor_runtimes():
    return dict(gettls=T.code_map(G_GETTLS), any=T.code_map(G_EXCEPT[0]), on=T.code_map(G_EXCEPT[1]))


def patch_modules(rt):
    """The editor's runtime addresses on the imported profile modules (pinned to the game image as native)."""
    import d7_tls_link as TLS
    import d7_basm_label_entry as LABEL
    import d7_rtl_except_handler as RTL
    import d7_rtl_except_handler_v2 as RTL2
    TLS.GETTLS_NATIVE = rt['gettls']
    LABEL.EXCEPT_RUNTIMES = (rt['any'], rt['on'])
    LABEL.link.EXCEPT_RUNTIMES = frozenset(LABEL.EXCEPT_RUNTIMES)
    for mod in (RTL, RTL2._impl):
        mod.FINALLY = T.E_FINALLY
        mod.EXCEPT_RUNTIMES = (rt['any'], rt['on'], T.E_FINALLY)
        mod.link.EXCEPT_RUNTIMES = frozenset(mod.EXCEPT_RUNTIMES)
    RTL2.EXCEPT_RUNTIMES, RTL2.FINALLY = RTL2._impl.EXCEPT_RUNTIMES, RTL2._impl.FINALLY
    return TLS, LABEL, RTL, RTL2


TLS_PROFILES = ('d7-threadvar-tls-v1', 'd7-threadvar-tls-except-v1', 'd7-rtl-except-handler-v1',
                'd7-rtl-except-handler-v2', 'd7-basm-label-entry-v1')


def tls_values(mods, profile, code, va, runtimes):
    TLS, _, RTL, RTL2 = mods
    if profile.startswith('d7-rtl-except-handler'):
        sites = (RTL if profile.endswith('v1') else RTL2).tls_sites(code, va, runtimes)
        return [(s['call'], a['instruction'], a['offset'], a['value']) for s in sites for a in s['accesses']]
    return [(s['call'], s['instruction'], s['offset'], s['value']) for s in TLS.tls_sites(code, va, runtimes)]


def tls_bindings(st, mods, jobs):
    """game TLS offset -> editor TLS offset, one-to-one over every TLS site of the jobs."""
    rt = editor_runtimes()
    e_start, e_size = mods[0].native_tls(W['e'])
    fwd, bwd, bad = collections.defaultdict(set), collections.defaultdict(set), []
    symbols = {}
    for gva, size, eva, profile in jobs:
        if profile == 'd7-basm-label-entry-v1':
            continue
        G, E = T.body(W['g'], gva, size), T.body(W['e'], eva, size)
        try:
            a = tls_values(mods, profile, G, gva, {G_GETTLS})
            b = tls_values(mods, profile, E, eva, {rt['gettls']})
        except al.LinkFailure as ex:
            bad.append((gva, ex.args[0]))
            continue
        if [x[:3] for x in a] != [x[:3] for x in b]:
            bad.append((gva, 'tls_site_layout_differs'))
            continue
        lp = st.rows.get(gva, {}).get('link_proof') or {}
        sites = lp.get('tls_sites') or []
        if isinstance(sites, str):
            sites = eval(sites) if sites.endswith(']') else []  # noqa: S307 (own Act 1 manifest, repr of a list)
        for s in sites:
            symbols[s['native_tls_offset']] = (s['symbol'], s['native_va'])
        for x, y in zip(a, b):
            fwd[x[3]].add(y[3])
            bwd[y[3]].add(x[3])
    tls = {}
    for g, es in fwd.items():
        if len(es) == 1 and len(bwd[next(iter(es))]) == 1 and 0 <= next(iter(es)) < e_size:
            e = next(iter(es))
            sym, gv = symbols.get(g, ('tls+%x' % g, None))
            tls[g] = dict(symbol=sym, native_offset=e, native_va=e_start + e, game_tls_va=gv, compiled_offset=g,
                          witness_va=None, slot_va=None)
    return tls, bad


def prove_special(st, mods, tls, job):
    """TLS / RTL exception handler / BASM label entry bodies with the editor runtimes patched in."""
    TLS, LABEL, RTL, RTL2 = mods
    gva, size, eva, profile = job
    rt = editor_runtimes()
    G, E = T.body(W['g'], gva, size), T.body(W['e'], eva, size)
    b = P.Bindings({T.G_FINALLY: T.E_FINALLY, G_GETTLS: rt['gettls'], G_EXCEPT[0]: rt['any'], G_EXCEPT[1]: rt['on']})
    args = (G, gva, W['g'], E, eva, W['e'], b)
    row = W['lp'].get(gva, {})
    if profile == 'd7-threadvar-tls-v1':
        result = TLS.prove(*args, tls, finally_handlers=(T.E_FINALLY,))
    elif profile == 'd7-threadvar-tls-except-v1':
        grt = {k: int(v) for k, v in row['link_proof']['native_runtimes'].items()}
        ert = P.mapped_runtimes(grt)
        for k, v in grt.items():
            dict.__setitem__(b, v, ert[k])
        result = TLS.prove_except(*args, tls, compiled_runtimes=grt, native_runtimes=ert)
    elif profile.startswith('d7-rtl-except-handler'):
        kw = P.source_args(row)
        mod = RTL if profile.endswith('v1') else RTL2
        result = mod.prove(*args, tls, source=kw['source'], routine=kw['routine'], compiled_finally=T.G_FINALLY)
    elif profile == 'd7-basm-label-entry-v1':
        kw = P.source_args(row)
        result = LABEL.prove(*args, finally_handlers=(T.E_FINALLY,), compiled_finally=T.G_FINALLY, **kw)
    else:
        raise al.LinkFailure('not_special')
    patches = result['patches'] if isinstance(result, dict) else result
    extra = {k: v for k, v in result.items() if k in ('tls_sites', 'labels', 'computed', 'seh_fs',
                                                       'compiled_except_handlers')} if isinstance(result, dict) else {}
    # TLS displacements are not address fields: write them before the receipt check
    norm = bytearray(G)
    for s in extra.get('tls_sites', ()):
        norm[s['offset']:s['offset'] + 4] = s['native_tls_offset'].to_bytes(4, 'little')
    p, _ = P.finish(patches, gva, eva, bytes(norm), E)
    extra['runtime_patch'] = {'gettls': [G_GETTLS, rt['gettls']], 'except': [list(G_EXCEPT), [rt['any'], rt['on']]],
                              'finally': [T.G_FINALLY, T.E_FINALLY]}
    return dict(cfg_profile=profile, act1_cfg_profile=profile, editor_va=eva, game_va=gva, size=size,
                game_sha256=al.sha(G), editor_sha256=al.sha(E), patches=p,
                receipt=json.loads(json.dumps(extra, default=str)))


def section(pe, va):
    s = pe.get_section_by_rva(va - pe.OPTIONAL_HEADER.ImageBase)
    return s.Name.rstrip(b'\0').decode('latin1') if s else None


_UNRESOLVED = re.compile(r'(?:unresolved_address_identity: |unbound_operand_0x)([0-9a-f]{6,8})(?: -> |_0x)([0-9a-f]{6,8})')


def unresolved_pair(st, reason, gva, size, eva, g2e, e2g):
    """An address pair a prover could not resolve, if it may be bound like editor_transfer_prove's data: outside both
    bodies, not a transferred code target, same section kind, one-to-one over the census and the existing bindings."""
    m = _UNRESOLVED.search(reason or '')
    if not m:
        return None
    g, e = int(m.group(1), 16), int(m.group(2), 16)
    if gva <= g < gva + size or eva <= e < eva + size or T.code_map(g) is not None:
        return None
    if g in st.bind or e in st.taken or set(g2e.get(g, {})) - {e} or set(e2g.get(e, {})) - {g}:
        return None
    if section(W['g'], g) is None or section(W['g'], g) != section(W['e'], e):
        return None
    return g, e


def attempt(st, job, g2e, e2g, mods=None, tls=None):
    gva, size, eva, profile = job
    extra = {}
    for _ in range(8):
        reason, proof, new = attempt1(st, job, g2e, e2g, mods, tls)
        if proof:
            st.new_bind.update(extra)
            if extra:
                proof.setdefault('receipt', {})['unresolved_bindings'] = {hx(g): hx(e) for g, e in extra.items()}
            return reason, proof, new
        pair = unresolved_pair(st, reason, gva, size, eva, g2e, e2g)
        if pair is None:
            break
        st.bind[pair[0]] = pair[1]
        st.taken.add(pair[1])
        extra[pair[0]] = pair[1]
    for g, e in extra.items():
        del st.bind[g]
        st.taken.discard(e)
    return reason, None, None


def attempt1(st, job, g2e, e2g, mods=None, tls=None):
    gva, size, eva, profile = job
    try:
        pr = body_pairs(gva, size, eva)
    except Exception:  # noqa: BLE001
        pr = []
    new = admissible(st, pr, g2e, e2g)
    if new is None:
        return 'inconsistent_data_binding', None, None
    st.bind.update(new)
    try:
        if profile in TLS_PROFILES and mods is not None:
            try:
                proof = prove_special(st, mods, tls, job)
                reason = None
            except al.LinkFailure as ex:
                reason, proof = ex.args[0], None
        else:
            f = P.default_diag if profile in ('default', 'no_layer_row') else P.prove
            _, reason, detail, proof = f(job)
            if reason:
                reason = reason if not detail or detail == reason else reason + ': ' + str(detail)[:120]
    except Exception as ex:  # noqa: BLE001
        reason, proof = 'error:' + type(ex).__name__ + ' ' + str(ex)[:100] + ' ' + traceback.format_exc().splitlines()[-3][:80], None
    if proof is None:
        for g in new:
            del st.bind[g]
        return reason, None, None
    st.taken.update(new.values())
    st.new_bind.update(new)
    return None, proof, new


# ------------------------------------------------------------------------------------------------ diff

_NUM = re.compile(r'0x[0-9a-f]+|\b\d+\b')


def tokens(code, va, size):
    import capstone
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    out = []
    for i in md.disasm(code, va):
        if i.address >= va + size:
            break
        out.append(i)
    while out and (out[-1].bytes in (b'\x00\x00', b'\x90', b'\xcc', b'\x8b\xc0') or
                   out[-1].mnemonic == 'lea' and out[-1].bytes in (b'\x8d\x40\x00', b'\x8d\x76\x00', b'\x8d\x49\x00')):
        out.pop()
    return out


def norm(i, lo, hi):
    def rep(m):
        v = int(m.group(0), 0)
        if lo <= v < hi:
            return 'L'
        return 'A' if v >= 0x400000 else m.group(0)
    return i.mnemonic + ' ' + _NUM.sub(rep, i.op_str)


def coarse(i):
    return i.mnemonic + ' ' + _NUM.sub('N', i.op_str)


def classify(st, gva, gsize, eva, esize):
    G, E = al.image_bytes(W['g'], gva, gsize), al.image_bytes(W['e'], eva, esize)
    gi, ei = tokens(G, gva, gsize), tokens(E, eva, esize)
    gt, et = [coarse(i) for i in gi], [coarse(i) for i in ei]
    sm = difflib.SequenceMatcher(None, gt, et, autojunk=False)
    cats, ex = collections.Counter(), []

    def mem(i):
        return '[' in i.op_str

    def calls(seq):
        return [i for i in seq if i.mnemonic == 'call']
    for op, a1, a2, b1, b2 in sm.get_opcodes():
        if op == 'equal':
            # same shape: compare constants / displacements / mapped targets
            for x, y in zip(gi[a1:a2], ei[b1:b2]):
                if norm(x, gva, gva + gsize) == norm(y, eva, eva + esize):
                    xa = [int(v, 0) for v in _NUM.findall(x.op_str)]
                    ya = [int(v, 0) for v in _NUM.findall(y.op_str)]
                    for u, v in zip(xa, ya):
                        if u >= 0x400000 and v >= 0x400000 and not (gva <= u < gva + gsize):
                            m = T.code_map(u)
                            if m is not None and m != v:
                                cats['different_callee' if x.mnemonic == 'call' else 'different_code_target'] += 1
                                if len(ex) < 6:
                                    ex.append(dict(op='callee', game='%x: %s %s' % (x.address - gva, x.mnemonic, x.op_str),
                                                   editor='%x: %s %s' % (y.address - eva, y.mnemonic, y.op_str)))
                            elif m is None and u in st.bind and st.bind[u] != v:
                                cats['different_global'] += 1
                    continue
                xn, yn = _NUM.findall(x.op_str), _NUM.findall(y.op_str)
                kind = 'different_constant'
                if mem(x) and any('[' in s and re.search(r'[+-] (0x[0-9a-f]+|\d+)\]', s) for s in (x.op_str,)):
                    if re.findall(r'[+-] (?:0x[0-9a-f]+|\d+)\]', x.op_str) != re.findall(r'[+-] (?:0x[0-9a-f]+|\d+)\]', y.op_str):
                        kind = 'different_field_offset'
                if x.mnemonic in ('call', 'jmp') or x.mnemonic.startswith('j'):
                    kind = 'different_branch_target'
                cats[kind] += 1
                if len(ex) < 6:
                    ex.append(dict(op=kind, game='%x: %s %s' % (x.address - gva, x.mnemonic, x.op_str),
                                   editor='%x: %s %s' % (y.address - eva, y.mnemonic, y.op_str)))
        elif op in ('insert', 'delete', 'replace'):
            ins, dels = ei[b1:b2], gi[a1:a2]
            if op == 'replace' and a2 - a1 == b2 - b1 and all(x.mnemonic == y.mnemonic for x, y in zip(dels, ins)):
                k = 'different_operands'
                if all(mem(x) for x in dels):
                    k = 'different_field_offset'
                cats[k] += 1
            else:
                if calls(ins) and len(calls(ins)) > len(calls(dels)):
                    cats['extra_call'] += 1
                if calls(dels) and len(calls(dels)) > len(calls(ins)):
                    cats['missing_call'] += 1
                if sum(map(mem, ins)) > sum(map(mem, dels)):
                    cats['extra_field_access'] += 1
                if sum(map(mem, dels)) > sum(map(mem, ins)):
                    cats['missing_field_access'] += 1
                cats['extra_code' if len(ins) > len(dels) else 'missing_code' if len(dels) > len(ins)
                     else 'replaced_code'] += 1
            if len(ex) < 6:
                ex.append(dict(op=op, game=['%x: %s %s' % (x.address - gva, x.mnemonic, x.op_str) for x in dels[:4]],
                               editor=['%x: %s %s' % (y.address - eva, y.mnemonic, y.op_str) for y in ins[:4]]))
    return sm.ratio(), dict(cats), ex


def best_candidate(st, gva, size, wins, tried):
    pool = {}
    for lo, hi in wins:
        for va, sz, item in catalog_in(st, lo, hi):
            if 0.4 * size <= sz <= 2.5 * size + 16 and not st.is_owned(va, sz):
                pool[va] = (sz, item)
    for e, _ in tried:
        pool.setdefault(e, (size, {}))
    bound = st.base_bindings.get(gva) or st.bind.get(gva)
    if bound is not None:
        i = bisect.bisect_left(st.cat_va, bound)
        if i < len(st.cat) and st.cat[i][0] == bound:
            pool = {bound: (st.cat[i][1], st.cat[i][2])}
    if not pool:
        return None
    G = al.image_bytes(W['g'], gva, size)
    gt = [coarse(i) for i in tokens(G, gva, size)]
    best = None
    for va, (sz, item) in pool.items():
        et = [coarse(i) for i in tokens(al.image_bytes(W['e'], va, sz), va, sz)]
        r = difflib.SequenceMatcher(None, gt, et, autojunk=False).ratio()
        if best is None or r > best[0]:
            best = (r, va, sz, item)
    if bound is not None and best and best[1] == bound:
        best = best + ('caller_binding',)
    return best


# ------------------------------------------------------------------------------------------------ main

def main():
    t0 = time.time()
    st = State()
    print('state %.1fs' % (time.time() - t0), flush=True)
    per = census(st)
    demoted = demote(st, per)
    print('demoted placements:', {hx(k): v for k, v in demoted.items()}, flush=True)
    for g in demoted:
        del st.place[g]
        per.pop(g, None)
    st.sync()
    g2e, e2g = conflicts(per)
    # the census without the demoted bodies: drop conflicting targets resolved by the demotion
    rt = editor_runtimes()
    print('editor runtimes', {k: hx(v) if v else None for k, v in rt.items()}, flush=True)
    mods = patch_modules(rt) if all(rt.values()) else None

    proved_g = set(st.proofs_before)
    unplaced = sorted({int(k, 16) for k, v in st.tmap.items() if not v.get('editor_va')} | set(demoted))
    retry = sorted(g for g in st.place if g not in proved_g)
    proofs, failures, how_found = {}, {}, {}
    tried_all = collections.defaultdict(list)
    tls = {}
    if mods:
        tls_jobs = [(g, st.place[g][0], st.place[g][1], st.profile(g)) for g in retry
                    if st.profile(g) in TLS_PROFILES]
        tls, tls_bad = tls_bindings(st, mods, tls_jobs)
        print('tls bindings', {hex(k): v['native_offset'] for k, v in tls.items()}, 'bad', tls_bad, flush=True)
    for rnd in range(6):
        progress = 0
        # placed but unproved bodies (profiles failures): retry at their placement
        for g in list(retry):
            size, eva = st.place[g]
            job = (g, size, eva, st.profile(g))
            reason, proof, _ = attempt(st, job, g2e, e2g, mods, tls)
            if proof:
                proofs[hx(eva)] = proof
                how_found[g] = 'placed'
                retry.remove(g)
                failures.pop(g, None)
                progress += 1
            else:
                failures[g] = dict(editor_va=hx(eva), size=size, act1_cfg_profile=job[3], reason=reason,
                                   detail=reason, placed=True)
        for g in list(unplaced):
            size = st.size[g]
            cands, wins = candidates(st, g, size)
            last = None
            for eva, how in cands:
                if any(e == eva for e, _ in tried_all[g]) and rnd and last is None and False:
                    continue
                job = (g, size, eva, st.profile(g))
                reason, proof, _ = attempt(st, job, g2e, e2g, mods, tls)
                if proof:
                    proofs[hx(eva)] = proof
                    st.place[g] = [size, eva]
                    st.proofs_before[g] = proof
                    st.sync()
                    how_found[g] = how
                    unplaced.remove(g)
                    failures.pop(g, None)
                    progress += 1
                    last = None
                    break
                tried_all[g].append((eva, how)) if (eva, how) not in tried_all[g] else None
                last = last or (eva, how, reason)
            else:
                failures[g] = dict(editor_va=hx(last[0]) if last else None, size=size, act1_cfg_profile=st.profile(g),
                                   reason=last[2] if last else 'no_candidate', detail=(last[1] if last else ''),
                                   placed=False, windows=[[hx(a), hx(b)] for a, b in wins])
        for g in proofs.values():
            st.proofs_before[g['game_va']] = g
        st.sync()
        print('round %d: +%d proofs (total %d, %d bytes) %.0fs' % (
            rnd + 1, progress, len(proofs), sum(p['size'] for p in proofs.values()), time.time() - t0), flush=True)
        if not progress:
            break

    # independent receipt check: G with the recorded fields written equals E
    for p in proofs.values():
        G = bytearray(al.image_bytes(W['g'], p['game_va'], p['size']))
        for s in p['receipt'].get('tls_sites', ()):
            G[s['offset']:s['offset'] + 4] = int(s['native_tls_offset']).to_bytes(4, 'little')
        for q in p['patches']:
            v = q['editor_target']
            if q['relative']:  # rel8/rel32 is the last field of a branch instruction
                v -= p['editor_va'] + q['offset'] + q['width']
            G[q['offset']:q['offset'] + q['width']] = (v & ((1 << (8 * q['width'])) - 1)).to_bytes(q['width'], 'little')
        assert bytes(G) == al.image_bytes(W['e'], p['editor_va'], p['size']), hx(p['game_va'])
    # no editor byte claimed twice (proofs before this tool and here)
    spans = sorted((v['editor_va'], v['editor_va'] + v['size'], v['game_va']) for v in st.proofs_before.values())
    clash = [(hx(a[2]), hx(b[2])) for a, b in zip(spans, spans[1:]) if b[0] < a[1]]
    assert all(int(x, 16) not in {p['game_va'] for p in proofs.values()} and int(y, 16) not in
               {p['game_va'] for p in proofs.values()} for x, y in clash), clash
    # final one-to-one check of the new bindings over the census and every proof made here
    g2e2, e2g2 = collections.defaultdict(set), collections.defaultdict(set)
    for gva, pr in per.items():
        for g, e in pr:
            g2e2[g].add(e)
            e2g2[e].add(g)
    for g, e in st.new_bind.items():
        assert g2e2.get(g, {e}) <= {e} and e2g2.get(e, {g}) <= {g} and e not in set(st.base_bindings.values()), hx(g)

    # changed functions
    changed = {}
    cats_total, reasons = collections.Counter(), collections.Counter()
    for g, f in sorted(failures.items()):
        size = f['size']
        reasons[f['reason'].split(':')[0]] += 1
        if f.get('placed'):
            eva = int(f['editor_va'], 16)
            best = (1.0, eva, size, {}, 'placement')
            # the plain editor_transfer_prove verdict on this body (its first failure class)
            _, why, data = T.pairs((g, size, eva))
            if not why:
                _, why, _ = T.prove((g, size, eva, dict(data or ())))
                why = 'prove:' + why if why else 'plain_prover_ok_with_bindings'
            f['plain_prover'] = why
        else:
            _, wins = candidates(st, g, size)
            best = best_candidate(st, g, size, wins, tried_all[g])
        row = st.rows.get(g, {})
        rec = dict(game_size=size, act1_cfg_profile=f['act1_cfg_profile'], unit=row.get('unit'), name=row.get('name'),
                   placed=bool(f.get('placed')), prove_failure=f['reason'], plain_prover=f.get('plain_prover'))
        masked_equal = best is not None and best[2] == size and st.game.equal(
            g - st.game.code_va, st.editor, best[1] - st.editor.code_va, size)
        if best is None or (len(best) < 5 and best[0] < 0.35):
            rec.update(editor_va=None, classification=['absent_in_editor'] if best is None else ['no_similar_body'],
                       best_similarity=round(best[0], 3) if best else None,
                       best_editor_va=hx(best[1]) if best else None)
            cats_total[rec['classification'][0]] += 1
        else:
            ratio, eva, esz = best[0], best[1], best[2]
            r2, cats, ex = classify(st, g, size, eva, esz)
            labels = sorted(cats, key=lambda k: -cats[k])
            if masked_equal and not cats.get('different_global') and not cats.get('different_callee'):
                labels, cats, ex = ['prover_limit'], {}, []
            if not labels:
                labels = ['address_only'] if esz == size else ['size_only']
            if labels == ['address_only'] and not f['reason'].startswith(('non_address_bytes_differ',
                                                                            'instruction_boundaries_differ')):
                # same instructions, constants and mapped targets: the source needs no edit, the prover refuses
                labels = ['prover_limit']
            rec.update(editor_va=hx(eva), editor_size=esz, similarity=round(r2, 3), classification=labels,
                       candidate_from=best[4] if len(best) > 4 else 'window_similarity',
                       counts=cats, examples=ex, editor_catalog_name=best[3].get('name') if best[3] else None)
            for k in labels:
                cats_total[k] += 1
        changed[hx(g)] = rec
    by_class = collections.Counter(v['classification'][0] for v in changed.values())
    (LOCAL / 'changed_functions.json').write_text(json.dumps(dict(
        schema=1, generator='tools/editor_transfer_residual.py',
        note='Game functions (Act 1 accepted) not proved in editor.exe: best editor candidate and diff classification.',
        stats=dict(functions=len(changed), bytes=sum(v['game_size'] for v in changed.values()),
                   primary_classification=dict(by_class.most_common()), all_labels=dict(cats_total.most_common()),
                   prove_failures=dict(reasons.most_common())),
        functions=changed), indent=1), encoding='utf-8')

    per_how = collections.Counter(how_found.values())
    stats = dict(proved=len(proofs), proved_bytes=sum(p['size'] for p in proofs.values()),
                 proved_by=dict(per_how), proved_by_profile=dict(collections.Counter(p['cfg_profile'] for p in proofs.values())),
                 new_data_bindings=len(st.new_bind), tls_bindings=len(tls),
                 conflict_minority_placements={hx(k): v for k, v in demoted.items()},
                 newly_placed={hx(g): hx(st.place[g][1]) for g in how_found if how_found[g] != 'placed'},
                 unproved=len(failures), unproved_bytes=sum(f['size'] for f in failures.values()),
                 failures=dict(reasons.most_common()),
                 placed_unproved_plain_prover=dict(collections.Counter(
                     f['plain_prover'].split(':')[0] + ':' + f['plain_prover'].split(':')[1] if f['plain_prover'].startswith('prove:')
                     else f['plain_prover'] for f in failures.values() if f.get('placed')).most_common()),
                 seconds=round(time.time() - t0, 1))
    (LOCAL / 'transfer_proofs_residual.json').write_text(json.dumps(dict(
        schema=1, stats=stats, new_data_bindings={hx(g): hx(e) for g, e in sorted(st.new_bind.items())},
        failures={hx(g): f for g, f in failures.items()}, proofs=proofs)), encoding='utf-8')
    print(json.dumps({k: v for k, v in stats.items() if k not in ('newly_placed', 'conflict_minority_placements')}, indent=1))
    print('changed_functions:', len(changed), dict(by_class.most_common()))


if __name__ == '__main__':
    main()
