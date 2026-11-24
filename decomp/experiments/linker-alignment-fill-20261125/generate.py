"""Select Delphi alignment gaps between source-built items and compose them onto chunk rows.

Usage (repository root, materialized project.json without fills):
    python decomp/experiments/linker-alignment-fill-20261125/generate.py
Writes additions.json and rewrites decomp/recovered/project.json with the added
``source_alignment_fill`` rows (pack the manifest afterwards).
"""
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
HERE = Path(__file__).resolve().parent
MODULE = HERE.name
TAG = 'alignment_fill_proof'
PROJECT = ROOT / 'decomp/recovered/project.json'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$', re.M)


def row_hash(row):
    return sha256(json.dumps(row, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def reads(chunk):
    text = (ROOT / 'decomp/recovered' / chunk['source']).read_bytes().replace(b'\r\n', b'\n')
    spans = []
    for m in OPAQUE.finditer(text):
        offset, _, size = (int(v, 16) for v in m.groups())
        if spans and spans[-1][1] == offset:
            spans[-1] = (spans[-1][0], offset + size)
        else:
            spans.append((offset, offset + size))
    return spans


def main():
    import alignment_fill_install as rule
    manifest = json.loads(PROJECT.read_bytes())
    if any(c.get(rule.KEY) or c.get(TAG) for c in manifest['chunks']):
        raise SystemExit('project.json already carries alignment fills')
    exe = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    items = rule.owners(manifest)
    begins = {s: k for s, _, k in items}
    chunks = sorted(manifest['chunks'], key=lambda c: c['file_offset'])
    from bisect import bisect_right
    cstarts = [c['file_offset'] for c in chunks]
    picked, skipped = {}, {'no_route': 0, 'other_bytes': 0, 'not_opaque': 0}
    cache = {}
    for _, end, _ in items:
        index = bisect_right(cstarts, end) - 1
        if index < 0:
            continue
        chunk = chunks[index]
        offset = end - chunk['file_offset']
        gap = (-(chunk['va'] + offset)) % 4
        if not gap or end in begins or end + gap not in begins or offset + gap > chunk["size"]:
            continue
        row = dict(offset=offset, size=gap, fill='code' if begins[end + gap] == 'code' else 'zero')
        if exe[end:end + gap] != rule.fill_bytes(row):
            skipped['other_bytes'] += gap
            continue
        if not chunk.get('source_strings'):
            skipped['no_route'] += gap
            continue
        if index not in cache:
            cache[index] = reads(chunk)
        if not any(lo <= offset and offset + gap <= hi for lo, hi in cache[index]):
            skipped['not_opaque'] += gap
            continue
        picked.setdefault(chunk['file_offset'], []).append(row)
    additions, by_offset = [], {c['file_offset']: c for c in manifest['chunks']}
    for start in sorted(picked):
        chunk = by_offset[start]
        rows = sorted(picked[start], key=lambda r: r['offset'])
        additions.append(dict(file_offset=start, source=chunk['source'],
                              prior_row_sha256=row_hash(chunk), fills=rows))
        chunk[rule.KEY] = rows
        chunk[TAG] = MODULE
    total = rule.check(manifest)
    count = sum(len(a['fills']) for a in additions)
    (HERE / 'additions.json').write_bytes((json.dumps(dict(module=MODULE, chunks=additions), indent=1) + '\n').encode())
    PROJECT.write_bytes(json.dumps(manifest, ensure_ascii=False, indent=2).encode('utf-8') + b'\n')
    print(json.dumps(dict(chunks=len(additions), fills=count, bytes=total, skipped=skipped)))


if __name__ == '__main__':
    main()
