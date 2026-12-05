"""WideString initialized variables (owner decision Q-EXECB-4, 2026-12-03: DATA7 Q2 extended to WideString; the
compiled-wide-literal-pools-20261203 route, numbered copy): the CODE bytes DCC32 emits for an initialized WideString
variable, from one fresh compile of the declaring layer.

The declaring layer is the installed source revision game-template-bodies-WideDelimiters-20261205, two units each with
one `WordDelimiters: WideString = '...'` (OSWSpaceText 0x8F613C; GB00847E88 = IDR _Unit354, 0x8FA7EC). DCC32 puts into
each unit's CODE module the WideString literal (length dword, UTF-16 text, NUL word, fill) at the declaration point,
directly before the following routine (installed from the revision), and the InitWideStrings table (count 1, then the
pair (variable address, literal address)) that the unit initialization (installed from the revision) passes to
System.@InitWideStrings: with explicit initialization/finalization sections (OSWSpaceText) directly before the
finalization, without (GB00847E88) between the finalization and its fill and the initialization.

Pieces (values from the fresh compile only; native bytes only compared):
* literal: [literal - 4, following routine) in each image (the record and its fill); the compiled and native
  distances to the following routine must be equal and the record bytes identical;
* table (explicit sections): [table, table + 12) = [table, finalization) in both images; value = count 1, the native
  variable (the finalization's pinned @WStrClr operand and the initialization's d7-initwidestrings-v1 record), the
  native literal (native piece start + 4, the record's own address in the native table);
* table (no sections): [finalization end, initialization) = fill + table in both images; value = the compiled fill
  bytes + the table as above.
Every address and structure is taken from the build's fresh compile (build.run(): the revision's full Pascal/MAP/CFG/
link proof); the installed rows' compiled addresses must equal the fresh compile's.
"""
import importlib.util
import json
import struct
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REV = HERE.parent / 'game-template-bodies-WideDelimiters-20261205'
MODULE = 'game-template-bodies-WideDelimiters-20261205'
# unit, the routine after the literal, finalization, initialization, explicit initialization/finalization sections
UNITS = [('OSWSpaceText', 0x53F3DC, 0x5413BC, 0x5413FC, True),
         ('GB00847E88', 0x847E88, 0x84852C, 0x848574, False)]


def load_build():
    spec = importlib.util.spec_from_file_location('_wide_delimiters_build', REV / 'build.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def installed_rows(manifest):
    layer, = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    rows = {r['va']: r for r in layer['functions']}
    assert {v for u in UNITS for v in u[1:4]} <= set(rows), 'The WideDelimiters revision is not installed'
    return layer, rows


def dword(data, at=0):
    return struct.unpack_from('<I', data, at)[0]


def pieces(manifest):
    """[(native va, symbol, role, compiled va, value bytes)] and the fresh compile's witnesses."""
    build = load_build()
    layer, installed = installed_rows(manifest)
    report, n = build.run()
    from address_link import load_pe
    archive = json.loads((ROOT / '.local/game-template-bodies-WideDelimiters/last.json').read_bytes())['archive']
    c = load_pe((Path(archive) / build.UNIT / 'build' / build.IMAGE).read_bytes())
    image = build.image_bytes
    rows = {q['va']: q for q in report['functions']}
    assert all(q['status'] == 'full_pascal_exact' for q in rows.values())
    for va, q in rows.items():
        assert q['compiled_va'] == installed[va]['link_proof']['compiled_va'], 'Different compiled layout'
    # the initialization's `mov eax, offset table` operand, bound by d7-initwidestrings-v1 (compiled -> native table)
    iws = {r['row']: r for r in report['rules2_bindings'] if r['binding_profile'] == 'd7-initwidestrings-v1'}
    out, info = [], []
    for unit, after, fin, init, explicit in UNITS:
        ctable, ntable = iws[init]['compiled_va'], iws[init]['native_va']
        count, cvar, clit = struct.unpack('<III', image(c, ctable, 12))
        assert count == 1
        # the finalization releases the same variable: its pinned @WStrClr operand gives the native variable
        fin_targets = {p['compiled_target']: p['native_target'] for p in rows[fin]['patches']}
        nvar = fin_targets[cvar]
        # literal record + fill up to the following routine: the native literal at the compiled distance
        cafter, nafter = rows[after]['compiled_va'], after
        clo = clit - 4
        nlo = nafter - (cafter - clo)
        nlit = nlo + 4
        assert 0 < cafter - clo <= 4 + 8192 + 2 + 3, 'Literal placement ' + unit
        literal = image(c, clo, cafter - clo)
        size = dword(literal)
        assert literal[4 + size:6 + size] == b'\0\0' and 6 + size <= len(literal) < 6 + size + 4
        out.append((nlo, unit + '.WordDelimiters.literal', 'wide_literal_pool', clo, literal))
        table = struct.pack('<III', 1, nvar, nlit)
        cfin, cinit = rows[fin]['compiled_va'], rows[init]['compiled_va']
        if explicit:
            assert ctable + 12 == cfin and ntable + 12 == fin, 'Table placement ' + unit
            out.append((ntable, unit + '.WordDelimiters.init_table', 'wide_init_table', ctable, table))
        else:
            cend, nend = cfin + rows[fin]['size'], fin + rows[fin]['size']
            assert ctable - cend == ntable - nend and 0 <= ctable - cend < 4, 'Fill ' + unit
            assert ctable + 12 == cinit and ntable + 12 == init, 'Table placement ' + unit
            fill = image(c, cend, ctable - cend)
            out.append((nend, unit + '.WordDelimiters.init_table', 'wide_init_table', cend, fill + table))
        info.append(dict(unit=unit, compiled_table=ctable, native_table=ntable, native_variable=nvar, native_literal=nlit))
    return out, dict(layer=layer['module'], units=info)
