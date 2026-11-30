"""Linker structures of the whole image, emitted from the typed description decomp/recovered/pe-linker/cossacks_pe.toml.

The generator decomp/toolchain/c3/pe_linker.py renders the description. This producer selects the structures that
the mixed build still reads from the opaque template (selection.json) and places them:

* new fixed-address chunk rows for areas outside every chunk: the PE headers, .edata and .rdata (raw data with
  their file-alignment padding);
* `db`/`dw`/`dd` lines in place of the `opaque` reads of installed chunks: the two DLL names still read from the
  template, the .idata padding, the CODE padding, the TLS relocation block and the .reloc padding, through the
  accepted field emitter of reachable-operand-relocations-20261126.

The build reproduces the pinned Steam image, so rows and fields are rendered for the `steam` variant; the DRM-free
primary is rendered from the same description by verify.py.
"""
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
TREE = HERE.parents[2]  # files of this batch: description, generator
ROOT = next(p for p in HERE.parents if (p / '.git').exists())  # native images, chunks, opaque template
MODULE = HERE.name
EXP = f'decomp/experiments/{MODULE}/'
REC = 'decomp/recovered/'
DESCRIPTION = REC + 'pe-linker/cossacks_pe.toml'
GENERATOR = 'decomp/toolchain/c3/pe_linker.py'
EMITTER = 'decomp/experiments/reachable-operand-relocations-20261126/producer.py'
PREFIX = 'pe_linker_30/chunk_'
TAG = 'pe_linker_proof'
BUILD_VARIANT = 'steam'
STEAM, PRIMARY = 'decomp/game/cossacks.exe', 'decomp/game-g/cossacks.exe'
STEAM_SHA = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
PRIMARY_SHA = '60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178'


def require(test, message):
    if not test:
        raise ValueError(message)


def digest(data):
    return sha256(data).hexdigest()


def row_hash(row):
    return digest(json.dumps(row, separators=(',', ':'), sort_keys=True).encode())


def read(path):
    """This batch's own files from its tree, everything else from the repository."""
    own = TREE / path
    return (own if own.exists() else ROOT / path).read_bytes()


def module(name, source):
    mod = types.ModuleType(name)
    mod.__file__ = name
    exec(compile(source, name, 'exec'), mod.__dict__)
    return mod


def generator(reader):
    return module('pe_linker_generator', reader(GENERATOR))


def description(reader, text=None):
    gen = generator(reader)
    return gen, gen.loads(text if text is not None else reader(DESCRIPTION).decode('utf-8'))


def image(reader, variant=BUILD_VARIANT, text=None):
    gen, desc = description(reader, text)
    return gen.Image(desc, variant)


def emitter():
    spec = importlib.util.spec_from_file_location('pe_linker_field_emitter', ROOT / EMITTER)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    mod.HERE, mod.EXP, mod.PREFIX = HERE, EXP, PREFIX
    return mod


def pins(reader):
    for path, expected in json.loads(reader(EXP + 'inputs-sha256.json')).items():
        require(digest(reader(path)) == expected, 'Changed pinned input: ' + path)


def selected(reader, variant=BUILD_VARIANT, text=None):
    """(rows, fields): new chunk rows (name, file offset, VA, bytes, asm) and composed fields (offset, symbol, role, bytes, asm)."""
    img = image(reader, variant, text)
    selection = json.loads(reader(EXP + 'selection.json'))
    regions = {r.name: r for r in img.regions()}
    rows = []
    for name in selection['rows']:
        r = regions[name['region']]
        data, asm = bytearray(r.data), r.asm.decode('ascii')
        if name.get('padding'):
            p = regions[name['padding']]
            require(p.file_offset == r.end, 'Padding does not follow ' + r.name)
            data += p.data
            asm += '    times %d db 0 ; %s\n' % (len(p.data), p.name)
        rows.append((r.name, r.file_offset, r.va, bytes(data), asm.encode('ascii')))
    fields = []
    for item in selection['fields']:
        if item['kind'] == 'import_library':
            for r in img.import_name(item['dll']):
                text_ = item['dll']
                fields.append((r.file_offset, 'import library ' + text_, 'import_name', r.data, "db '%s', 0" % text_))
        elif item['kind'] == 'padding':
            r = regions[item['region']]
            fields.append((r.file_offset, r.name, 'padding', r.data, 'times %d db 0' % len(r.data)))
        elif item['kind'] == 'tls_relocation_block':
            block = img.tls_relocation_block()
            require(len(block.fields) == len(block.lines), 'One NASM line per relocation field')
            for (offset, size, name), line in zip(block.fields, block.lines):
                fields.append((block.file_offset + offset, name, 'tls_relocation',
                               bytes(block.data[offset:offset + size]), line.strip().split(' ; ')[0]))
        else:
            raise ValueError('Unknown selection kind ' + item['kind'])
    fields.sort(key=lambda f: f[0])
    return rows, fields


def new_row(name, file_offset, va, data, asm):
    return dict(source=PREFIX + '%08x.asm' % va, va=va, file_offset=file_offset, size=len(data),
                source_sha256=digest(asm), baseline_sha256=digest(data), instructions=0, reassembled_instructions=0,
                reassembled_bytes=0, opaque_instruction_bytes=0, fallbacks=[], **{TAG: MODULE})


def plan(reader, current):
    """Composed chunk changes, new rows (name, row, asm, bytes) and fields against the manifest without this batch."""
    rows, fields = selected(reader)
    changes = emitter().compose(current, fields, reader)
    added = [(r[0], new_row(*r), r[4], r[3]) for r in rows]
    taken = sorted((c['file_offset'], c['file_offset'] + c['size']) for c in current['chunks'])
    for _, row, _, _ in added:
        lo, hi = row['file_offset'], row['file_offset'] + row['size']
        require(all(hi <= a or b <= lo for a, b in taken), 'New row overlaps an installed chunk: ' + row['source'])
    return changes, added, fields


def prior_manifest(reader, current):
    """The manifest before this batch: its rows removed, composed chunks restored (all checked by hash)."""
    report = json.loads(reader(EXP + 'proof.json'))
    pairs = {pair['new_source']: pair for pair in report['chunks']}
    added = {row['source']: row['row_sha256'] for row in report['rows']}
    result, peeled, removed = [], set(), set()
    for row in current['chunks']:
        if row.get(TAG) == MODULE:
            require(added.get(row['source']) == row_hash(row) and digest(reader(REC + row['source'])) == row['source_sha256'],
                    'Changed linker structure row ' + row['source'])
            removed.add(row['source'])
            continue
        if row['source'] in pairs:
            pair = pairs[row['source']]
            require(row_hash(row) == pair['new_row'] and digest(reader(REC + row['source'])) == row['source_sha256'],
                    'Changed composed linker chunk')
            peeled.add(row['source'])
            row = dict(row, source=pair['old_source'], source_sha256=pair['old_sha256'])
            require(row_hash(row) == pair['old_row'] and digest(reader(REC + row['source'])) == row['source_sha256'],
                    'Changed predecessor of a composed linker chunk')
        result.append(row)
    require(peeled == pairs.keys() and removed == added.keys(), 'Incomplete linker structure overlay')
    return dict(current, chunks=result)
