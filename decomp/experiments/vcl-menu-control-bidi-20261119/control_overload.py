"""Bind the second TMenu overload and its retained TControl cast."""
from pathlib import Path

from call_bindings import requests
from trial import require, v
from overload import menu_bindings, owner


def control_bindings(compiled, native, map_text, mapped, idr):
    symbol = 'Menus.TMenu.ParentBiDiModeChanged'
    _, _, first = next(menu_bindings(compiled, native, map_text, mapped, idr, {}))
    _, ca = sorted(mapped[1, symbol.casefold()])
    _, va = sorted(idr[symbol.casefold()])
    require(va == 0x48541C, 'Second native overload moved')
    c_vmt, n_vmt = v.s.class_identity(compiled, native, 'TControl')
    c_cell, n_cell = c_vmt - 76, n_vmt - 76
    shape = v.scene.class_cell(compiled, c_cell, native, n_cell)
    require(shape and shape['compiled_class']['instance_size'] == shape['native_class']['instance_size'],
            'Retained TControl cast identity differs')
    bounds = v.code_symbols(map_text, compiled, 'Menus', allow_methods=True)
    handler, = mapped[1, 'system.@handlefinally']
    code, _ = v.s.managed.bounded(compiled, ca, bounds[ca]['upper_bound'], handler)
    raw, _ = v.s.managed.bounded(native, va, 0x485448, 0x404D1C)
    require(len(code) == len(raw) == 42, 'Control overload extent differs')
    source_dir = v.D / 'recovered/pascal-fast-vcl-129'
    source = owner.source_owner(source_dir, symbol, map_text, compiled, ca, len(code))
    require(source == first['following_overload'], 'Control overload source differs')
    labels = {'system.@asclass', 'menus.tmenu.setbidimode'}
    calls, pairs = {}, {c_cell: n_cell}
    for x, y in requests({symbol: (ca, code, va, raw)}, compiled, native):
        name, = [name for name in labels if mapped[1, name] == {x} and idr[name] == {y}]
        require(pairs.setdefault(x, y) == y, 'Conflicting control overload relocation')
        calls[x] = dict(symbol=name, native=y)
    require({item['symbol'] for item in calls.values()} == labels, 'Control overload calls changed')
    return ca, va, dict(size=len(raw), source=source, class_cell=shape, calls=calls,
                        compiled_sha256=v.sha(code), native_sha256=v.sha(raw)), pairs
