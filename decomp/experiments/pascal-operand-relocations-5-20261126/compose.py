"""HIGHLOW words for accepted Pascal operands and source data fields that the three earlier selections predate.

The frozen experiment pascal-operand-relocations-20261124 derives each relocation word
from the typed absolute field of an accepted Pascal link proof. Its selection was frozen
at 33,390 fields. This step applies the same derivation (`generate`, `source_fields`) to
the bodies accepted since, and writes the new words into a copy of the composed .reloc
assembly: each selected word replaces two bytes of an `opaque` read with the expression
`(3 << 12) | ((owner + delta) & 0xfff)`. The original assembly stays untouched for the
earlier proofs; `prior_manifest` restores the chunk row that points at it.
"""
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
MODULE = HERE.name
BASE = f'decomp/experiments/{MODULE}/'
OPS = 'decomp/experiments/pascal-operand-relocations-20261124/'
OLD_ASM = 'relocations-4/composed_relocation_records_4.asm'
NEW_ASM = 'relocations-5/composed_relocation_records_5.asm'
TAG = 'relocations5_proof'
# The second selection (all three of its word lists) is earlier work: none of its words is selected again.
PREVIOUS = 'decomp/experiments/pascal-operand-relocations-2-20261125/'
PREVIOUS3 = 'decomp/experiments/pascal-operand-relocations-3-20261125/'
LINE = re.compile(r'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$')


def require(test, message):
    if not test:
        raise ValueError(message)


def digest(data):
    return sha256(data).hexdigest()


def row_hash(row):
    return digest(json.dumps(row, sort_keys=True, separators=(',', ':')).encode())


def operands():
    spec = importlib.util.spec_from_file_location('_pascal_operand_relocations', ROOT / OPS / 'operands.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def expression(word):
    if word[0] == 'code':
        return f'(3 << 12) | ((0x{word[1]:x} + {word[2]}) & 0xfff)'
    return f'(3 << 12) | (0x{word[1]:x} & 0xfff)'


def compose(old_text, chunk_offset, rows, data_rows=()):
    """Split opaque reads around the selected words; every other line is kept verbatim.

    `rows` are Pascal operand words [output, owner, delta]; `data_rows` are words for
    four-byte address fields of source-owned data, [output, field_va]."""
    words = {output - chunk_offset: ('code', owner, delta) for output, owner, delta in rows}
    for output, field in data_rows:
        require(output - chunk_offset not in words, 'Duplicate relocation word')
        words[output - chunk_offset] = ('data', field)
    used, out = set(), []
    for line in old_text.split('\n'):
        m = LINE.match(line)
        if not m:
            out.append(line)
            continue
        offset, absolute, size = (int(v, 16) for v in m.groups())
        inside = sorted(o for o in words if offset <= o and o + 2 <= offset + size)
        if not inside:
            out.append(line)
            continue
        cursor = offset
        for o in inside:
            if o > cursor:
                out.append(f'opaque {cursor:#x}, {absolute + cursor - offset:#x}, {o - cursor:#x}')
            out.append('    dw ' + expression(words[o]))
            used.add(o)
            cursor = o + 2
        if cursor < offset + size:
            out.append(f'opaque {cursor:#x}, {absolute + cursor - offset:#x}, {offset + size - cursor:#x}')
    require(used == set(words), 'Selected relocation word outside the opaque reads')
    return '\n'.join(out)


def earlier(read):
    """Output offsets owned by the 2026-11-24 and the second selections."""
    words = {row[0] for row in json.loads(read(OPS + 'selection.json'))}
    for name in ('selection.json', 'data-selection.json', 'c-selection.json'):
        words |= {row[0] for row in json.loads(read(PREVIOUS + name))}
    for name in ('selection.json', 'data-selection.json'):
        words |= {row[0] for row in json.loads(read(PREVIOUS3 + name))}
    for name in ('selection.json', 'data-selection.json'):
        words |= {row[0] for row in json.loads(read('decomp/experiments/pascal-operand-relocations-4-20261126/' + name))}
    return words
