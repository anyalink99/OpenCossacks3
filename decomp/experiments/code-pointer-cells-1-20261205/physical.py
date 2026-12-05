"""Physical inventory adapter: code-pointer cells of a compiled typed constant bound by unit layout (code-pointer-cells-1-20261205).

COORDINATOR extension Q-DATA14-5 (`.local/wave13/DATA14/QUESTIONS.md`). The selected cells are the method-pointer
fields of one typed constant whose other fields a proved family already owns (compiled-data-values-20261130:
`jpeg.jpeg_std_error`). verify.py binds every compiled code pointer of the reader layer's fresh compile to a native
accepted body by the layout of the declaring unit (see verify.py); this module regenerates the fixed-address chunk
row from selection.json alone (`dd <native address> ; <compiled symbol>`), and `owners` re-checks pins, the
installed assembly and the image.
"""
from hashlib import sha256
import json
from pathlib import Path
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + '/'
REC = 'decomp/recovered/'
PREFIX = 'code_pointer_cells_01/'


def digest(blob):
    return sha256(blob).hexdigest()


def require(test, message):
    if not test:
        raise ValueError(message)


def pins(reader):
    for path, expected in json.loads(reader(EXP + 'inputs-sha256.json')).items():
        require(digest(reader(path)) == expected, 'Changed pinned input: ' + path)


def chunks(reader, manifest):
    """[(row, assembly, [(file offset, symbol, bytes)])]: one row for the run of selected cells."""
    sel = json.loads(reader(EXP + 'selection.json'))
    section = [s for s in manifest['sections'] if s['name'] == 'DATA'][0]
    delta = section['va'] - section['raw_offset']
    cells = sorted(sel['cells'], key=lambda c: c['offset'])
    base = sel['object']['va']
    require([c['offset'] for c in cells] == list(range(cells[0]['offset'], cells[-1]['offset'] + 4, 4)),
            'Selected cells are not one run')
    va = base + cells[0]['offset']
    lines, fields, payload = ['bits 32'], [], b''
    for c in cells:
        word = struct.pack('<I', c['value'])
        symbol = '%s+%d = %s' % (sel['object']['symbol'], c['offset'], c['symbol'])
        lines.append('    dd 0x%08x ; %s' % (c['value'], symbol))
        fields.append((base + c['offset'] - delta, symbol, word))
        payload += word
    assembly = ('\n'.join(lines) + '\n').encode('ascii')
    row = dict(source='%s%08x.asm' % (PREFIX, va), va=va, file_offset=va - delta, size=len(payload),
               source_sha256=digest(assembly), baseline_sha256=digest(payload), instructions=0,
               reassembled_instructions=0, reassembled_bytes=0, opaque_instruction_bytes=0, fallbacks=[])
    return [(row, assembly, fields)]


def mine(manifest):
    return [r for r in manifest['chunks'] if r['source'].startswith(PREFIX)]


def prior_manifest(read, manifest):
    proof = json.loads(read(EXP + 'proof.json'))
    require(mine(manifest) == proof['intervals'], 'Different code-pointer cell chunk rows')
    return dict(manifest, chunks=[r for r in manifest['chunks'] if not r['source'].startswith(PREFIX)])


def owners(read, manifest, blob):
    pins(read)
    proof = json.loads(read(EXP + 'proof.json'))
    require(digest(blob) == proof['native_sha256'], 'Wrong code-pointer cell proof image')
    generated = chunks(read, manifest)
    require([row for row, _, _ in generated] == mine(manifest) == proof['intervals'], 'Different code-pointer cell chunk rows')
    result = []
    for row, assembly, fields in generated:
        require(read(REC + row['source']) == assembly, 'Changed code-pointer cell assembly ' + row['source'])
        for off, symbol, word in fields:
            require(blob[off:off + 4] == word, 'Different code-pointer cell ' + symbol)
            result.append(dict(kind='source_owned_data', file_offset=off, size=4,
                               va=row['va'] + off - row['file_offset'], symbol=symbol, source=REC + row['source'],
                               route='mixed build', evidence=EXP + 'proof.json'))
    require(sum(r['size'] for r in result) == proof['physical_bytes'], 'Different code-pointer cell total')
    return result
