"""Reproduce Steam export-name assembly and identify each complete physical PAnsiChar."""
import hashlib
import json
import re


MODULE = 'steamwrap-export-storage-20261124'
BASE = 'decomp/experiments/' + MODULE + '/'
REC = 'decomp/recovered/'
OPAQUE = re.compile(r'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$')


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def require(ok, message):
    if not ok:
        raise ValueError(message)


def declarations(raw):
    lines = raw.decode('ascii').splitlines()
    require(lines[:2] == ['LIBRARY steamwrap.dll', 'EXPORTS'], 'Wrong export table')
    by_number = {}
    for line in lines[2:]:
        match = re.fullmatch(r'  ([A-Za-z_][A-Za-z0-9_]*) @([1-9][0-9]*)', line)
        require(match is not None, 'Invalid export declaration')
        name, ordinal = match[1], int(match[2])
        require(ordinal not in by_number and name not in by_number.values(), 'Duplicate export')
        by_number[ordinal] = name
    return by_number


def render(source, chunk, slots, names):
    result = []
    emitted = 0
    for line in source.decode('ascii').splitlines():
        match = OPAQUE.fullmatch(line)
        if not match:
            result.append(line)
            continue
        local, absolute, size = [int(field, 16) for field in match.groups()]
        require(absolute == chunk['file_offset'] + local, 'Wrong opaque source origin')
        start = chunk['va'] + local
        end = start + size
        cursor = start
        def retain(a, b):
            if a < b:
                result.append(f"opaque {a-chunk['va']:#x}, {absolute+a-start:#x}, {b-a:#x}")
        covered = False
        for row in slots:
            va = row['va']
            lo, hi = max(start, va), min(end, va + row['size'])
            if lo >= hi:
                continue
            require(lo >= cursor, 'Export ranges overlap')
            name = names[row['ordinal']]
            require(len(name) + 1 == row['size'], 'Export size changed')
            retain(cursor, lo)
            fragment = name[lo-va:hi-va]
            operands = ([f"'{fragment}'"] if fragment else []) + (['0'] if hi == va+len(name)+1 else [])
            result.append('    db ' + ', '.join(operands) + f" ; steamwrap ordinal {row['ordinal']}")
            cursor = hi
            emitted += hi - lo
            covered = True
        if covered:
            retain(cursor, end)
        else:
            result.append(line)
    return ('\n'.join(result)+'\n').encode('ascii'), emitted


def previous_manifest(read, manifest, proof):
    predecessors = {pair['new']['source']: pair for pair in proof['chunks']}
    seen = set()
    chunks = []
    for chunk in manifest['chunks']:
        pair = predecessors.get(chunk['source'])
        if pair is None:
            chunks.append(chunk)
            continue
        require(chunk == pair['new'] and chunk['source'] not in seen, 'Different installed Steam chunk')
        old = pair['old']
        require({k: v for k, v in chunk.items() if k not in ('source', 'source_sha256')} ==
                {k: v for k, v in old.items() if k not in ('source', 'source_sha256')}, 'Different base layout')
        require(digest(read(REC + old['source'])) == old['source_sha256'], 'Changed predecessor source')
        require(digest(read(REC + chunk['source'])) == chunk['source_sha256'], 'Changed installed source')
        chunks.append(old)
        seen.add(chunk['source'])
    require(seen == predecessors.keys(), 'Incomplete Steam export installation')
    return dict(manifest, chunks=chunks)


def prior_manifest(read, manifest):
    return previous_manifest(read, manifest, json.loads(read(BASE + 'proof.json')))


def owners(read, manifest, blob):
    proof = json.loads(read(BASE + 'proof.json'))
    require(proof['module'] == MODULE and digest(blob) == proof['reference_sha256'], 'Different native image')
    for path, expected in proof['inputs'].items():
        require(digest(read(path)) == expected, 'Changed export input: ' + path)
    previous_manifest(read, manifest, proof)
    names = declarations(read(BASE + 'steamwrap.def'))
    slots = proof['slots']
    require({row['ordinal'] for row in slots} == names.keys() and len(names) == len(slots), 'Unbound export')
    total = 0
    for pair in proof['chunks']:
        old, new = pair['old'], pair['new']
        asm, count = render(read(REC + old['source']), old, slots, names)
        require(asm == read(REC + new['source']), 'Generated assembly differs')
        total += count
    require(total == sum(row['size'] for row in slots) == proof['physical_bytes'], 'Incomplete opaque coverage')
    result = []
    for row in slots:
        name = names[row['ordinal']]
        offset, size = row['file_offset'], row['size']
        require(blob[offset:offset+size] == name.encode('ascii') + bytes(1), 'Wrong PAnsiChar baseline')
        result.append(dict(kind='source_owned_data', va=row['va'], file_offset=offset, size=size,
                           symbol=name, source=BASE+'steamwrap.def', route='mixed build', evidence=BASE+'proof.json'))
    return result
