"""Recheck retained SynEdit callers through complete bodies and pinned terminal identities."""
from collections import defaultdict
from pathlib import Path

from call_bindings import import_thunks, requests
from trial import read, require, v


HERE = Path(__file__).resolve().parent
PLAN = HERE / 'retained-forecasts.json'
MATH = v.D / 'reference/delphi7/Source/Rtl/Common/Math.pas'
GEOMETRY = HERE.parent / 'vcl-geometry-callers-20261119/definitions.py'
geometry = v.load('_synedit_retained_geometry', GEOMETRY)
EXTRA_INPUTS = PLAN, MATH, GEOMETRY, geometry.GEOMETRY_PROOF


def support_bindings(compiled, native, entries, map_text, mapped, idr, pairs):
    require('function Max(const A, B: Integer): Integer;' in MATH.read_text(encoding='latin1'), 'Math.Max signed ABI differs')
    math_code = bytes.fromhex('3bd07c028bc2c3')
    max_va = 0x43A1F4
    max_ca, = [at for at in mapped[1, 'math.max'] if v.image_bytes(compiled, at, len(math_code)) == math_code]
    require(max_va in idr['math.max'] and v.image_bytes(native, max_va, len(math_code)) == math_code,
            'Signed integer Math.Max overload differs')
    yield max_ca, max_va, dict(kind='Complete retained signed Delphi integer maximum', code=math_code.hex(), credit=0)
    yield from geometry.geometry(compiled, native, mapped, map_text, pairs)

    code_names = defaultdict(set)
    for entry in entries:
        if entry['segment'] == 1:
            code_names[entry['address']].add(entry['symbol'].casefold())
    c_import, n_import = import_thunks(compiled), import_thunks(native)
    handler, = mapped[1, 'system.@handlefinally']
    bounds = {}
    previous = {}
    for node in read(PLAN)['nodes']:
        symbol, va, size = node['symbol'], node['va'], node['size']
        ca, = mapped[1, symbol.casefold()]
        require(ca == node['ca'] and not idr[symbol.casefold()] - {va}, 'Helper symbol changed: ' + symbol)
        unit = symbol.partition('.')[0]
        if unit not in bounds:
            bounds[unit] = v.code_symbols(map_text, compiled, unit, allow_methods=True)
        code, cg = v.s.managed.bounded(compiled, ca, bounds[unit][ca]['upper_bound'], handler)
        raw, ng = v.s.managed.bounded(native, va, node['native_upper'], 0x404D1C)
        require(len(code) == len(raw) == size and v.sha(raw) == node['native_sha256'],
                'Retained helper body or extent differs: ' + symbol)
        known = dict(pairs)
        evidence = {}
        for x, y in requests({symbol: (ca, code, va, raw)}, compiled, native):
            if x in previous:
                require(previous[x]['native'] == y, 'Retained helper target changed')
                known[x], evidence[x] = y, previous[x]
                continue
            names = [name for name in sorted(code_names[x]) if mapped[1, name] == {x} and idr[name] == {y}]
            imp = c_import(x)
            if names:
                item = dict(kind='Independent MAP and IDR names', names=names)
            elif imp and n_import(y) == imp:
                item = dict(kind='Independent Win32 import thunk', api=[part.decode('ascii') for part in imp])
            else:
                continue
            require(known.get(x, y) == y, 'Conflicting helper API binding')
            known[x], evidence[x] = y, item
        patches = v.prove_body(code, ca, compiled, raw, va, native, known, finally_handlers=(0x404D1C,))
        used = {patch['compiled_target'] for patch in patches if patch['evidence'] == 'pinned_symbol_binding'}
        report = dict(kind='Complete retained SynEdit helper body', symbol=symbol, compiled=ca, native=va,
            size=size, compiled_sha256=v.sha(code), native_sha256=v.sha(raw), compiled_graph=cg, native_graph=ng,
            patches=patches, calls={at: proof for at, proof in evidence.items() if at in used}, credit=0)
        previous[ca] = report
        yield ca, va, report
