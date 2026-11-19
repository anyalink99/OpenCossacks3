"""Anchor the private rebuild routine at the named streamed-load caller."""
from pathlib import Path

from trial import read, require, strict, v


HERE = Path(__file__).resolve().parent
INPUTS = (Path(__file__).resolve(),)
LOADED = 'menus.tmenuitem.loaded'
REBUILD = 'menus.tmenuitem.rebuildhandle'


def bindings(compiled, native, mapped, idr, map_text, pairs, index, bounds):
    cv, nv = v.s.class_identity(compiled, native, 'TMainMenu')
    main_menu = v.scene.class_cell(compiled, cv - 76, native, nv - 76)
    require(main_menu and nv - 76 == 0x480300 and
            main_menu['compiled_class']['name'] == main_menu['native_class']['name'] == 'TMainMenu' and
            main_menu['compiled_class']['instance_size'] == main_menu['native_class']['instance_size'],
            'TMainMenu class and instance size differ')
    yield cv - 76, nv - 76, main_menu

    bodies = read(HERE / 'forecast.json')['bodies']
    rebuild, = [row for row in bodies if row['symbol'].casefold() == REBUILD]
    c_loaded, = mapped[1, LOADED]
    n_loaded, = idr[LOADED]
    ca, = mapped[1, REBUILD]
    va = rebuild['va']
    callers = []
    for image, start, target in ((compiled, c_loaded, ca), (native, n_loaded, va)):
        offset = 0x34
        role = v.image_bytes(image, start + 0x2C, 8)
        require(role == bytes.fromhex('807b740074078bc3'), 'FStreamedRebuild dispatch changed')
        call = v.image_bytes(image, start + offset, 5)
        require(call[0] == 0xE8 and start + offset + 5 + int.from_bytes(call[1:], 'little', signed=True) == target,
                'Loaded does not call the bounded RebuildHandle implementation')
        callers.append(dict(address=start, offset=offset, condition=role.hex()))
    source = (v.D / 'recovered' / rebuild['source_path']).read_text(encoding='latin1')
    require('if FStreamedRebuild then RebuildHandle;' in source, 'Pascal load branch differs')
    require(idr[REBUILD] in (set(), {va}), 'Conflicting native RebuildHandle identity')
    idr[REBUILD] = {va}
    report = strict(rebuild, (compiled, native), index, bounds, mapped, idr, pairs, [])
    require(report['native_sha256'] == rebuild['native_sha256'], 'RebuildHandle native bytes changed')
    yield ca, va, dict(kind='Complete private RebuildHandle proved from streamed-load dispatch',
                      callers=callers, native_sha256=report['native_sha256'],
                      compiled_sha256=report['compiled_sha256'], patches=report['patches'])
