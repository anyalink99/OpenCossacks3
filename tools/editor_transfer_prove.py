"""Prove accepted game bodies byte-exact in editor.exe by transfer (game body G -> editor body E).

Act 1 proved, for every accepted game function, that the freshly compiled Pascal body C links
to the game body G (link_proof: only address operands differ). Here the unchanged Act 1
prover ``address_link.prove_body`` proves G -> E against the editor image. Composing both
gives C -> E: the same Pascal source, compiled by DCC32, links byte-exact into editor.exe.

Address identities G -> E:
  * internal targets: checked by prove_body (same instruction offset);
  * code targets in another transferred function: the transfer map (tools/editor_transfer_map.py),
    target offset inside the callee preserved;
  * read-only literals, AnsiStrings, resourcestrings: proved by content by prove_body;
  * other data (globals, VMTs, typeinfo, unmapped code): bound only if the binding is globally
    one-to-one over all transferred bodies (a game address always pairs with the same editor
    address and vice versa). Conflicting bindings reject every body that uses them.

Output (local): .local/ed2/transfer_proofs.json  {editor_va: proof}, plus statistics.

    python tools/editor_transfer_prove.py [--workers 6] [--limit N]
"""
import argparse
import bisect
import collections
import json
import multiprocessing as mp
import os
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
import address_link as al  # noqa: E402

GAME = ROOT / 'decomp/game-g/cossacks.exe'
EDITOR = Path(os.environ.get('COSSACKS_EDITOR_EXE', str(Path(__file__).resolve().parents[1] / '.local/ed2/editor.exe')))
G_FINALLY, E_FINALLY = 0x404D1C, 0x404CEC

W = {}


def init():
    W['g'] = al.load_pe(GAME.read_bytes())
    W['e'] = al.load_pe(EDITOR.read_bytes())
    t = json.loads((ROOT / '.local/ed2/transfer.json').read_text(encoding='utf-8'))['map']
    rows = sorted((int(k, 16), v['size'], v['editor_va']) for k, v in t.items() if v.get('editor_va'))
    W['starts'] = [r[0] for r in rows]
    W['rows'] = rows
    W['gi'], W['ei'] = imports(W['g']), imports(W['e'])


def imports(pe):
    """IAT cell VA -> (dll lower-case, name or ordinal)."""
    import pefile
    pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_IMPORT']])
    out = {}
    for d in getattr(pe, 'DIRECTORY_ENTRY_IMPORT', []):
        for imp in d.imports:
            out[imp.address] = (d.dll.decode('latin1').lower(), imp.name.decode('latin1') if imp.name else imp.ordinal)
    return out


def thunk(G, E, gva, eva):
    """jmp dword ptr [IAT cell] in both images, same (dll, name): profile d7-import-thunk-v1."""
    if len(G) != 6 or G[:2] != b'\xff\x25' or E[:2] != b'\xff\x25':
        return None
    gc, ec = int.from_bytes(G[2:], 'little'), int.from_bytes(E[2:], 'little')
    gi, ei = W['gi'].get(gc), W['ei'].get(ec)
    if gi is None or gi != ei:
        raise al.LinkFailure('import_thunk_target_differs')
    return dict(editor_va=eva, game_va=gva, size=6, game_sha256=al.sha(G), editor_sha256=al.sha(E),
                cfg_profile='d7-import-thunk-v1', import_dll=gi[0], import_name=gi[1],
                game_cell=gc, editor_cell=ec)


def callee(target):
    """Transferred game function containing ``target`` -> (game_va, size, editor_va) or None."""
    i = bisect.bisect_right(W['starts'], target) - 1
    if i >= 0:
        gva, size, eva = W['rows'][i]
        if gva <= target < gva + size:
            return gva, size, eva
    return None


def code_map(target):
    """Game code address inside a transferred function -> editor address, else None."""
    c = callee(target)
    return c[2] + (target - c[0]) if c else None


def literal_like(field, target):
    g = W['g']
    if field.literal_read and field.kind == 'image_memory' and al.readonly_literal(g, target, field.read_width):
        return True
    if field.kind == 'image_immediate' and (al.ansi_literal(g, target) or al.resource_string_identity(g, target)):
        return True
    return False


def body(pe, va, size):
    return al.image_bytes(pe, va, size)


def pairs(job):
    """Pass 1: decode both bodies, return code-map violations and data binding candidates."""
    gva, size, eva = job
    try:
        G, E = body(W['g'], gva, size), body(W['e'], eva, size)
        if thunk(G, E, gva, eva):
            return gva, None, []
        gi, ei = al.decode(G, gva), al.decode(E, eva)
        if [i.size for i in gi] != [i.size for i in ei]:
            return gva, 'instruction_boundaries_differ', None
        gf, ef = al.address_fields(gi, gva, W['g']), al.address_fields(ei, eva, W['e'])
        shape = lambda fs: [(f.offset, f.width, f.kind, f.relative, f.read_width, f.literal_read) for f in fs]
        if shape(gf) != shape(ef):
            return gva, 'address_operand_layout_differs', None
        data, votes = [], []
        for l, r in zip(gf, ef):
            if gva <= l.target < gva + size:
                continue
            c = callee(l.target)
            if c is not None:
                if r.target != c[2] + (l.target - c[0]):
                    votes.append((c[0], r.target - (l.target - c[0])))
                continue
            if literal_like(l, l.target):
                continue
            data.append((l.target, r.target))
        if votes:
            W.setdefault('votes', []).extend(votes)
            return gva, 'code_target_disagrees_with_transfer_map', votes
        return gva, None, data
    except al.LinkFailure as e:
        return gva, e.reason, None
    except Exception as e:  # noqa: BLE001
        return gva, 'error:' + type(e).__name__, None


def prove(job):
    """Pass 3: the unchanged Act 1 prover with code-map + consistent data bindings."""
    gva, size, eva, data = job
    try:
        G, E = body(W['g'], gva, size), body(W['e'], eva, size)
        t = thunk(G, E, gva, eva)
        if t:
            return gva, None, t
        gi = al.decode(G, gva)
        bindings = {G_FINALLY: E_FINALLY}
        for f in al.address_fields(gi, gva, W['g']):
            m = code_map(f.target)
            if m is not None and not gva <= f.target < gva + size:
                bindings[f.target] = m
        bindings.update(data)
        patches = al.prove_body(G, gva, W['g'], E, eva, W['e'], bindings, finally_handlers=(E_FINALLY,))
        return gva, None, dict(editor_va=eva, game_va=gva, size=size, game_sha256=al.sha(G),
                               editor_sha256=al.sha(E), patches=[
                                   {k: p[k] for k in ('offset', 'width', 'kind', 'relative', 'evidence')} |
                                   {'game_target': p['compiled_target'], 'editor_target': p['native_target']}
                                   for p in patches])
    except al.LinkFailure as e:
        return gva, e.reason, None
    except Exception as e:  # noqa: BLE001
        return gva, 'error:' + type(e).__name__, None


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--workers', type=int, default=6)
    ap.add_argument('--limit', type=int, default=0)
    ap.add_argument('--output', default=str(ROOT / '.local/ed2/transfer_proofs.json'))
    a = ap.parse_args()
    t0 = time.time()
    init()
    jobs = W['rows'][:a.limit] if a.limit else W['rows']
    with mp.Pool(a.workers, initializer=init) as pool:
        first = pool.map(pairs, jobs, chunksize=64)
        t1 = time.time()
        fail = collections.Counter(r for _, r, _ in first if r)
        g2e, e2g = collections.defaultdict(set), collections.defaultdict(set)
        uses = collections.Counter()
        for gva, r, data in first:
            if r:
                continue
            for g, e in data or ():
                g2e[g].add(e)
                e2g[e].add(g)
                uses[g] += 1
        bad = {g for g, es in g2e.items() if len(es) > 1 or any(len(e2g[e]) > 1 for e in es)}
        consistent = {g: next(iter(es)) for g, es in g2e.items() if g not in bad}
        by_va = {j[0]: j for j in jobs}
        second = []
        for gva, r, data in first:
            if r:
                continue
            if any(g in bad for g, _ in data):
                fail['inconsistent_data_binding'] += 1
                continue
            second.append(by_va[gva] + (dict(data),))
        results = pool.map(prove, second, chunksize=64)
    proofs = {}
    for gva, r, proof in results:
        if r:
            fail['prove:' + r] += 1
        else:
            proofs[f"{proof['editor_va']:08X}"] = proof
    proved_bytes = sum(p['size'] for p in proofs.values())
    stats = dict(candidates=len(jobs), proved=len(proofs), proved_bytes=proved_bytes,
                 failures=dict(fail.most_common()), data_bindings=len(consistent),
                 data_bindings_single_use=sum(1 for g in consistent if uses[g] == 1),
                 conflicting_data_targets=len(bad), seconds=dict(pass1=round(t1 - t0, 1),
                                                                 total=round(time.time() - t0, 1)))
    out = Path(a.output)
    out.write_text(json.dumps(dict(schema=1, stats=stats, data_bindings={f'{g:08X}': f'{e:08X}' for g, e in
                                                                         sorted(consistent.items())},
                                   proofs=proofs)), encoding='utf-8')
    print(json.dumps(stats, indent=1))


if __name__ == '__main__':
    main()
