"""Independently re-check carrier data rows (VMT/typeinfo/literal blocks) before the ledger accepts them.

A row {editor_va, size, sha256, build, compiled_va, pointers:[[offset, editor_target, evidence]...]} passes when
  * sha256 equals the editor bytes at editor_va (the claim names real bytes);
  * the compiled bytes at compiled_va in `build` (fresh DCC32 output) equal the editor bytes everywhere except
    the listed 4-byte pointer fields, and every listed field in the editor holds exactly editor_target;
  * every HIGHLOW relocation of the editor inside the row is a listed pointer field.
Rows without build/compiled_va are 'unverifiable' and are not accepted.
C-layer receipts (route c-omf-replay-editor-bases-v1: c_data_sections[] and .text functions[]) are re-derived by
re-running the OMF replay at the receipt's editor bases (output kept in .local/ed2/carrier_build/changed/c_layers/):
bytes equal editor.exe and the editor HIGHLOW set in each row equals the replay's absolute fields, same targets. Results are cached by
(receipt sha256, row index) in .local/ed2/verified_rows.json; the build file hash is recorded.

    python tools/editor_verify_receipts.py
"""
import hashlib
import json
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
import address_link as al  # noqa: E402

EDITOR = ROOT / '.local/ed2/editor.exe'
CACHE = ROOT / '.local/ed2/verified_rows.json'


def va_of(v):
    return v if isinstance(v, int) else int(str(v), 16)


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


def main():
    import os
    editor = Path(os.environ.get('COSSACKS_EDITOR_EXE', str(EDITOR)))
    E = al.load_pe(editor.read_bytes())
    erel = al.relocation_types(E)
    cache = json.loads(CACHE.read_text(encoding='utf-8')) if CACHE.exists() else {}
    builds = {}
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
                    for p in x.get('pointers') or []:
                        off, target = p[0], va_of(p[1])
                        if off < 0 or off + 4 > n:
                            raise ValueError(f'pointer offset {off} outside row')
                        if struct.unpack_from('<I', nat, off)[0] != target:
                            raise ValueError(f'editor field at +{off} is not {target:08X}')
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
    for key, r in verify_c_layers(E, erel, cache).items():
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
