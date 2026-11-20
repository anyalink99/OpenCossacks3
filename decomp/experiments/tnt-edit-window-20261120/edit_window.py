"""Verify the native edit creation helper, record-copy ABI and virtual entry."""
from pathlib import Path

from address_link import address_fields, closed_cfg, relocation_types
from capstone.x86_const import X86_OP_MEM
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
PLATFORM_PATH = BASE / 'tnt-file-primitives-20261119/file_primitives.py'
PLATFORM = v.load('_edit_win_platform', PLATFORM_PATH)
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_edit_win_extent', REG_PATH)
CONTROLS = v.D / 'recovered/pascal-vcl-142/Controls.pas'
SOURCE = v.D / 'recovered/pascal-fast-tnt-112/TntStdCtrls.pas'
LOCALE = BASE / 'ansi-menu-comparison-20261118/proof.json'
HELPER = 'TntStdCtrls.TntCustomEdit_CreateWindowHandle'
OWNER = 0x8DC98C

DEPENDENCIES = (
    ('tnt-unicode-window-20261119', 0x8E3A88, 'TntControls.CreateUnicodeHandle'),
    ('official-vcl-107', 0x492628, 'Controls.TWinControl.HandleAllocated'),
    ('official-vcl-107', 0x492324, 'Controls.TWinControl.GetHandle'),
)
INPUTS = (Path(__file__).resolve(), PLATFORM_PATH, REG_PATH, CONTROLS, SOURCE, LOCALE, *PLATFORM.INPUTS,
          *(BASE / folder / 'proof.json' for folder, _, _ in DEPENDENCIES))


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    compiled_helper, = mapped[1, HELPER.casefold()]
    wrapper, = mapped[1, 'tntstdctrls.ttntcustomedit.createwindowhandle']
    vmts = v.s.class_identity(compiled, native, 'TTntCustomEdit')
    locales = read(LOCALE)
    locale, = [r for r in locales['locale_initializers'] if r['symbol'] == 'SysUtils.SysLocale']
    cell, = [r for r in locales['retained_locale_cells'] if r['symbol'] == 'SysUtils.SysLocale']
    require(locale['fields']['FarEast'] == 12 and cell['native_cell'] == 0x8FCDE0 and
            'CreateUnicodeHandle(Edit, P, \'EDIT\');' in SOURCE.read_text(encoding='latin1'),
            'TNT FarEast or native edit class source differs')
    local, = mapped[2, 'sysutils.syslocale']
    for pe, vm, at, callee, sys_cell, sys_locale, literal in (
        (compiled, vmts[0], wrapper, compiled_helper, 0x4885D4, local, 0x47A508),
        (native, vmts[1], 0x8DCE58, OWNER, cell['native_cell'], locale['native'], 0x8DCA18),
    ):
        refs = relocation_types(pe)
        require(refs.get(vm+156) == 3 and v.s.ptr(pe, vm+156) == at and
                REG.direct_call(pe, at) == callee and v.image_bytes(pe, at+5, 1) == b'\xc3',
                'TNT virtual CreateWindowHandle wrapper no longer calls the helper')
        require(refs.get(sys_cell) == 3 and v.s.ptr(pe, sys_cell) == sys_locale and
                v.image_bytes(pe, callee+0x10, 4) == bytes.fromhex('80780c00'),
                'FarEast check no longer uses SysLocale offset 12')
        require(all(refs.get(callee+off) == 3 and v.s.ptr(pe, callee+off) == literal for off in (0x40,0x71))
                and v.image_bytes(pe,literal-4,14) == bytes.fromhex('0800000045004400490054000000'),
                'WideString EDIT class literal or scope differs')
    yield compiled_helper, OWNER, dict(kind='Exact child call of the virtual edit CreateWindowHandle', slot=156)
    yield 0x4885D4, 0x8FCDE0, dict(kind='Previously proved SysLocale record reference', offset=12, width=1)
    yield 0x47A508, 0x8DCA18, dict(kind='Exact Delphi UTF-16 EDIT class literal and header', size=14)
    yield next(PLATFORM.scalar_bindings(compiled, native, mapped))
    for folder, va, symbol in DEPENDENCIES:
        row, = (r for r in read(BASE / folder / 'proof.json')['functions'] if r['va'] == va)
        ca, = mapped[1, symbol.casefold()]
        data = v.image_bytes(native, va, row['size'])
        require(row.get('map_symbol', row.get('symbol')) == symbol and
                row['status'] == 'full_pascal_exact' and row['native_sha256'] == v.sha(data),
                'Previous edit window dependency changed')
        yield ca, va, dict(kind='Accepted native window dependency', symbol=symbol, native_sha256=v.sha(data))


def copy_graph(pe, at, size):
    data = v.image_bytes(pe, at, size)
    instructions = v.decode(data, at)
    segments = [i.address-at for i in instructions if any(o.type == X86_OP_MEM and o.mem.segment for o in i.operands)]
    require(segments == [0x2F] and data[0x26:0x39] == bytes.fromhex('8bf28bfcb923000000f3a581642404fff7ffff')
            and data[3:9] == bytes.fromhex('81c474ffffff') and data[-10:] == bytes.fromhex('81c48c0000005f5e5bc3'),
            'Expected only the Delphi 140-byte record copy and ES_READONLY mask')
    closed_cfg(instructions, at, address_fields(instructions, at, pe))
    return data, dict(end=at+size, frames=[], instruction_sizes=[i.size for i in instructions],
                      copied_record_bytes=140, style_offset=4, removed_style_flag=0x800)


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    va, size = item['va'], item['size']
    if va != OWNER:
        return REG.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
    chunks = index['ranges'][str(va)]['chunks']
    require(chunks == item['native_chunks'] == [dict(start=va,end=va+size)] and
            ca+size <= bounds[ca]['upper_bound'] and va+size == item['native_bound'] and
            'TCreateParams = record' in CONTROLS.read_text(encoding='latin1'),
            'Edit helper extent or pinned record declaration changed')
    code, graph = copy_graph(compiled, ca, size)
    raw, native_graph = copy_graph(native, va, size)
    patches = v.prove_body(code, ca, compiled, raw, va, native, pairs)
    symbol = item['symbol']
    row = dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
               indexed_bytes=size,outside_index_bytes=0,native_chunks=chunks,profile='ordinary',
               status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
               native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
               compiled_finally_handlers=[],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code, ca, compiled, va, v.proof(row)) == raw, 'Edit helper replay differs')
    return row
