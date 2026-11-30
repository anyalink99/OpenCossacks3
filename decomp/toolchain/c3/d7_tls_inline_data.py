"""Version 1 threadvar accesses in BASM bodies with inline data: d7-threadvar-tls-v1 (d7_tls_link, SHA-pinned) composed
with d7-basm-inline-data-v1 (d7_basm_condjump_data, SHA-pinned; its walk also admits conditional jumps into other
routines, d7-basm-condjump-bounds-v1).

System._WriteSpaces (Delphi 7.1) keeps its 64-space buffer inside the routine (`@@spBuf: DB '   ...'`, inline data),
leaves through `JG _WriteChars`-style conditional jumps into another routine, and tests the InOutRes threadvar after
`CALL SysInit.@GetTLS` (`CMP [EAX].InOutRes, 0`: a TLS displacement that the linker lays out per link set). The
inline-data profile proves the layout and every byte but compares the TLS displacement as a plain byte; the TLS profile
binds the displacement but proves with prove_body / replay_link, which cannot own inline data.

This module combines the two without editing either:

* walk: d7_basm_condjump_data.bounded, unchanged (code, data runs, relocated cells, external conditional jumps);
* TLS sites: d7_tls_link.tls_sites on a view of the body whose data bytes are single-byte nops, so only walked
  instructions are decoded (the walk covers every non-data byte); every site's call and access must be walked
  instruction starts and no site field may touch a data byte. Both images must have the same sites at the same
  offsets; each compiled displacement must be a witnessed threadvar offset whose bound native offset is exactly the
  native displacement (d7_tls_link's identities: @GetTls byte identity, carrier witness `TlsWitness<j>[0] := @Unit.Var`,
  native TLS template), one-to-one per body;
* proof: the compiled body with each site's displacement replaced by its bound native offset is proved by the unchanged
  d7_basm_condjump_data.prove (same layout, data runs, cells; every field bound; every other byte equal) on a view of the
  compiled image that shows the substituted displacements only at those fields;
* replay: the fresh body must walk to the same layout, carry the recorded sites and compiled offsets, the image's witness
  instructions must still give each threadvar its recorded offset; then the recorded native offsets are written and the
  inner inline-data receipt is replayed (its digests included).

Rows carry `cfg_profile = 'd7-threadvar-tls-inline-data-v1'`; the carrier program file must contain the same witness
lines as the proof carrier (d7_tls_link.witness_source).
"""
import hashlib
from pathlib import Path

HERE = Path(__file__).resolve().parent
PINS = {
    'd7_tls_link.py': '275d75475419ba151553e281e1c295a949f6752b6de0b41c331967a96ea466f0',
    'd7_basm_condjump_data.py': 'ee2266b199e668633830c6e7411df33eeb3a45baead1fbda259c930234b1971a',
}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_tls_link as TLS  # noqa: E402  (after the pins)
import d7_basm_condjump_data as DATA  # noqa: E402
from address_link import LinkFailure, sha  # noqa: E402

PROFILE = 'd7-threadvar-tls-inline-data-v1'
ERRORS = DATA.ERRORS
bounded = DATA.bounded


def _require(condition, reason, detail=''):
    if not condition:
        raise LinkFailure(reason, detail)


def _code_view(code, shape):
    """The body with every data byte replaced by a one-byte nop: a linear decode then yields exactly the walked
    instructions (the walk covers every byte that is not data)."""
    view = bytearray(code)
    for offset, length in shape['data']:
        view[offset:offset + length] = b'\x90' * length
    return bytes(view)


def sites(code, va, runtimes, pe, shape):
    """d7_tls_link.tls_sites over the walked instructions only; each site's call, access and field lie in code."""
    starts = {o for o, s in shape['instructions']}
    data = {o + k for o, n in shape['data'] for k in range(n)}
    found = TLS.tls_sites(_code_view(code, shape), va, runtimes, pe)
    for s in found:
        _require(s['call'] in starts and s['instruction'] in starts, 'tls_data_site_not_walked', hex(va + s['call']))
        _require(not any(k in data for k in range(s['offset'], s['offset'] + 4)), 'tls_data_site_in_data',
                 hex(va + s['offset']))
    return found


def _substitute(code, at, cc, raw, va, n, runtimes, tls, cshape, nshape):
    left = sites(code, at, runtimes, cc, cshape)
    right = sites(raw, va, {TLS.GETTLS_NATIVE}, n, nshape)
    _require(left, 'tls_no_site')
    _require([(s['call'], s['instruction'], s['offset']) for s in left] ==
             [(s['call'], s['instruction'], s['offset']) for s in right], 'tls_site_layout_differs')
    forward, backward, found = {}, {}, []
    out = bytearray(code)
    for a, b in zip(left, right):
        entry = tls.get(a['value'])
        _require(entry is not None, 'tls_unbound_offset', hex(a['value']))
        _require(entry['native_offset'] == b['value'], 'tls_binding_differs',
                 '%s %x -> %x, native %x' % (entry['symbol'], a['value'], entry['native_offset'], b['value']))
        _require(forward.setdefault(a['value'], b['value']) == b['value'], 'tls_mapping_not_function')
        _require(backward.setdefault(b['value'], a['value']) == a['value'], 'tls_mapping_not_injective')
        out[a['offset']:a['offset'] + 4] = b['value'].to_bytes(4, 'little')
        found.append(dict(call=a['call'], instruction=a['instruction'], offset=a['offset'],
                          compiled_tls_offset=a['value'], native_tls_offset=b['value'], symbol=entry['symbol'],
                          native_va=entry['native_va']))
    witness = [dict(symbol=e['symbol'], compiled_tls_offset=d, witness_va=e['witness_va'], slot_va=e['slot_va'])
               for d, e in sorted(tls.items()) if d in forward]
    return bytes(out), found, witness


def prove(code, at, cc, raw, va, n, bindings, tls, spans=(), finally_handlers=(0x404D1C,)):
    """Receipt of the inline-data proof of the body with its TLS displacements bound (see the module text)."""
    _require(len(code) == len(raw), 'body_size_differs')
    runtimes = TLS._runtimes(bindings)
    handler = finally_handlers[0] if finally_handlers else None
    chandlers = sorted(k for k, v in bindings.items() if handler is not None and v == handler)
    _require(len(chandlers) <= 1, 'inline_data_ambiguous_finally_handler')
    ccode, cshape = DATA.bounded(cc, at, at + len(code), chandlers[0] if chandlers else None)
    ncode, nshape = DATA.bounded(n, va, va + len(raw), handler)
    _require(ccode == code and ncode == raw, 'inline_data_extent_differs')
    norm, found, witness = _substitute(code, at, cc, raw, va, n, runtimes, tls, cshape, nshape)
    inner = DATA.prove(norm, at, TLS._View(cc, at, norm), raw, va, n, bindings, spans=spans,
                       finally_handlers=finally_handlers)
    _require(inner['compiled_sha256'] == sha(norm), 'tls_inner_extent')
    proof = dict(inner, cfg_profile=PROFILE, compiled_sha256=sha(code), tls_normalized_sha256=sha(norm),
                 tls_sites=found, tls_witness=witness, tls_runtime=dict(compiled=list(runtimes),
                                                                        native=TLS.GETTLS_NATIVE))
    return proof


def replay(code, at, pe, va, proof, allow_changes=False):
    """Whole-image replay: the same walk and TLS sites with the recorded compiled offsets, the image's witness for each
    threadvar, then the recorded native offsets written and the inner inline-data receipt replayed."""
    _require(proof.get('cfg_profile') == PROFILE, 'tls_inline_data_profile_version')
    _require((at, va, len(code)) == (proof['compiled_va'], proof['native_va'], proof['size']),
             'tls_inline_data_placement_changed')
    if not allow_changes:
        _require(sha(code) == proof['compiled_sha256'], 'compiled_body_changed')
    runtimes = proof['tls_runtime']['compiled']
    _require(proof['tls_runtime']['native'] == TLS.GETTLS_NATIVE, 'tls_runtime_changed')
    TLS.check_witness(pe, proof['tls_witness'], runtimes)
    walked, shape = DATA.bounded(pe, at, at + len(code), proof['compiled_handler'])
    _require(walked == bytes(code), 'inline_data_control_or_data_changed')
    recorded = {w['compiled_tls_offset']: w['symbol'] for w in proof['tls_witness']}
    found = sites(code, at, runtimes, pe, shape)
    _require([(s['call'], s['instruction'], s['offset'], s['value']) for s in found] ==
             [(s['call'], s['instruction'], s['offset'], s['compiled_tls_offset']) for s in proof['tls_sites']],
             'tls_sites_changed')
    _require(all(recorded.get(s['compiled_tls_offset']) == s['symbol'] for s in proof['tls_sites']),
             'tls_witness_changed')
    norm = bytearray(code)
    for s in proof['tls_sites']:
        norm[s['offset']:s['offset'] + 4] = s['native_tls_offset'].to_bytes(4, 'little')
    norm = bytes(norm)
    if not allow_changes:
        _require(sha(norm) == proof['tls_normalized_sha256'], 'tls_normalized_body_changed')
    inner = dict(proof, cfg_profile=DATA.PROFILE,
                 compiled_sha256=sha(norm) if allow_changes else proof['tls_normalized_sha256'])
    return DATA.replay(norm, at, TLS._View(pe, at, norm), va, inner, allow_changes)
