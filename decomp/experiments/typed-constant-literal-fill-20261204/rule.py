"""Code fill before a unit's typed-constant literal block (owner decision Q-EXECD-2, 2026-12-04; no native byte is read here).

Delphi 7 emits the AnsiString literals of a unit's typed constants (`const T: array[..] of AnsiString = (...)`) as one
block in CODE after the unit's type information / VMTs. witness.py compiles a fixture with the pinned DCC32: the block
start is aligned like a procedure, i.e. the gap between the preceding type-information record or VMT and the first
literal object is the Delphi code fill 90 / 8B C0 / 8D 40 00; inside the block the literals are zero-padded (owned by
the earlier zero-fill families). The shared alignment_fill_install.py prescribes zero before every string item, so
these gaps are emitted here through the SHA-pinned editor-type-declarations emitter (as literal-pool-zero-fill does).

A selected gap [a, b) satisfies, from the manifest alone:
* 1 <= b - a <= 3 and b is a multiple of four (VA);
* no installed Pascal routine starts at b and none ends at or after a while starting before b (the gap lies outside code);
* the emitted bytes are the code fill of its length.
verify.py --inventory checks the declared neighbours against a physical inventory: the following item is the
refcount field of a typed-constant literal (`Table_<cell>[k].references`, editor-typed-ansistrings-20261128) opening
a native AnsiString object at b, and the preceding item is type information / VMT / PropInfo data (kinds.py).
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
        require(va + size not in table, 'An installed procedure starts after %08X' % va)
        i = bisect_left(starts, va + size) - 1
        if i >= 0:
            require(max(r['va'] + r['size'] for r in table[starts[i]]) <= va, 'Gap inside installed code at %08X' % va)
        out.append((row['file_offset'], size, va,
                    'Delphi code fill before the typed-constant literal block at %08X' % (va + size), CODE_PADDING[size]))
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
        out.append((off, symbol, 'typed_constant_block_code_fill', data, 'db ' + ', '.join('0x%02x' % c for c in data)))
    out.sort()
    return out
