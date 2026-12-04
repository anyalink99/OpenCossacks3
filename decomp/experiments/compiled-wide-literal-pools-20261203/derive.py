"""WideString typed constants (owner decision Q-EXECB-4, 2026-12-03: DATA7 Q2 extended to WideString): the CODE
bytes DCC32 emits for an initialized WideString array, from one fresh compile of the declaring layer.

For `ButtonNames: array[TMsgDlgBtn] of WideString = (...)` in TntDialogs (no init section), DCC32 puts into the unit's
CODE module: the WideString literals (length dword, UTF-16 text, NUL word, dword fill) before the finalizer, and the
InitWideStrings table (count, then 11 x (variable address, literal address)) before the initializer. The declaring
layer is the installed source revision tnt-dialogs-lifecycle-20261203 (its initializer/finalizer rows are installed
with link proofs; its build.witness derives the structure in both images).

Pieces (values from the fresh compile only; native bytes only compared):
* literals: [first literal - 4, finalizer) in each image, the union of the 11 literals (+ fill), with each native
  literal at the same distance from the piece start as the compiled one; value = compiled bytes;
* table entries: [table + 4, table + 4 + 88) (the count dword is owned already); value = for entry i the native
  variable address (installed finalizer's array operand + compiled offset of the entry's variable in the array) and
  the native literal address (literal piece start + compiled offset of the entry's literal in the literal piece).
"""
import importlib.util
import json
import struct
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REV = HERE.parent / 'tnt-dialogs-lifecycle-20261203'
MODULE = 'tnt-dialogs-lifecycle-20261203'
INIT, FIN = 0x8DFDA0, 0x8DFCFC


def load_build():
    spec = importlib.util.spec_from_file_location('_tnt_dialogs_lifecycle_build', REV / 'build.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def installed_rows(manifest):
    layer, = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    rows = {r['va']: r for r in layer['functions']}
    assert set(rows) == {INIT, FIN}, 'The TntDialogs lifecycle revision is not installed'
    return layer, rows


def pieces(manifest):
    """[(native va, symbol, role, compiled va, value bytes)] and the fresh compile's witnesses."""
    build = load_build()
    layer, rows = installed_rows(manifest)
    report, c, n, index, names, bindings, out, cfg = build.run()
    assert all(q['status'] == 'MATCH' for q in report['functions'])
    for q in report['functions']:
        assert q['compiled_va'] == rows[q['va']]['link_proof']['compiled_va'], 'Different compiled layout'
    cw, nw = report['lifecycle']['compiled'], report['lifecycle']['native']
    fin_patch = {p['offset']: p for p in rows[FIN]['link_proof']['patches']}[26]
    assert fin_patch['compiled_target'] == cw['array'] and fin_patch['native_target'] == nw['array']
    cfin, nfin = report['lifecycle']['compiled_pair'][1], FIN
    clo = min(a for a, _ in cw['literals']) - 4
    nlo = min(a for a, _ in nw['literals']) - 4
    assert cfin - clo == nfin - nlo
    for (ca, cl), (na, nl) in zip(cw['literals'], nw['literals']):
        assert ca - clo == na - nlo and cl == nl
    image = lambda pe, at, size: build.image_bytes(pe, at, size)
    literal_value = image(c, clo, cfin - clo)
    table_value = b''
    for i in range(11):
        cdst, csrc = struct.unpack('<II', image(c, cw['table'] + 4 + 8 * i, 8))
        assert 0 <= cdst - cw['array'] < 44 and (cdst - cw['array']) % 4 == 0
        assert 0 <= csrc - 4 - clo < len(literal_value)
        table_value += struct.pack('<II', nw['array'] + cdst - cw['array'], nlo + csrc - clo)
    out_rows = [(nlo, 'TntDialogs.ButtonNames.literals', 'wide_literal_pool', clo, literal_value),
                (nw['table'] + 4, 'TntDialogs.ButtonNames.init_table', 'wide_init_table', cw['table'] + 4, table_value)]
    return out_rows, dict(layer=layer['module'], compiled_table=cw['table'], native_table=nw['table'], native_array=nw['array'])
