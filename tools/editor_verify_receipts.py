"""Independently re-check carrier data rows (VMT/typeinfo/literal blocks) before the ledger accepts them.

A row {editor_va, size, sha256, build, compiled_va, pointers:[[offset, editor_target, evidence]...]} passes when
  * sha256 equals the editor bytes at editor_va (the claim names real bytes);
  * the compiled bytes at compiled_va in `build` (fresh DCC32 output) equal the editor bytes everywhere except
    the listed 4-byte pointer fields, and every listed field in the editor holds exactly editor_target;
  * every HIGHLOW relocation of the editor inside the row is a listed pointer field.
A pointer with the evidence method_after_proved or method_between_proved (tools/editor_meta_prove.py) names a routine that
is not proved itself; its address is derived again from the proved routines next to it (see placed_method).
Rows without build/compiled_va are 'unverifiable' and are not accepted.
C-layer receipts (route c-omf-replay-editor-bases-v1: c_data_sections[] and .text functions[]) are re-derived by
re-running the OMF replay at the receipt's editor bases (output kept in .local/ed2/carrier_build/changed/c_layers/):
bytes equal editor.exe and the editor HIGHLOW set in each row equals the replay's absolute fields, same targets. Results are cached by
(receipt sha256, row index) in .local/ed2/verified_rows.json; the build file hash is recorded.
The program block (tools/editor_program_block.py) is proved and replayed again on every run.

    python tools/editor_verify_receipts.py
"""
import bisect
import hashlib
import json
import re
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
sys.path.insert(0, str(ROOT / 'tools'))
import address_link as al  # noqa: E402

EDITOR = ROOT / '.local/ed2/editor.exe'
CACHE = ROOT / '.local/ed2/verified_rows.json'


def va_of(v):
    return v if isinstance(v, int) else int(str(v), 16)


PLACED = ('method_after_proved', 'method_between_proved')


def map_code(path):
    """(publics, unit segments) of a carrier MAP: {offset: [names]} and [(start, end, unit)], offsets in CODE."""
    text = Path(path).read_bytes().decode('cp1252')
    segs = [(int(a, 16), int(a, 16) + int(n, 16), u) for a, n, u in
            re.findall(r'^ 0001:([0-9A-F]{8}) ([0-9A-F]{8}) C=CODE\s.*? M=(\S+)', text, re.M)]
    part = text[text.index('Publics by Value'):]
    names = {}
    for a, n in re.findall(r'^ 0001:([0-9A-F]{8})\s+(\S+)', part, re.M):
        names.setdefault(int(a, 16), []).append(n)
    return names, sorted(segs)


def same_code(a, b, n, cr, er):
    """Equal instructions of two whole routines outside relocated dwords and rel32 fields that leave them."""
    import capstone
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    if cr != er:
        return False
    a, b, fields, end, last = bytearray(a), bytearray(b), list(cr), 0, ''
    for i in md.disasm(bytes(a), 0):
        end, last = i.address + i.size, i.mnemonic
        rel = i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_JUMP)
        if rel and i.imm_size == 4 and not 0 <= i.operands[0].imm < n:
            fields.append(i.address + i.imm_offset)
    for k in fields:
        a[k:k + 4] = b[k:k + 4] = bytes(4)
    return end == n and last in ('ret', 'jmp') and a == b


def placed_method(row, p, receipt, C, E, code_map):
    """Derive the editor address of a routine in a VMT again from its proved neighbours; raises ValueError."""
    off, target, kind, near = p[0], va_of(p[1]), p[2], p[3]
    cr, er = al.relocation_types(C), al.relocation_types(E)
    word = lambda a: struct.unpack('<H', al.image_bytes(C, a, 2))[0]  # noqa: E731
    dword = lambda a: struct.unpack('<I', al.image_bytes(C, a, 4))[0]  # noqa: E731
    sites = lambda t, a, n: [k for k in range(n) if t.get(a + k) == 3]  # noqa: E731
    at = va_of(row['compiled_va'])
    if row.get('kind') != 'vmt' or dword(at) != at + 76 or cr.get(at + off) != 3:
        raise ValueError(f'{kind} at +{off} outside a VMT record')
    x = dword(at + off)
    proved = {}
    for f in (receipt.get('functions') or []) + (receipt.get('callee_bodies') or []):
        lp = f.get('link_proof') or {}
        if f.get('status') == 'proved' and lp.get('native_va'):
            proved[f['compiled_va']] = (lp['native_va'], lp['size'])
    names, segs = code_map
    base = C.OPTIONAL_HEADER.ImageBase + 0x1000              # CODE is the first section of a carrier
    unit = next((s for s in segs if s[0] <= x - base < s[1]), None)
    prev, native, size = near[:3]
    if x - base not in names or not unit or not unit[0] <= prev - base < x - base:
        raise ValueError(f'{kind}: no routine of the unit at the compiled address')
    if proved.get(prev) != (native, size) or prev + size > x:
        raise ValueError(f'{kind}: the routine before it is not proved there')
    if native + x - prev != target:
        raise ValueError(f'{kind}: {target:08X} does not follow from the proved routine')
    if kind == 'method_after_proved':
        a, b, n = prev + size, native + size, x - prev - size
        if any(prev < v + base < x for v in names):
            raise ValueError(f'{kind}: another routine lies between')
        if n and (al.image_bytes(C, a, n) != al.image_bytes(E, b, n) or sites(cr, a, n) or sites(er, b, n)):
            raise ValueError(f'{kind}: the bytes between differ')
        t = dword(at + 76 - 52)                              # the field belongs to an entry of the method table
        q, entries = t + 2, {}
        for _ in range(word(t) if t else 0):
            entries[q + 2] = al.image_bytes(C, q + 7, al.image_bytes(C, q + 6, 1)[0]).decode('latin1')
            q += word(q)
        name = entries.get(at + off)
        if not name or not any(s.casefold().endswith('.' + name.casefold()) for s in names[x - base]):
            raise ValueError(f'{kind}: no method table entry of that name')
        return
    behind, behind_native, n = near[3:]
    if behind not in proved or proved[behind][0] != behind_native or behind - x != behind_native - target or \
            x + n > behind or behind - base >= unit[1] or any(x < v + base < x + n for v in names):
        raise ValueError(f'{kind}: the routine behind it is not proved at the same distance')
    if not same_code(al.image_bytes(C, x, n), al.image_bytes(E, target, n), n, sites(cr, x, n), sites(er, target, n)):
        raise ValueError(f'{kind}: the instructions differ')


def bound_data(row, receipt, meta, C, E):
    """A DATA row starts at an address that a proved body of the receipt (or a body in callee_bodies[] of the -meta
    receipt, replayed here) binds to this editor address and to no other, or lies between two such addresses of the
    same unit with one displacement. For a cell the body also identified the variable it points to; a cell without a
    body is one that a table row of the same receipt names. Raises ValueError."""
    x, y, cell = va_of(row['compiled_va']), va_of(row['editor_va']), row['kind'] == 'cell'
    bound, targets = {}, set()
    own = meta.get('callee_bodies') or []
    for f in (receipt.get('functions') or []) + (receipt.get('callee_bodies') or []) + own:
        if f.get('status') != 'proved' or not f.get('link_proof'):
            continue
        ws = [w for w in f.get('witnesses') or [] if w.get('kind') in ('consistent_data', 'pointer_cell', 'stub_va_marker')]
        if any(f is o for o in own) and not f['link_proof'].get('cfg_profile'):
            p, n = f['link_proof'], f['size']
            code, native = al.image_bytes(C, f['compiled_va'], n), al.image_bytes(E, f['editor_va'], n)
            if al.replay_link(code, f['compiled_va'], C, f['editor_va'], p) != native:
                raise ValueError('a body that binds DATA does not replay')
            fields = {(q['compiled_target'], q['native_target']) for q in p['patches']}
            ws = [w for w in ws if w['kind'] == 'consistent_data' and (w['compiled'], w['native']) in fields]
        elif any(f is o for o in own):
            continue
        for w in ws:
            bound.setdefault(w['compiled'], set()).add(w['native'])
            if w['kind'] == 'pointer_cell':
                bound.setdefault(w['compiled_target'], set()).add(w['native_target'])
            if w['kind'] == 'pointer_cell' and w['compiled'] == x:
                targets.add((w['compiled_target'], w['native_target']))
    if cell and x not in bound:                              # named by a table of the unit
        for r in meta.get('data') or []:
            for p in r.get('pointers') or []:
                if p[2] == 'pointer_cell' and r['kind'] not in ('cell', 'data') and va_of(p[1]) == y and \
                        struct.unpack('<I', al.image_bytes(C, va_of(r['compiled_va']) + p[0], 4))[0] == x:
                    now = struct.unpack('<I', al.image_bytes(C, x, 4))[0]
                    a, b = (al.resource_string_identity(i, t) for i, t in ((C, now), (E, va_of(row['pointers'][0][1]))))
                    if row['size'] == 4 and len(row['pointers']) == 1 and a and b and a[1] == b[1]:
                        return
        raise ValueError('no proved table names the cell')
    if x not in bound and not cell:
        sure = sorted(v for v, ys in bound.items() if len(ys) == 1)
        i = bisect.bisect_left(sure, x)
        near = [(v, next(iter(bound[v]))) for v in sure[max(i - 1, 0):i + 1]]
        text = (ROOT / row['build']).with_name('carrier.map').read_bytes().decode('cp1252')
        base = next(C.OPTIONAL_HEADER.ImageBase + s.VirtualAddress for s in C.sections if s.Name.rstrip(b'\0').lower() in (b'.data', b'data'))
        parts = [(base + int(a, 16), base + int(a, 16) + int(n, 16)) for a, n in
                 re.findall(r'^ 0002:([0-9A-F]{8}) ([0-9A-F]{8}) C=DATA\s', text, re.M)]
        one = any(lo <= near[0][0] and near[-1][0] < hi for lo, hi in parts) if len(near) == 2 else False
        if not one or not near[0][0] < x < near[1][0] or {b - a for a, b in near} != {y - x}:
            raise ValueError('the DATA address does not follow from bound neighbours')
        return
    if bound.get(x) != {y}:
        raise ValueError('no proved body binds the DATA address of the row')
    if cell:
        ps = row.get('pointers') or []
        now = struct.unpack('<I', al.image_bytes(C, x, 4))[0]
        if row['size'] != 4 or len(ps) != 1 or ps[0][0] or targets != {(now, va_of(ps[0][1]))}:
            raise ValueError('no proved body identifies the target of the cell')


C_ROUTE = 'c-omf-replay-editor-bases-v1'
C_BUILD = ROOT / '.local/ed2/carrier_build/changed/c_layers'


def c_replay(module, receipt):
    """Recompile an Act 1 C layer (decomp/recovered/project.json) with its OMF fixups replayed at the receipt's
    editor bases/bridges. Persistent output: C_BUILD/<module>/<sha12>.{_TEXT,_DATA}.bin + <sha12>.json
    (bases, absolute fields with their replayed targets, spans). Returns (images, details, sha12)."""
    import copy
    import os
    os.environ.setdefault('COSSACKS_BC50_ROOT', str(ROOT / '.local/tools/bc50'))
    os.environ.setdefault('COSSACKS_BCB6_ROOT',
                          str(ROOT / '.local/tools/bcb6/Install/program files/Borland/CBuilder6'))
    import combined_source_install as c56
    import zlib104_source_install as c50
    fns = {'bcc50-zlib104-omf-replay-v1': c50.compile_layer}
    manifest = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    layer = next(l for l in manifest['pascal_layers'] if l.get('module') == module)
    fn = fns.get(layer['compiler_profile'], c56.compile_c_layer)
    # the receipt's source list must be exactly the layer inventory the replay pins against
    lsrc = {('decomp/recovered/' + (s['path'] if '/' in s['path'] else layer['source_directory'] + '/' + s['path'])):
            s['sha256'] for s in layer['sources']}
    rsrc = {s['path']: s['sha256'] for s in receipt.get('sources') or []}
    if lsrc != rsrc:
        raise ValueError('receipt sources differ from the Act 1 layer inventory')
    for k in ('compiler', 'flags', 'objects'):
        if receipt.get(k) != layer.get(k):
            raise ValueError(f'receipt {k} differs from the Act 1 layer')
    el = copy.deepcopy(layer)
    el['bases'] = {k: va_of(v) for k, v in receipt['editor_bases'].items()}
    el['bridges'] = {k: va_of(v) for k, v in receipt['bridges'].items()}
    if set(el['bases']) != set(layer['bases']) or set(el['bridges']) != set(layer['bridges']):
        raise ValueError('receipt bases/bridges do not cover the layer')
    det = {}
    img = fn(ROOT / 'decomp/recovered', el, details=det)
    h = hashlib.sha256()
    for k in sorted(img):
        h.update(k.encode() + img[k])
    sha12 = h.hexdigest()[:12]
    d = C_BUILD / module
    d.mkdir(parents=True, exist_ok=True)
    for k in ('_TEXT', '_DATA'):
        (d / f'{sha12}.{k}.bin').write_bytes(img[k])
    fields = []
    for a in det['absolute']:
        k = next(s for s in ('_TEXT', '_DATA') if el['bases'][s] <= a < el['bases'][s] + len(img[s]))
        fields.append([a, struct.unpack_from('<I', img[k], a - el['bases'][k])[0]])
    (d / f'{sha12}.json').write_text(json.dumps(dict(
        module=module, bases=el['bases'], bridges=el['bridges'], absolute=fields, relative=det['relative'],
        spans=det['spans'], sha256={k: hashlib.sha256(img[k]).hexdigest() for k in ('_TEXT', '_DATA')}), indent=0),
        encoding='utf-8')
    return img, el['bases'], fields, sha12


def verify_c_layers(E, erel, cache):
    """Rows of C-layer replay receipts: c_data_sections[i] -> key '<rel>#c_data_sections#<i>', function (.text)
    rows -> '<rel>#functions#<j>'. A row passes when the replay's bytes equal editor.exe over the row and every
    editor HIGHLOW in the row is an absolute field of the replay with the same target (and no replay field is
    missing from the editor .reloc)."""
    out = {}
    for path in sorted((ROOT / '.local/ed2/carrier_proofs').rglob('*.json')):
        try:
            raw = path.read_bytes()
            d = json.loads(raw)
        except (OSError, ValueError):
            continue
        if not isinstance(d, dict) or d.get('route') != C_ROUTE:
            continue
        rsha = hashlib.sha256(raw).hexdigest()
        rel = path.relative_to(ROOT / '.local/ed2/carrier_proofs').as_posix()
        rows = [(f'{rel}#c_data_sections#{i}', x) for i, x in enumerate(d.get('c_data_sections') or [])]
        rows += [(f'{rel}#functions#{j}', x) for j, x in enumerate(d.get('functions') or [])
                 if isinstance(x, dict) and x.get('status', 'proved') == 'proved']
        if rows and all(cache.get(k, {}).get('receipt_sha256') == rsha for k, _ in rows):
            for k, _ in rows:
                out[k] = cache[k]
            continue
        try:
            img, bases, fields, sha12 = c_replay(d['unit'], d)
            err = None
        except Exception as e:  # noqa: BLE001
            err = f'replay failed: {e}'[:160]
        tgt = dict(fields)
        for k, x in rows:
            va, n = va_of(x['editor_va']), x['size']
            result, why = 'pass', ''
            try:
                if err:
                    raise ValueError(err)
                native = al.image_bytes(E, va, n)
                want = x.get('sha256') or x.get('editor_sha256')
                if want and hashlib.sha256(native).hexdigest() != want:
                    raise ValueError('sha256 differs from editor bytes')
                sec = next((s for s in ('_TEXT', '_DATA') if bases[s] <= va and va + n <= bases[s] + len(img[s])), None)
                if sec is None:
                    raise ValueError('row outside the replayed sections')
                comp = img[sec][va - bases[sec]:va - bases[sec] + n]
                if x.get('compiled_sha256') and hashlib.sha256(comp).hexdigest() != x['compiled_sha256']:
                    raise ValueError('compiled_sha256 differs from the replay')
                if comp != native:
                    j = next(i for i in range(n) if comp[i] != native[i])
                    raise ValueError(f'replay bytes differ at +{j}')
                ereloc = {a for a in range(va, va + n - 3) if a in erel}
                rfields = {a for a in tgt if va <= a < va + n}
                if ereloc - rfields:
                    raise ValueError(f'editor relocation not replayed at {hex(min(ereloc - rfields))}')
                if rfields - ereloc:
                    raise ValueError(f'replay field without editor relocation at {hex(min(rfields - ereloc))}')
                bad = [a for a in ereloc if struct.unpack_from('<I', native, a - va)[0] != tgt[a]]
                if bad:
                    raise ValueError(f'replay target differs at {hex(bad[0])}')
                why = f'{C_BUILD.relative_to(ROOT).as_posix()}/{d["unit"]}/{sha12}.json ({len(ereloc)} HIGHLOW)'
            except Exception as e:  # noqa: BLE001
                result, why = 'fail', str(e)[:160]
            out[k] = {'receipt_sha256': rsha, 'result': result, 'why': why, 'editor_va': va, 'size': n}
    return out


def base_receipt(path, receipts, build, csha):
    """(carrier receipt, map) that a -meta receipt was made from; both must be of the build of the row."""
    base = path.with_name(path.name.replace('-meta.json', '.json'))
    if base not in receipts:
        receipts[base] = (json.loads(base.read_text(encoding='utf-8')), map_code(build.with_name('carrier.map')))
    if receipts[base][0]['carrier']['dll_sha256'] != csha:
        raise ValueError('the carrier receipt is of another build')
    return receipts[base]


def verify_programs(E):
    """Program blocks (link_proof of tools/editor_program_block.py) -> key '<rel>#functions#<j>': proved again on the
    staged carrier and the editor, with the recorded witnesses as the only bindings, then replayed. Not cached."""
    import editor_program_block as program
    out = {}
    for path in sorted((ROOT / '.local/ed2/carrier_proofs').rglob('*.json')):
        try:
            raw = path.read_bytes()
            d = json.loads(raw) if program.PROFILE.encode() in raw else None
        except (OSError, ValueError):
            continue
        for j, x in enumerate((d.get('functions') if isinstance(d, dict) else None) or []):
            if x.get('status') != 'proved' or x['link_proof'].get('cfg_profile') != program.PROFILE:
                continue
            result, why = 'pass', d['carrier']['dll_sha256']
            try:
                dll = (ROOT / '.local/ed2/carrier_build' / d['name'] / 'carrier.dll').read_bytes()
                if hashlib.sha256(dll).hexdigest() != why:
                    raise ValueError('the staged carrier is of another build')
                proof = x['link_proof']
                if (x['compiled_va'], x['editor_va'], x['size']) != \
                        (proof['compiled_va'], proof['native_va'], proof['size']):
                    raise ValueError('row differs from its proof')
                program.recheck(al.load_pe(dll), E, proof, x['witnesses'])
            except Exception as e:  # noqa: BLE001
                result, why = 'fail', str(e)[:160]
            rel = path.relative_to(ROOT / '.local/ed2/carrier_proofs').as_posix()
            out[f'{rel}#functions#{j}'] = {'receipt_sha256': hashlib.sha256(raw).hexdigest(), 'result': result,
                                           'why': why, 'editor_va': x['editor_va'], 'size': x['size']}
    return out


def main():
    import os
    editor = Path(os.environ.get('COSSACKS_EDITOR_EXE', str(EDITOR)))
    E = al.load_pe(editor.read_bytes())
    erel = al.relocation_types(E)
    cache = json.loads(CACHE.read_text(encoding='utf-8')) if CACHE.exists() else {}
    builds, receipts = {}, {}
    stats = {'pass': 0, 'fail': 0, 'unverifiable': 0, 'pass_bytes': 0, 'fail_bytes': 0, 'unverifiable_bytes': 0}
    fails = []
    out = {}
    for path in sorted((ROOT / '.local/ed2/carrier_proofs').rglob('*.json')):
        try:
            raw = path.read_bytes()
        except OSError:  # receipt rewritten/removed by an agent mid-run
            continue
        rsha = hashlib.sha256(raw).hexdigest()
        try:
            d = json.loads(raw)
        except ValueError:
            continue
        rows = d.get('data') if isinstance(d.get('data'), list) else []
        rel = path.relative_to(ROOT / '.local/ed2/carrier_proofs').as_posix()
        for i, x in enumerate(rows):
            if not isinstance(x, dict) or x.get('status', 'proved') != 'proved' or not x.get('size'):
                continue
            key = f'{rel}#{i}'
            if cache.get(key, {}).get('receipt_sha256') == rsha:
                out[key] = cache[key]
                r = cache[key]['result']
                stats[r] += 1
                stats[r + '_bytes'] += x['size']
                continue
            va, n = va_of(x['editor_va']), x['size']
            result, why = 'pass', ''
            try:
                native = al.image_bytes(E, va, n)
                if x.get('sha256') and hashlib.sha256(native).hexdigest() != x['sha256']:
                    raise ValueError('sha256 differs from editor bytes')
                b = x.get('build')
                if not b or x.get('compiled_va') is None:
                    result, why = 'unverifiable', 'no build/compiled_va'
                else:
                    bp = (ROOT / b) if not Path(b).is_absolute() else Path(b)
                    if str(bp) not in builds:
                        data = bp.read_bytes()  # missing build -> fail (caught below)
                        builds[str(bp)] = (al.load_pe(data), hashlib.sha256(data).hexdigest())
                    C, csha = builds[str(bp)]
                    comp = bytearray(al.image_bytes(C, va_of(x['compiled_va']), n))
                    nat = bytearray(native)
                    fields = set()
                    if x.get('kind') in ('data', 'cell') and d.get('profile') == 'editor-meta-prove-v1':
                        bound_data(x, base_receipt(path, receipts, bp, csha)[0], d, C, E)
                    for p in x.get('pointers') or []:
                        off, target = p[0], va_of(p[1])
                        if off < 0 or off + 4 > n:
                            raise ValueError(f'pointer offset {off} outside row')
                        if struct.unpack_from('<I', nat, off)[0] != target:
                            raise ValueError(f'editor field at +{off} is not {target:08X}')
                        if p[2] in PLACED:
                            base = base_receipt(path, receipts, bp, csha)
                            placed_method(x, p, base[0], C, E, base[1])
                        comp[off:off + 4] = nat[off:off + 4] = b'\0\0\0\0'
                        fields.add(off)
                    missing = [a - va for a in range(va, va + n - 3) if a in erel and (a - va) not in fields]
                    if missing:
                        raise ValueError(f'unlisted editor relocations at {missing[:3]}')
                    if comp != nat:
                        k = next(j for j in range(n) if comp[j] != nat[j])
                        raise ValueError(f'compiled bytes differ at +{k}')
                    why = csha
            except Exception as e:  # noqa: BLE001
                result, why = 'fail', str(e)[:160]
            out[key] = {'receipt_sha256': rsha, 'result': result, 'why': why, 'editor_va': va, 'size': n}
            stats[result] += 1
            stats[result + '_bytes'] += n
            if result == 'fail' and len(fails) < 15:
                fails.append((key, why))
    # C layers replayed as OMF at editor bases (route c-omf-replay-editor-bases-v1): no DLL, re-run the replay
    for key, r in [*verify_c_layers(E, erel, cache).items(), *verify_programs(E).items()]:
        out[key] = r
        stats[r['result']] += 1
        stats[r['result'] + '_bytes'] += r['size']
        if r['result'] == 'fail' and len(fails) < 15:
            fails.append((key, r['why']))
    # rule-derived glue rows (no compiled build): re-derived from sources + rules by tools/editor_glue.py
    try:
        sys.path.insert(0, str(ROOT / 'tools'))
        import editor_glue
        editor_glue.generate()  # glue rows depend on the current ledger: re-derive them before checking
        vr = editor_glue.verify_rows()
        vr = vr[0] if isinstance(vr, tuple) else vr
        for key, r in vr.items():
            prev = out.get(key, {}).get('result')
            if prev:
                stats[prev] -= 1
            res = 'pass' if r.get('result') == 'pass' else 'fail'
            out[key] = {'result': res, 'why': r.get('why', 'rule re-derived')}
            stats[res] += 1
    except Exception as e:  # noqa: BLE001
        print('glue verification unavailable:', e)
    CACHE.write_text(json.dumps(out), encoding='utf-8')
    print(json.dumps(stats, indent=1))
    for f in fails:
        print(' FAIL', f)


if __name__ == '__main__':
    main()
