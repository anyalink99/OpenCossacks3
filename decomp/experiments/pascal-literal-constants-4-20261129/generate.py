"""Own read-only literal objects of installed Pascal bodies attested by accepted round proofs (fourth literal batch).

Usage: python generate.py INVENTORY_DIR [--dry]

Batch 3 took the floating-point and typed constants of `float_bindings`/`tconst_bindings`. Round builds also bind
read-only literal objects through `literal_object_bindings` (d7_literal_objects: PChar literals, WideString literals,
typed constants copied by `rep movsd`, bound only when the whole object is byte-identical in the compiled and the
native image) and, since round 211, `pchar_bindings`. This batch takes every such literal (and the float/typed
constants of rounds accepted after batch 3) when
* an accepted round's proof.json attests it and the native bytes match the attestation (spans.py fixes the extent);
* an installed ledger body reads it: a link-proof patch whose native target is the attested address;
* its native bytes are unowned in the physical inventory and lie inside the opaque reads of one chunk with the checked
  emission route; it overlaps no other source field of that chunk (batch-3 rows included) nor another selected one.
Rows are `source_attested_literals` rows (raw bytes, or Single/Double when exact) added beside batch 3's rows of the
same chunk; `additions.json` keeps the rows this batch added and the predecessor row hash.
"""
from bisect import bisect_right
import csv
import json
import math
from pathlib import Path
import re
import struct
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / 'tools'), str(Path(__file__).resolve().parent)]
import spans

HERE = Path(__file__).resolve().parent
MODULE = HERE.name
TAG = 'attested_literals4_proof'
KEY = 'source_attested_literals'
PROJECT = ROOT / 'decomp/recovered/project.json'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$', re.M)
OTHER_KEYS = ('source_strings', 'source_alignment_fill', 'source_literal_constants', 'source_enum_typeinfo', KEY)


def row_hash(row):
    return spans.digest(json.dumps(row, sort_keys=True, separators=(',', ':')).encode())


def reads(chunk):
    text = (ROOT / 'decomp/recovered' / chunk['source']).read_bytes().replace(b'\r\n', b'\n')
    spans_ = sorted((int(m.group(1), 16), int(m.group(1), 16) + int(m.group(3), 16)) for m in OPAQUE.finditer(text))
    merged = []
    for lo, hi in spans_:
        if merged and merged[-1][1] == lo:
            merged[-1] = (merged[-1][0], hi)
        else:
            merged.append((lo, hi))
    return merged


def typed(data):
    for kind, fmt in (('Single', '<f'), ('Double', '<d')):
        if len(data) == struct.calcsize(fmt):
            value, = struct.unpack(fmt, data)
            if math.isfinite(value) and struct.pack(fmt, float(repr(value))) == data:
                return kind, repr(value)
    return 'Bytes', data.hex()


def reader(native, sections):
    def read_at(va, size):
        place = [s['raw_offset'] + va - s['va'] for s in sections
                 if s['executable'] and s['va'] <= va and va + size <= s['va'] + s['virtual_size']]
        return native[place[0]:place[0] + size] if len(place) == 1 else None
    return read_at


def file_offset(sections, va, size):
    place = [s['raw_offset'] + va - s['va'] for s in sections if s['va'] <= va and va + size <= s['va'] + s['virtual_size']]
    return place[0] if len(place) == 1 else None


def attested(read_at):
    """target va -> (start, size, data, experiment, proof sha256, list) from the accepted rounds' proofs."""
    ledger = json.loads((ROOT / 'recovery/accepted.json').read_bytes())
    out = {}
    for path in sorted({p.replace('\\', '/') for p in ledger['experiments']}):
        if not path.endswith('/proof.json') or not (ROOT / path).is_file():
            continue
        raw = (ROOT / path).read_bytes()
        try:
            proof = json.loads(raw)
        except ValueError:
            continue
        if not isinstance(proof, dict):
            continue
        for kind in spans.KINDS:
            for record in proof.get(kind) or ():
                if not isinstance(record, dict) or 'native_va' not in record:
                    continue
                got = spans.extent(kind, record, read_at)
                if got is None or got[2] is None:
                    continue
                start, size, data = got
                va = record['native_va']
                if va not in out or out[va][1] < size:
                    out[va] = (start, size, data, path, spans.digest(raw), kind)
    return out


def main(directory, dry):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    starts_r = [int(r['file_start'], 16) for r in ranges]
    manifest = json.loads(PROJECT.read_bytes())
    if any(c.get(TAG) for c in manifest['chunks']):
        raise SystemExit('project.json already carries the fourth literal batch')
    native = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    sections = manifest['sections']
    proofs = attested(reader(native, sections))
    ledger = {row['va'] for row in json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions']}
    readers = {}
    for layer in (manifest['pascal'], *manifest['pascal_layers']):
        if layer.get('origin') != 'recovered_pascal':
            continue
        for body in layer['functions']:
            if body['va'] not in ledger:
                continue
            for patch in body.get('link_proof', {}).get('patches', ()):
                if patch.get('kind') in ('image_memory', 'image_immediate') and not patch.get('relative'):
                    readers.setdefault(patch['native_target'], (body['va'], patch['offset']))
    chunks = sorted(manifest['chunks'], key=lambda c: c['file_offset'])
    starts = [c['file_offset'] for c in chunks]
    cache, picked, skipped = {}, {}, {}

    def skip(reason, size):
        skipped[reason] = skipped.get(reason, 0) + size

    for target, (va, size, data, experiment, proof_sha, kind) in sorted(proofs.items()):
        if target not in readers:
            skip('no_reader', size); continue
        at = file_offset(sections, va, size)
        if at is None:
            skip('section', size); continue
        i = bisect_right(starts_r, at) - 1
        if not all(r['source_availability'] == 'no_accepted_pascal' for r in ranges[i:bisect_right(starts_r, at + size - 1)]):
            skip('owned', size); continue
        j = bisect_right(starts, at) - 1
        chunk = chunks[j]
        lo = at - chunk['file_offset']
        if not chunk.get('source_strings') or lo < 0 or lo + size > chunk['size']:
            skip('no_route', size); continue
        if j not in cache:
            cache[j] = reads(chunk)
        if not any(x <= lo and lo + size <= y for x, y in cache[j]):
            skip('not_opaque', size); continue
        taken = [(f['offset'], f['offset'] + f['size']) for key in OTHER_KEYS for f in chunk.get(key, ())]
        taken += [(r['offset'], r['offset'] + r['size']) for r in picked.get(chunk['file_offset'], ())]
        if any(a < lo + size and lo < b for a, b in taken):
            skip('overlap', size); continue
        kind_v, value = typed(data) if kind == 'float_bindings' else ('Bytes', data.hex())
        owner, offset = readers[target]
        picked.setdefault(chunk['file_offset'], []).append(
            dict(offset=lo, size=size, va=va, target=target, type=kind_v, value=value, binding=[owner, offset],
                 attestation=dict(proof=experiment, proof_sha256=proof_sha, list=kind)))
    by_offset = {c['file_offset']: c for c in manifest['chunks']}
    additions = []
    for start in sorted(picked):
        chunk = by_offset[start]
        rows = sorted(picked[start], key=lambda r: r['offset'])
        additions.append(dict(file_offset=start, prior_row_sha256=row_hash(chunk), rows=rows))
        chunk[KEY] = sorted([*chunk.get(KEY, ()), *rows], key=lambda r: r['offset'])
        chunk[TAG] = MODULE
    mine = sum(r['size'] for a in additions for r in a['rows'])
    kinds = {}
    for a in additions:
        for r in a['rows']:
            kinds[r['attestation']['list']] = kinds.get(r['attestation']['list'], 0) + r['size']
    summary = dict(chunks=len(additions), literals=sum(len(a['rows']) for a in additions), bytes=mine, by_list=kinds,
                   skipped=skipped)
    if dry:
        print(json.dumps(summary))
        return
    (HERE / 'additions.json').write_bytes((json.dumps(dict(module=MODULE, chunks=additions), indent=1) + '\n').encode())
    from project_manifest import encode, pack
    report = dict(module=MODULE, image_sha256=spans.digest(native),
                  additions_sha256=spans.digest((HERE / 'additions.json').read_bytes()),
                  chunks=len(additions), literals=summary['literals'], physical_bytes=mine)
    (HERE / 'proof.json').write_bytes(encode(report))
    PROJECT.write_bytes(encode(manifest))
    pack(PROJECT.parent)
    out = []
    for lo, hi in sorted((r['va'], r['va'] + r['size']) for a in additions for r in a['rows']):
        if out and out[-1][1] == lo:
            out[-1][1] = hi
        else:
            out.append([lo, hi])
    (HERE / 'recovery-targets.json').write_bytes(
        (json.dumps(dict(targets=[dict(va=out[0][0], ranges=out)]), separators=(',', ':')) + '\n').encode())
    print(json.dumps(summary))


if __name__ == '__main__':
    main(sys.argv[1], '--dry' in sys.argv)
