"""Physical inventory adapter: DCC32 alignment fill between typed constants in DATA (data-alignment-fill-3-20261205).

Owner decision Q-DATA9-2 (coordinator relay 2026-12-04). DCC32 places typed constants and initialized variables of
four bytes or more on a four-byte boundary in DATA and fills the gap after a shorter item with the same bytes it uses
in CODE (`90`, `8B C0`, `8D 40 00`; witness: FillWitness.dpr, verify.py). Each selected gap becomes one fixed-address
chunk row whose assembly is generated from the rule alone (gap length -> fill), never from the image.

`chunks` regenerates every row from selection.json; `prior_manifest` removes exactly this batch's rows (prefix
`data_alignment_fill_03/`, equal to the proof's intervals); `owners` re-checks the pins, every installed row against
its regenerated assembly and the image, and yields one source-owned interval per gap.
"""
from hashlib import sha256
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + '/'
REC = 'decomp/recovered/'
PREFIX = 'data_alignment_fill_03/'
CODE_PADDING = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')


def digest(blob):
    return sha256(blob).hexdigest()


def require(test, message):
    if not test:
        raise ValueError(message)


def pins(reader):
    pinned = json.loads(reader(EXP + 'inputs-sha256.json'))
    for path, expected in pinned.items():
        require(digest(reader(path)) == expected, 'Changed pinned input: ' + path)


def fill(size):
    require(type(size) is int and 1 <= size <= 3, 'DATA alignment fill must be one to three bytes')
    return CODE_PADDING[size]


def chunks(reader, manifest):
    """[(row, assembly, [(file offset, symbol, bytes)])] in file order, from selection.json and the rule only."""
    section = [s for s in manifest['sections'] if s['name'] == 'DATA'][0]
    delta = section['va'] - section['raw_offset']
    out = []
    for row in json.loads(reader(EXP + 'selection.json')):
        off, size = row['file_offset'], row['size']
        va = off + delta
        require(va == row['va'] and (va + size) % 4 == 0, 'DATA alignment fill does not end on a four-byte boundary')
        payload = fill(size)
        symbol = 'DATA alignment fill@%08x' % va
        assembly = ('bits 32\n    db %s ; %s after %s\n' % (', '.join('0x%02x' % b for b in payload), symbol,
                                                           row['prev']['symbol'])).encode('ascii')
        chunk = dict(source='%s%08x.asm' % (PREFIX, va), va=va, file_offset=off, size=size,
                     source_sha256=digest(assembly), baseline_sha256=digest(payload), instructions=0,
                     reassembled_instructions=0, reassembled_bytes=0, opaque_instruction_bytes=0, fallbacks=[])
        out.append((chunk, assembly, [(off, symbol, payload)]))
    return sorted(out, key=lambda x: x[0]['file_offset'])


def mine(manifest):
    return [r for r in manifest['chunks'] if r['source'].startswith(PREFIX)]


def prior_manifest(read, manifest):
    proof = json.loads(read(EXP + 'proof.json'))
    require(mine(manifest) == proof['intervals'], 'Different data-alignment-fill chunk rows')
    return dict(manifest, chunks=[r for r in manifest['chunks'] if not r['source'].startswith(PREFIX)])


def owners(read, manifest, blob):
    pins(read)
    proof = json.loads(read(EXP + 'proof.json'))
    require(digest(blob) == proof['native_sha256'], 'Wrong data-alignment-fill proof image')
    generated = chunks(read, manifest)
    require([row for row, _, _ in generated] == mine(manifest) == proof['intervals'], 'Different data-alignment-fill chunk rows')
    result = []
    for row, assembly, fields in generated:
        require(read(REC + row['source']) == assembly, 'Changed data-alignment-fill assembly ' + row['source'])
        for off, symbol, payload in fields:
            require(blob[off:off + len(payload)] == payload, 'Different DATA alignment fill ' + symbol)
            result.append(dict(kind='source_owned_data', file_offset=off, size=len(payload),
                               va=row['va'], symbol=symbol, source=REC + row['source'],
                               route='mixed build', evidence=EXP + 'proof.json'))
    require(sum(r['size'] for r in result) == proof['physical_bytes'], 'Different data-alignment-fill total')
    return result
