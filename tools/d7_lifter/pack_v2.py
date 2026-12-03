"""pack v2: tools/d7_lifter/pack.py (v1, SHA-pinned, executed from its verified bytes) whose DCU_RETIRE=1 round may
retire the last rows of a stock DCU layer (owner decision 2026-12-03, Q2: retire 00420784, the last row of
pascal-stock-rtl).

    python tools/d7_lifter/pack_v2.py FINAL.json ROUND BASE_ROUND README.md [GENERATOR.py ...]   (as pack.py)

Version 1 refuses such a round ("would empty stock layer"). Version 2 changes only that case:

- the rows are checked exactly as v1 checks every DCU_RETIRE row (one installed stock_dcu row at the identical
  interval, same size and routine); a row of any other layer (recovered_pascal, generated, C) is refused as in v1;
- the emptied stock layer is not removed from the manifest: it keeps its slot in ``pascal_layers`` with no rows and
  every other field unchanged, as the manifest already holds empty layers (0005-0007). The slot position is what the
  ledger's ``recovered/project.json:set<N>`` labels, the ``NNNN-`` manifest part names, the source revision history and
  views (parent prefix) and the frozen variants-dcu-slots-20261122 verifier (exactly one pascal-stock-rtl layer) refer
  to; removing it would renumber every later layer. The transition check stays v1's: preflight and the routes run
  tools/recovery_dcu_retirement_v2.normalize_previous, whose exchange already accepts a retained layer without rows
  and requires each retired row's replacement to prove its interval (VA, size, file offset, native hash, routine,
  link proof replaying to that hash); a layer removed from the list fails its prefix check;
- the generated verify.py gets ``EMPTIES`` (the stock layers the round empties) and three assertions: at install the
  stock DCU layers keep their slots and exactly EMPTIES are left without rows; in check mode each emptied layer is
  still present once, without rows.

A round that leaves rows in every stock layer it touches packs byte for byte as with v1. Every other step (probe
profile checks, units, build/verify from the base round, toolchain, rules wave, index merge/split) is v1's code.
Tests: tools/d7_lifter/test_pack_v2.py.
"""
import hashlib
from pathlib import Path

V1 = Path(__file__).resolve().with_name('pack.py')
V1_SHA256 = 'd5070b31e91807141dcb20da2fcd4e4831b25daf67b97332d23854e3c8097586'
VERSION = 2

# (v1 text, v2 text): each v1 text occurs exactly once in pack.py
EDITS = (
    ("    import recovery_dcu_retirement_v2 as _dcu\n",
     "    import recovery_dcu_retirement_v2 as _dcu\n"
     "    _EMPTIES = set()  # pack v2: stock DCU layers whose every row this round retires\n"),
    (r"""        if all(r['va'] in {s['va'] for s in sel} for r in layer['functions']):
            raise SystemExit(f'pack: retiring {item["va"]:08X} would empty stock layer {layer.get("source_directory")}')
""",
     r"""        if all(r['va'] in {s['va'] for s in sel} for r in layer['functions']):
            # pack v2 (owner decision 2026-12-03, Q2): the round retires every row of this stock DCU layer; the layer
            # keeps its manifest slot without rows (verify.py checks it), it is never removed from pascal_layers
            _EMPTIES.add(layer['source_directory'])
"""),
    (r"""    (E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
    print('pack: stock DCU retirement of', len(sel), 'rows')
""",
     r"""    if _EMPTIES:
        # pack v2: the emptied stock DCU layers keep their slots (ledger set<N> labels, manifest part names and the
        # revision history refer to positions); exactly these are left without rows, each row exchanged for its proof
        v = one(v, "PROOF = '",
                "EMPTIES = {" + ', '.join(repr(k) for k in sorted(_EMPTIES)) + "}  # pack v2 (owner decision 2026-12-03): "
                "stock DCU layers this round empties; each keeps its manifest slot without rows\n"
                "PROOF = '")
        v = one(v, "        new_layer = json.loads(ENC(layer))\n",
                "        slots = [(i, q.get('source_directory')) for i, q in enumerate(m['pascal_layers']) if q.get('origin') == 'stock_dcu']\n"
                "        new_layer = json.loads(ENC(layer))\n")
        v = one(v, "        assert retired == RETIRES, sorted(RETIRES - retired)\n",
                "        assert retired == RETIRES, sorted(RETIRES - retired)\n"
                "        # pack v2: every stock DCU layer keeps its slot; exactly EMPTIES are left without rows\n"
                "        assert [(i, q.get('source_directory')) for i, q in enumerate(m['pascal_layers']) if q.get('origin') == 'stock_dcu'] == slots\n"
                "        assert {q.get('source_directory') for q in m['pascal_layers'] if q.get('origin') == 'stock_dcu' and not q['functions']\n"
                "                and any(k == q.get('source_directory') for k, _ in RETIRES)} == EMPTIES\n")
        v = one(v, "        assert old == [json.loads(ENC(layer))]\n",
                "        assert all(sum(1 for q in m['pascal_layers'] if q.get('origin') == 'stock_dcu' and q.get('source_directory') == k\n"
                "                       and q['functions'] == []) == 1 for k in EMPTIES)  # pack v2: emptied, still in its slot\n"
                "        assert old == [json.loads(ENC(layer))]\n")
        print('pack v2: emptied stock DCU layer(s) keep their manifest slot:', ', '.join(sorted(_EMPTIES)))
    (E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
    print('pack: stock DCU retirement of', len(sel), 'rows')
"""),
)


def source():
    """The v1 text with the v2 edits (refuses a changed v1)."""
    raw = V1.read_bytes()
    if hashlib.sha256(raw).hexdigest() != V1_SHA256:
        raise SystemExit('pack v2: pinned pack.py (v1) changed')
    text = raw.decode('utf-8')
    for old, new in EDITS:
        if text.count(old) != 1:
            raise SystemExit('pack v2: pack.py (v1) has no single ' + repr(old.strip()[:60]))
        text = text.replace(old, new)
    return text


def main():
    code = compile(source(), str(V1) + ' [v2]', 'exec')
    exec(code, {'__name__': '__main__', '__file__': str(V1), '__builtins__': __builtins__})


if __name__ == '__main__':
    main()
