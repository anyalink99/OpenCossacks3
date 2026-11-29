"""Own read-only literals of installed Pascal bodies that a round's fresh-compile proof attests.

Usage: python generate.py INVENTORY_DIR [--dry]

The first two batches bind a literal through the `dependency` of its link-proof patch (the SHA-256 of the compiled
literal). Template rounds bind floating-point constants and typed constants in the code section through the round
build's own rules instead (`float_bindings`, `tconst_bindings`): the build compares the compiled literal with the native
bytes and records native address, width and the native bytes (or their SHA-256) in the round's proof.json, which its
verify.py rebuilds from a fresh compile. Such patches carry no dependency, so batches 1-2 left them.

This batch takes a literal when
* an accepted round's proof.json (an experiment of recovery/accepted.json) attests it in float_bindings/tconst_bindings,
  and the native bytes match that attestation;
* an installed Pascal body of the manifest reads it: a `literal_read` link-proof patch with that native target;
* its native bytes are unowned in the physical inventory and lie inside the opaque reads of one chunk with the checked
  emission route (as batch 2);
* it overlaps no other selected literal.
Each becomes a `source_attested_literals` row (Single/Double value when it round-trips exactly, raw bytes otherwise)
with its attestation (experiment, proof.json SHA-256, binding list) and its reading body/patch.
"""
from bisect import bisect_right
import csv
from hashlib import sha256
import json
import math
from pathlib import Path
import re
import struct
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / 'tools'), str(ROOT / 'decomp/toolchain/c3')]
HERE = Path(__file__).resolve().parent
MODULE = HERE.name
TAG = 'attested_literals3_proof'
KEY = 'source_attested_literals'
PROJECT = ROOT / 'decomp/recovered/project.json'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$', re.M)
KINDS = {'float_bindings': ('size', 'sha256'), 'tconst_bindings': ('width', 'native_bytes')}
OTHER_KEYS = ('source_strings', 'source_alignment_fill', 'source_literal_constants', 'source_enum_typeinfo')


def digest(data):
    return sha256(data).hexdigest()


def row_hash(row):
    return digest(json.dumps(row, sort_keys=True, separators=(',', ':')).encode())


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


def typed(data):
    for kind, fmt in (('Single', '<f'), ('Double', '<d')):
        if len(data) == struct.calcsize(fmt):
            value, = struct.unpack(fmt, data)
            if math.isfinite(value) and struct.pack(fmt, float(repr(value))) == data:
                return kind, repr(value)
    return 'Bytes', data.hex()


def attested(native, sections):
    """native va -> (experiment, proof sha256, kind, width) from the accepted rounds' proofs."""
    ledger = json.loads((ROOT / 'recovery/accepted.json').read_bytes())
    experiments = {p.replace('\\', '/') for p in ledger['experiments']}
    out = {}
    for path in sorted(experiments):
        if not path.endswith('/proof.json') or not (ROOT / path).is_file():
            continue
        raw = (ROOT / path).read_bytes()
        try:
            proof = json.loads(raw)
        except ValueError:
            continue
        if not isinstance(proof, dict):
            continue
        for kind, (width_key, value_key) in KINDS.items():
            for b in proof.get(kind) or ():
                va, width = b['native_va'], b[width_key]
                at = file_offset(sections, va, width)
                if at is None:
                    continue
                data = native[at:at + width]
                if (digest(data) if value_key == 'sha256' else data.hex()) != b[value_key]:
                    continue
                if va not in out or out[va][3] < width:
                    out[va] = (path, digest(raw), kind, width)
    return out


def file_offset(sections, va, size):
    place = [s['raw_offset'] + va - s['va'] for s in sections if s['va'] <= va and va + size <= s['va'] + s['virtual_size']]
    return place[0] if len(place) == 1 else None


def main(directory, dry):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    starts_r = [int(r['file_start'], 16) for r in ranges]
    manifest = json.loads(PROJECT.read_bytes())
    if any(c.get(TAG) for c in manifest['chunks']):
        raise SystemExit('project.json already carries the third literal batch')
    native = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    sections = manifest['sections']
    proofs = attested(native, sections)
    ledger = {row['va'] for row in json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions']}
    readers = {}
    for layer in (manifest['pascal'], *manifest['pascal_layers']):
        if layer.get('origin') != 'recovered_pascal':
            continue
        for body in layer['functions']:
            if body['va'] not in ledger:
                continue
            for patch in body.get('link_proof', {}).get('patches', ()):
                if patch.get('literal_read') and patch.get('kind') == 'image_memory':
                    readers.setdefault(patch['native_target'], (body['va'], patch['offset']))
    chunks = sorted(manifest['chunks'], key=lambda c: c['file_offset'])
    starts = [c['file_offset'] for c in chunks]
    cache, picked, skipped = {}, {}, {}

    def skip(reason, size):
        skipped[reason] = skipped.get(reason, 0) + size

    for va, (experiment, proof_sha, kind, size) in sorted(proofs.items()):
        if va not in readers:
            skip('no_reader', size); continue
        at = file_offset(sections, va, size)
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
        data = native[at:at + size]
        kind_v, value = typed(data)
        owner, offset = readers[va]
        picked.setdefault(chunk['file_offset'], []).append(
            dict(offset=lo, size=size, va=va, type=kind_v, value=value, binding=[owner, offset],
                 attestation=dict(proof=experiment, proof_sha256=proof_sha, list=kind)))
    by_offset = {c['file_offset']: c for c in manifest['chunks']}
    additions = []
    for start in sorted(picked):
        chunk = by_offset[start]
        rows = sorted(picked[start], key=lambda r: r['offset'])
        additions.append(dict(file_offset=start, prior_row_sha256=row_hash(chunk), rows=rows))
        chunk[KEY] = rows
        chunk[TAG] = MODULE
    mine = sum(r['size'] for a in additions for r in a['rows'])
    kinds = {}
    for a in additions:
        for r in a['rows']:
            kinds[r['type']] = kinds.get(r['type'], 0) + 1
    summary = dict(chunks=len(additions), literals=sum(len(a['rows']) for a in additions), bytes=mine, kinds=kinds,
                   skipped=skipped)
    if dry:
        print(json.dumps(summary))
        return
    (HERE / 'additions.json').write_bytes((json.dumps(dict(module=MODULE, chunks=additions), indent=1) + '\n').encode())
    from project_manifest import encode, pack
    report = dict(module=MODULE, image_sha256=digest(native),
                  additions_sha256=digest((HERE / 'additions.json').read_bytes()),
                  chunks=len(additions), literals=summary['literals'], physical_bytes=mine)
    (HERE / 'proof.json').write_bytes(encode(report))
    PROJECT.write_bytes(encode(manifest))
    pack(PROJECT.parent)
    spans = []
    for lo, hi in sorted((r['va'], r['va'] + r['size']) for a in additions for r in a['rows']):
        if spans and spans[-1][1] == lo:
            spans[-1][1] = hi
        else:
            spans.append([lo, hi])
    (HERE / 'recovery-targets.json').write_bytes(
        (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]), separators=(',', ':')) + '\n').encode())
    print(json.dumps(summary))


if __name__ == '__main__':
    main(sys.argv[1], '--dry' in sys.argv)
