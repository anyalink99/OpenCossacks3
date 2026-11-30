"""Physical inventory adapter: linker-structure bytes generated from the typed description.

`prior_manifest` removes this batch's rows and restores the composed chunks (by hash). `owners` re-renders the
description, checks every installed row and composed chunk against the rendering and the native bytes, and yields
one owner per structure. The header row lies before the first section: the inventory maps it with
`file_offset = va - image_base` (see INTEGRATION.md).
"""
from bisect import bisect_right
import importlib.util
import json
from pathlib import Path

path = Path(__file__).parent / 'producer.py'
spec = importlib.util.spec_from_file_location('_pe_linker_producer', path)
producer = importlib.util.module_from_spec(spec)
spec.loader.exec_module(producer)
prior_manifest = producer.prior_manifest


def owners(reader, current, native):
    p = producer
    p.pins(reader)
    proof = json.loads(reader(p.EXP + 'proof.json'))
    p.require(p.digest(native) == proof['native_sha256'], 'Different image')
    changes, added, fields = p.plan(reader, prior_manifest(reader, current))
    p.require([c[2] for c in changes] == proof['chunks'], 'Changed composed linker chunks')
    p.require([dict(source=r['source'], row_sha256=p.row_hash(r)) for _, r, _, _ in added] == proof['rows'],
              'Changed linker structure rows')
    installed = {row['source']: row for row in current['chunks']}
    output = []
    for name, row, source, data in added:
        p.require(installed.get(row['source']) == row and reader(p.REC + row['source']) == source, 'Changed linker row')
        start = row['file_offset']
        p.require(native[start:start + len(data)] == data, 'Native bytes differ: ' + name)
        output.append(dict(kind='source_owned_data', file_offset=start, size=len(data), va=row['va'], symbol=name,
                           source=p.DESCRIPTION, route='mixed build', evidence=p.EXP + 'proof.json'))
    chunks = sorted((c[1] for c in changes), key=lambda r: r['file_offset'])
    starts = [c['file_offset'] for c in chunks]
    for _, row, _, source in changes:
        p.require(installed.get(row['source']) == row and reader(p.REC + row['source']) == source, 'Changed composed chunk')
    for off, symbol, role, data, asm in fields:
        chunk = chunks[bisect_right(starts, off) - 1]
        p.require(native[off:off + len(data)] == data, 'Native bytes differ: ' + symbol)
        output.append(dict(kind='source_owned_data', file_offset=off, size=len(data),
                           va=chunk['va'] + off - chunk['file_offset'], symbol=symbol, source=p.DESCRIPTION,
                           route='mixed build', evidence=p.EXP + 'proof.json'))
    p.require(sum(o['size'] for o in output) == proof['physical_bytes'], 'Owned byte count')
    return output
