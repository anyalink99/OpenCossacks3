"""The literal-pool tail rule of the Delphi 7 linker and the per-gap evidence (no native byte is read here).

Delphi 7 emits a routine, then the read-only literals the routine reads (its literal pool: AnsiString
objects, float and byte constants), then zero bytes up to the next four-byte procedure start. After code
the fill is 90 / 8B C0 / 8D 40 00 (alignment_fill_install.py); after the pool it is zero. witness.py
compiles a fixture with the pinned DCC32 that shows the zero tail for 1, 2 and 3 bytes.

A selected gap [a, b) satisfies, from the manifest alone:
* 1 <= b - a <= 3 and b is a multiple of four (VA);
* an installed Pascal routine N starts at b (the following procedure);
* the installed routine B immediately before a (the greatest installed start below a) has a link-proof
  patch whose native target lies inside the declared preceding literal [prev, a), with prev >= end of B,
  and at the same distance from the routine start as in the round DLL (native_target - B.va ==
  compiled_target - compiled_va): the round compile laid out the same pool after the same body;
* the emitted bytes are bytes(b - a), from the rule.
verify.py --inventory additionally checks that [prev, a) is exactly one source-owned item.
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


def patch_evidence(rows, offset, prev, end):
    for row in rows:
        proof = row.get('link_proof') or {}
        if isinstance(proof, str):
            proof = json.loads(proof)
        for patch in proof.get('patches', ()):
            if patch.get('offset') != offset or patch.get('relative'):
                continue
            target = patch.get('native_target')
            if (type(target) is int and prev <= target < end
                    and target - row['va'] == patch.get('compiled_target', -1) - proof.get('compiled_va', -2)
                    and row['va'] + row['size'] <= prev):
                return True
    return False


def gaps(selection, manifest):
    """Check every selected gap against the manifest; return (file_offset, size, va, symbol)."""
    table = functions(manifest)
    starts = sorted(table)
    sections = [s for s in manifest['sections'] if s.get('name') == 'CODE'] or manifest['sections']
    out = []
    for row in selection:
        va, size, body, offset, prev = row['va'], row['size'], row['body'], row['patch_offset'], row['prev']
        require(type(size) is int and 1 <= size <= 3 and (va + size) % 4 == 0, 'Gap shape at %08X' % va)
        require(va + size in table, 'No installed procedure after %08X' % va)
        i = bisect_left(starts, va) - 1
        require(i >= 0 and starts[i] == body, 'Reader is not the routine immediately before %08X' % va)
        require(body < prev < va, 'Declared literal outside the pool at %08X' % va)
        require(patch_evidence(table[body], offset, prev, va), 'No pool binding of %08X for %08X' % (body, va))
        names = sorted({r.get('name', '') for r in table[va + size]})
        out.append((row['file_offset'], size, va,
                    'Delphi literal-pool tail fill after the pool of %08X before %s' % (body, names[0])))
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
        data = bytes(size)
        out.append((off, symbol, 'pool_tail_zero', data, 'db ' + ', '.join(['0x00'] * size)))
    out.sort()
    return out
