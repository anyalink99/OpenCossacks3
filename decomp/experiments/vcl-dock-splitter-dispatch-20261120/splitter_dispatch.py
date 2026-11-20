"""Bind docking class dispatch, the splitter cursor table and Screen."""
from pathlib import Path

from address_link import closed_cfg, image_contains, relocation_types
from call_bindings import import_thunks
from capstone import CS_GRP_CALL, CS_GRP_JUMP
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
GLOBAL_PATH = BASE / 'fast-vcl-117/global_contracts.py'
CONTROL_SOURCE = v.D / 'recovered/pascal-vcl-107/Controls.pas'
UNITS = tuple(v.D / 'recovered/pascal-vcl-142' / name for name in ('Controls.pas', 'ExtCtrls.pas'))
REG = v.load('_splitter_extent', REG_PATH)
GLOBAL = v.load('_splitter_globals', GLOBAL_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, GLOBAL_PATH, CONTROL_SOURCE, *UNITS)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    relocations = tuple(relocation_types(pe) for pe in images)
    vmts = {cls: v.s.class_identity(compiled, native, cls) for cls in ('TDockTree', 'TSplitter')}
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1, symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Native docking method differs: ' + symbol)
        cls, method = symbol.split('.')[1:]
        if method == 'Destroy':
            require(all(refs.get(vmt-4) == 3 and v.s.ptr(pe, vmt-4) == at
                        for pe, refs, vmt, at in zip(images, relocations, vmts[cls], (ca, na))),
                    'Docking destructor VMT slot differs: ' + symbol)
        yield ca, na, dict(kind='Paired Delphi MAP and native docking name', symbol=symbol)
    source = UNITS[0].read_text(encoding='latin1')
    require('SizeCursors: array[TDockOrientation] of TCursor = (crDefault, crVSplit, crHSplit);' in source and
            'TDockOrientation = (doNoOrient, doHorizontal, doVertical);' in source and
            'crHSplit      = TCursor(-14);' in source and 'crVSplit      = TCursor(-15);' in source and
            'TempZone.FChildControl is TWinControl' in source and 'TempZone.FChildControl is TCustomForm' in source,
            'Docking type checks or cursor declaration changed')
    ca, = mapped[1, 'controls.tdocktree.windowproc']
    starts = ca, 0x496784
    fields = [REG.code_fields(pe, start, 998)[1] for pe, start in zip(images, starts)]

    def local_reference(offset, expected):
        for refs, start, slots, value in zip(relocations, starts, fields, expected):
            field = slots[offset]
            require(field.kind == 'image_memory' and field.target == value and refs.get(start+offset) == 3,
                    f'Unexpected docking window operand at {start+offset:x}')

    cast, = mapped[1, 'system.@isclass']
    for cls, offset in (('TWinControl', 0x18A), ('TCustomForm', 0x208)):
        pair = tuple(vmt-76 for vmt in v.s.class_identity(compiled, native, cls))
        local_reference(offset, pair)
        require(all(refs.get(cell) == 3 and v.s.ptr(pe, cell) == cell+76 and
                    REG.direct_call(pe, start+offset+4) == intrinsic
                    for pe, refs, cell, start, intrinsic in zip(images, relocations, pair, starts, (cast, 0x40470C))),
                'Docking window typed child class test differs')
        yield *pair, dict(kind='Delphi class test in TDockTree.WindowProc', cls=cls, operand_offset=offset)
    table, = mapped[2, 'controls.sizecursors']
    tables = table, 0x8F3F78
    local_reference(0x2C1, tables)
    require(all(v.image_bytes(pe, at, 6) == bytes.fromhex('0000f1fff2ff') for pe, at in zip(images, tables)),
            'Docking splitter cursor table differs')
    yield *tables, dict(kind='TDockOrientation cursor table', values=[0, -15, -14])
    entries = v.s.base.b.b.b.map_entries(map_text, compiled)
    names = {entry['symbol']: entry['address'] for entry in entries if entry['segment'] in (1, 2)}
    globals_, witnesses = GLOBAL.pin(compiled, native, names, index, v.s)
    screen = 0x4C59F0, 0x8FCD5C
    require(globals_.get(screen[0]) == screen[1], 'Screen reference differs')
    local_reference(0x2C6, screen)
    yield *screen, dict(kind='Forms.Screen established by Controls.InitControls', report=witnesses)


def raster_graph(pe, start, size, push_at, call_at):
    raw, fields = REG.code_fields(pe, start, size)
    instructions = v.decode(raw, start)
    imports = import_thunks(pe)
    relocations = relocation_types(pe)
    require(raw[-1:] == b'\xc3' and raw[push_at:push_at+5] == bytes.fromhex('6849005a00') and
            start+push_at+1 not in relocations and push_at+1 not in fields and
            imports(REG.direct_call(pe, start+call_at)) == (b'gdi32.dll', b'PatBlt'),
            'Splitter raster operand or imported GDI call changed')
    arguments = [q for q in instructions if start+push_at <= q.address < start+call_at]
    require(len([q for q in arguments if q.mnemonic == 'push']) == 6 and
            all(q.mnemonic in {'push', 'mov', 'sub'} for q in arguments),
            'PatBlt no longer receives the unrelocated raster operand as its sixth argument')
    for q in instructions:
        require(not any(o.type == X86_OP_MEM and o.mem.segment for o in q.operands),
                'Unexpected segment operand in splitter draw')
        if q.group(CS_GRP_CALL) or q.group(CS_GRP_JUMP):
            continue
        operand = q.address-start+q.imm_offset
        require(not any(o.type == X86_OP_IMM and image_contains(pe, o.imm & 0xffffffff) for o in q.operands)
                or operand in fields or q.address == start+push_at,
                'Additional unrelocated image-like immediate in splitter draw')
    closed_cfg(instructions, start, list(fields.values()))
    return raw, dict(end=start+size, frames=[], raster_operation=dict(push=push_at, call=call_at, value=0x5A0049),
                     instruction_sizes=[q.size for q in instructions])


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    va, size = item['va'], item['size']
    raster = {0x49626C: (0xB3, 0xD4), 0x444ED0: (0x45, 0x63)}
    if va not in raster:
        return REG.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
    unit = UNITS[int(va == 0x444ED0)]
    require('Height, PATINVERT);' in unit.read_text(encoding='latin1') if va == 0x444ED0 else
            'Bottom - Top, PATINVERT);' in unit.read_text(encoding='latin1'), 'Pascal PatBlt argument changed')
    chunks = index['ranges'].get(str(va), {}).get('chunks', [])
    require(chunks == item['native_chunks'] and va+size == item['native_bound'] and ca+size <= bounds[ca]['upper_bound'] and
            not any(c['start'] < va+size and va < c['end']
                    for key, entry in index['ranges'].items() if int(key) != va for c in entry['chunks']),
            'Splitter draw range overlaps another owner')
    code, graph = raster_graph(compiled, ca, size, *raster[va])
    raw, native_graph = raster_graph(native, va, size, *raster[va])
    patches = v.prove_body(code, ca, compiled, raw, va, native, pairs)
    symbol = item['symbol']
    indexed = sum(c['end']-c['start'] for c in chunks)
    row = dict(symbol=symbol, map_symbol=symbol, name=symbol.partition('.')[2], va=va, compiled_va=ca,
               size=size, indexed_bytes=indexed, outside_index_bytes=size-indexed, native_chunks=chunks,
               profile='ordinary', status='full_pascal_exact', code=code.hex(), native=raw.hex(),
               compiled_sha256=v.sha(code), native_sha256=v.sha(raw), patches=patches, graph=graph,
               native_graph=native_graph, compiled_finally_handlers=[], instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code, ca, compiled, va, v.proof(row)) == raw, 'Splitter raster link differs')
    return row
