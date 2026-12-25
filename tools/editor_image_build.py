"""Final-acceptance whole-image builder for editor.exe (GOG 2.0.0.2843), Act 1 delta_exe_build style.

    python tools/editor_image_build.py build [--fresh] [--sets 0,1266] [--limit-sets N] [--skip-data] [--skip-carriers]
    python tools/editor_image_build.py act1  [--fresh] [--sets ...] [--limit-sets N]     # phase A only (cache warm-up)

Every byte the editor ledger owns (recovery-editor/accepted.json functions + data spans, recovery-editor/regions.json,
recovery-editor/proofs/pe-sections-v1.json regions) is first poisoned (b ^ 0xFF) in a copy of editor.exe, then rebuilt
without reading the original editor bytes of that piece:

  A  Act 1 game bodies (all 1,607 layers in manifest order, as the canonical build shares build/ directories): each Pascal / C layer named by game_proof_sources (decomp/recovered/project.json:setN ->
     project-manifest layer N) is compiled fresh (DCC32 / BCC32 with the layer's settings) by the canonical Act 1
     installer chain (mixed.build_function + d7_case_record_copy_install head + alignment_fill wrapper), whose
     apply_pascal replays each row's link_proof into a poisoned game image and checks baseline_sha256.
     Sources are mirrored into .local/ed2/image/project (nothing is written into decomp/).
     Verified game bodies are cached per layer in .local/ed2/image/cache/act1 (key: layer sha256).
     Template tiers per layer: all Pascal/C rows of all layers poisoned; else only the layer's own rows (replays that
     authenticate retained native runtime spans by sha256); else a fixed point (profiles whose shape check reads the
     installed native row: bodies seeded once, written into the poisoned rows, replayed again, must be identical).
  B  act1-transfer-v1 editor bodies: game body (from A) + editor receipt patches (address fields; relative fields
     from the Act 1 link_proof / x86 decode), import-thunk cells; checked against the receipt editor_sha256.
  C  editor-carrier-v1 bodies: the carrier receipt's DCC32 compile (mirrored to .local/ed2/image/carriers),
     body located at compiled_va, Act 1 replay_link / case replay of the receipt link_proof.
  D  act1-data-transfer-v1 spans: game bytes from the Act 1 NASM chunks assembled against a POISONED opaque.bin
     (+ the Act 1 source-string/alignment/enum/literal emitters, Pascal bodies of A, data layers); bytes that Act 1
     itself took from opaque.bin are reported separately and filled from the game image (decomp/game-g) ("act1-
     opaque"); HIGHLOW pointers (game .reloc sites) are remapped game->editor through the ledger transfer map,
     data spans and the one-to-one data bindings of .local/ed2/{transfer_proofs,data_transfer}.json.
  E  .rsrc: tools/editor_rsrc.build; PE structures / DATA items / file-alignment: tools/editor_pe_sections.build.

Report: .local/ed2/image/report.json (owned bytes rebuilt / mismatched per route, reasons, timings) and
.local/ed2/image/editor.rebuilt.exe (owned bytes rebuilt, unowned bytes from the original).
"""
import argparse
import bisect
import collections
import contextlib
import hashlib
import json
import os
import shutil
import struct
import sys
import time
import traceback
from pathlib import Path

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[1]
REC = ROOT / 'decomp/recovered'
C3 = ROOT / 'decomp/toolchain/c3'
OUT = ROOT / '.local/ed2/image'
CACHE = OUT / 'cache'
MIRROR = OUT / 'project'
CARRIERS = OUT / 'carriers'
EDITOR = Path(os.environ.get('COSSACKS_EDITOR_EXE', str(Path(__file__).resolve().parents[1] / '.local/ed2/editor.exe')))
EDITOR_SHA = '6501a96b41536dcdb3489ba977bac18c0113093dd3f38404f4a12622a82f2228'
EDITOR_SIZE = 7727616
GAME = ROOT / 'decomp/game/cossacks.exe'          # Act 1 target (DRM-free transform), layer file offsets
GAME_SHA = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
GAME_G = ROOT / 'decomp/game-g/cossacks.exe'      # game image the editor transfer proofs were made against
GAME_G_SHA = '60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178'
IMAGE_BASE = 0x400000

for p in (str(C3), str(ROOT / 'decomp/experiments/fixed-map-bindings-127'), str(ROOT / 'tools')):
    if p not in sys.path:
        sys.path.insert(0, p)


def sha(b):
    return hashlib.sha256(b).hexdigest()


def require(c, m):
    if not c:
        raise ValueError(m)


def rjson(p):
    return json.loads(Path(p).read_bytes())


def log(*a):
    print(time.strftime('%H:%M:%S'), *a, flush=True)


# The checkout is shared with agents that edit recovery-editor/src in place: everything the ledger names is read from
# one committed tree (git archive of --rev), never from the working tree.
SNAP = {'commit': None, 'root': None, 'have': set()}


def git(*args, binary=False):
    import subprocess
    r = subprocess.run(['git', *args], cwd=ROOT, capture_output=True)
    require(r.returncode == 0, 'git %s failed: %s' % (' '.join(args), r.stderr.decode('latin1')[-300:]))
    return r.stdout if binary else r.stdout.decode('utf-8').strip()


def eol_variant(data, h):
    """The committed blob, or its LF / CRLF twin, whose sha256 is h (receipts hash the file as their prover saw it;
    this checkout converts line endings). None when no variant matches."""
    for v in (data, data.replace(b'\r\n', b'\n'), data.replace(b'\r\n', b'\n').replace(b'\n', b'\r\n')):
        if sha(v) == h:
            return v
    return None


def snapshot(rev):
    commit = git('rev-parse', rev + '^{commit}')
    SNAP.update(commit=commit, root=OUT / 'snapshot' / commit[:12], have=set())
    export('recovery-editor')
    return commit


def export(rel):
    """Make the committed tree of rel (file or directory) available under the snapshot root."""
    import io
    import tarfile
    rel = rel.replace('\\', '/').strip('/')
    if any(rel == h or rel.startswith(h + '/') for h in SNAP['have']):
        return SNAP['root'] / rel
    mark = SNAP['root'] / '.exported' / (hashlib.sha256(rel.encode()).hexdigest()[:20])
    if not mark.exists():
        listing = git('ls-tree', '--name-only', SNAP['commit'], '--', rel)
        if listing:
            data = git('-c', 'core.autocrlf=false', 'archive', '--format=tar', SNAP['commit'], '--', rel, binary=True)
            with tarfile.open(fileobj=io.BytesIO(data)) as t:
                t.extractall(SNAP['root'])
        mark.parent.mkdir(parents=True, exist_ok=True)
        mark.write_text(rel, encoding='utf-8')
    SNAP['have'].add(rel)
    return SNAP['root'] / rel


_clean = {}


def tree(rel):
    """Committed path: recovery-editor/* always comes from the snapshot; other top-level trees (decomp/, src/) are
    read in place when the working tree equals the snapshot commit there (tracked files; HEAD may have moved on)."""
    if SNAP['root'] is None:
        return ROOT / rel
    top = rel.replace('\\', '/').split('/')[0]
    if top != 'recovery-editor':
        if top not in _clean:
            import subprocess
            r = subprocess.run(['git', 'diff', '--quiet', SNAP['commit'], '--', top], cwd=ROOT, capture_output=True)
            _clean[top] = r.returncode == 0
        if _clean[top]:
            return ROOT / rel
    return export(rel)


class Sections:
    """VA <-> file offset from a PE header (header facts only)."""

    def __init__(self, img):
        pe = struct.unpack_from('<I', img, 0x3C)[0]
        n = struct.unpack_from('<H', img, pe + 6)[0]
        opt = struct.unpack_from('<H', img, pe + 20)[0]
        self.base = struct.unpack_from('<I', img, pe + 52)[0]
        so = pe + 24 + opt
        self.rows = []
        for i in range(n):
            name = img[so + 40 * i:so + 40 * i + 8].rstrip(b'\0').decode('latin1')
            vs, rva, rs, ptr = struct.unpack_from('<IIII', img, so + 40 * i + 8)
            self.rows.append((name, self.base + rva, vs, ptr, rs))

    def off(self, va):
        for name, v, vs, ptr, rs in self.rows:
            if v <= va < v + max(vs, rs):
                require(va - v < rs, 'VA %#x not file-backed' % va)
                return ptr + va - v
        raise ValueError('VA %#x outside sections' % va)


# ============================================================== A: Act 1 layers -> game bodies

class Act1:
    def __init__(self):
        import project_manifest as pm
        self.pm = pm
        self.index = pm.parse((REC / pm.INDEX).read_bytes())
        self.refs = [self.index['pascal']] + self.index['pascal_layers']
        self._shared = {}
        self.base = None
        self.apply = None
        self.emit = None

    def layer(self, i):
        ref = self.refs[i]
        data = (REC / ref['path']).read_bytes()
        require(sha(data) == ref['sha256'], 'layer hash mismatch ' + ref['path'])
        value = self.pm.parse(data)
        for field in self.pm.SHARED:
            if field in value:
                r = value[field]
                if r['path'] not in self._shared:
                    d = (REC / r['path']).read_bytes()
                    require(sha(d) == r['sha256'], 'shared hash mismatch ' + r['path'])
                    self._shared[r['path']] = self.pm.parse(d)
                value[field] = self._shared[r['path']]
        return value

    def load_base(self):
        if self.base is None:
            ref = self.index['base']
            d = (REC / ref['path']).read_bytes()
            require(sha(d) == ref['sha256'], 'base.json hash mismatch')
            self.base = self.pm.parse(d)
        return self.base

    def builder(self):
        """The canonical Act 1 installer chain (as decomp.py mixed build, with the iteration-149 profile head)."""
        if self.apply is None:
            import mixed  # noqa: F401  (fixed-map-bindings-127)
            from mixed import build_function, legacy, proof_compiler
            import d7_case_record_copy_install as head
            import alignment_fill_install as fill
            # mixed.main runs the build inside baseline_compilers(exact): keep it entered for the process.
            self._ctx = mixed.baseline_compilers(True)
            self._ctx.__enter__()
            compile_fn = proof_compiler(legacy.compile_pascal, exact=True)
            # legacy_without_owner=False: the full build always holds the SetDown owner layer, so its apply path is the
            # proof-bound MAP installer (install.apply_pascal); a single-layer manifest must not fall back to legacy.
            b = fill.wrap_builder(head.extend_builder(build_function(compile_fn, legacy_without_owner=False), compile_fn))
            self.apply = b.keywords['apply_pascal']
            self.emit = b.func.__globals__['emit_source_strings']
            self.assemble = b.keywords['assemble']
        return self.apply


def copy_tree(src, dst):
    if not src.exists():
        return
    if src.is_file():
        if not dst.exists() or dst.stat().st_size != src.stat().st_size:
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, dst)
        return
    for root, dirs, files in os.walk(src):
        dirs[:] = [d for d in dirs if d.lower() != 'build' and d != '__pycache__']
        r = Path(root)
        t = dst / r.relative_to(src)
        t.mkdir(parents=True, exist_ok=True)
        for f in files:
            s, d = r / f, t / f
            if not d.exists() or d.stat().st_size != s.stat().st_size:
                shutil.copyfile(s, d)


_mirrored = set()


def mirror(rel):
    rel = rel.replace('\\', '/').strip('/')
    if not rel or rel in _mirrored:
        return
    _mirrored.add(rel)
    copy_tree(REC / rel, MIRROR / rel)


_populated = []


def mirror_all():
    """Mirror the populated Act 1 source checkout once (every pascal*/c-* tree and tools/, without build/):
    several Act 1 carriers resolve sibling units of their directories, so a partial tree links differently."""
    if _populated:
        return
    t = time.perf_counter()
    for d in sorted(REC.iterdir()):
        if d.is_dir() and (d.name.startswith('pascal') or d.name.startswith('c-') or d.name == 'tools'):
            mirror(d.name)
    _populated.append(round(time.perf_counter() - t, 1))
    log('mirrored populated Act 1 source tree in %.1fs' % _populated[0])


def mirror_layer(L):
    MIRROR.mkdir(parents=True, exist_ok=True)
    mirror_all()
    if L.get('origin') == 'recovered_c':
        mirror(L['source_directory'])
    else:
        mirror(L.get('source_directory', 'pascal'))
    for u in L.get('unit_directories', []):
        mirror(u)
    for s in L.get('sources', []):
        mirror(s['path'])


def poison_game(act1, sets):
    """Game image with every Pascal/C row of the given layers poisoned (b ^ 0xFF)."""
    g = bytearray(GAME.read_bytes())
    require(sha(g) == GAME_SHA, 'decomp/game/cossacks.exe is not the Act 1 target')
    n = 0
    for i in sets:
        for r in act1.layer(i)['functions']:
            o = r['file_offset']
            for k in range(o, o + r['size']):
                g[k] ^= 0xFF
            n += r['size']
    return g, n


def act1_layer(act1, i, L, template):
    """Compile + install one layer into a copy of the poisoned game image; return {va: body}."""
    mirror_layer(L)
    base = act1.load_base()
    manifest = dict(base)
    manifest['pascal'] = L if i == 0 else None
    manifest['pascal_layers'] = [] if i == 0 else [L]
    # Dedicated-layer installers add to the counters of the ordinary pass; with a single layer that pass may be
    # empty and returns the bare base coverage, so seed the counters it would have created.
    manifest['coverage'] = dict(base['coverage'], pascal_recompiled_bodies=0, pascal_recompiled_bytes=0,
                                stock_dcu_linked_bodies=0, stock_dcu_linked_bytes=0)
    rebuilt = bytearray(template)
    act1.builder()(MIRROR, manifest, rebuilt, False)
    out = {}
    for r in L['functions']:
        b = bytes(rebuilt[r['file_offset']:r['file_offset'] + r['size']])
        require(sha(b) == r['baseline_sha256'], 'row %08X differs from baseline' % r['va'])
        out[r['va']] = b
    return out


def cache_paths(i, ref):
    d = CACHE / 'act1'
    stem = '%04d-%s' % (i, ref['sha256'][:16])
    return d / (stem + '.json'), d / (stem + '.bin')


def cache_load(i, ref):
    j, b = cache_paths(i, ref)
    if not (j.exists() and b.exists()):
        return None
    meta = rjson(j)
    if meta.get('layer_sha256') != ref['sha256']:
        return None
    blob = b.read_bytes()
    out = {}
    for va, off, size, h in meta['rows']:
        body = blob[off:off + size]
        if sha(body) != h:
            return None
        out[va] = body
    return out


def cache_store(i, ref, bodies, seconds, context='all-rows-poisoned'):
    j, b = cache_paths(i, ref)
    j.parent.mkdir(parents=True, exist_ok=True)
    rows, blob = [], bytearray()
    for va in sorted(bodies):
        rows.append([va, len(blob), len(bodies[va]), sha(bodies[va])])
        blob += bodies[va]
    b.write_bytes(blob)
    j.write_text(json.dumps(dict(layer=ref['path'], layer_sha256=ref['sha256'], compile_seconds=round(seconds, 2),
                                 template=context, rows=rows)), encoding='utf-8')


def run_act1(act1, sets, fresh=False, status=None):
    """Phase A over the given set indices. Returns ({set: {va: body}}, failures, timings)."""
    status = status if status is not None else {}
    results, failures, timings = {}, {}, {}
    template = None
    for n, i in enumerate(sets):
        ref = act1.refs[i]
        if not fresh:
            c = cache_load(i, ref)
            if c is not None:
                results[i] = c
                continue
        if template is None:
            t = time.perf_counter()
            template, pb = poison_game(act1, range(len(act1.refs)))
            log('poisoned game template: %d bytes of Pascal/C rows (all %d layers) in %.1fs'
                % (pb, len(act1.refs), time.perf_counter() - t))
        L = act1.layer(i)
        t = time.perf_counter()
        try:
            with contextlib.redirect_stdout(sys.stderr):
                try:
                    bodies = act1_layer(act1, i, L, template)
                    context = 'all-rows-poisoned'
                except Exception as first:  # noqa: BLE001
                    # Some Act 1 replays authenticate retained native runtime spans (other layers' bodies,
                    # read-only, by sha256) in the image they install into. Retry with only this layer's own
                    # rows poisoned: the output rows are still never read from the original.
                    local, _ = poison_game(act1, [i])
                    try:
                        bodies = act1_layer(act1, i, L, local)
                        context = 'own-rows-poisoned (retained runtime spans authenticated by sha256)'
                    except Exception as second:  # noqa: BLE001
                        # A few profiles also run their shape check over the installed native row itself
                        # (in the canonical build: the NASM bytes of that row). Fixed point: take the bodies
                        # once from the plain game, write them into the poisoned rows, replay again; the
                        # second replay reads only our own rebuilt rows and must give the same bodies.
                        try:
                            g = GAME.read_bytes()
                            seed = act1_layer(act1, i, L, g)
                            fixed = bytearray(local)
                            for r in L['functions']:
                                fixed[r['file_offset']:r['file_offset'] + r['size']] = seed[r['va']]
                            bodies = act1_layer(act1, i, L, fixed)
                            require(bodies == seed, 'fixed-point replay differs')
                        except Exception as third:  # noqa: BLE001
                            raise ValueError('%s: %s; own-rows retry: %s: %s; fixed point: %s: %s' % (
                                type(first).__name__, first, type(second).__name__, second,
                                type(third).__name__, third))
                        context = 'fixed-point (native shape check reads only the rebuilt rows)'
                    status.setdefault('context_retry', {})[i] = '%s: %s' % (type(first).__name__, first)
            dt = time.perf_counter() - t
            cache_store(i, ref, bodies, dt, context)
            results[i] = bodies
            timings[i] = dt
            log('[%d/%d] set%d %s: %d rows %.1fs' % (n + 1, len(sets), i, L.get('source_directory'), len(bodies), dt))
        except Exception as e:  # noqa: BLE001
            dt = time.perf_counter() - t
            failures[i] = '%s: %s' % (type(e).__name__, str(e)[:600])
            timings[i] = dt
            log('[%d/%d] set%d %s FAILED %.1fs: %s' % (n + 1, len(sets), i, L.get('source_directory'), dt,
                                                       failures[i][:300]))
            (OUT / 'logs').mkdir(parents=True, exist_ok=True)
            (OUT / 'logs' / ('set%04d.txt' % i)).write_text(traceback.format_exc(), encoding='utf-8')
    return results, failures, timings


# ============================================================== ledger

def load_ledger():
    acc = rjson(tree('recovery-editor/accepted.json'))
    require(acc['binary_sha256'] == EDITOR_SHA, 'ledger is for another binary')
    return acc


def act1_set(f):
    s = [x for x in f.get('game_proof_sources', []) if x.startswith('recovered/project.json:set')]
    require(len(s) == 1, 'function %08X: no single Act 1 set' % f['va'])
    return int(s[0].split(':set')[1])


def needed_sets(acc):
    return sorted({act1_set(f) for f in acc['functions'] if f['route'] == 'act1-transfer-v1'})


def cmd_act1(a):
    acc = load_ledger()
    act1 = Act1()
    # every layer in manifest order (as the canonical build compiles them: shared build/ directories)
    sets = [int(x) for x in a.sets.split(',')] if a.sets else list(range(len(act1.refs)))
    if a.limit_sets:
        step = max(1, len(sets) // a.limit_sets)
        sets = sets[::step][:a.limit_sets]
    t = time.perf_counter()
    res, fail, tim = run_act1(act1, sets, fresh=a.fresh)
    dt = time.perf_counter() - t
    compiled = {i: s for i, s in tim.items() if i not in fail}
    rep = dict(sets=len(sets), ok=len(res), failed=len(fail), seconds=round(dt, 1),
               compiled_now=len(compiled), compile_seconds=round(sum(compiled.values()), 1),
               mean_compile_seconds=round(sum(compiled.values()) / max(1, len(compiled)), 2),
               failures={'set%d' % k: v for k, v in sorted(fail.items())})
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / 'act1_report.json').write_text(json.dumps(rep, indent=1), encoding='utf-8')
    log(json.dumps({k: v for k, v in rep.items() if k != 'failures'}), 'failures:', len(fail))
    return rep


# ============================================================== B: act1-transfer-v1 editor bodies

_md = None


def branch_fields(code, va):
    """{field offset: (width, instruction end offset)} of relative branch displacements (linear decode)."""
    global _md
    import capstone
    if _md is None:
        _md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        _md.detail = True
    out = {}
    for ins in _md.disasm(code, va):
        if (ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP)) and len(ins.operands) == 1 \
                and ins.operands[0].type == capstone.x86.X86_OP_IMM and ins.imm_size in (1, 4):
            o = ins.address - va
            out[o + ins.imm_offset] = (ins.imm_size, o + ins.size)
    return out


def shape_starts(rec):
    ins = (((rec.get('profile_evidence') or {}).get('receipt') or {}).get('game_shape') or {}).get('instructions')
    return sorted(o for o, _n in ins) if ins else None


def single_branch(code, va, off, width, starts):
    """End offset of a call/jmp/jcc whose displacement field is code[off:off+width], else None."""
    import capstone
    global _md
    if _md is None:
        _md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        _md.detail = True
    if starts is not None:
        i = bisect.bisect_right(starts, off) - 1
        cands = [starts[i]] if i >= 0 else []
    else:
        cands = [off - 1] + ([off - 2] if width == 4 else [])
    for s in cands:
        if s < 0:
            continue
        for ins in _md.disasm(code[s:s + 16], va + s, 1):
            if (ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP)) and len(ins.operands) == 1 \
                    and ins.operands[0].type == capstone.x86.X86_OP_IMM and ins.imm_size == width \
                    and s + ins.imm_offset == off and s + ins.size == off + width:
                return s + ins.size
    return None


def relative_fields(row):
    """Relative fields of an Act 1 row from its link proof: {offset: True/False}."""
    lp = row.get('link_proof') or {}
    return {p['offset']: bool(p.get('relative')) for p in lp.get('patches', []) if 'offset' in p}


def editor_body(game, gva, eva, rec, rel_hint):
    b = bytearray(game)
    if rec.get('cfg_profile') == 'd7-import-thunk-v1':
        require(b[:2] == b'\xff\x25' and int.from_bytes(b[2:6], 'little') == rec['game_cell'], 'thunk cell')
        b[2:6] = rec['editor_cell'].to_bytes(4, 'little')
    patches = rec.get('patches', [])
    branches = None
    for off, width, target, _ev in patches:
        target = int(target, 16)
        rel = rel_hint.get(off)
        end = None
        if rel is None or rel:
            if branches is None:
                branches = branch_fields(bytes(game), gva)
            if off in branches and branches[off][0] == width:
                rel, end = True, branches[off][1]
            else:
                # linear decode stops at inline data / jump tables: decode the one instruction holding the field,
                # its start from the receipt's game shape when present, else the branch opcode bytes before it
                hit = single_branch(bytes(game), gva, off, width, shape_starts(rec))
                if hit is not None:
                    rel, end = True, hit
                elif rel:
                    raise ValueError('relative field %d not decodable' % off)
                else:
                    rel = False
                    require(width == 4, 'one-byte field %d is not a branch' % off)
        if rel:
            v = target - (eva + end)
            lo, hi = -(1 << (8 * width - 1)), (1 << (8 * width - 1)) - 1
            require(lo <= v <= hi, 'branch out of range at %d' % off)
        else:
            v = target
        b[off:off + width] = (v & ((1 << (8 * width)) - 1)).to_bytes(width, 'little')
    return bytes(b)


def run_transfer(acc, receipts, act1_results, act1):
    """Editor bodies of act1-transfer-v1: {editor_va: bytes}, failures {editor_va: reason}."""
    rows_by_set = {}
    out, fail = {}, {}
    for f in acc['functions']:
        if f['route'] != 'act1-transfer-v1':
            continue
        i = act1_set(f)
        key = '%08X' % f['va']
        rec = receipts.get(key)
        if rec is None:
            fail[f['va']] = 'no receipt'
            continue
        bodies = act1_results.get(i)
        if bodies is None:
            fail[f['va']] = 'act1 set%d not rebuilt' % i
            continue
        g = bodies.get(f['game_va'])
        if g is None:
            fail[f['va']] = 'game row %08X not in set%d' % (f['game_va'], i)
            continue
        if sha(g) != rec['game_sha256'] or len(g) != f['size']:
            fail[f['va']] = 'game body differs from receipt game_sha256'
            continue
        if i not in rows_by_set:
            rows_by_set[i] = {r['va']: relative_fields(r) for r in act1.layer(i)['functions']}
        try:
            e = editor_body(g, f['game_va'], f['va'], rec, rows_by_set[i].get(f['game_va'], {}))
        except Exception as ex:  # noqa: BLE001
            fail[f['va']] = 'patch: %s' % ex
            continue
        if sha(e) != rec['editor_sha256']:
            fail[f['va']] = 'editor body differs from receipt editor_sha256'
            continue
        out[f['va']] = e
    return out, fail


# ============================================================== C: editor carrier receipts (bodies + data)

def _carrier_compile_module():
    import importlib.util
    spec = importlib.util.spec_from_file_location('_image_carrier_compile',
                                                  ROOT / 'decomp/experiments/save-replay-38/carrier_compile.py')
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


CARRIER_DIR = 'recovery-editor/proofs/carrier'


OVERLAY = {'on': False}
BUILD_KEYS = ('build', 'build_specs', 'block_pointers')
LOCAL_PROOFS = ROOT / '.local/ed2/carrier_proofs'


def load_receipt(rel):
    """A committed carrier receipt; with --overlay, plus the build keys (build, build_specs, block_pointers) of its
    .local/ed2/carrier_proofs twin when that twin is otherwise identical (backfilled, not yet copied by the ledger)."""
    r = rjson(tree(rel))
    if OVERLAY.get('local') and rel.startswith(CARRIER_DIR + '/') and (LOCAL_PROOFS / rel[len(CARRIER_DIR) + 1:]).is_file():
        # --local-receipts (verification of re-proved receipts before the ledger copies them): the .local receipt
        PIN_STATS['local_receipts'] += 1
        return rjson(LOCAL_PROOFS / rel[len(CARRIER_DIR) + 1:])
    if OVERLAY['on'] and rel.startswith(CARRIER_DIR + '/'):
        loc = LOCAL_PROOFS / rel[len(CARRIER_DIR) + 1:]
        if loc.is_file():
            try:
                q = rjson(loc)
            except ValueError:
                q = None
            if q and any(k in q for k in BUILD_KEYS) and \
                    {k: v for k, v in q.items() if k not in BUILD_KEYS} == {k: v for k, v in r.items() if k not in BUILD_KEYS}:
                for k in BUILD_KEYS:
                    if k in q:
                        r[k] = q[k]
                PIN_STATS['overlay_receipts'] += 1
    return r


def carrier_spec(rel):
    """Compile specification of a carrier receipt (three receipt schemas; data receipts point at their code receipt).
    A receipt build spec (``build``, editor-carrier-build-v1) is carried as spec['build']."""
    spec, r = _carrier_spec(rel)
    if spec.get('kind') == 'dcc' and isinstance(r.get('build'), dict) and spec['key'] == rel:
        spec['build'] = r['build']
    return spec, r


def _carrier_spec(rel):
    r = load_receipt(rel)
    if isinstance(r.get('carrier'), dict) and 'settings' in r['carrier']:
        c = r['carrier']
        src = c.get('sources', {})
        if isinstance(r.get('sources'), list):
            src = {**({} if isinstance(src, list) else src), **{x['path']: x['sha256'] for x in r['sources']}}
        return dict(kind='dcc', key=rel, settings=c['settings'],
                    directory=c.get('directory', c['settings'].get('source_directory')), dll=c.get('dll_sha256'),
                    name=r.get('name'), sources={**src, **c.get('referenced_sources', {})}), r
    if isinstance(r.get('compiler'), dict) and 'settings' in r['compiler']:
        s = r['compiler']['settings']
        require(r['compiler'].get('switches', '-B -Q -GD -$O+ -$R- -$Q- -$B- -$C-') ==
                '-B -Q -GD -$O+ -$R- -$Q- -$B- -$C-', 'carrier switches differ from carrier_compile')
        return dict(kind='dcc', key=rel, settings=s, directory=s['source_directory'], dll=r.get('dll_sha256'),
                    name=r.get('name'), sources={x['path']: x['sha256'] for x in r.get('sources', [])}), r
    if r.get('route') == 'c-omf-replay-editor-bases-v1':
        return dict(kind='c', key=rel), r
    if r.get('route') == 'editor-glue-v1':
        return dict(kind='glue', key=rel, sources={x['path']: x['sha256'] for x in r.get('sources', [])}), r
    if 'receipt' in r:
        spec, _ = carrier_spec(CARRIER_DIR + '/' + r['receipt'])
        return spec, r
    if 'run' in r:
        # group receipt: compile settings live in its run receipt next to it
        spec, _ = carrier_spec(rel.rsplit('/', 1)[0] + '/' + r['run'] + '.json')
        spec = dict(spec, key=rel)
        if isinstance(r.get('build'), dict):
            spec['build'] = r['build']
        spec['sources'] = {**spec['sources'], **{x['path']: x['sha256'] for x in r.get('sources', [])}}
        return spec, r
    if isinstance(r.get('data'), list) and all(isinstance(x, dict) and ('build' in x or 'carrier' in x)
                                               for x in r['data']):
        return dict(kind='meta', key=rel), r      # class-metadata receipts: every item names its carrier DLL
    raise ValueError('unknown carrier receipt schema')


_carrier_index = {}


def carrier_index():
    """Every compilable carrier receipt of the ledger tree, by DLL sha256, by name and by (directory, output)."""
    if not _carrier_index:
        base = tree(CARRIER_DIR)
        for p in sorted(base.rglob('*.json')):
            rel = p.relative_to(SNAP['root'] if SNAP['root'] is not None else ROOT).as_posix()
            try:
                spec, _r = carrier_spec(rel)
            except Exception:  # noqa: BLE001
                continue
            if spec['kind'] != 'dcc':
                continue
            if spec.get('dll'):
                _carrier_index.setdefault(('sha', spec['dll']), spec)
            if spec.get('name'):
                _carrier_index.setdefault(('name', spec['name']), spec)
            out = spec['settings'].get('output_image')
            if out:
                _carrier_index.setdefault(('dll', spec['directory'] + '/build/' + out), spec)
    return _carrier_index


def _carrier_name(path):
    p = path[len('.local/ed2/carrier_build/'):] if path.startswith('.local/ed2/carrier_build/') else None
    return p.rsplit('/', 1)[0] if p and '/' in p else None


def meta_build_spec(e, r, force=None):
    """Carrier compile spec of a metadata item's DLL: the code receipt the DLL was built as (builds[].built_as,
    '.local/ed2/carrier_build/<name>/carrier.dll', or '<carrier directory>/build/<output>.dll'), preferring the DLL
    sha256 the receipt recorded, with the metadata receipt's own sources (the unit version the DLL was compiled from)
    overriding those of the code receipt."""
    from editor_ledger import receipt_sources
    idx = carrier_index()
    paths = [p for p in (e.get('build'), e.get('carrier')) if p]
    recs = [b for b in (r.get('builds') or []) + (r.get('carriers') or []) if isinstance(b, dict)]
    if not any(b.get('dll') in paths for b in recs):
        # (a sweep receipt over items of another receipt's DLL) that DLL's build record
        recs += [meta_build_records()[c] for c in paths if c in meta_build_records()]
    want, cands, own = None, [], dict(receipt_sources(r))
    for b in recs:
        if b.get('dll') in paths:
            want = want or b.get('dll_sha256')
            cands += [b[k] for k in ('built_as', 'dll') if b.get(k)]
            for x in b.get('sources') or []:
                own[x['path']] = x['sha256']
    cands += paths
    base = idx.get(('sha', want)) if want and force is None else None
    for c in cands:
        if base is not None or force in ('project', 'unit'):
            break
        base = idx.get(('name', _carrier_name(c))) or idx.get(('dll', c))
    how = 'receipt'
    if base is None and force is None:
        # compile settings recorded inline in the build record
        for b in recs:
            if b.get('dll') in paths and isinstance(b.get('settings'), dict) and 'source_directory' in b['settings']:
                s = b['settings']
                base = dict(kind='dcc', key=r.get('unit', 'meta') + '_inline', settings=s,
                            directory=s['source_directory'], dll=b.get('dll_sha256'), name=None, sources={})
                how = 'inline-settings'
                break
    if base is None and force in (None, 'unit'):
        # a committed carrier receipt that compiles the metadata unit's own source
        mine = [p for p in own if p.lower().endswith('.pas')]
        hits = sorted({id(s): s for k, s in idx.items() if k[0] in ('sha', 'name', 'dll')
                       and any(p in s['sources'] for p in mine)}.values(), key=lambda s: s['key'])
        if hits:
            base, how = hits[0], 'receipt-compiling-unit'
    if base is None and force in (None, 'project'):
        # the recorded build project itself (<dir>/build/<name>.dll, <dir>/<name>.dpr committed), compiled with the
        # toolchain settings of a committed receipt
        for c in cands:
            if c.startswith('recovery-editor/') and '/build/' in c and c.endswith('.dll'):
                d, out = c.split('/build/')
                entry = out[:-4] + '.dpr'
                if tree(d + '/' + entry).is_file():
                    tpl = next(s for k, s in sorted(idx.items(), key=lambda kv: kv[1]['key']) if k[0] == 'name')
                    s = dict(tpl['settings'], source_directory=d, entry_point=entry, output_image=out,
                             unit_directories=[d] + [u for u in tpl['settings'].get('unit_directories', [])
                                                     if u != tpl['directory']])
                    tracked = d + '/' + out[:-4] + '.settings.json'
                    tp = tree(tracked) if tree(tracked).is_file() else (ROOT / tracked if OVERLAY['on'] else None)
                    if tp is not None and tp.is_file():
                        s = dict(s, **rjson(tp))
                        how = 'build-project+tracked-settings'
                    base = dict(kind='dcc', key=d.replace('recovery-editor/src/', 'proj/'), settings=s, directory=d,
                                dll=want, name=None, sources={})
                    how = how if how == 'build-project+tracked-settings' else 'build-project+template-settings'
                    break
    bs = r.get('build_specs') or {}
    if force is None and not any(isinstance(bs.get(c), dict) for c in paths):
        meta_build_records()
        bs = _meta_rec.get('specs') or {}   # the DLL's spec recorded in another receipt using it
    for c in paths if force is None else ():
        if isinstance(bs.get(c), dict):
            PIN_STATS['meta_spec:receipt-build-spec'] += 1
            return dict(kind='dcc', key=r.get('unit', 'meta') + '_' + Path(c).stem, settings={}, directory=bs[c]['source_directory'],
                        dll=want, name=None, sources={}, build=bs[c], build_path=c)
    require(base is not None, 'no committed carrier receipt compiles ' + (paths[0] if paths else '?'))
    PIN_STATS['meta_spec:' + how] += 1
    srcs = {**base['sources'], **{k: v.lower() for k, v in own.items()}}
    spec = dict(base, sources=srcs, dll=want or base.get('dll'), build_path=paths[0] if paths else None)
    spec.pop('build', None)
    if srcs != base['sources']:
        spec['variant'] = sha(json.dumps(sorted(srcs.items())).encode())
    return spec


META_FOUND = {}   # (receipt, DLL path) -> compile spec found by meta_search (--backfill)
_COMMITS = []


def meta_item_ok(pe, e):
    """The receipt item at its recorded compiled_va in this compile, pointers replaced by the recorded native
    pointers (each recorded compiled pointer checked), equals the item's receipt sha256."""
    import address_link as al
    try:
        b = bytearray(al.image_bytes(pe, hexi(e['compiled_va']), hexi(e['size'])))
    except Exception:  # noqa: BLE001
        return False
    for off, native, comp in _pointer_rows(e):
        if off < 0 or off + 4 > len(b) or (comp is not None and struct.unpack_from('<I', b, off)[0] != comp):
            return False
        struct.pack_into('<I', b, off, native)
    return sha(bytes(b)) == e['sha256']


def meta_build_records():
    """DLL path -> its build record (builds[] / carriers[]) across all committed carrier receipts."""
    if 'records' not in _meta_rec:
        out = {}
        for f in sorted(tree(CARRIER_DIR).rglob('*.json')):
            try:
                q = load_receipt(f.relative_to(SNAP['root'] if SNAP['root'] is not None else ROOT).as_posix())
            except Exception:  # noqa: BLE001
                continue
            for b in (q.get('builds') or []) + (q.get('carriers') or []) if isinstance(q, dict) else []:
                if isinstance(b, dict) and b.get('dll'):
                    out.setdefault(b['dll'], b)
            for k, v in ((q.get('build_specs') or {}) if isinstance(q, dict) else {}).items():
                _meta_rec.setdefault('specs', {}).setdefault(k, v)
        _meta_rec['records'] = out
    return _meta_rec['records']


_meta_rec = {}


def meta_search(bp, es, r, build_of, rel):
    """--backfill: a compile spec whose output has every item of ``es`` (the receipt items proved in DLL ``bp``) at
    its recorded compiled_va: the DLL's build project / code carrier (meta_build_spec candidates), with unlisted
    sources at the commits nearest after (then before) the DLL was written. Returns the spec or None."""
    if not es:
        return None
    rec = next((b for b in (r.get('builds') or []) + (r.get('carriers') or []) if isinstance(b, dict) and b.get('dll') == bp),
               None) or meta_build_records().get(bp)
    r2 = dict(r, builds=[rec]) if rec else r
    bases = []
    for force in (None, 'project', 'name', 'unit'):
        try:
            ms = meta_build_spec(es[0], r2, force=force)
        except Exception:  # noqa: BLE001
            continue
        ms.pop('build', None)
        if not any(ms.get('directory') == b.get('directory') and ms.get('settings') == b.get('settings') for b in bases):
            bases.append(ms)
    if not _COMMITS:
        for ln in git('log', '--format=%H %ct', SNAP['commit']).splitlines():
            h_, t_ = ln.split()
            _COMMITS.append((int(t_), h_))
        _COMMITS.sort()
    orig = ROOT / bp
    when = orig.stat().st_mtime if orig.is_file() else None
    if when is None:
        rc = git('log', '--diff-filter=A', '--format=%ct', SNAP['commit'], '--', rel).split()
        when = int(rc[-1]) if rc else None
    revs = [None]
    if when is not None:
        after = [h_ for t_, h_ in _COMMITS if t_ >= when][:3]
        before = [h_ for t_, h_ in _COMMITS if t_ < when][-2:][::-1]
        revs = after + before + [None]
    best = (0, None)
    for ms in bases:
        for rev in revs:
            cand = dict(ms, rev=rev) if rev else ms
            try:
                pe = build_of(cand, None)[0]
            except Exception:  # noqa: BLE001
                continue
            n = sum(meta_item_ok(pe, e) for e in es)
            PIN_STATS['meta_search_compiles'] += 1
            if n == len(es):
                PIN_STATS['meta_search_found'] += 1
                return cand
            best = max(best, (n, id(cand)))
    PIN_STATS['meta_search_not_found'] += 1
    log('meta search: no compile reproduces', bp, 'best %d/%d' % (best[0], len(es)))
    return None


PINNED = 'recovery-editor/pinned'
OUTPUTS = ('.dcu', '.drc', '.dll', '.map', '.exe', '.obj', '.log')   # as editor_ledger.receipt_sources
PIN_STATS = collections.Counter()


def pinned(path, h):
    """The exact proved version of a receipt source: recovery-editor/pinned/<sha[:2]>/<sha256><ext>, else the
    committed file itself when it has that hash."""
    for base in (tree(PINNED), ROOT / PINNED) if OVERLAY['on'] else (tree(PINNED),):
        p = base / h[:2] / (h + Path(path).suffix.lower())
        if p.exists():
            d = p.read_bytes()
            if sha(d) == h:
                return d
    g = tree(path)  # only versions that differ from the committed file need a pinned copy
    return eol_variant(g.read_bytes(), h) if g.is_file() else None


def materialise(root, sources):
    """Write every listed source from its pinned blob (else the committed file when it has the recorded hash)."""
    missing = []
    for rel, h in sources.items():
        if rel.lower().endswith(OUTPUTS):
            continue  # compiler output listed by the prover (regenerated by -B)
        h = h.lower()
        d = pinned(rel, h)
        if d is not None:
            PIN_STATS['sources_from_pinned'] += 1
        else:
            g = tree(rel)
            d = eol_variant(g.read_bytes(), h) if g.is_file() else None
            if d is None:
                missing.append(rel)
                continue
            PIN_STATS['sources_from_commit'] += 1
        (root / rel).parent.mkdir(parents=True, exist_ok=True)
        (root / rel).write_bytes(d)
    require(not missing, 'carrier source neither pinned nor committed at the receipt hash: %s' % missing[:1])


_compiles = {}
_attempts = {}
ATTEMPT = [0]
# DCC32 is not deterministic: on rare runs it chooses another code form for the same source (seen in SynHighlighterCpp,
# OSWMod). A receipt whose items differ is compiled again from the same files; the count is reported.
DCC_ATTEMPTS = 6


def _is_junction(p):
    try:
        return bool(os.lstat(p).st_file_attributes & 0x400)   # FILE_ATTRIBUTE_REPARSE_POINT
    except (OSError, AttributeError):
        return False


_revfiles = {}


def git_reader(rev):
    """Committed bytes of <rev>:<path> (case-insensitive path lookup), or None."""
    import subprocess
    if rev not in _revfiles:
        names = git('ls-tree', '-r', '--name-only', rev).splitlines()
        _revfiles[rev] = {n.lower(): n for n in names}
    files = _revfiles[rev]

    def read(rel):
        n = files.get(rel.lower())
        if n is None:
            return None
        r = subprocess.run(['git', '-c', 'core.autocrlf=false', 'cat-file', 'blob', '%s:%s' % (rev, n)], cwd=ROOT,
                           capture_output=True)
        return r.stdout if r.returncode == 0 else None
    return read


def legacy_reader(spec, rev=None):
    """Repository view of a receipt without a build spec: receipt-listed sources at their pinned versions, every
    other file from the snapshot commit (or from ``rev``)."""
    listed = {k.lower(): v.lower() for k, v in spec['sources'].items() if not k.lower().endswith(OUTPUTS)}
    other = (lambda rel: (ROOT / rel).read_bytes() if (ROOT / rel).is_file() else None) if rev == 'WORKTREE' else \
        (git_reader(rev) if rev else None)
    cache = {}

    def read(rel):
        if rel in cache:
            return cache[rel]
        d, h = None, listed.get(rel.lower())
        if h:
            d = pinned(rel, h)
            if d is None:
                g = tree(rel)
                d = eol_variant(g.read_bytes(), h) if g.is_file() else None
        elif other is not None:
            d = other(rel)
        else:
            g = tree(rel)
            d = g.read_bytes() if g.is_file() else None
        cache[rel] = d
        return d
    return read


def pinned_reader(rel_sha):
    def read(rel):
        h = rel_sha.get(rel)
        return pinned(rel, h) if h else None
    return read


def _carrier_root(spec, ck):
    # DCC32 crashes (0xC0000005, no output) on long search paths, and resolves junctions: the carrier is materialised
    # in a short directory .local/cc/<8 hex>; .local/ed2/image/carriers/<receipt> is a junction to it
    import subprocess
    name = spec['key'].replace(CARRIER_DIR + '/', '').replace('.json', '').replace('/', '_').replace('.', '_')
    if spec.get('variant'):
        name += '_' + spec['variant'][:10]
    if spec.get('rev'):
        name += '_at_' + spec['rev'][:8]
    # Source file paths are compiled into the image (Assert / {$I} file-name literals): the carrier root has the same
    # absolute path length as the repository root the prover compiled in (build spec compile_root_length), e.g.
    # <repo parent>/_b/<hex> sized to the checkout root's length. Short paths also keep DCC32 from crashing on long search paths.
    want = (spec.get('build') or {}).get('compile_root_length') or len(str(ROOT))
    base = ROOT.parent / '_b'
    n = want - len(str(base)) - 1
    root = base / ck[:n] if 4 <= n <= 64 else ROOT / '.local/cc' / ck[:8]
    named = CARRIERS / name
    if os.path.lexists(named):
        if os.path.isdir(named) and not _is_junction(named):
            shutil.rmtree(named)
        else:
            os.rmdir(named)
    if root.exists():
        shutil.rmtree(root)
    root.mkdir(parents=True)
    named.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run(['cmd', '/c', 'mklink', '/J', str(named), str(root)], capture_output=True)
    return root


def materialise_build(root, build, read):
    """Write exactly the files of a build spec (editor-carrier-build-v1), each checked against its sha256."""
    bad = []
    for x in build['sources']:
        d = read(x['path'])
        if d is None or sha(d) != x['sha256']:
            bad.append(x['path'])
            continue
        (root / x['path']).parent.mkdir(parents=True, exist_ok=True)
        (root / x['path']).write_bytes(d)
    require(not bad, 'build source not pinned / differs: %s (%d)' % (bad[:1], len(bad)))
    for d in [build['source_directory']] + list(build.get('unit_directories', [])):
        (root / d).mkdir(parents=True, exist_ok=True)


def _dcc(root, s):
    absolute = lambda p: str((ROOT / p).resolve())  # noqa: E731  pinned tools, sha-checked by the compile step
    s = dict(s)
    s['compiler'] = absolute(s['compiler'])
    s['library_directory'] = absolute(s['library_directory'])
    s['compiler_support'] = [dict(x, path=absolute(x['path'])) for x in s.get('compiler_support', [])]
    s['libraries'] = [dict(x, path=absolute(x['path'])) for x in s.get('libraries', [])]
    mod = _carrier_compile_module()
    with contextlib.redirect_stdout(sys.stderr):
        pe = mod.compile_carrier(root, s)
    out = root / s['source_directory'] / 'build'
    dll = (out / s['output_image']).read_bytes()
    maps = sorted(out.glob(Path(s['output_image']).stem + '.map'))
    pe._map_path = maps[0] if maps else None
    return pe, dll


def carrier_compile(spec):
    """Fresh DCC32 compile of a carrier into .local/ed2/image/carriers/<receipt> (junction to .local/cc/<hash>).

    With a receipt build spec (``spec['build']``, editor-carrier-build-v1): exactly its files, from pinned blobs only.
    Without one: the spec is derived (tools/editor_carrier_prove.carrier_build_spec: dpr, uses closure, includes,
    forms, resources) from the receipt-listed sources at their pinned versions plus the snapshot commit (or
    ``spec['rev']``) for every other file, and the carrier is materialised from that spec alone; if that compile
    fails, the legacy mirror (committed directories + pinned listed sources) is compiled instead.
    The spec actually compiled is kept as ``pe._build`` (None for the legacy mirror). Returns (pe, dll identical)."""
    import editor_carrier_prove as ecp
    if spec.get('build'):
        s = ecp.build_settings(spec['build'])
        rel_sha = {x['path']: x['sha256'] for x in spec['build']['sources']}
        read = pinned_reader(rel_sha)
        ck = sha(json.dumps(['build', spec['build']], sort_keys=True).encode())
    else:
        s = dict(spec['settings'])
        read = legacy_reader(spec, spec.get('rev'))
        ck = sha(json.dumps([spec['directory'], s, sorted(spec['sources'].items()), spec.get('rev')],
                            sort_keys=True).encode())
    attempt = spec.get('attempt') or ATTEMPT[0]
    if attempt and not (_compiles.get(ck) and _attempts.get(ck, 0) >= attempt):
        _compiles.pop(ck, None)  # DCC32 again on the same files (see DCC_ATTEMPTS)
        _attempts[ck] = attempt
    if ck in _compiles:
        PIN_STATS['compiles_reused'] += 1
        return _compiles[ck][0], sha(_compiles[ck][1]) == spec.get('dll')
    root = _carrier_root(spec, ck)
    build = spec.get('build')
    how = 'receipt-build-spec'
    if build is None:
        build = ecp.carrier_build_spec(s, read)
        how = 'derived-build-spec'
    try:
        import re
        extra = []
        for attempt in range(10):
            try:
                materialise_build(root, build, read)
                pe, dll = _dcc(root, s)
                break
            except RuntimeError as e:
                # a file the derived spec missed (a unit used by a library .dcu, a resource): add it and re-derive
                miss = re.findall(r"File not found: '([^']+)'", str(e))
                if how != 'derived-build-spec' or not miss or miss[0] in extra or attempt == 9:
                    raise
                extra.append(miss[0])
                build = ecp.carrier_build_spec(s, read, extra=extra)
                root = _carrier_root(spec, ck)
                PIN_STATS['derived_spec_compiler_error_retries'] += 1
        if how == 'derived-build-spec' and pe._map_path is not None:
            chk = ecp.carrier_build_spec(s, read, pe._map_path.read_text(encoding='cp1252'), extra=extra)
            build['unresolved_map_units'] = chk['unresolved_map_units']
        build.setdefault('compile_root_length', len(str(root)))  # recorded with the spec (backfill)
        pe._build, pe._build_read = build, read
    except Exception as e:  # noqa: BLE001
        if spec.get('build'):
            raise
        PIN_STATS['derived_spec_failed'] += 1
        log('derived build spec failed for %s: %s' % (spec['key'], ' | '.join(l for l in str(e).splitlines() if 'Fatal' in l or 'Error' in l)[:300] or str(e)[-200:]))
        how = 'legacy-mirror'
        root = _carrier_root(spec, ck)
        copy_tree(tree(spec['directory']), root / spec['directory'])
        for rel in s.get('unit_directories', []):
            copy_tree(tree(rel), root / rel)
        for rel in spec['sources']:
            parent = tree(Path(rel).parent.as_posix())
            if parent.is_dir():
                for p in parent.iterdir():
                    if p.is_file():
                        copy_tree(p, root / Path(rel).parent / p.name)
        materialise(root, spec['sources'])
        pe, dll = _dcc(root, s)
        pe._build, pe._build_read = None, None
    PIN_STATS['compile:' + how] += 1
    _compiles[ck] = (pe, dll)
    PIN_STATS['compiles'] += 1
    PIN_STATS['dll_identical' if sha(dll) == spec.get('dll') else 'dll_differs'] += 1
    return pe, sha(dll) == spec.get('dll')


def c_compile_editor_bases(act1, r):
    """Act 1 C layer (same sources/compiler/flags) compiled with its OMF fixups replayed at the editor bases."""
    import combined_source_install as csi
    import zlib104_source_install as zsi
    if not hasattr(act1, 'modules'):
        act1.modules = {i: act1.layer(i).get('module') for i in range(len(act1.refs))}
    layers = [i for i, m in act1.modules.items() if m == r['act1_module']]
    require(len(layers) == 1, 'Act 1 C layer not unique: ' + r['act1_module'])
    L = act1.layer(layers[0])
    require(L.get('compiler_profile') == r['cfg_profile'], 'C profile differs')
    mirror_layer(L)
    hexi = lambda v: v if isinstance(v, int) else int(v, 16)  # noqa: E731
    s = dict(L, bases={k: hexi(v) for k, v in r['editor_bases'].items()},
             bridges={k: hexi(v) for k, v in r['bridges'].items()})
    with contextlib.redirect_stdout(sys.stderr):
        if r['cfg_profile'] == zsi.PROFILE:
            bufs = zsi.compile_layer(MIRROR, s)
        else:
            bufs = csi.compile_c_layer(MIRROR, s)
    return {k: (s['bases'][k], bytes(v)) for k, v in bufs.items()}


def _replays():
    import d7_case_record_copy_install as head
    import d7_case_link
    import d7_except_link
    import d7_except_link_v2
    import d7_except_link_v4
    table = {'d7-guarded-dense-case-v1': d7_case_link.replay}
    import d7_except_link_v3
    for m in (d7_except_link, d7_except_link_v2, d7_except_link_v3, d7_except_link_v4):
        table[m.PROFILE] = m.replay
    for name in ('d7_case_cmc', 'd7_near_finally_link', 'd7_import_thunk_link', 'd7_case_byte_link',
                 'd7_case_byte_link_v2', 'd7_case_finally_link', 'd7_except_procvar_link', 'd7_except_dead_tail_link'):
        m = getattr(head, name)
        table[m.PROFILE] = m.replay
    table[head.PROFILE] = head.replay
    for k, v in head._RULES_WAVE:
        table[k] = v
    import editor_program_block
    table[editor_program_block.PROFILE] = editor_program_block.replay
    return table


def replay_carrier_body(pe, at, va, size, lp, view, table):
    import address_link as al
    code = al.image_bytes(pe, at, size)
    prof = lp.get('cfg_profile')

    def patch_replay():
        # the proof's recorded fields: same compiled body (sha), its address fields replaced by the proved native
        # fields, result checked against the proved native sha; independent of the profile module's version
        require(sha(code) == lp['compiled_sha256'], 'compiled_body_changed')
        out = bytearray(code)
        for q in lp['patches']:
            out[q['offset']:q['offset'] + q['width']] = bytes.fromhex(q['native_field_hex'])
        require(sha(bytes(out)) == lp['native_sha256'], 'patched body differs from the proof')
        PIN_STATS['patch_replays'] += 1
        return bytes(out)
    if prof is None and 'native_va' not in lp:
        return patch_replay()
    if prof is None:
        return al.replay_link(code, at, pe, va, lp)
    if prof in table:
        return table[prof](code, at, pe, va, lp)
    import nested_save_link
    if prof != nested_save_link.PROFILE:
        # a profile without a replay entry point here (or a newer version than the module's): the recorded patches
        return patch_replay()
    import pefile
    from nested_save_link import replay as replay_nested
    native = pefile.PE(data=bytes(view), fast_load=True)
    native.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
    return replay_nested(code, at, pe, va, lp, native, False)


GAP_FILLS = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')


def _pointer_rows(e):
    for p in e.get('pointers', []):
        if isinstance(p, dict):
            yield p['offset'], _hexi(p['native']), p.get('compiled')
        else:
            yield p[0], _hexi(p[1]), None


def _hexi(v):
    return v if isinstance(v, int) else int(str(v), 16)


def _receipt_bodies(r, path):
    """Proved bodies of a receipt (as tools/editor_ledger.carrier_pieces counts them): {editor_va: row}."""
    rows = [x for x in (r.get('functions') if isinstance(r.get('functions'), list) else []) if isinstance(x, dict)]
    if 'run' in r:  # group receipt: the bodies' link proofs are in its run receipt
        rows += load_receipt(path.rsplit('/', 1)[0] + '/' + r['run'] + '.json').get('functions', [])
    out = {}
    for x in rows:
        lp = x.get('link_proof') if isinstance(x.get('link_proof'), dict) else {}
        eva = x.get('editor_va') or lp.get('native_va')
        if x.get('status', 'proved') == 'proved' and eva and x.get('size'):
            k = _hexi(eva)
            if k not in out or (out[k].get('link_proof') is None and out[k].get('byte_proof') is None):
                out[k] = x
    return out


_pairs = {}


def pair_index():
    """Compiled -> editor identities every committed carrier receipt proved, per carrier DLL sha256:
    {dll: (points {compiled: editor}, sorted ranges [(compiled, size, editor)])}. Used only to resolve relocated
    dwords of unit blocks; the rebuilt block is accepted only when it hashes to the receipt's native_sha256."""
    if _pairs:
        return _pairs
    base = tree(CARRIER_DIR)
    acc = collections.defaultdict(lambda: ({}, []))
    for p in sorted(base.rglob('*.json')):
        rel = p.relative_to(SNAP['root'] if SNAP['root'] is not None else ROOT).as_posix()
        try:
            spec, r = carrier_spec(rel)
        except Exception:  # noqa: BLE001
            continue
        if spec['kind'] == 'dcc' and spec.get('dll'):
            pts, rng = acc[spec['dll']]
            for x in list(_receipt_bodies(r, rel).values()) + [x for x in r.get('callee_bodies') or []
                                                                if isinstance(x, dict) and x.get('status') == 'proved']:
                lp = x.get('link_proof') if isinstance(x.get('link_proof'), dict) else {}
                cva = x.get('compiled_va', lp.get('compiled_va'))
                eva = x.get('editor_va') or lp.get('native_va')
                if cva and eva and x.get('size'):
                    rng.append((_hexi(cva), x['size'], _hexi(eva)))
                for w in x.get('witnesses') or ():
                    if isinstance(w, dict) and isinstance(w.get('compiled'), int) and isinstance(w.get('native'), int):
                        pts.setdefault(w['compiled'], w['native'])
                        t = w.get('target')
                        if isinstance(t, dict) and isinstance(t.get('compiled'), int):
                            pts.setdefault(t['compiled'], t['native'])
                for q in lp.get('patches') or ():
                    if isinstance(q, dict) and not q.get('relative') and isinstance(q.get('compiled_target'), int) \
                            and isinstance(q.get('native_target'), int):
                        pts.setdefault(q['compiled_target'], q['native_target'])
        builds = {b['dll']: b.get('dll_sha256') for b in (r.get('builds') or r.get('carriers') or [])
                  if isinstance(b, dict) and 'dll' in b}
        for x in r.get('data') if isinstance(r.get('data'), list) else []:
            if not isinstance(x, dict) or 'compiled_va' not in x or 'editor_va' not in x:
                continue
            h = builds.get(x.get('build')) or builds.get(x.get('carrier')) or spec.get('dll')
            if h:
                acc[h][1].append((_hexi(x['compiled_va']), x['size'], _hexi(x['editor_va'])))
    for h, (pts, rng) in acc.items():
        rng.sort()
        _pairs[h] = (pts, rng, [c for c, _n, _e in rng])
    return _pairs


def resolve_pair(dll, x):
    pts, rng, starts = pair_index().get(dll, ({}, [], []))
    if x in pts:
        return pts[x]
    i = bisect.bisect_right(starts, x) - 1
    for j in range(i, max(-1, i - 16), -1):
        c, n, e = rng[j]
        if c <= x < c + n:
            return e + x - c
    return None


_meta_editor = {}


def meta_editor_index():
    """Editor VMT / RTTI cells the committed class-metadata receipts placed, by class / type name (unique names only):
    ({class: editor vmt}, {type: editor typeinfo - 4})."""
    if not _meta_editor:
        cls, typ = collections.defaultdict(set), collections.defaultdict(set)
        for p in sorted(tree(CARRIER_DIR).rglob('*.meta.json')):
            for x in rjson(p).get('data', []):
                if not isinstance(x, dict) or x.get('status', 'proved') != 'proved' or 'editor_va' not in x:
                    continue
                nm = x.get('name') or ''
                if x.get('kind') == 'vmt' and nm.endswith('.header+virtuals'):
                    cls[nm[:-len('.header+virtuals')]].add(_hexi(x['editor_va']) + 76)
                elif x.get('kind') == 'typeinfo' and x.get('part') == 'typeinfo' and nm:
                    typ[nm].add(_hexi(x['editor_va']))
        _meta_editor['cls'] = {k: v.pop() for k, v in cls.items() if len(v) == 1}
        _meta_editor['typ'] = {k: v.pop() for k, v in typ.items() if len(v) == 1}
    return _meta_editor['cls'], _meta_editor['typ']


def resolve_identity(pe, x):
    """Compiled pointer to a class VMT (or into its 76-byte header) / an RTTI cell -> the editor VMT / RTTI cell of the
    same class / type name placed by the metadata receipts."""
    if not hasattr(pe, '_meta_rev'):
        vmts, types = meta_identities(pe)
        pe._meta_rev = ({v[0]: k for k, v in vmts.items() if len(v) == 1},
                        {v[0]: k for k, v in types.items() if len(v) == 1})
    rv, rt = pe._meta_rev
    ecls, etyp = meta_editor_index()
    for d in (0, 76):
        if x + d in rv and rv[x + d] in ecls:
            return ecls[rv[x + d]] - d
    for d in (4, 0):
        if x + d in rt and rt[x + d] in etyp:
            return etyp[rt[x + d]] + 4 - d
    return None


G2E = {}
_idr = {}


def resolve_name(pe, x):
    """Compiled routine -> editor body by name (the prover's shared_routine_name witness): unique compiled MAP name
    (this compile's -GD map) == unique game IDR name, whose game body the ledger transfers to the editor."""
    import re
    if not hasattr(pe, '_names'):
        pe._names = ({}, {})
        mp = getattr(pe, '_map_path', None)
        if mp is not None and mp.is_file():
            import editor_carrier_prove as ecp
            _c, pub = ecp.parse_map(mp.read_text(encoding='cp1252'), pe)
            cnt = collections.Counter(n.casefold() for ns in pub.values() for n in ns)
            pe._names = ({va: [n for n in ns if cnt[n.casefold()] == 1] for va, ns in pub.items()}, cnt)
    if not _idr:
        p = ROOT / '.local/ed2/cossacks_idr.map'
        by = collections.defaultdict(set)
        if p.is_file():
            for off, label, va in re.findall(r'^\s*0001:([0-9A-Fa-f]+)\s+(\S+)_([0-9A-Fa-f]{8})\s*$',
                                             p.read_text(encoding='latin1'), re.M):
                if int(off, 16) + 0x401000 == int(va, 16):
                    by[label.casefold()].add(int(va, 16))
        _idr.update({k: next(iter(v)) for k, v in by.items() if len(v) == 1})
        _idr.setdefault('', None)
    for n in pe._names[0].get(x, ()):
        g = _idr.get(n.casefold())
        if g is not None and g in G2E:
            return G2E[g]
    return None


BACKFILL = {'on': False, 'editor': None, 'layout': None, 'blocks': {}, 'receipts': {}}


def write_backfill():
    """--backfill: write the build spec that rebuilt a receipt (every ledger entry of every receipt compiled from it
    equal) into its .local/ed2/carrier_proofs twin (``build``; metadata receipts: ``build_specs[<dll>]``), record
    proved unit-block pointer identities (``block_pointers``), and pin every build source. A twin is written only
    when it is identical to the committed receipt apart from these keys. Returns counters."""
    import editor_carrier_prove as ecp
    st = collections.Counter()
    recs = BACKFILL['receipts']
    users = collections.defaultdict(list)
    for p, b in recs.items():
        users[b['spec_key']].append(p)
    updates = collections.defaultdict(dict)
    for key, ps in users.items():
        b = recs.get(key) or recs[ps[0]]
        if b.get('build') is None or b.get('read') is None:
            continue
        if not all(recs[p]['ok'] for p in ps):
            st['build_not_all_equal'] += 1
            continue
        st['pinned_new'] += ecp.pin_build_sources(b['build'], b['read'])
        updates[key]['build'] = b['build']
    for p, b in recs.items():
        for bp, (bb, rd, ok) in (b.get('meta') or {}).items():
            if bb is not None and rd is not None and ok and bp:
                st['pinned_new'] += ecp.pin_build_sources(bb, rd)
                updates[p].setdefault('build_specs', {})[bp] = bb
    for (p, unit), ptrs in BACKFILL['blocks'].items():
        updates[p].setdefault('block_pointers', {})[unit] = ptrs
    for rel, keys in sorted(updates.items()):
        if not rel.startswith(CARRIER_DIR + '/'):
            continue
        twin = LOCAL_PROOFS / rel[len(CARRIER_DIR) + 1:]
        try:
            q = rjson(twin)
        except (OSError, ValueError):
            st['twin_missing'] += 1
            continue
        r = load_receipt(rel)  # (--local-receipts: the twin itself)
        if {k: v for k, v in q.items() if k not in BUILD_KEYS} != {k: v for k, v in r.items() if k not in BUILD_KEYS}:
            st['twin_changed_since_commit'] += 1
            continue
        for k, v in keys.items():
            if isinstance(v, dict) and k != 'build':
                q[k] = {**(q.get(k) or {}), **v}
            else:
                q[k] = v
            st['written_' + k] += 1
        tmp = twin.with_name(twin.name + '.tmp')
        tmp.write_text(json.dumps(q, indent=1), encoding='utf-8')
        os.replace(tmp, twin)
        st['twins_written'] += 1
    return dict(st)
RETRY_AT_RECEIPT_COMMIT = [True]
ONLY = [None]


def build_block(pe, dll, r, path, unit, replay_body):
    """Unit block (editor-carrier-block-v1): the compiled CODE contribution of the unit at the receipt's constant
    displacement, relocated dwords mapped (inside the block: + displacement; else a compiled -> editor identity the
    receipts proved for this DLL), the unit's proved bodies replayed from their link proofs. Accepted only when the
    whole block hashes to the receipt's native_sha256. Returns (editor_start, bytes)."""
    import address_link as al
    u = r['unit_code'][unit]
    b = u['block']
    lo, size, delta = u['start'], u['size'], b['displacement']
    require(b['size'] == size and b['editor_start'] == lo + delta, 'block layout differs from unit_code')
    blk = bytearray(al.image_bytes(pe, lo, size))
    require(sha(bytes(blk)) == b['compiled_sha256'], 'block: compiled unit block differs from the receipt')
    types = al.relocation_types(pe)
    addrs = pe._c3_relocation_addresses
    sites = [a for a in addrs[bisect.bisect_left(addrs, lo):bisect.bisect_left(addrs, lo + size)] if types[a] == 3]
    require(len(sites) == b['relocations'], 'block: relocation count differs')
    recorded = b.get('pointers') or (r.get('block_pointers') or {}).get(unit)
    if recorded is not None:
        # identities recorded by the prover: no resolution at build time
        rec = {k: _hexi(y) for k, y, *_ in recorded}
        require(sorted(rec) == [a - lo for a in sites if a - lo + 4 <= size], 'block: recorded pointers != relocations')
        for k, y in rec.items():
            struct.pack_into('<I', blk, k, y)
        sites = []
        PIN_STATS['blocks_with_recorded_pointers'] += 1
    unresolved, resolved, proved_at = 0, [], {}
    for a in sites:
        k = a - lo
        if k + 4 > size:
            continue
        x = struct.unpack_from('<I', blk, k)[0]
        y, kind = (x + delta, 'unit_internal') if lo <= x < lo + size else (resolve_pair(dll, x), 'receipt_pair')
        if y is None:
            y, kind = resolve_identity(pe, x), 'vmt_or_typeinfo_identity'
        if y is None:
            y, kind = resolve_name(pe, x), 'shared_routine_name'
        if y is None:
            unresolved += 1
            if BACKFILL['on']:
                # prover side (--backfill only): the block proof classified every relocated dword of this unit
                # (pointer_kinds); record the editor dword it proved, so a rebuild needs no resolution
                proved_at[k] = struct.unpack_from('<I', BACKFILL['editor'], BACKFILL['layout'].off(lo + delta + k))[0]
            continue
        resolved.append([k, y, kind])
        struct.pack_into('<I', blk, k, y)
    nbad = []
    for eva, f in _receipt_bodies(r, path).items():
        lp = f.get('link_proof') if isinstance(f.get('link_proof'), dict) else {}
        cva = f.get('compiled_va', lp.get('compiled_va'))
        if cva is None or not (lo <= _hexi(cva) and _hexi(cva) + f['size'] <= lo + size):
            continue
        try:
            body = replay_body(eva, f)
        except Exception:  # noqa: BLE001
            nbad.append(eva)
            continue
        o = _hexi(cva) - lo
        blk[o:o + f['size']] = body
    if BACKFILL['on'] and recorded is None and not nbad:
        trial = bytearray(blk)
        for k, y in proved_at.items():
            struct.pack_into('<I', trial, k, y)
        if sha(bytes(trial)) == b['native_sha256']:
            BACKFILL['blocks'][(path, unit)] = sorted(resolved + [[k, y, 'block_proof:' + ','.join(
                sorted(b.get('pointer_kinds', {})))] for k, y in proved_at.items()])
    if sha(bytes(blk)) != b['native_sha256']:
        why = []
        if unresolved:
            why.append('%d relocated dwords without a proved compiled->editor identity' % unresolved)
        if nbad:
            why.append('%d unit bodies not replayable' % len(nbad))
        raise ValueError('block: rebuilt unit block differs from native_sha256' +
                         (' (%s)' % '; '.join(why) if why else ' (relative fields or identities)'))
    return lo + delta, bytes(blk)


def glue_rows(sources):
    """Glue rule rows re-derived by tools/editor_glue (sources + rules + ledger, no image bytes): the receipt's
    sources written from their pinned blobs, the ledger and receipts of the snapshot."""
    import editor_glue as eg
    key = sha(json.dumps(sorted(sources.items())).encode())
    if key in _glue:
        return _glue[key]
    root = CARRIERS / ('glue_' + key[:10])
    if root.exists():
        shutil.rmtree(root)
    root.mkdir(parents=True)
    # the ledger file a glue receipt lists changes with every ledger write: the snapshot ledger is the input
    materialise(root, {k: v for k, v in sources.items() if k != 'recovery-editor/accepted.json'})
    at = lambda rel: (root / rel) if rel in sources else tree(rel)  # noqa: E731
    eg.LEDGER = tree('recovery-editor/accepted.json')
    eg.TRANSFER = at('recovery-editor/proofs/act1-transfer-v1.json')
    eg.STRINGS = at('recovery-editor/resources/strings.json')
    eg.PKG = at('recovery-editor/resources/PACKAGEINFO.json')
    eg.INIT_SRC = at('recovery-editor/src/_glue/InitTable.txt')
    eg.RES_SRC = at('recovery-editor/src/_glue/resourcestrings.json')
    eg.SRC = eg.RES_SRC.parent
    led = eg.Ledger()
    img = eg.load_editor()          # CODE bounds only; derivation reads no editor bytes
    module, uses = eg.hinstance_cell(img)
    with contextlib.redirect_stdout(sys.stderr):
        try:
            derived, _info = eg.derive_all((img.cs, img.ce), led, eg.idr_names(), module, uses)
        except Exception:  # noqa: BLE001  InitTable inputs (IDR map) unavailable: resstrings + align only
            res, _p = eg.derive_resstrings(led, module, uses)
            al_rows, _s = eg.derive_align(led, res, img.cs, img.ce)
            derived = {'resstring': res, 'align': al_rows}
    rows = {(k, r['editor_va']): r for k, v in derived.items() for r in v}
    _glue[key] = rows
    return rows


_glue = {}


def meta_identities(pe):
    """Class VMTs (self pointer at vmt-76 == vmt, class name at [vmt-44]) and RTTI records (relocated dword pointing
    4 bytes on, kind byte <= 17 + short string name) of a compiled carrier: ({class: [vmt]}, {name: [typeinfo]})."""
    if hasattr(pe, '_meta_ids'):
        return pe._meta_ids
    import address_link as al
    base = pe.OPTIONAL_HEADER.ImageBase
    secs = [(base + s.VirtualAddress, s.get_data()) for s in pe.sections]

    def raw(va, n):
        for lo, d in secs:
            if lo <= va and va + n <= lo + len(d):
                return d[va - lo:va - lo + n]
        return None

    def dword(va):
        d = raw(va, 4)
        return None if d is None else struct.unpack('<I', d)[0]

    def sstr(va):
        n = raw(va, 1)
        return None if n is None or not n[0] else raw(va + 1, n[0])
    vmts, types = collections.defaultdict(list), collections.defaultdict(list)
    for r_, t in al.relocation_types(pe).items():
        if t != 3:
            continue
        v = dword(r_)
        if v is None:
            continue
        if v == r_ + 76:
            p = dword(v - 44)
            nm = sstr(p) if p else None
            if nm:
                vmts[nm.decode('latin1')].append(v)
        elif v == r_ + 4:
            k = raw(v, 1)
            nm = sstr(v + 1)
            if k is not None and k[0] <= 17 and nm:
                types[nm.decode('latin1')].append(v)
    pe._meta_ids = (vmts, types)
    return pe._meta_ids


def meta_relocated(pe, r, e):
    """compiled_va of a metadata item in this compile: its class (VMT) or type (RTTI) identity, found by name, plus
    the item's offset from that identity in the receipt's DLL. None when the identity is not unique."""
    hexi = _hexi
    vmts, types = meta_identities(pe)
    name = e.get('name') or ''
    if e.get('kind') == 'vmt':
        cls = name.split('.')[0]
        head = [x for x in r.get('data', []) if isinstance(x, dict) and x.get('kind') == 'vmt'
                and x.get('name') == cls + '.header+virtuals' and x.get('build') == e.get('build')]
        if len(head) != 1 or len(vmts.get(cls, ())) != 1:
            return None
        return hexi(e['compiled_va']) - (hexi(head[0]['compiled_va']) + 76) + vmts[cls][0]
    if e.get('kind') == 'typeinfo' and e.get('part') == 'typeinfo' and name:
        if len(types.get(name, ())) != 1:
            return None
        return types[name][0] - 4
    return None


def run_carriers(acc, act1, view):
    """Rebuild every editor-carrier-* ledger entry from its receipt: {va: (bytes, class)}, failures {va: reason}."""
    import address_link as al
    hexi = _hexi
    want = collections.defaultdict(list)
    for f in acc['functions']:
        if f['route'] != 'act1-transfer-v1':
            want[f['proof_sources'][0]].append(('function', f))
    for d in acc['data']:
        if d['route'] not in ('act1-data-transfer-v1', 'act1-transfer-literal-v1'):
            want[d['proof_sources'][0]].append(('data', d))
    table = _replays()
    out, fail, info = {}, {}, {}
    compiled = {}
    G2E.update({f['game_va']: f['va'] for f in acc['functions'] if f['route'] == 'act1-transfer-v1'})

    def build_of(spec, r):
        k = spec['key'] + '#' + spec.get('variant', '') + '#' + (spec.get('rev') or '')
        if ATTEMPT[0]:
            k += '#A%d' % ATTEMPT[0]
        if k not in compiled:
            try:
                compiled[k] = (c_compile_editor_bases(act1, r) if spec['kind'] == 'c' else carrier_compile(spec))
            except Exception as e:  # noqa: BLE001
                compiled[k] = e
        b = compiled[k]
        if isinstance(b, Exception):
            raise ValueError('carrier compile: %s' % str(b)[:300])
        return b

    for path, items in sorted(want.items()):
        if ONLY[0] and not any(x in path for x in ONLY[0]):
            continue
        t = time.perf_counter()
        try:
            spec, r = carrier_spec(path)
            built = None if spec['kind'] in ('meta', 'glue') else build_of(spec, r)
        except Exception as e:  # noqa: BLE001
            msg = str(e) if str(e).startswith('carrier compile') else 'carrier receipt: %s' % e
            for _k, x in items:
                fail[x['va']] = msg[:300]
            info[path] = dict(entries=len(items), rebuilt=0, error=msg[:300])
            log('carrier', path, 'FAILED', msg[:200])
            continue
        def run_items(spec, r, built):
            lout, lfail = {}, {}

            def meta_pe(e, r):
                ms = META_FOUND.get((path, e.get('build') or e.get('carrier'))) or meta_build_spec(e, r)
                pe_ = build_of(ms, None)[0]
                metab.setdefault(ms.get('build_path'), (getattr(pe_, '_build', None), getattr(pe_, '_build_read', None), ms))
                item_build[e.get('build') or e.get('carrier')] = ms.get('build_path')
                return pe_
            funcs = _receipt_bodies(r, path)
            datas = {hexi(x['editor_va']): x for x in r.get('data', []) if isinstance(x, dict) and 'editor_va' in x}
            lits = {}  # read-only literals / immortal AnsiStrings the proved bodies depend on: native start -> dependency
            for x in funcs.values():
                for p in (x.get('link_proof') or {}).get('patches', []):
                    dep = p.get('dependency')
                    if isinstance(dep, dict) and 'va' in dep and 'size' in dep:
                        lits.setdefault(p['native_target'] - (p['compiled_target'] - dep['va']), dep)
            replayed, blocks = {}, {}

            def replay_body(va, e):
                if va not in replayed:
                    lp = e.get('link_proof')
                    size = e['size']
                    if lp is None:
                        bp = e.get('byte_proof') or {}
                        require(bp.get('kind') == 'identical_position_independent_bytes', 'no link or byte proof')
                        cva = hexi(e['compiled_va'])
                        b = al.image_bytes(built[0], cva, size)
                        require(not al.has_relocation(built[0], cva, size), 'relocated bytes')
                        require(sha(b) == bp['native_sha256'], 'compiled bytes differ from receipt')
                    else:
                        at = hexi(e.get('compiled_va', lp.get('compiled_va')))
                        b = replay_carrier_body(built[0], at, va, size, lp, view, table)
                        require(sha(b) == lp['native_sha256'], 'replay differs from receipt')
                    replayed[va] = b
                return replayed[va]

            ok = 0
            for kind, x in items:
                va, size = x['va'], x['size']
                try:
                    if spec['kind'] == 'c':
                        sec = [(base, buf) for base, buf in built.values() if base <= va < base + len(buf)]
                        require(len(sec) == 1, 'VA outside the C layer sections')
                        base, buf = sec[0]
                        b = buf[va - base:va - base + size]
                        e = (funcs.get(va) or datas.get(va) or {})
                        require(e and sha(b) == e.get('editor_sha256', e.get('sha256')), 'C body differs from receipt')
                        lout[va] = (b, 2)
                    elif kind == 'function':
                        e = funcs.get(va)
                        require(e is not None and e['size'] == size, 'not a proved body of the receipt')
                        lout[va] = (replay_body(va, e), 2)
                    elif x['route'] == 'editor-literal-v1':
                        dep = lits.get(va)
                        require(dep is not None and dep['size'] == size, 'literal is not a dependency of a proved body')
                        b = al.image_bytes(built[0], dep['va'], size)
                        require(sha(b) == dep['sha256'], 'compiled literal differs from the link proof')
                        lout[va] = (b, 2)
                    elif x['route'] == 'editor-carrier-block-v1':
                        u = x.get('unit')
                        if u not in blocks:
                            try:
                                blocks[u] = build_block(built[0], spec.get('dll'), r, path, u, replay_body)
                            except Exception as ex:  # noqa: BLE001
                                blocks[u] = ex
                        if isinstance(blocks[u], Exception):
                            raise blocks[u]
                        start, blk = blocks[u]
                        require(start <= va and va + size <= start + len(blk), 'piece outside its unit block')
                        lout[va] = (blk[va - start:va - start + size], 9)
                    elif spec['kind'] == 'glue':
                        e = datas.get(va)
                        require(e is not None and e.get('size') == size, 'glue row not in receipt')
                        g = glue_rows(spec['sources']).get((e['kind'], va))
                        require(g is not None, 'glue row not derivable from pinned sources + rules + ledger')
                        require(len(g['expected']) == size and sha(g['expected']) == e['sha256'],
                                'derived glue bytes differ from receipt sha256')
                        lout[va] = (g['expected'], 10)
                    else:
                        e, ev = datas.get(va), va
                        if e is None:
                            # a ledger piece cut out of a larger receipt item (around bodies / items owned elsewhere):
                            # rebuild the whole item, check its receipt hash, keep the piece
                            hit = [(k, x_) for k, x_ in datas.items() if k <= va and va + size <= k + hexi(x_.get('size', 0))]
                            if len(hit) == 1:
                                ev, e = hit[0]
                        require(e is not None, 'data item not in receipt')
                        item_bp[va] = e.get('build') or e.get('carrier')
                        n = hexi(e.get('size', size))
                        if e.get('kind') == 'gap_bytes':
                            cands = [f for f in (bytes(size), GAP_FILLS[size] if size < 4 else b'') if len(f) == size
                                     and sha(f) == e['sha256']]
                            require(cands, 'gap fill is neither zero nor Delphi code padding')
                            lout[va] = (cands[0], 8)
                            ok += 1
                            continue
                        require('compiled_va' in e, 'receipt item has no compiled_va (%s)' % e.get('kind'))
                        pe = built[0] if built is not None else meta_pe(e, r)
                        cands = [hexi(e['compiled_va'])]
                        if spec['kind'] == 'meta':
                            # the receipt's DLL may come from another source set of its code carrier (only the
                            # metadata unit is pinned): the same class / type metadata, found in this compile by its
                            # identity (VMT self pointer + class name, RTTI kind + name), at the receipt's offset from it
                            moved = meta_relocated(pe, r, e)
                            if moved is not None and moved != cands[0]:
                                cands.append(moved)
                        got = None
                        for cva in cands:
                            try:
                                b = bytearray(al.image_bytes(pe, cva, n))
                            except Exception:  # noqa: BLE001
                                continue
                            good = True
                            for off, native, comp in _pointer_rows(e):
                                require(0 <= off and off + 4 <= n, 'pointer outside item')
                                if comp is not None and struct.unpack_from('<I', b, off)[0] != comp:
                                    good = False
                                struct.pack_into('<I', b, off, native)
                            if good and sha(bytes(b)) == e['sha256']:
                                got = (bytes(b[va - ev:va - ev + size]), 2 if cva == cands[0] else 11)
                                break
                        require(got is not None, 'item differs from receipt sha256' +
                                (' (also at its class/type identity in this compile)' if len(cands) > 1 else
                                 ' (no class/type identity found in this compile)' if spec['kind'] == 'meta' else ''))
                        lout[va] = got
                    ok += 1
                except Exception as ex:  # noqa: BLE001
                    lfail[va] = '%s %s: %s' % (kind, x['route'], str(ex)[:200])
            return lout, lfail, ok

        metab, item_build, item_bp = {}, {}, {}
        datas_all = {hexi(x['editor_va']): x for x in r.get('data', []) if isinstance(x, dict) and 'editor_va' in x}
        lout, lfail, ok = run_items(spec, r, built)
        if spec['kind'] == 'dcc' and spec.get('build') and 'compile_root_length' not in spec['build'] and any(
                'compiled_body_changed' in v or 'compiled literal differs' in v for v in lfail.values()):
            # specs backfilled before compile_root_length was recorded were verified at a .local/cc/<8 hex> root
            legacy_len = len(str(ROOT / '.local/cc' / ('0' * 8)))
            try:
                spec2 = dict(spec, build=dict(spec['build'], compile_root_length=legacy_len))
                built2 = build_of(dict(spec2, variant=(spec.get('variant') or '') + 'L%d' % legacy_len), r)
                lout2, lfail2, ok2 = run_items(spec2, r, built2)
                PIN_STATS['retry_root_length'] += 1
                if ok2 > ok:
                    PIN_STATS['retry_root_length_better'] += 1
                    spec, built, lout, lfail, ok = spec2, built2, lout2, lfail2, ok2
                    built[0]._build = spec2['build']
            except Exception as e:  # noqa: BLE001
                log('root-length retry failed', path, str(e)[:120])
        for attempt in range(1, DCC_ATTEMPTS):
            if spec['kind'] not in ('dcc', 'meta') or not any(
                    k_ in v for v in lfail.values() for k_ in ('compiled_body_changed', 'differs from', 'requires_fresh',
                                                               'compiled unit block differs')):
                break
            try:
                spec2 = dict(spec, attempt=attempt)
                metab.clear()
                ATTEMPT[0] = attempt
                built2 = build_of(spec2, r) if spec['kind'] == 'dcc' else None
                lout2, lfail2, ok2 = run_items(spec2, r, built2)
                PIN_STATS['recompiles_after_difference'] += 1
                if ok2 > ok:
                    PIN_STATS['recompiles_better'] += 1
                    built, lout, lfail, ok = built2, lout2, lfail2, ok2
            except Exception as e:  # noqa: BLE001
                log('recompile failed', path, str(e)[:120])
            finally:
                ATTEMPT[0] = 0
        if spec['kind'] == 'dcc' and not spec.get('build') and RETRY_AT_RECEIPT_COMMIT[0] and any(
                k_ in v for v in lfail.values() for k_ in ('compiled_body_changed', 'differs from receipt',
                                                            'compiled unit block differs', 'compiled literal differs')):
            # unlisted sources as committed together with the receipt (its last change), instead of the snapshot
            # (--backfill only, then also the working tree: the version is recorded in the build spec and pinned)
            rc = git('log', '-1', '--format=%H', SNAP['commit'], '--', path)
            for rev in ([rc] if rc and rc != SNAP['commit'] else []) + (['WORKTREE'] if BACKFILL['on'] else []):
                if not lfail:
                    break
                try:
                    spec2 = dict(spec, rev=rev)
                    built2 = build_of(spec2, r)
                    lout2, lfail2, ok2 = run_items(spec2, r, built2)
                    PIN_STATS['retry_at_' + ('worktree' if rev == 'WORKTREE' else 'receipt_commit')] += 1
                    if ok2 > ok:
                        PIN_STATS['retry_better_' + ('worktree' if rev == 'WORKTREE' else 'receipt_commit')] += 1
                        spec, built, lout, lfail, ok = spec2, built2, lout2, lfail2, ok2
                except Exception as e:  # noqa: BLE001
                    log('retry failed', rev[:8], path, str(e)[:120])
        if spec['kind'] == 'meta' and BACKFILL['on'] and RETRY_AT_RECEIPT_COMMIT[0] and any(
                k_ in v for v in lfail.values() for k_ in ('differs from receipt', 'no committed carrier', 'carrier compile')):
            # --backfill: the metadata DLL's sources as they were when it was compiled (its build project or code
            # carrier, at the commits around the DLL); accepted only when every receipt item of that DLL equals its
            # receipt sha256 at its recorded compiled_va; the spec is then recorded (build_specs) and pinned
            found = 0
            for bp in sorted({item_bp[va] for va in lfail if item_bp.get(va)}):
                es = [x for x in r.get('data', []) if isinstance(x, dict) and (x.get('build') or x.get('carrier')) == bp
                      and 'compiled_va' in x]
                ms = meta_search(bp, es, r, build_of, path)
                if ms is not None:
                    META_FOUND[(path, bp)] = ms
                    found += 1
            if found:
                metab.clear()
                lout2, lfail2, ok2 = run_items(spec, r, built)
                PIN_STATS['meta_search_receipts'] += 1
                if ok2 > ok:
                    PIN_STATS['meta_search_better'] += 1
                    lout, lfail, ok = lout2, lfail2, ok2
        out.update(lout)
        fail.update(lfail)
        if BACKFILL['on']:
            bad_bp = {item_bp.get(va) for va in lfail}
            BACKFILL['receipts'][path] = dict(
                spec_key=spec.get('key'), ok=not lfail, entries=len(items),
                build=getattr(built[0], '_build', None) if spec['kind'] == 'dcc' and built else None,
                read=getattr(built[0], '_build_read', None) if spec['kind'] == 'dcc' and built else None,
                meta={bp: (bb, rd, bp not in bad_bp and None not in bad_bp)
                      for bp, (bb, rd, _ms) in metab.items()} if spec['kind'] == 'meta' else None)
        info[path] = dict(entries=len(items), rebuilt=ok, seconds=round(time.perf_counter() - t, 1),
                          dll_identical=(built[1] if spec['kind'] == 'dcc' else None))
        log('carrier', path, '%d/%d entries' % (ok, len(items)), '%.1fs' % (time.perf_counter() - t))
    return out, fail, info

# ============================================================== D: Act 1 NASM data -> game data bytes

def _opaque_spans(text, chunk):
    import re
    spans = []
    for m in re.finditer(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\s*$', text, re.M):
        off, absolute, size = (int(v, 16) for v in m.groups())
        require(absolute == chunk['file_offset'] + off and off + size <= chunk['size'], 'opaque read layout')
        spans.append((off, off + size))
    return spans


def nasm_chunk(act1, nasm, row, work, popaque_sha):
    """Assemble one Act 1 chunk against the POISONED opaque.bin. Returns (bytes, source-mask bytes, info)."""
    key = '%s-%s' % (row['source_sha256'][:16], popaque_sha[:12])
    cb, cm = CACHE / 'nasm' / (key + '.bin'), CACHE / 'nasm' / (key + '.mask')
    if cb.exists() and cm.exists():
        data, mask = cb.read_bytes(), cm.read_bytes()
        if len(data) == row['size'] == len(mask):
            return data, mask, None
    src = REC / row['source']
    text = src.read_bytes()
    require(sha(text) == row['source_sha256'], 'chunk source changed: ' + row['source'])
    d = work / Path(row['source']).parent.name
    d.mkdir(parents=True, exist_ok=True)
    local = d / src.name
    local.write_bytes(text)
    out = d / (src.stem + '.bin')
    code, err = act1.assemble(nasm, local, out)
    require(code == 0, 'nasm failed on %s: %s' % (row['source'], err[-400:]))
    data = out.read_bytes()
    local.unlink()
    out.unlink()
    require(len(data) == row['size'], 'chunk size changed: ' + row['source'])
    mask = bytearray(b'\1' * len(data))
    spans = _opaque_spans(text.replace(b'\r\n', b'\n'), row)
    for lo, hi in spans:
        mask[lo:hi] = bytes(hi - lo)
    info = None
    if any(row.get(k) for k in ('source_strings', 'source_alignment_fill', 'source_enum_typeinfo',
                                'source_literal_constants', 'source_operand_fields', 'source_typed_fields',
                                'source_attested_literals')):
        merged = []
        for lo, hi in sorted(spans):
            if merged and merged[-1][1] == lo:
                merged[-1] = (merged[-1][0], hi)
            else:
                merged.append((lo, hi))
        try:
            emitted = act1.emit(row, data, merged)
            for k, (x, y) in enumerate(zip(data, emitted)):
                if x != y:
                    mask[k] = 1
            data = emitted
        except Exception as e:  # noqa: BLE001
            info = 'emit refused on poisoned opaque: %s' % str(e)[:200]
    cb.parent.mkdir(parents=True, exist_ok=True)
    cb.write_bytes(data)
    cm.write_bytes(bytes(mask))
    return data, bytes(mask), info


def build_game_source_image(act1, act1_results):
    """Game image from Act 1 sources only: NASM chunks (poisoned opaque), emitters, data layers, Pascal/C rows.

    Returns (image, mask) where mask[k] = 1 when byte k came from a source (0: Act 1 took it from opaque.bin)."""
    import data_layers as DL
    base = act1.load_base()
    act1.builder()
    nasm = REC / 'tools/nasm.exe'
    require(sha(nasm.read_bytes()) == base['nasm_sha256'], 'pinned nasm.exe changed')
    opaque = (REC / 'opaque.bin').read_bytes()
    require(sha(opaque) == base['opaque_sha256'], 'opaque.bin changed')
    work = OUT / 'nasm'
    work.mkdir(parents=True, exist_ok=True)
    popaque = bytes(b ^ 0xFF for b in opaque)
    (work / 'opaque.bin').write_bytes(popaque)
    psha = sha(popaque)
    img = bytearray(popaque)
    mask = bytearray(len(img))
    notes = {}
    t = time.perf_counter()
    for n, row in enumerate(base['chunks']):
        data, m, info = nasm_chunk(act1, nasm, row, work, psha)
        o = row['file_offset']
        img[o:o + row['size']] = data
        mask[o:o + row['size']] = m
        if info:
            notes[row['source']] = info
        if n % 100 == 0:
            log('nasm %d/%d %.0fs' % (n, len(base['chunks']), time.perf_counter() - t))
    nasm_seconds = time.perf_counter() - t
    game = GAME.read_bytes()
    dl_bytes = 0
    for p in sorted((REC / 'project-manifest/data-layers').glob('*.json')):
        layer = rjson(p)
        DL.validate_layer_schema(layer)
        for w in layer['writes']:
            raw = bytes.fromhex(w['bytes_hex'])
            o = w['file_offset']
            img[o:o + len(raw)] = raw
            mask[o:o + len(raw)] = b'\1' * len(raw)
            dl_bytes += len(raw)
    pas_bytes = 0
    for i, bodies in act1_results.items():
        offs = {r['va']: r['file_offset'] for r in act1.layer(i)['functions']}
        for va, b in bodies.items():
            o = offs[va]
            img[o:o + len(b)] = b
            mask[o:o + len(b)] = b'\1' * len(b)
            pas_bytes += len(b)
    src_equal = sum(1 for k in range(len(img)) if mask[k] and img[k] == game[k])
    stats = dict(chunks=len(base['chunks']), nasm_seconds=round(nasm_seconds, 1), data_layer_bytes=dl_bytes,
                 pascal_c_bytes=pas_bytes, source_bytes=sum(mask), source_bytes_equal_game=src_equal,
                 emit_notes=notes)
    return img, mask, stats


class SpanMap:
    def __init__(self, segs):
        self.segs = sorted(segs)
        self.starts = [s[0] for s in self.segs]

    def __call__(self, t):
        i = bisect.bisect_right(self.starts, t) - 1
        if i >= 0:
            g, n, e = self.segs[i]
            if g <= t < g + n:
                return e + t - g
        return None


def pointer_map(acc):
    segs = [(f['game_va'], f['size'], f['va']) for f in acc['functions'] if f['route'] == 'act1-transfer-v1']
    segs += [(d['game_va'], d['size'], d['va']) for d in acc['data'] if d['route'] == 'act1-data-transfer-v1']
    ds = ROOT / '.local/ed2/data_section.json'
    binds = {}
    if ds.exists():
        j = rjson(ds)
        segs += [(int(g, 16), n, int(e, 16)) for e, n, g, _r in j['items']]
        for src in ('new_data_bindings', 'literals'):
            binds.update({int(k, 16): int(v, 16) for k, v in j.get(src, {}).items()})
    for p, key in (('transfer_proofs.json', 'data_bindings'), ('transfer_proofs_profiles.json', 'new_data_bindings'),
                   ('data_transfer.json', 'data_bindings')):
        q = ROOT / '.local/ed2' / p
        if q.exists():
            binds.update({int(k, 16): int(v, 16) for k, v in rjson(q).get(key, {}).items()})
    fixed = SpanMap(segs)
    # a target inside a transferred span whose bytes another route of the ledger owns (a VMT proved from a carrier)
    q = ROOT / '.local/ed2/data_transfer.json'
    spans = SpanMap([(g, n, e) for e, n, g in rjson(q)['spans']] if q.exists() else [])
    return lambda t: next((v for v in (fixed(t), binds.get(t), spans(t)) if v is not None), None)


def run_data(acc, gsrc, gmask):
    """Editor data spans: {editor_va: bytes}, per-span provenance counts."""
    import data_layers as DL
    game_g = GAME_G.read_bytes()
    require(sha(game_g) == GAME_G_SHA, 'decomp/game-g/cossacks.exe changed')
    sec = Sections(game_g)
    relocs = sorted(DL.parse_pe_relocs(game_g))
    pmap = pointer_map(acc)
    out, stat = {}, collections.Counter()
    unmapped = []
    for d in acc['data']:
        if d['route'] != 'act1-data-transfer-v1':
            continue
        g, n = d['game_va'], d['size']
        go = sec.off(g)
        b = bytearray(gsrc[go:go + n])
        m = gmask[go:go + n]
        src_n = sum(1 for k in m if k)
        if src_n != n:
            for k in range(n):
                if not m[k]:
                    b[k] = game_g[go + k]
        stat['source'] += src_n
        stat['act1_opaque_game_bytes'] += n - src_n
        lo = bisect.bisect_left(relocs, g - 3)
        hi = bisect.bisect_left(relocs, g + n)
        for site in relocs[lo:hi]:
            o = site - g
            require(0 <= o and o + 4 <= n, 'relocated dword straddles span %08X' % d['va'])
            pg = struct.unpack_from('<I', b, o)[0]
            pe = pmap(pg)
            if pe is None:
                unmapped.append((d['va'], o, pg))
                stat['unmapped_pointers'] += 1
                continue
            struct.pack_into('<I', b, o, pe)
            stat['pointers'] += 1
        out[d['va']] = (bytes(b), bytes(m))
    return out, dict(stat), unmapped[:50]


def transfer_literal_place(d, rec, body):
    """(game address, evidence hash) of an act1-transfer-literal-v1 span, from the operand of the rebuilt body."""
    ro = d.get('kind') == 'readonly'   # read-only constant: operand -> the literal itself (no header)
    ev = 'readonly_literal_' if ro else 'immortal_ansi_string_'
    pt = [p for p in rec.get('patches', []) if int(p[2], 16) == d['va'] + (0 if ro else 8) and p[1] == 4
          and str(p[3]).startswith(ev)]
    require(pt, 'receipt has no %s patch at this literal' % ev.rstrip('_'))
    return struct.unpack_from('<I', body, pt[0][0])[0] - (0 if ro else 8), pt[0][3][len(ev):]


def fill_constants(acc, receipts, act1, results, gsrc, gmask):
    """Constants that Act 1 holds as opaque data: the compiled Act 1 units give them (tools/editor_pool_witness.py)."""
    import data_layers as DL
    import editor_pool_witness as epw
    game_g = GAME_G.read_bytes()   # section table and relocation sites only
    want = [(d['game_va'], d['size']) for d in acc['data'] if d['route'] == 'act1-data-transfer-v1']
    want += [(int(g, 16), n) for _e, n, g, _r in rjson(ROOT / '.local/ed2/data_section.json')['items']]
    fun = {f['va']: f for f in acc['functions'] if f['route'] == 'act1-transfer-v1'}
    for d in acc['data']:
        if d['route'] == 'act1-transfer-literal-v1':
            key = d['proof_sources'][0].split('#', 1)[1]
            f = fun[int(key, 16)]
            want.append((transfer_literal_place(d, receipts[key], results[act1_set(f)][f['game_va']])[0], d['size']))
    w = epw.Witness(act1, results, MIRROR, Sections, sorted(DL.parse_pe_relocs(game_g)), gsrc, gmask, Sections(game_g))
    return dict(filled=w.fill(want), **w.stats)


def run_transfer_literals(acc, receipts, act1_results, gsrc, gmask):
    """act1-transfer-literal-v1: AnsiString literals (8-byte header + text + NUL) an Act 1 transfer body references.
    The game operand at the receipt patch offset of the Act 1-rebuilt game body names the game literal (+8); its bytes
    come from the Act 1 source image (NASM chunks / layers; opaque.bin bytes from the game image, as phase D), and
    must hash to the patch evidence immortal_ansi_string_<sha>. Returns {editor_va: (bytes, mask)}, failures."""
    game_g = GAME_G.read_bytes()
    sec = Sections(game_g)
    fun = {f['va']: f for f in acc['functions'] if f['route'] == 'act1-transfer-v1'}
    out, fail = {}, {}
    for d in acc['data']:
        if d['route'] != 'act1-transfer-literal-v1':
            continue
        va, n = d['va'], d['size']
        try:
            key = d['proof_sources'][0].split('#', 1)[1]
            rec, f = receipts.get(key), fun.get(int(key, 16))
            require(rec is not None and f is not None, 'no act1-transfer-v1 receipt / body ' + key)
            body = (act1_results.get(act1_set(f)) or {}).get(f['game_va'])
            require(body is not None, 'Act 1 game body %08X not rebuilt' % f['game_va'])
            gt, want = transfer_literal_place(d, rec, body)
            go = sec.off(gt)
            b = bytearray(gsrc[go:go + n])
            m = gmask[go:go + n]
            for k in range(n):
                if not m[k]:
                    b[k] = game_g[go + k]
            require(sha(bytes(b)) == want, 'game literal differs from evidence')
            out[va] = (bytes(b), bytes(m))
        except Exception as ex:  # noqa: BLE001
            fail[va] = 'transfer literal: %s' % str(ex)[:150]
    return out, fail


# ============================================================== E: .rsrc and PE structures

def run_rsrc():
    import editor_rsrc
    regions = rjson(tree('recovery-editor/regions.json'))['regions']
    out = {}
    for r in regions:
        require(r['name'] == '.rsrc', 'unknown region ' + r['name'])
        with contextlib.redirect_stdout(sys.stderr):
            data, _layout = editor_rsrc.build(tree(r['sources']))
        out[r['file_offset']] = (data, r['route'], r['name'], sha(data) == r['sha256'], r['size'])
    return out


def run_pe_sections(editor_view):
    """tools/editor_pe_sections.build over an editor view (bytes); returns {file_offset: (bytes, route, name)}."""
    import editor_pe_sections as eps
    eps.SRC = tree('recovery-editor/sections')
    eps.DESC = eps.SRC / 'editor_pe.toml'
    tmp = OUT / 'editor.view.exe'
    tmp.write_bytes(editor_view)
    G = eps.PE(eps.GAME, eps.GAME_SHA)
    E = eps.PE(tmp, sha(editor_view))
    with contextlib.redirect_stdout(sys.stderr):
        _out, _mask, regions, report = eps.build(G, E)
    tmp.unlink()
    return {r['file_offset']: (r['data'], r['route'], r['name']) for r in regions}, report


# ============================================================== F: whole image

class EditorLayout:
    """VA -> file offset from the pinned recovery-editor/reference.json (metadata, no bytes)."""

    def __init__(self):
        ref = rjson(tree('recovery-editor/reference.json'))
        self.base = int(ref['pe']['image_base'], 16)
        self.rows = [(int(s['va'], 16), s['vsize'], int(s['raw_offset'], 16), s['raw_size'])
                     for s in ref['pe']['sections']]

    def off(self, va):
        for v, vs, ptr, rs in self.rows:
            if v <= va < v + max(vs, rs) and va - v < rs:
                return ptr + va - v
        raise ValueError('VA %#x not file-backed' % va)


def owned_pieces(acc):
    """Every owned byte range of the ledger: [(file_offset, size, route, key)]."""
    lay = EditorLayout()
    out = []
    for f in acc['functions']:
        for lo, hi in f['ranges']:
            out.append((lay.off(lo), hi - lo, f['route'], f['va']))
    for d in acc['data']:
        out.append((lay.off(d['va']), d['size'], d['route'], d['va']))
    for r in rjson(tree('recovery-editor/regions.json'))['regions']:
        out.append((r['file_offset'], r['size'], r['route'], r['name']))
    # pe-sections regions count only for the routes the ledger coverage owns (the generated .reloc table is pending)
    routes = {k[3:] for k in acc['coverage'].get('regions', {}) if k.startswith('pe:')}
    pe = rjson(tree('recovery-editor/proofs/pe-sections-v1.json'))
    for r in pe['regions']:
        if r['route'] in routes:
            out.append((r['file_offset'], r['size'], r['route'], 'pe:' + r['name']))
    return out, lay


CLASS = {1: 'act1-pascal-c-compiled', 2: 'editor-carrier-compiled', 3: 'act1-data-source', 4: 'act1-opaque-game-bytes',
         5: 'rsrc-source', 6: 'pe-linker-source', 7: 'pe-data-section-game-bytes',
         8: 'carrier-gap-fill-chosen-by-receipt-hash', 9: 'carrier-unit-block-compiled',
         10: 'glue-rule-derived', 11: 'carrier-metadata-compiled-at-class-identity',
         12: 'act1-constant-compiled'}
SOURCE_CLASS = {0: 4, 1: 3, 2: 12}   # mask of the Act 1 source image (2: tools/editor_pool_witness.py)


def cmd_build(a):
    T = {}
    t0 = time.perf_counter()
    commit = snapshot(a.rev)
    OVERLAY['on'] = bool(getattr(a, 'overlay', False) or getattr(a, 'local_receipts', False))
    OVERLAY['local'] = bool(getattr(a, 'local_receipts', False))
    ONLY[0] = [x for x in (getattr(a, 'only', None) or '').split(',') if x] or None
    RETRY_AT_RECEIPT_COMMIT[0] = not getattr(a, 'no_retry', False)
    log('ledger tree: %s (%s)' % (a.rev, commit))
    acc = load_ledger()
    receipts_doc = tree('recovery-editor/proofs/act1-transfer-v1.json')
    for rel, h in acc.get('receipts_sha256', {}).items():
        require(eol_variant(tree(rel).read_bytes(), h) is not None, 'receipt changed since the ledger was written: ' + rel)
    receipts = rjson(receipts_doc)['receipts']
    orig = EDITOR.read_bytes()
    if getattr(a, 'backfill', False):
        # prover side: unit-block pointer identities are read from editor.exe for the record only; the image of
        # this run never takes those bytes (such blocks count as not rebuilt until a run reads the record)
        BACKFILL.update(on=True, editor=orig, layout=EditorLayout())
    require(len(orig) == EDITOR_SIZE and sha(orig) == EDITOR_SHA, 'not the pinned GOG editor.exe')
    pieces, lay = owned_pieces(acc)
    owned = bytearray(len(orig))
    overlap = 0
    for o, n, _r, _k in pieces:
        for k in range(o, o + n):
            if owned[k]:
                overlap += 1
            owned[k] = 1
    owned_n = sum(owned)
    # 1. poisoned copy: nothing owned can come from the original
    image = bytearray(orig)
    for k in range(len(image)):
        if owned[k]:
            image[k] ^= 0xFF
    cls = bytearray(len(orig))
    T['ledger_and_poison_s'] = round(time.perf_counter() - t0, 1)
    log('owned bytes %d (%.3f%%), overlapping claims %d; pieces %d' % (owned_n, 100 * owned_n / len(orig), overlap,
                                                                        len(pieces)))

    def put(off, data, c):
        image[off:off + len(data)] = data
        cls[off:off + len(data)] = bytes([c]) * len(data)

    # A + B
    t = time.perf_counter()
    act1 = Act1()
    sets = list(range(len(act1.refs)))  # canonical order; the editor needs needed_sets(acc)
    status = {}
    res, fail_sets, tim = run_act1(act1, sets, fresh=a.fresh, status=status)
    T['A_act1_layers_s'] = round(time.perf_counter() - t, 1)
    t = time.perf_counter()
    bodies, bfail = run_transfer(acc, receipts, res, act1)
    for va, b in bodies.items():
        put(lay.off(va), b, 1)
    T['B_transfer_bodies_s'] = round(time.perf_counter() - t, 1)
    log('B: %d editor bodies, %d failed' % (len(bodies), len(bfail)))
    cfail, cinfo = {}, {}
    # D
    dstat, unmapped, gstats = {}, [], {}
    gsrc = gmask = None
    if not a.skip_data:
        t = time.perf_counter()
        gsrc, gmask, gstats = build_game_source_image(act1, res)
        T['D_game_source_image_s'] = round(time.perf_counter() - t, 1)
        t = time.perf_counter()
        gstats['constants_from_compiled_units'] = fill_constants(acc, receipts, act1, res, gsrc, gmask)
        data, dstat, unmapped = run_data(acc, gsrc, gmask)
        for va, (b, m) in data.items():
            o = lay.off(va)
            image[o:o + len(b)] = b
            for k in range(len(b)):
                cls[o + k] = SOURCE_CLASS[m[k]]
        T['D_data_spans_s'] = round(time.perf_counter() - t, 1)
        t = time.perf_counter()
        tlit, tlfail = run_transfer_literals(acc, receipts, res, gsrc, gmask)
        for va, (b, m) in tlit.items():
            o = lay.off(va)
            image[o:o + len(b)] = b
            for k in range(len(b)):
                cls[o + k] = SOURCE_CLASS[m[k]]
        cfail.update(tlfail)
        T['D_transfer_literals_s'] = round(time.perf_counter() - t, 1)
        log('D: %d transfer literals, %d failed' % (len(tlit), len(tlfail)))
    # E
    t = time.perf_counter()
    rs = run_rsrc()
    for off, (data, route, name, ok, size) in rs.items():
        put(off, data, 5)
    T['E_rsrc_s'] = round(time.perf_counter() - t, 1)
    t = time.perf_counter()
    pe_owned = [(o, n, r, k) for o, n, r, k in pieces if isinstance(k, str) and k.startswith('pe:')]
    regs1, _rep = run_pe_sections(bytes(orig))
    T['E_pe_sections_pass1_s'] = round(time.perf_counter() - t, 1)
    pe_missing = []
    reloc_stat = None
    gbytes = GAME_G.read_bytes()
    gsec = Sections(gbytes)
    ds_game = {int(e, 16): int(g_, 16) for e, _n, g_, _r in rjson(ROOT / '.local/ed2/data_section.json')['items']}
    for o, n, r, k in pe_owned:
        g = regs1.get(o)
        if g is None or len(g[0]) != n:
            pe_missing.append(k)
            continue
        if r == 'editor-reloc-from-sites-v1':
            # editor_pe_sections renders the table with a list of residual sites read from the native table; the image
            # gets the table of the sites that the proofs of the owned pieces give (no residual list)
            import editor_reloc_derive as erd
            D = erd.Derivation()
            reloc = D.run(*erd.from_files())
            table = erd.derived_table(D)
            reloc_stat = dict(sites=reloc['derived_sites'], complete=reloc['complete'], from_native_table=0)
            if len(table) != n:
                pe_missing.append(k)
                continue
            put(o, table, 6)
            continue
        put(o, g[0], 7 if r.startswith('act1-data-section') else 6)
        if r.startswith('act1-data-section') and gmask is not None:
            # which of these bytes Act 1 renders from its sources; the others are opaque data of cossacks.exe
            go = gsec.off(ds_game[int(k.split()[-1], 16)])
            for i in range(n):
                if gmask[go + i]:
                    require(gsrc[go + i] == gbytes[go + i], 'Act 1 source image differs from the game')
                    cls[o + i] = SOURCE_CLASS[gmask[go + i]]
    # C (after the PE structures: nested-save replays parse the native relocation table through the rebuilt headers)
    if not a.skip_carriers:
        t = time.perf_counter()
        cb, cf, cinfo = run_carriers(acc, act1, image)
        cfail.update(cf)
        for va, (b, c) in cb.items():
            put(lay.off(va), b, c)
        T['C_carriers_s'] = round(time.perf_counter() - t, 1)
    # inductive pass 2: the PE builder over the rebuilt view (owned bytes = rebuilt, unowned = original)
    t = time.perf_counter()
    pe_inductive = None
    try:
        regs2, _rep2 = run_pe_sections(bytes(image))
        diff = [o for o, n, r, k in pe_owned if o in regs1 and (o not in regs2 or regs2[o][0] != regs1[o][0])]
        pe_inductive = dict(equal=not diff, differing_regions=len(diff))
    except BaseException as e:  # noqa: BLE001  (editor_pe_sections.require raises SystemExit)
        pe_inductive = dict(error='%s: %s' % (type(e).__name__, str(e)[:300]))
    T['E_pe_sections_pass2_s'] = round(time.perf_counter() - t, 1)
    # F: un-poison check
    t = time.perf_counter()
    per_route = collections.defaultdict(lambda: collections.Counter())
    manifest = []
    psrc = {x['va']: (x.get('proof_sources') or [None])[0] for x in acc['functions'] + acc['data']}
    for o, n, r, k in pieces:
        seg_i, seg_o = image[o:o + n], orig[o:o + n]
        eq = sum(1 for x, y in zip(seg_i, seg_o) if x == y) if seg_i != seg_o else n
        c = per_route[r]
        c['pieces'] += 1
        c['bytes'] += n
        c['rebuilt_equal'] += eq
        c['mismatch'] += n - eq
        if eq != n:
            c['pieces_mismatch'] += 1
        else:
            # every byte of a piece was poisoned first, so equal means rebuilt (a poisoned byte never equals the original)
            manifest.append(['%08X' % k if isinstance(k, int) else k, o, n, sha(bytes(seg_i)), r,
                             psrc.get(k) if isinstance(k, int) else None])
    by_class = collections.Counter()
    unbuilt = 0
    for k in range(len(orig)):
        if owned[k]:
            if cls[k]:
                by_class[CLASS[cls[k]] + (':equal' if image[k] == orig[k] else ':mismatch')] += 1
            else:
                unbuilt += 1
    final_sha = sha(image)
    T['F_compare_s'] = round(time.perf_counter() - t, 1)
    T['total_s'] = round(time.perf_counter() - t0, 1)
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / 'editor.rebuilt.exe').write_bytes(image)
    # per-entry manifest (input for a future ledger gate "count only what the builder rebuilt equal")
    mtext = json.dumps(dict(
        schema=1, route='editor-image-manifest-v1', ledger_commit=commit,
        ledger_sha256=sha(tree('recovery-editor/accepted.json').read_bytes()), editor_sha256=EDITOR_SHA,
        builder_sha256=sha(Path(__file__).read_bytes()), overlay=OVERLAY['on'], only=ONLY[0],
        columns=['key', 'file_offset', 'size', 'sha256', 'route', 'proof_source'],
        rebuilt_equal_bytes=sum(e[2] for e in manifest), entries=manifest), separators=(',', ':')) + '\n'
    tmp = OUT / 'manifest.json.tmp'
    tmp.write_text(mtext, encoding='utf-8')
    os.replace(tmp, OUT / 'manifest.json')
    reasons, creasons = collections.Counter(), collections.Counter()
    for v in bfail.values():
        reasons[v.split(':')[0][:80]] += 1
    sizes = {x['va']: x['size'] for x in acc['functions'] + acc['data']}
    cbytes = collections.Counter()
    srcof = {x['va']: (x.get('proof_sources') or ['?'])[0] for x in acc['functions'] + acc['data']}
    byrec = collections.defaultdict(collections.Counter)
    for va, v in cfail.items():
        creasons[v[:90]] += 1
        cbytes[v[:110]] += sizes.get(va, 0)
        byrec[srcof.get(va, '?')][v[:110]] += sizes.get(va, 0)
    rep = dict(
        schema=1, route='editor-image-build-v1', ledger_commit=commit, editor_sha256=EDITOR_SHA, size=len(orig),
        owned_bytes=owned_n, overlapping_claim_bytes=overlap,
        owned_rebuilt_equal=sum(v for k, v in by_class.items() if k.endswith(':equal')),
        owned_mismatch=owned_n - sum(v for k, v in by_class.items() if k.endswith(':equal')),
        owned_never_rebuilt=unbuilt, by_class=dict(by_class),
        whole_file=dict(sha256=final_sha, byte_exact=final_sha == EDITOR_SHA,
                        unowned_bytes_from_original=len(orig) - owned_n),
        per_route={k: dict(v) for k, v in per_route.items()},
        act1=dict(sets=len(sets), needed_by_editor=len(needed_sets(acc)), rebuilt=len(res), failed={'set%d' % k: v for k, v in fail_sets.items()},
                  context_retry={'set%d' % k: v for k, v in status.get('context_retry', {}).items()},
                  compiled_now=len([1 for i in tim if i not in fail_sets]),
                  compile_seconds=round(sum(v for i, v in tim.items() if i not in fail_sets), 1)),
        transfer=dict(bodies=len(bodies), failed=len(bfail), reasons=dict(reasons),
                      failed_sample={'%08X' % k: v for k, v in list(bfail.items())[:40]}),
        carriers=dict(entries_rebuilt=sum(i.get('rebuilt', 0) for i in cinfo.values()), failed=len(cfail),
                      reasons=dict(creasons.most_common(40)), failed_bytes_by_reason=dict(cbytes.most_common(60)),
                      sources=dict(PIN_STATS), receipts=cinfo,
                      failed_by_receipt={k: dict(v) for k, v in sorted(byrec.items())}),
        data=dict(stats=dstat, unmapped_sample=[['%08X' % e, o, '%08X' % p] for e, o, p in unmapped],
                  game_source_image=gstats),
        rsrc={str(k): dict(route=v[1], sha256_equal=v[3]) for k, v in rs.items()},
        pe_sections=dict(reloc_sites=reloc_stat, regions_owned=len(pe_owned), not_rendered=len(pe_missing), inductive_pass2=pe_inductive),
        timings=T)
    if BACKFILL['on']:
        rep['backfill'] = write_backfill()
        log('backfill', json.dumps(rep['backfill']))
    rep['overlay'] = OVERLAY['on']
    (OUT / 'report.json').write_text(json.dumps(rep, indent=1), encoding='utf-8')
    log(json.dumps({k: rep[k] for k in ('owned_bytes', 'owned_rebuilt_equal', 'owned_mismatch', 'owned_never_rebuilt',
                                         'by_class', 'whole_file', 'timings')}, indent=1))
    return rep


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest='cmd', required=True)
    for name in ('build', 'act1'):
        p = sub.add_parser(name)
        p.add_argument('--fresh', action='store_true', help='recompile every layer (ignore the layer cache)')
        p.add_argument('--sets', help='act1 only: comma-separated project.json set indices')
        p.add_argument('--limit-sets', type=int, default=0, help='act1 only: evenly spaced sample of N sets')
        p.add_argument('--skip-data', action='store_true')
        p.add_argument('--skip-carriers', action='store_true')
        p.add_argument('--overlay', action='store_true', help='build: read build specs / block pointers backfilled '
                       'into .local/ed2/carrier_proofs (not yet copied by the ledger) and pins of the working tree')
        p.add_argument('--backfill', action='store_true', help='build: write the build spec of every receipt that '
                       'rebuilt equal (and proved block pointers) into .local/ed2/carrier_proofs; pin its sources')
        p.add_argument('--local-receipts', action='store_true', help='build: read carrier receipts from '
                       '.local/ed2/carrier_proofs (verify re-proved receipts before the ledger copies them)')
        p.add_argument('--no-retry', action='store_true', help='build: no second compile at the receipt commit')
        p.add_argument('--only', help='build: carrier receipts whose path contains one of these comma-separated '
                       'strings (test runs)')
        p.add_argument('--rev', default='HEAD', help='build: commit whose recovery-editor tree (ledger, receipts, sources) is built')
    a = ap.parse_args()
    if sys.flags.optimize:
        raise SystemExit('Act 1 installers require enabled assertions')
    if a.cmd == 'act1':
        cmd_act1(a)
    else:
        cmd_build(a)


if __name__ == '__main__':
    main()
