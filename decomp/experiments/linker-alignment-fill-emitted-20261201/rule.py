"""The Delphi 7 code fill between two installed routines, checked from the manifest alone (no native byte is read).

Delphi 7 starts every procedure on a four-byte boundary; between the RET of a routine without a literal pool
and the next procedure the linker writes 90 / 8B C0 / 8D 40 00 (witness.py, alignment_fill_install.py). The
alignment installer emits that rule only inside chunks with a `source_strings` route; the chunks rewritten by
the type-emitter families (compiled_literal_operands_30/, compiled_typeinfo_tails_30/, ...) carry none, so their
gaps stayed native. This family emits the same rule through the accepted type-declaration emitter, which writes
`db` lines into those chunks.

A selected gap [a, b) satisfies, from the manifest alone:
* 1 <= b - a <= 3 and b is a multiple of four (VA);
* an installed Pascal routine starts at b;
* an installed Pascal routine ends at a (va + size == a): the gap follows code, not a pool;
* the emitted bytes are the code fill of that length, from the rule.
verify.py --inventory additionally checks both neighbours in a physical inventory of the installed tree.
"""
import hashlib
import json

_CACHE = {}

MANIFEST = 'decomp/recovered/project.json'
SELECTION = 'selection.json'
CODE_FILL = {1: b'\x90', 2: b'\x8b\xc0', 3: b'\x8d\x40\x00'}


def require(test, message):
    if not test:
        raise ValueError(message)


def functions(manifest):
    out = {}
    for layer in (manifest.get('pascal'), *manifest.get('pascal_layers', ())):
        for row in (layer or {}).get('functions', ()):
            out.setdefault(row['va'], []).append(row)
    return out


def ends(table):
    return {row['va'] + row['size'] for rows in table.values() for row in rows}


def gaps(selection, manifest):
    """Check every selected gap against the manifest; return (file_offset, size, va, symbol)."""
    table = functions(manifest)
    stops = ends(table)
    out = []
    for row in selection:
        va, size = row['va'], row['size']
        require(type(size) is int and 1 <= size <= 3 and (va + size) % 4 == 0, 'Gap shape at %08X' % va)
        require(va + size in table and row['next'] == va + size, 'No installed procedure after %08X' % va)
        require(va in stops and row['prev'] == va, 'No installed procedure ending at %08X' % va)
        names = sorted({r.get('name', '') for r in table[va + size]})
        out.append((row['file_offset'], size, va, 'Delphi code fill between installed routines before %s' % names[0]))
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
    for off, size, va, symbol in gaps(selection, manifest):
        data = CODE_FILL[size]
        out.append((off, symbol, 'code_fill', data, 'db ' + ', '.join('%#04x' % b for b in data)))
    out.sort()
    return out
