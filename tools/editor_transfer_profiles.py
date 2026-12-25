"""Prove Act 1 game bodies byte-exact in editor.exe by transfer, for bodies whose Act 1 proof used a cfg_profile.

tools/editor_transfer_prove.py proves game body G -> editor body E with the plain Act 1 prover
(address_link.prove_body). Bodies whose Act 1 link proof needed a specialised CFG walk (case tables, SEH frames,
BASM jump tables, inline data, ...) fail there. Here each such body is proved with the *same* Act 1 profile module
that proved it compiled -> game, imported unchanged, now with G as the "compiled" side and E as the "native" side.

Bindings (as editor_transfer_prove.py):
  * code targets inside a transferred function: the transfer map (.local/ed2/transfer.json), offset preserved;
  * data targets: the globally one-to-one bindings of .local/ed2/transfer_proofs.json, plus new pairs found in the
    relocated cells of the bodies attempted here, admitted only if one-to-one over the relocated cells of *all*
    placed bodies and disjoint from the existing bindings;
  * @HandleFinally game 0x404D1C -> editor 0x404CEC.
Runtime identities a profile needs (exception runtimes, finally handlers) are the game values recorded in the Act 1
link proof ("native" side of Act 1), mapped to the editor through the transfer map; never guessed.

C bodies (bcc56-omf-replay-v1, bcc50-zlib104-omf-replay-v1) were proved in Act 1 by OMF fixup replay (no CFG prover
exists to import). They are proved here with address_link.prove_body on the body minus its trailing alignment
padding, the padding (NOP/INT3/zero bytes, no relocation) required byte-identical in both images
(profile tag 'transfer-c-trailing-pad-v1').

Every receipt is checked independently at the end: G with the recorded fields written equals E byte for byte.

    python tools/editor_transfer_profiles.py [--workers 3] [--profile P ...] [--default-only]

Output (local): .local/ed2/transfer_proofs_profiles.json
"""
import argparse
import collections
import glob
import importlib
import inspect
import json
import multiprocessing as mp
import struct
import sys
import time
import traceback
import types
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
import editor_transfer_prove as T  # noqa: E402

al = T.al
W = T.W
EXPERIMENTS = ROOT / 'decomp/experiments'

# profile -> (module, attribute, call style)
CASE, EXCEPT, NESTED, SWITCH, SOURCE, C_PAD, UNSUPPORTED = 'case', 'except', 'nested', 'switch', 'source', 'c', 'x'
PROFILES = {
    'bcc56-omf-replay-v1': (None, None, C_PAD),
    'bcc50-zlib104-omf-replay-v1': (None, None, C_PAD),
    'd7-guarded-dense-case-v1': ('d7_case_link', 'prove', CASE),
    'd7-basm-indirect-v1': ('d7_basm_indirect_link', 'prove', CASE),
    'd7-guarded-case-finally-v1': ('d7_case_finally_link', 'prove', CASE),
    'd7-guarded-two-level-case-v1': ('d7_case_byte_link', 'prove', CASE),
    'd7-guarded-two-level-case-v2': ('d7_case_byte_link_v2', 'prove', CASE),
    'd7-guarded-dense-case-record-copy-v1': ('d7_case_record_copy', 'prove', CASE),
    'd7-guarded-dense-case-copy-cmc-v1': ('d7_case_cmc', 'prove', CASE),
    'd7-guarded-dense-case-copy-v1': ('d7_case_copy_link', 'prove', CASE),
    'd7-guarded-case-opcodes-v1': ('d7_opcodes_case', 'prove', CASE),
    'd7-basm-indirect-ladder-v1': ('d7_basm_indirect_ladder', 'prove', CASE),
    'd7-basm-indirect-dead-v1': ('d7_basm_indirect_dead', 'prove', CASE),
    'd7-guarded-dense-case-finally-v1': ('save-replay-19/case_finally', 'prove', CASE),
    'd7-near-finally-v1': ('d7_near_finally_link', 'prove_body', CASE),
    'd7-dead-statement-v1': ('d7_dead_statement', 'prove', CASE),
    'd7-basm-dead-end-ret-v1': ('d7_basm_dead_end_ret', 'prove', CASE),
    'd7-basm-inline-data-v1': ('d7_basm_condjump_data', 'prove', CASE),
    'd7-basm-inline-data-loop-v1': ('d7_basm_inline_data_loop', 'prove', CASE),
    'd7-basm-align-pad-v1': ('d7_plain_imm_align_pad', 'prove', SOURCE),
    'd7-basm-label-entry-v1': ('d7_basm_label_entry', 'prove', SOURCE),
    'd7-except-complete-multiframe-v1': ('d7_except_link', 'prove', EXCEPT),
    'd7-except-multiframe-stack-v2': ('d7_except_link_v2', 'prove', EXCEPT),
    'd7-except-early-finally-v3': ('d7_except_link_v3', 'prove', EXCEPT),
    'd7-except-compiler-tail-v4': ('d7_except_link_v4', 'prove', EXCEPT),
    'd7-except-sparse-case-v6': ('d7_except_sparse_link', 'prove', EXCEPT),
    'd7-except-procvar-v1': ('d7_except_procvar_link', 'prove', EXCEPT),
    'd7-except-combo-v1': ('d7_except_combo', 'prove', EXCEPT),
    'd7-except-combo-jmp-v1': ('d7_except_combo_jmp', 'prove', EXCEPT),
    'd7-except-opcodes-v1': ('d7_opcodes_except', 'prove', EXCEPT),
    'd7-except-opcodes-v2': ('d7_except_opcodes_v2', 'prove', EXCEPT),
    'd7-except-dead-unlink-v1': ('d7_except_dead_unlink', 'prove', EXCEPT),
    'd7-except-dead-tail-v1': ('d7_except_dead_tail_link', 'prove', EXCEPT),
    'd7-except-class-constructor-catch-v1': ('d7_ctor_catch_link', 'prove', EXCEPT),
    'd7-regexpr-raise-finally-v1': ('d7_regexpr_raise', 'prove', EXCEPT),
    'd7-empty-except-managed-finally-v1': ('nested_save_link', 'prove', NESTED),
    'd7-single-empty-except-save-tail-v1': ('save-replay-38/empty_except', 'prove', NESTED),
    'd7-guarded-switch-multiframe-v1': ('d7_switch_link', 'prove', SWITCH),
    'd7-regexpr-bit-test-switch-v1': ('d7_regexpr_switch', 'prove', SWITCH),
    'd7-regexpr-first-set-switch-v1': ('d7_regexpr_first_set', 'prove', SWITCH),
    # GETTLS_NATIVE (0x407D4C) is pinned to the game image inside these modules: unusable with the editor as native.
    'd7-threadvar-tls-v1': (None, None, UNSUPPORTED),
    'd7-threadvar-tls-except-v1': (None, None, UNSUPPORTED),
    'd7-rtl-except-handler-v1': (None, None, UNSUPPORTED),
    'd7-rtl-except-handler-v2': (None, None, UNSUPPORTED),
}
PAD = {0x90, 0xCC, 0x00}


def module(name):
    if '/' in name:  # experiment checker loaded the way fixed_image_3ds_material.py loads it
        folder, leaf = name.split('/')
        package = '_c3_' + folder.replace('-', '_')
        if package not in sys.modules:
            ns = types.ModuleType(package)
            ns.__path__ = [str(EXPERIMENTS / folder)]
            sys.modules[package] = ns
        return importlib.import_module(package + '.' + leaf)
    return importlib.import_module(name)


class Bindings(dict):
    """Explicit pins + every code target through the transfer map + data bindings (evaluated on lookup)."""

    def get(self, key, default=None):
        if dict.__contains__(self, key):
            return dict.__getitem__(self, key)
        m = T.code_map(key)
        if m is not None:
            return m
        return W['data'].get(key, default)


def reloc_cells(pe, start, size):
    rel = W.setdefault('rel', {})
    if id(pe) not in rel:
        rel[id(pe)] = al.relocation_types(pe)
    r = rel[id(pe)]
    return {a - start for a in range(start, start + size) if r.get(a) == 3}


def reloc_pairs(gva, size, eva):
    """Relocated absolute cells of G and E at the same offsets -> [(game target, editor target)] or None."""
    go, eo = reloc_cells(W['g'], gva, size), reloc_cells(W['e'], eva, size)
    if go != eo:
        return None
    G, E = T.body(W['g'], gva, size + 3), T.body(W['e'], eva, size + 3)
    return [(struct.unpack_from('<I', G, o)[0], struct.unpack_from('<I', E, o)[0]) for o in sorted(go)]


def winit(data=None, rows=None, new=()):
    T.init()
    W['data'] = data or {}
    W['lp'] = rows or {}
    W['new'] = set(new)


def census(job):
    """Pass 1 over every placed body: external non-code relocated-cell pairs."""
    gva, size, eva = job[:3]
    try:
        p = reloc_pairs(gva, size, eva)
    except Exception:  # noqa: BLE001
        return gva, None
    if p is None:
        return gva, None
    return gva, [(g, e) for g, e in p if not gva <= g < gva + size and T.code_map(g) is None
                 and not al.ansi_literal(W['g'], g) and not al.resource_string_identity(W['g'], g)]


def mapped_runtimes(game):
    out = {}
    for k, v in game.items():
        m = T.code_map(v)
        if m is None:
            raise al.LinkFailure('runtime_not_transferred', '%s %08x' % (k, v))
        out[k] = m
    return out


def finish(result, gva, eva, G, E):
    """Normalise a profile's return value to (patches, extra receipt fields)."""
    extra = {}
    if isinstance(result, tuple):
        patches = result[0]
        if len(result) > 1:
            extra['game_shape'] = result[1]
        if len(result) > 2:
            extra['editor_shape'] = result[2]
    elif isinstance(result, dict):
        patches = result['patches']
        extra = {k: v for k, v in result.items() if k != 'patches'}
    else:
        patches = result
    out = bytearray(G)
    for p in patches:
        out[p['offset']:p['offset'] + p['width']] = bytes.fromhex(p['native_field_hex'])
    if bytes(out) != E:
        raise al.LinkFailure('receipt_does_not_reproduce_editor_body')
    for p in patches:
        # editor_transfer_prove never pins a literal-like field (it is proved by content): a literal read or an
        # AnsiString literal that a data binding pinned here must still have identical content in both images.
        t = p['compiled_target']
        if p.get('evidence') != 'pinned_symbol_binding' or T.code_map(t) is not None or t == T.G_FINALLY:
            continue
        if p.get('literal_read') and p['kind'] == 'image_memory':
            w = p.get('access_width') or 0
            a = al.readonly_literal(W['g'], t, w)
            if a is not None and a != al.readonly_literal(W['e'], p['native_target'], w):
                raise al.LinkFailure('bound_literal_content_differs', '%08x' % t)
        if p['kind'] == 'image_immediate':
            a = al.ansi_literal(W['g'], t)
            if a is not None and a != al.ansi_literal(W['e'], p['native_target']):
                raise al.LinkFailure('bound_ansi_literal_differs', '%08x' % t)
    return [{k: p[k] for k in ('offset', 'width', 'kind', 'relative', 'evidence', 'access_width', 'literal_read')
             if k in p} |
            {'game_target': p['compiled_target'], 'editor_target': p['native_target'],
             'dependency': p.get('dependency')} for p in patches], extra


FILLERS = (b'\x90', b'\xcc', b'\x8b\xc0', b'\x8d\x40\x00', b'\x8d\x76\x00', b'\x8d\x49\x00')


def filler_run(G, pos):
    """Alignment filler (NOP / INT3 / MOV EAX,EAX / 3-byte LEA r,[r+0]) starting at ``pos``: its end."""
    while pos < len(G):
        f = next((f for f in FILLERS if G.startswith(f, pos)), None)
        if f is None:
            break
        pos += len(f)
    return pos


def c_pad(G, gva, E, eva, b):
    """C bodies (OMF replay in Act 1): closed CFG pieces proved by address_link.prove_body, separated by alignment
    filler after a terminal instruction, optionally followed by an inert data tail (float/table constants after the
    last RET). Filler and tail must be byte-identical, carry no relocation in either image and the tail must not be
    the start of another transferred function. Each piece: the largest prefix (cut after a RET/JMP) that proves."""
    import capstone
    n = len(G)
    relocated = set()
    for pe, va in ((W['g'], gva), (W['e'], eva)):
        for o in reloc_cells(pe, va - 3, n + 3):
            relocated.update(range(o - 3, o + 1))
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    pieces, patches, gaps, pos = [], [], [], 0
    while pos < n:
        cuts = []
        for i in md.disasm(G[pos:], gva + pos):
            if i.mnemonic.startswith('ret') or i.mnemonic == 'jmp':
                cuts.append(i.address - gva + i.size)
        done = None
        for k in reversed(cuts):
            try:
                p = al.prove_body(G[pos:k], gva + pos, W['g'], E[pos:k], eva + pos, W['e'], b,
                                  finally_handlers=(T.E_FINALLY,))
            except al.LinkFailure:
                continue
            done = k
            break
        if done is None:
            break
        for q in p:
            q['offset'] += pos
        patches += p
        pieces.append([pos, done - pos])
        pos = filler_run(G, done)
        if pos > done:
            gaps.append([done, pos - done, 'filler'])
    if not pieces:
        raise al.LinkFailure('c_no_closed_piece')
    if pos < n:
        refs = [q for q in patches if gva + pos <= q['compiled_target'] < gva + n and not q['relative']]
        if not refs:
            raise al.LinkFailure('c_unproved_tail_unreferenced', str(pos))
        if T.callee(gva + pos)[0] != gva or any(gva + pos <= s < gva + n for s in W['starts']):
            raise al.LinkFailure('c_tail_is_function')
        gaps.append([pos, n - pos, 'data_tail'])
    for at, size, _ in gaps:
        if G[at:at + size] != E[at:at + size]:
            raise al.LinkFailure('c_gap_differs')
        if relocated & set(range(at, at + size)):
            raise al.LinkFailure('c_gap_relocated')
    return patches, dict(pieces=pieces, gaps=gaps)


def source_args(lp_row):
    """The unit source and routine name an asm-source profile checks (the game body's Act 1 source)."""
    src = lp_row.get('_source')
    if not src:
        raise al.LinkFailure('source_unavailable')
    return dict(source=Path(src).read_text(encoding='latin1'), routine=lp_row['_routine'])


def prove(job):
    gva, size, eva, profile = job
    row = W['lp'].get(gva, {})
    lp = row.get('link_proof') or {}
    try:
        G, E = T.body(W['g'], gva, size), T.body(W['e'], eva, size)
        b = Bindings({T.G_FINALLY: T.E_FINALLY})
        modname, attr, style = PROFILES.get(profile, (None, None, UNSUPPORTED))
        tag = profile
        if style == UNSUPPORTED:
            raise al.LinkFailure('profile_not_transferable')
        if style == C_PAD:
            result = c_pad(G, gva, E, eva, b)
            tag = 'transfer-c-trailing-pad-v1'
        else:
            fn = getattr(module(modname), attr)
            args = (G, gva, W['g'], E, eva, W['e'], b)
            if style == CASE:
                result = fn(*args, spans=(), finally_handlers=(T.E_FINALLY,))
            elif style == SOURCE:
                kw = source_args(row)
                if 'compiled_finally' in inspect.signature(fn).parameters:
                    kw['compiled_finally'] = T.G_FINALLY
                result = fn(*args, spans=(), finally_handlers=(T.E_FINALLY,), **kw)
            elif style in (EXCEPT, NESTED):
                grt = {k: int(v) for k, v in lp['native_runtimes'].items()}
                ert = mapped_runtimes(grt)
                for k, v in grt.items():
                    dict.__setitem__(b, v, ert[k])
                if style == EXCEPT:
                    result = fn(*args, compiled_runtimes=grt, native_runtimes=ert)
                else:
                    result = fn(*args, grt, ert)
            elif style == SWITCH:
                gf = [int(v) for v in lp.get('native_finally_handlers', [])]
                ef = [T.code_map(v) for v in gf]
                if None in ef:
                    raise al.LinkFailure('runtime_not_transferred')
                result = fn(*args, compiled_finally=tuple(gf), native_finally=tuple(ef))
        if style == C_PAD:
            patches, _ = finish(result[0], gva, eva, G, E)
            extra = result[1]
        else:
            patches, extra = finish(result, gva, eva, G, E)
        return gva, None, None, dict(cfg_profile=tag, act1_cfg_profile=profile, editor_va=eva, game_va=gva, size=size,
                                     game_sha256=al.sha(G), editor_sha256=al.sha(E), patches=patches,
                                     receipt=json.loads(json.dumps(extra, default=str)))
    except al.LinkFailure as e:
        return gva, e.reason, (e.args[1] if len(e.args) > 1 else str(e))[:160], None
    except Exception as e:  # noqa: BLE001
        return gva, 'error:' + type(e).__name__, (str(e) + ' ' + traceback.format_exc().splitlines()[-3])[:200], None


def default_diag(job):
    """editor_transfer_prove.prove logic on one 'default' body, keeping the failure detail."""
    gva, size, eva, _ = job
    try:
        G, E = T.body(W['g'], gva, size), T.body(W['e'], eva, size)
        b = Bindings({T.G_FINALLY: T.E_FINALLY})
        patches = al.prove_body(G, gva, W['g'], E, eva, W['e'], b, finally_handlers=(T.E_FINALLY,))
        p, _ = finish(patches, gva, eva, G, E)
        return gva, None, None, dict(cfg_profile='default', act1_cfg_profile='default', editor_va=eva, game_va=gva, size=size,
                                     game_sha256=al.sha(G), editor_sha256=al.sha(E), patches=p, receipt={})
    except al.LinkFailure as e:
        return gva, e.reason, (e.args[1] if len(e.args) > 1 else str(e))[:160], None


def load_rows():
    rows = {}
    for f in sorted(glob.glob(str(ROOT / 'decomp/recovered/project-manifest/layers/*.json'))):
        d = json.loads(Path(f).read_text(encoding='utf-8'))
        sources = [s.get('path') for s in d.get('sources', []) if isinstance(s, dict)]
        for r in d.get('functions', []):
            r = dict(r)
            r['_layer'] = Path(f).name
            unit = r.get('unit')
            if unit:
                hit = [s for s in sources if s and Path(s).stem.lower() == unit.lower()]
                if hit:
                    r['_source'] = str(ROOT / 'decomp/recovered' / hit[0])
            r['_routine'] = r.get('name')
            rows[r['va']] = r
    return rows


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--workers', type=int, default=3)
    ap.add_argument('--profile', action='append')
    ap.add_argument('--output', default=str(ROOT / '.local/ed2/transfer_proofs_profiles.json'))
    a = ap.parse_args()
    t0 = time.time()
    T.init()
    base = json.loads((ROOT / '.local/ed2/transfer_proofs.json').read_text(encoding='utf-8'))
    proved = {v['game_va'] for v in base['proofs'].values()}
    data = {int(k, 16): int(v, 16) for k, v in base['data_bindings'].items()}
    rows = load_rows()
    jobs = []
    for gva, size, eva in W['rows']:
        if gva in proved:
            continue
        r = rows.get(gva)
        prof = (r.get('link_proof') or {}).get('cfg_profile', 'default') if r else 'no_layer_row'
        if a.profile and prof not in a.profile:
            continue
        jobs.append((gva, size, eva, prof))
    # Binding census: the data pairs of editor_transfer_prove's own pass 1 (every layout-equal body), plus the
    # relocated-cell pairs of every body that pass 1 rejects (the bodies attempted here and their peers).
    with mp.Pool(a.workers, initializer=winit) as pool:
        first = pool.map(T.pairs, W['rows'], chunksize=256)
        rejected = [r for r, (_, why, _) in zip(W['rows'], first) if why and r[0] not in proved]
        cells = [(g, d) for g, why, d in first if not why] + pool.map(census, rejected, chunksize=64)
    g2e, e2g = collections.defaultdict(set), collections.defaultdict(set)
    for _, pr in cells:
        for g, e in pr or ():
            g2e[g].add(e)
            e2g[e].add(g)
    taken = set(data.values())
    new = {g: next(iter(es)) for g, es in g2e.items() if g not in data and len(es) == 1
           and len(e2g[next(iter(es))]) == 1 and next(iter(es)) not in taken}
    allb = dict(data)
    allb.update(new)
    t1 = time.time()
    lp = {j[0]: rows.get(j[0], {}) for j in jobs}
    lp = {k: {kk: vv for kk, vv in v.items() if kk in ('link_proof', '_source', '_routine', 'name', 'unit')}
          for k, v in lp.items()}
    with mp.Pool(a.workers, initializer=winit, initargs=(allb, lp, set(new))) as pool:
        res = pool.map(prove, [j for j in jobs if j[3] != 'default'], chunksize=4)
        dres = pool.map(default_diag, [j for j in jobs if j[3] == 'default'], chunksize=4)
    by = {j[0]: j for j in jobs}
    proofs, failed, per = {}, {}, collections.defaultdict(lambda: dict(attempted=0, attempted_bytes=0, proved=0, proved_bytes=0,
                                                           failures=collections.Counter(), examples={}))
    for gva, reason, detail, proof in res + dres:
        j = by[gva]
        s = per[j[3]]
        s['attempted'] += 1
        s['attempted_bytes'] += j[1]
        if reason:
            failed['%08X' % gva] = dict(editor_va='%08X' % j[2], size=j[1], act1_cfg_profile=j[3], reason=reason,
                                        detail=detail)
            s['failures'][reason] += 1
            s['examples'].setdefault(reason, [])
            if len(s['examples'][reason]) < 3:
                s['examples'][reason].append(dict(game_va='%08X' % gva, editor_va='%08X' % j[2], detail=detail))
        else:
            s['proved'] += 1
            s['proved_bytes'] += j[1]
            proofs['%08X' % proof['editor_va']] = proof
    per = {k: dict(v, failures=dict(v['failures'].most_common())) for k, v in
           sorted(per.items(), key=lambda kv: -kv[1]['attempted_bytes'])}
    stats = dict(candidates=len(jobs), proved=len(proofs), proved_bytes=sum(p['size'] for p in proofs.values()),
                 new_data_bindings=len(new), per_profile=per,
                 seconds=dict(census=round(t1 - t0, 1), total=round(time.time() - t0, 1)))
    Path(a.output).write_text(json.dumps(dict(schema=1, stats=stats, new_data_bindings={
        '%08X' % g: '%08X' % e for g, e in sorted(new.items())}, failures=failed, proofs=proofs)), encoding='utf-8')
    print(json.dumps({k: v for k, v in stats.items() if k != 'per_profile'}, indent=1))
    for k, v in per.items():
        print('%-42s %4d/%-4d %7d/%-7d %s' % (k, v['proved'], v['attempted'], v['proved_bytes'], v['attempted_bytes'],
                                             json.dumps(v['failures'])[:150]))


if __name__ == '__main__':
    main()
