"""The accepted declared-kind alignment fill in chunks without a `source_strings` route (owner question Q-EXECD-5; no native byte is read).

alignment_fill_install.py writes the Delphi 7 alignment fill between two source-owned items from the kind of the
following item: zero bytes before a `string` item (other source data: literals, pool constants), the code fill
90 / 8B C0 / 8D 40 00 before `code` (an installed procedure) or a `struct` (type information, VMT and class data);
neighbours that are not manifest items are declared per gap and checked against a physical inventory. It does so only
inside chunks with a `source_strings` route. linker-alignment-fill-emitted-20261201 (code -> code) and
linker-alignment-fill-typed-emitted-20261204 (-> type-information record, Q-EXECD-3) write two cases of that rule
through the SHA-pinned editor-type-declarations emitter for the other chunks; this family writes the remaining
declared kinds the same way. witness.py (fresh DCC32) shows each case: zero fill between a procedure's code and its
first pool constant and between pool constants, code fill between a TypeInfo record and a VMT and between the class
name and the first method.

A selected gap [a, b) satisfies, from the manifest alone:
* 1 <= b - a <= 3 and b is a multiple of four (VA);
* prev and next are declared kinds (code / string / struct), not code -> code (linker-alignment-fill-emitted);
* an installed procedure starts at b exactly when next is `code`; no installed routine covers the gap;
* the emitted bytes are zero before `string` and the code fill otherwise (alignment_fill_install.fill_bytes rule).
"""
from bisect import bisect_left
import hashlib
import json

_CACHE = {}

MANIFEST = 'decomp/recovered/project.json'
SELECTION = 'selection.json'
CODE_PADDING = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')
DECLARED = ('code', 'string', 'struct')


def require(test, message):
    if not test:
        raise ValueError(message)


def functions(manifest):
    out = {}
    for layer in (manifest.get('pascal'), *manifest.get('pascal_layers', ())):
        for row in (layer or {}).get('functions', ()):
            out.setdefault(row['va'], []).append(row)
    return out


def fill(size, following):
    return bytes(size) if following == 'string' else CODE_PADDING[size]


def gaps(selection, manifest):
    """Check every selected gap against the manifest; return (file_offset, size, va, symbol, data)."""
    table = functions(manifest)
    starts = sorted(table)
    out = []
    for row in selection:
        va, size, prev, nxt = row['va'], row['size'], row.get('prev'), row.get('next')
        require(type(size) is int and 1 <= size <= 3 and (va + size) % 4 == 0, 'Gap shape at %08X' % va)
        require(prev in DECLARED and nxt in DECLARED and (prev, nxt) != ('code', 'code'),
                'Undeclared neighbours at %08X' % va)
        require((va + size in table) == (nxt == 'code'), 'Following procedure differs from the declaration at %08X' % va)
        i = bisect_left(starts, va + size) - 1
        if i >= 0:
            require(max(r['va'] + r['size'] for r in table[starts[i]]) <= va, 'Gap inside installed code at %08X' % va)
        what = 'zero fill before the %s item' % nxt if nxt == 'string' else 'code fill before the %s item' % nxt
        out.append((row['file_offset'], size, va, 'Delphi %s at %08X' % (what, va + size), fill(size, nxt)))
    return out


def fields(reader, manifest=None):
    """Field tuples for the accepted type-declaration emitter: (file_offset, symbol, role, data, asm)."""
    from pathlib import Path
    here = Path(__file__).resolve().parent
    exp = 'decomp/experiments/%s/' % here.name
    selection = json.loads(reader(exp + SELECTION))
    if manifest is None:
        data = reader(MANIFEST)
        key = hashlib.sha256(data).hexdigest()
        if key not in _CACHE:
            _CACHE.clear()
            _CACHE[key] = json.loads(data)
        manifest = _CACHE[key]
    out = []
    for off, size, va, symbol, data in gaps(selection, manifest):
        out.append((off, symbol, 'declared_alignment_fill', data, 'db ' + ', '.join('0x%02x' % c for c in data)))
    out.sort()
    return out
