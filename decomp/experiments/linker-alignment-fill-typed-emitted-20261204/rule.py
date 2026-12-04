"""Code fill before a type-information record in a chunk without a `source_strings` route (no native byte is read).

The typed alignment-fill rule (linker-alignment-fill-typed-3..7, witness.py: a fresh DCC32 compile shows the code
fill 90 / 8B C0 / 8D 40 00 before every type-information record) is emitted by the shared alignment_fill_install.py
only inside chunks with a `source_strings` route. The chunks rewritten by the type-emitter families
(compiled_typeinfo_tails_*, class_metadata_witness_*, ...) carry none, so their gaps stayed native. As
linker-alignment-fill-emitted-20261201 does for the code->code rule, this family emits the typed rule through the
SHA-pinned editor-type-declarations emitter (owner question Q-EXECD-3 = Q-EXECA-2).

A selected gap [a, b) satisfies, from the manifest alone:
* 1 <= b - a <= 3 and b is a multiple of four (VA);
* no installed Pascal routine starts at b or covers the gap;
* the emitted bytes are the code fill of that length.
verify.py --inventory checks the declared neighbours against a physical inventory: the following item opens a
type-information record of a typed producer (typed.record_start), the preceding item has the declared kind.
"""
from bisect import bisect_left
import hashlib
import json

_CACHE = {}

MANIFEST = 'decomp/recovered/project.json'
SELECTION = 'selection.json'
CODE_PADDING = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')


def require(test, message):
    if not test:
        raise ValueError(message)


def functions(manifest):
    out = {}
    for layer in (manifest.get('pascal'), *manifest.get('pascal_layers', ())):
        for row in (layer or {}).get('functions', ()):
            out.setdefault(row['va'], []).append(row)
    return out


def gaps(selection, manifest):
    """Check every selected gap against the manifest; return (file_offset, size, va, symbol, data)."""
    table = functions(manifest)
    starts = sorted(table)
    out = []
    for row in selection:
        va, size = row['va'], row['size']
        require(type(size) is int and 1 <= size <= 3 and (va + size) % 4 == 0, 'Gap shape at %08X' % va)
        require(row.get('next') == 'struct' and row.get('prev') in ('code', 'string', 'struct'),
                'Undeclared neighbours at %08X' % va)
        require(va + size not in table, 'An installed procedure starts after %08X' % va)
        i = bisect_left(starts, va + size) - 1
        if i >= 0:
            require(max(r['va'] + r['size'] for r in table[starts[i]]) <= va, 'Gap inside installed code at %08X' % va)
        out.append((row['file_offset'], size, va,
                    'Delphi code fill before the type-information record at %08X' % (va + size), CODE_PADDING[size]))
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
        out.append((off, symbol, 'typed_record_code_fill', data, 'db ' + ', '.join('0x%02x' % c for c in data)))
    out.sort()
    return out
