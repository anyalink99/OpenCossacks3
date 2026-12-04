"""pack v3: tools/d7_lifter/pack_v2.py (SHA-pinned, itself executing the SHA-pinned pack.py v1) plus ABSORB=1, the
source absorption v1 round (wave 13, owner decision Q-EXECC-1 of 2026-12-04), and the round build of
d7-rtl-except-handler-v2 rows (wave 13, owner decision Q-EXECC-2).

    ABSORB=1 python tools/d7_lifter/pack_v3.py FINAL.json ROUND BASE_ROUND README.md [GENERATOR.py ...]   (as pack.py)

ABSORB=1: a row of the fresh proof of a whole routine contains accepted recovered_pascal rows that were pieces of it
(rounds 151/168/179: a case branch, an asm label), each wholly inside the row's extent, starting after its entry, with no
indexed bytes (tools/recovery_source_absorption.py). pack lists them per row (`absorbs` in selection.json) and records the
old rows exactly as installed, with their layer position, in absorbs.json (a frozen input of the round). The generated
verify.py:

- skips exactly these rows in the interval-ownership check against the other layers, admits their accepted ledger entries
  only wholly inside this round's rows (before the install), and admits their proof.json as a proof source of this
  round's entries (after the ledger fold);
- declares ``source_absorption`` on the round's layer; at install checks each declared row against its layer position,
  checks that its baseline hash is the SHA-256 of the same slice of the fresh native body (``check_slice``), drops the rows
  from their layers (layers stay in place) and requires recovery_source_absorption.retirements to find exactly them;
- in check mode requires the rows to be gone from their layers and repeats the slice check.

Any partial overlap with an installed row, an absorbed row of a non-recovered_pascal or the base layer, or an absorbed
row with indexed bytes is refused at pack time. ABSORB with REVISION, EXTEND or DCU_RETIRE is refused (separate rounds).
Without ABSORB=1 a round packs byte for byte as with v2. The ledger fold is tools/recovery.py's, the transition check
tools/recovery_preflight.py's; finalize.sh claims only the bytes around the absorbed intervals (absorbs.json present).

d7-rtl-except-handler-v2 (decomp/toolchain/c3/d7_rtl_except_handler_v2.py): v1 selects the RTL exception-dispatcher
build edits by tools/d7_lifter/rules_wave.RTLX_PROFILES (v1 only), so a round of v2 rows gets them here: RTLX_EDITS on
the rules-wave build (as patch_build(rtlx=True) applies them), then rules_wave.patch_rtlx2 (v2 imported and registered,
the branch runs the row's module). A round without v2 rows packs as before.
Tests: tools/d7_lifter/test_pack_absorb.py.
"""
import hashlib
from pathlib import Path
import types

V2 = Path(__file__).resolve().with_name('pack_v2.py')
V2_SHA256 = '2045f6e54141c9669fcd5c96e714f8c674eab0bfdb201c11b22231bd11b5c919'
VERSION = 3

ANCHOR = "print(count, size, len(targets))\n"
RTLX2 = r'''if _profiles & set(rules_wave.RTLX2_PROFILES):
    # d7-rtl-except-handler-v2 (wave 13, owner decision Q-EXECC-2): v1's RTL exception-dispatcher build edits, then v2's
    if not _RULES:
        raise SystemExit('pack: d7-rtl-except-handler-v2 rows need the rules wave')
    for old_, new_ in rules_wave.RTLX_EDITS:
        if b.count(old_) != 1:
            raise SystemExit('pack: rules-wave build.py has no single ' + repr(old_.strip()[:60]))
        b = b.replace(old_, new_)
    b = rules_wave.patch_rtlx2(b)
    (E / 'build.py').write_text(b, encoding='utf-8', newline='\n')
    print('pack v3: RTL exception dispatchers v2 (wave 13)')
'''
ABSORB = r'''if os.environ.get('ABSORB') == '1':
    if any(os.environ.get(k_) == '1' for k_ in ('REVISION', 'DCU_RETIRE', 'EXTEND')):
        raise SystemExit('pack: ABSORB, EXTEND, REVISION and DCU_RETIRE are separate rounds')
    # source absorption v1 (tools/recovery_source_absorption.py, wave 13): every accepted row wholly inside a row of this
    # round (and starting after its entry) is absorbed; the old rows are recorded exactly as installed (absorbs.json)
    project = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    absorbs = []
    for item in sel:
        lo, hi = item['va'], item['va'] + item['size']
        mine = []
        for layer in [project['pascal'], *project['pascal_layers']]:
            for pos, row in enumerate(layer.get('functions', [])):
                if not (row['va'] < hi and lo < row['va'] + row['size']):
                    continue
                if not (lo < row['va'] and row['va'] + row['size'] <= hi) or layer is project['pascal'] \
                        or layer.get('origin') != 'recovered_pascal' or row.get('indexed_bytes') != 0:
                    raise SystemExit(f'pack: {lo:08X} overlaps {row["va"]:08X} of {layer.get("module")}, which it cannot absorb')
                mine.append(dict(module=layer['module'], va=row['va'], position=pos, row=row))
        if mine:
            item['absorbs'] = [dict(module=x['module'], va=x['va']) for x in mine]
            absorbs += mine
    if not absorbs:
        raise SystemExit('pack: ABSORB=1 but no row contains an accepted row')
    (E / 'selection.json').write_bytes(enc(sel))
    (E / 'absorbs.json').write_bytes(enc(dict(schema=1, rule='source_absorption', absorbs=absorbs)))

    def one(text, old, new):
        if text.count(old) != 1:
            raise SystemExit('pack: base verify.py has no single ' + repr(old.strip()[:60]))
        return text.replace(old, new)
    v = one(v, "PROOF = '",
            "ABSORBS = build.read('absorbs.json')['absorbs']  # source absorption v1 (wave 13)\n"
            "ABSORBED = {(x['module'], x['va']) for x in ABSORBS}\n"
            "OLDS = {f'decomp/experiments/{x[\"module\"]}/proof.json' for x in ABSORBS}\n"
            "sys.path.insert(0, str(ROOT / 'tools'))\n"
            "import recovery_source_absorption as ABS\n"
            "PROOF = '")
    v = one(v, "            for q in layer.get('functions', []):\n                assert not overlaps(",
            "            for q in layer.get('functions', []):\n"
            "                if layer.get('origin') == 'recovered_pascal' and (layer.get('module'), q['va']) in ABSORBED:\n"
            "                    continue  # an accepted row this round absorbs (dropped from its layer at install)\n"
            "                assert not overlaps(")
    v = one(v, "        if q['va'] in vas:\n            assert all(s == PROOF",
            "        if q['va'] in {va for _, va in ABSORBED}:\n"
            "            assert all(any(a < lo and hi <= b for a, b in spans) for lo, hi in q['ranges']) and not q['indexed_ranges'], hex(q['va'])\n"
            "        elif q['va'] in vas:\n            assert all(s in OLDS or s == PROOF")
    v = one(v, "    layer.pop('unit_directories', None)\n",
            "    layer.pop('unit_directories', None)\n"
            "    layer['source_absorption'] = dict(schema=1, absorbs=ABSORBS)\n")
    v = one(v, "        assert not old\n        m['pascal_layers'].append(layer)\n",
            "        assert not old\n"
            "        before = copy.deepcopy(m)\n"
            "        natives = {q['va']: bytes.fromhex(q['native']) for q in report['functions']}\n"
            "        hosts = {x['va']: [q for q in functions if q['va'] < x['va'] and x['va'] + x['row']['size'] <= q['va'] + q['size']] for x in ABSORBS}\n"
            "        for x in ABSORBS:\n"
            "            target = [q for q in m['pascal_layers'] if q.get('module') == x['module']]\n"
            "            assert len(target) == 1 and target[0]['functions'][x['position']] == x['row'] and len(hosts[x['va']]) == 1, hex(x['va'])\n"
            "            ABS.check_slice(x['row'], hosts[x['va']][0], natives[hosts[x['va']][0]['va']])\n"
            "        for x in sorted(ABSORBS, key=lambda e: -e['position']):\n"
            "            target, = [q for q in m['pascal_layers'] if q.get('module') == x['module']]\n"
            "            del target['functions'][x['position']]\n"
            "        m['pascal_layers'].append(layer)\n"
            "        assert set(ABS.retirements(before, json.loads(ENC(m)))) == {x['va'] for x in ABSORBS}\n")
    v = one(v, "    else:\n        assert old == [json.loads(ENC(layer))]\n",
            "    else:\n"
            "        assert not any((q.get('module'), r['va']) in ABSORBED for q in m['pascal_layers'] for r in q.get('functions', []) if q.get('module') != build.MODULE)\n"
            "        natives = {q['va']: bytes.fromhex(q['native']) for q in report['functions']}\n"
            "        for x in ABSORBS:\n"
            "            host, = [q for q in functions if q['va'] < x['va'] and x['va'] + x['row']['size'] <= q['va'] + q['size']]\n"
            "            ABS.check_slice(x['row'], host, natives[host['va']])\n"
            "        assert old == [json.loads(ENC(layer))]\n")
    (E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
    print('pack: source absorption of', len(absorbs), 'accepted rows into', sum(1 for s_ in sel if s_.get('absorbs')), 'bodies')
'''


def load_v2():
    """pack_v2.py executed from its verified bytes as a module (refuses a changed v2)."""
    raw = V2.read_bytes()
    if hashlib.sha256(raw).hexdigest() != V2_SHA256:
        raise SystemExit('pack v3: pinned pack_v2.py changed')
    module = types.ModuleType('_pack_v2_for_v3')
    module.__file__ = str(V2)
    exec(compile(raw, str(V2), 'exec'), module.__dict__)
    return module


def source():
    """The v1 text with the v2 edits (pack_v2.source, which checks v1's pin) and the ABSORB branch before the last line."""
    text = load_v2().source()
    if text.count(ANCHOR) != 1 or not text.endswith(ANCHOR):
        raise SystemExit('pack v3: pack.py (v1) does not end with its single summary line')
    return text[:-len(ANCHOR)] + RTLX2 + ABSORB + ANCHOR


def main():
    code = compile(source(), str(V2.with_name('pack.py')) + ' [v3]', 'exec')
    exec(code, {'__name__': '__main__', '__file__': str(V2.with_name('pack.py')), '__builtins__': __builtins__})


if __name__ == '__main__':
    main()
