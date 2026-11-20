"""Prove multicast callback ownership and the retained application references."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
ABORT_PATH = BASE / 'vcl-app-events-exception-20261119/abort_class.py'
GLOBAL_PATH = BASE / 'fast-vcl-117/global_contracts.py'
CONTROL_SOURCE = v.D / 'recovered/pascal-vcl-107/Controls.pas'
APP_SOURCE = v.D / 'recovered/pascal-vcl-142/AppEvnts.pas'
REG = v.load('_multicaster_extent', REG_PATH)
ABORT = v.load('_multicaster_abort', ABORT_PATH)
GLOBAL = v.load('_multicaster_globals', GLOBAL_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, ABORT_PATH, GLOBAL_PATH, CONTROL_SOURCE,
          APP_SOURCE, *ABORT.INPUTS)
prove_owner = REG.prove_owner

CALLBACK_OFFSETS = {
    'DoActionExecute': 0x45, 'DoActionUpdate': 0x57, 'DoActivate': 0x69,
    'DoException': 0x8D, 'DoHelp': 0x9F, 'DoMessage': 0xD5,
    'DoMinimize': 0xE7, 'DoShowHint': 0x10B,
}


def require_field(pe, start, fields, offset, kind, target):
    field = fields[offset]
    require(field.kind == kind and field.target == target and
            relocation_types(pe).get(start + offset) == 3,
            f'Unexpected multicast relocation at {start + offset:x}')


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from ABORT.bindings(compiled, native, mapped, idr, map_text, pairs, index)
    source = APP_SOURCE.read_text(encoding='latin1')
    require('MultiCaster := TMultiCaster.Create(Application);' in source and
            'destructor TMultiCaster.Destroy;\n' in source and 'MultiCaster := nil;' in source,
            'Multicast object construction or destruction source changed')
    img = compiled, native
    starts = tuple(next(iter(book['appevnts.tmulticaster.create'])) for book in
                   ({name: ids for (seg, name), ids in mapped.items() if seg == 1}, idr))
    require(starts[1] == 0x8D0944 and idr['appevnts.tmulticaster.create'] == {starts[1]},
            'Native multicast constructor name differs')
    constructor_fields = [REG.code_fields(pe, at, 376)[1] for pe, at in zip(img, starts)]
    vmts = v.s.class_identity(compiled, native, 'TMultiCaster')
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1, symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Missing native name: ' + symbol)
        name = symbol.rpartition('.')[2]
        if name == 'Destroy':
            for pe, vmt, at in zip(img, vmts, (ca, na)):
                require(relocation_types(pe).get(vmt - 4) == 3 and v.s.ptr(pe, vmt - 4) == at,
                        'Multicaster destructor VMT entry differs')
            yield ca, na, dict(kind='Multicaster destructor VMT entry', vmts=vmts)
        else:
            require(f'On{name[2:]} := {name};' in source, 'Application event assignment changed')
            offset = CALLBACK_OFFSETS[name]
            for pe, start, fields, at in zip(img, starts, constructor_fields, (ca, na)):
                require_field(pe, start, fields, offset, 'image_immediate', at)
            yield ca, na, dict(kind='Multicaster constructor registers Delphi event',
                               constructor=starts, operand_offset=offset, symbol=symbol)
    entries = v.s.base.b.b.b.map_entries(map_text, compiled)
    names = {entry['symbol']: entry['address'] for entry in entries if entry['segment'] in (1, 2)}
    globals_, context = GLOBAL.pin(compiled, native, names, index, v.s)
    app_cell = (0x44EFBC, 0x8FC6AC)
    require(globals_.get(app_cell[0]) == app_cell[1], 'Application global reference differs')
    yield *app_cell, dict(kind='Forms.Application established by Controls.InitControls', report=context)
    c_final, = mapped[1, 'appevnts.finalization']
    n_final, = idr['appevnts.finalization']
    cells = (0x44ED40, 0x8FB8A8)
    for pe, final, ctor, vmt, app, cell in zip(img, (c_final, n_final), starts, vmts, app_cell, cells):
        start = final + 0x2E
        raw, fields = REG.code_fields(pe, start, 0x34)
        require_field(pe, start, fields, 0x1D, 'image_memory', app)
        require_field(pe, start, fields, 0x26, 'image_memory', vmt - 76)
        require(REG.direct_call(pe, start + 0x2A) == ctor and raw[0x2F] == 0xA3,
                'Application Events initialization no longer stores constructed multicast object')
        require_field(pe, start, fields, 0x30, 'image_memory', cell)
    yield *cells, dict(kind='AppEvnts initialization stores TMultiCaster.Create(Application)',
                      entries=(c_final, n_final), constructor=starts)
