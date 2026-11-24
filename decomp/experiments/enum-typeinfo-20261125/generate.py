"""Declare game enumerations from their native type information and compose them onto chunk rows.

Usage: python generate.py CANDIDATES.json
CANDIDATES lists parsed native tkEnumeration records (cell + record) of game units whose
bytes no source route owns yet. Each becomes the Pascal declaration `TName = (a, b, c)` in
units/<Unit>.pas and a `source_enum_typeinfo` row of the chunk that holds it (checked
emission route, inside its opaque reads). The installer regenerates the bytes from the
declaration; verify.py compiles the declarations with the pinned Delphi 7 compiler.
"""
from bisect import bisect_right
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
HERE = Path(__file__).resolve().parent
MODULE = HERE.name
TAG = 'enum_typeinfo_proof'
PROJECT = ROOT / 'decomp/recovered/project.json'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$', re.M)


def row_hash(row):
    return sha256(json.dumps(row, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def reads(chunk):
    text = (ROOT / 'decomp/recovered' / chunk['source']).read_bytes().replace(b'\r\n', b'\n')
    spans = sorted((int(m.group(1), 16), int(m.group(1), 16) + int(m.group(3), 16)) for m in OPAQUE.finditer(text))
    merged = []
    for lo, hi in spans:
        if merged and merged[-1][1] == lo:
            merged[-1] = (merged[-1][0], hi)
        else:
            merged.append((lo, hi))
    return merged


def main(candidates):
    import alignment_fill_install as rule
    manifest = json.loads(PROJECT.read_bytes())
    if any(c.get(TAG) for c in manifest['chunks']):
        raise SystemExit('project.json already carries enumeration type information')
    exe = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    chunks = sorted(manifest['chunks'], key=lambda c: c['file_offset'])
    starts = [c['file_offset'] for c in chunks]
    cache, picked, units, skipped = {}, {}, {}, {}
    for e in json.loads(Path(candidates).read_bytes()):
        if not e['game'] or not e['owned_free'] or not rule.IDENT.match(e['name']):
            skipped['excluded'] = skipped.get('excluded', 0) + e['size']
            continue
        j = bisect_right(starts, e['file_offset']) - 1
        chunk = chunks[j]
        lo = e['file_offset'] - chunk['file_offset']
        if not chunk.get('source_strings') or lo + e['size'] > chunk['size']:
            skipped['no_route'] = skipped.get('no_route', 0) + e['size']
            continue
        if j not in cache:
            cache[j] = reads(chunk)
        if not any(x <= lo and lo + e['size'] <= y for x, y in cache[j]):
            skipped['not_opaque'] = skipped.get('not_opaque', 0) + e['size']
            continue
        row = dict(offset=lo, size=e['size'], va=e['va'], unit=e['unit'],
                   decl=f"{e['name']} = ({', '.join(e['values'])})")
        if rule.enum_typeinfo(row) != exe[e['file_offset']:e['file_offset'] + e['size']]:
            skipped['differs'] = skipped.get('differs', 0) + e['size']
            continue
        picked.setdefault(chunk['file_offset'], []).append(row)
        units.setdefault(e['unit'], []).append(row['decl'])
    by_offset = {c['file_offset']: c for c in manifest['chunks']}
    additions = []
    for start in sorted(picked):
        chunk = by_offset[start]
        rows = sorted(picked[start], key=lambda r: r['offset'])
        additions.append(dict(file_offset=start, prior_row_sha256=row_hash(chunk), rows=rows))
        chunk[rule.ENUM_KEY] = rows
        chunk[TAG] = MODULE
    total = rule.check_enums(manifest)
    for unit, decls in sorted(units.items()):
        text = f'unit {unit};\n\n{{ Enumerations declared in {unit}, recovered from their Delphi 7 type information. }}\n\ninterface\n\ntype\n'
        text += ''.join(f'  {d};\n' for d in decls) + '\nimplementation\n\nend.\n'
        (HERE / 'units' / f'{unit}.pas').write_bytes(text.encode('ascii'))
    (HERE / 'additions.json').write_bytes((json.dumps(dict(module=MODULE, chunks=additions), indent=1) + '\n').encode())
    PROJECT.write_bytes(json.dumps(manifest, ensure_ascii=False, indent=2).encode('utf-8') + b'\n')
    print(json.dumps(dict(chunks=len(additions), types=sum(len(a['rows']) for a in additions), units=len(units),
                          bytes=total, skipped=skipped)))


if __name__ == '__main__':
    main(sys.argv[1])
