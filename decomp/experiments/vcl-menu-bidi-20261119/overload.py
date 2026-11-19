"""Authenticate the no-argument TMenu direction-change overload."""
from pathlib import Path

from call_bindings import requests
from trial import require, v


HERE = Path(__file__).resolve().parent
SOURCE_CHECK = HERE.parent / 'network-sockets-20261115/verify.py'
EXTRA_INPUTS = Path(__file__).resolve(), SOURCE_CHECK
owner = v.load('_menu_bidi_source_owner', SOURCE_CHECK)


def menu_bindings(compiled, native, map_text, mapped, idr, pairs):
    symbol = 'Menus.TMenu.ParentBiDiModeChanged'
    source = v.D / 'recovered/pascal-fast-vcl-129'
    ca, second_ca = sorted(mapped[1, symbol.casefold()])
    va, second_va = sorted(idr[symbol.casefold()])
    require((va, second_va) == (0x4853F4, 0x48541C), 'Native overload order changed')
    bounds = v.code_symbols(map_text, compiled, 'Menus', allow_methods=True)
    require(bounds[ca]['upper_bound'] == second_ca, 'Overload MAP boundaries changed')
    handler, = mapped[1, 'system.@handlefinally']
    code, graph = v.s.managed.bounded(compiled, ca, second_ca, handler)
    raw, native_graph = v.s.managed.bounded(native, va, second_va, 0x404D1C)
    require(len(code) == len(raw) == 37, 'No-argument overload extent changed')
    first = owner.source_owner(source, symbol, map_text, compiled, ca, len(code))
    second = owner.source_owner(source, symbol, map_text, compiled, second_ca, 8)
    require(first['declaration'].splitlines()[0] == 'procedure TMenu.ParentBiDiModeChanged;' and
            second['declaration'] == 'procedure TMenu.ParentBiDiModeChanged(AControl: TObject);',
            'Delphi overload signatures changed')
    calls = {}
    labels = ('controls.findcontrol', 'menus.tmenu.setbidimode')
    known = dict(pairs)
    for x, y in requests({symbol: (ca, code, va, raw)}, compiled, native):
        name, = [name for name in labels if mapped[1, name] == {x} and idr[name] == {y}]
        require(known.setdefault(x, y) == y, 'Conflicting no-argument overload call')
        calls[x] = dict(symbol=name, native=y)
    require({item['symbol'] for item in calls.values()} == set(labels), 'Overload calls changed')
    patches = v.prove_body(code, ca, compiled, raw, va, native, known, finally_handlers=(0x404D1C,))
    yield ca, va, dict(kind='Complete no-argument overload between independently named boundaries',
        symbol=symbol, source=first, following_overload=second, size=len(raw),
        compiled_sha256=v.sha(code), native_sha256=v.sha(raw), compiled_graph=graph, native_graph=native_graph,
        calls=calls, patches=patches, credit=0)
