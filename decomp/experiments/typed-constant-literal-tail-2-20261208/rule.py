"""Zero tail after a typed-constant literal, version 2 (wave 14 POOL17, COORDINATOR 2026-12-08; no native byte is read here).

Version 2 of typed-constant-literal-tail-20261204 (Q-EXECD-4). Version 1's gaps (`next_kind` "procedure") are checked
exactly as before. Version 2 adds gaps that end at a VMT (`next_kind` "vmt": witness.py measures zero bytes between a
typed AnsiString constant's literal and the VMT that follows it): shape as version 1 (1-3 bytes, four-byte aligned
end), outside installed code, and no installed procedure starts at the end. The new preceding kinds (record-array
string member, typed AnsiString constant, typed-constant PChar field) and the VMT itself are checked against a
physical inventory by verify.py --inventory (kinds.py), as version 1's preceding item is.

Version 1 text:
Zero tail after a unit's typed-constant literal block before its next procedure (owner question Q-EXECD-4, 2026-12-04).

Delphi 7 emits the AnsiString literals of a unit's typed constants (`const T: array[..] of AnsiString = (...)`) as one
block in CODE after the unit's type information / VMTs and before the unit's procedures. witness.py compiles a
fixture with the pinned DCC32: after the block's last literal object the bytes up to the next procedure are zero
(0-3 bytes), not the code fill that the shared alignment_fill_install.py prescribes before a procedure; the literals
are not read by the preceding body, so literal-pool-zero-fill does not apply either. The gaps are emitted here
through the SHA-pinned editor-type-declarations emitter, as typed-constant-literal-fill-20261204 (Q-EXECD-2) does for
the block start.

A selected gap [a, b) satisfies, from the manifest alone:
* 1 <= b - a <= 3 and b is a multiple of four (VA);
* an installed Pascal procedure starts at b and no installed routine covers the gap;
* the emitted bytes are zero.
verify.py --inventory checks the declared neighbours against a physical inventory: the preceding item is the
terminator of a typed-constant literal (`Table_<cell>[k].terminator`, editor-typed-ansistrings-20261128) closing a
native AnsiString object at a, and the installed procedure starts at b.
"""
from bisect import bisect_left
import hashlib
import json

_CACHE = {}

MANIFEST = 'decomp/recovered/project.json'
SELECTION = 'selection.json'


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
        kind = row.get('next_kind')
        require(kind in ('procedure', 'vmt'), 'Unknown following kind at %08X' % va)
        require(type(size) is int and 1 <= size <= 3 and (va + size) % 4 == 0, 'Gap shape at %08X' % va)
        if kind == 'procedure':
            require(va + size in table, 'No installed procedure starts after %08X' % va)
        else:
            require(va + size not in table, 'An installed procedure starts after the VMT gap %08X' % va)
        i = bisect_left(starts, va + size) - 1
        if i >= 0:
            require(max(r['va'] + r['size'] for r in table[starts[i]]) <= va, 'Gap inside installed code at %08X' % va)
        what = 'the procedure' if kind == 'procedure' else 'the VMT'
        out.append((row['file_offset'], size, va,
                    'Delphi zero fill after the typed-constant literal block before %s at %08X' % (what, va + size),
                    bytes(size)))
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
        out.append((off, symbol, 'typed_constant_block_zero_tail', data, 'db ' + ', '.join('0x%02x' % c for c in data)))
    out.sort()
    return out
