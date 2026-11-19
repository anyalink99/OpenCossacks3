"""Check exact UTF-16 buffer ownership and the wide file stream constructor."""
from pathlib import Path
import re

from capstone.x86_const import X86_OP_MEM

from address_link import relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent / 'tnt-wide-text-20261119'
WIDE_TEXT = v.load('_proven_tnt_wide_text', PREVIOUS / 'wide_text.py')
LISTBOX = v.load('_tnt_file_resource_loader', HERE.parent / 'vcl-listbox-text-20261119/listbox.py')
REG = WIDE_TEXT.REG
CONSTRUCTOR = 0x8D5214
KERNEL = 0x404D1C
CLASSES = WIDE_TEXT.SOURCE.with_name('TntClasses.pas')
SYSUTILS = CLASSES.with_name('TntSysUtils.pas')
WINDOWS = CLASSES.with_name('TntWindows.pas')
VERSION = HERE.parent / 'tnt-win32-procedures-20261119/proof.json'
TRIM_IDR = HERE.parent / 'fast-classes-141/native-identities.map'
INPUTS = (VERSION, TRIM_IDR, Path(__file__).resolve(), PREVIOUS / 'proof.json', *WIDE_TEXT.INPUTS,
          *REG.INPUTS, *LISTBOX.INPUTS, CLASSES, SYSUTILS, WINDOWS)


def bind_primitives(compiled, native, mapped, idr, map_text, pairs, index):
    yield from WIDE_TEXT.bindings(compiled, native, mapped, idr, map_text, pairs, index)
    for name, va, size in (('WStrEnd', 0x8D3F08, 12), ('WStrLen', 0x8D3EF0, 21)):
        ca, = mapped[1, 'tntwidestrutils.' + name.casefold()]
        end, = mapped[1, 'tntwidestrutils.wstrend']
        raw = v.image_bytes(native, va, size)
        code = v.image_bytes(compiled, ca, size)
        patches = v.prove_body(code, ca, compiled, raw, va, native, {end: 0x8D3F08})
        yield ca, va, dict(kind='Complete UTF-16 NUL scan or code unit count', patches=patches,
                           native_sha256=v.sha(raw))
    for name, va in (('WStrAlloc', 0x8D3E98), ('WStrMove', 0x8D3EB4)):
        symbol = 'TntWideStrUtils.' + name
        ca, = mapped[1, symbol.casefold()]
        row, = (entry for entry in read(WIDE_TEXT.RTL)['functions'] if entry['va'] == va)
        require(row['symbol'] == symbol and
                v.sha(v.image_bytes(native, va, row['size'])) == row['native_sha256'],
                'Accepted wide buffer helper changed: ' + symbol)
        yield ca, va, dict(kind='Accepted wide buffer helper', symbol=symbol, native_sha256=row['native_sha256'])


def constructor_metadata(compiled, native, mapped, fields):
    compiled_module, = mapped[2, 'sysinit.hinstance']
    source = CLASSES.read_text(encoding='latin1')
    constants = LISTBOX.CONSTS.read_text(encoding='latin1')
    for position, const, klass in (
        (0x84, 'SFCreateErrorEx', 'EWideFCreateError'),
        (0xF1, 'SFOpenErrorEx', 'EWideFOpenError'),
    ):
        require(f'raise {klass}.CreateFmt({const}, [WideExpandFileName(FileName), ErrorMessage]);' in source,
                'File stream source exception role differs')
        text, = re.findall(rf"\b{const}\s*=\s*'([^']+)';", constants)
        resource_cells = []
        class_cells = []
        for pe, operands, module, vm in zip((compiled, native), fields,
                (compiled_module, 0x8FD668), v.s.class_identity(compiled, native, klass)):
            relocations = relocation_types(pe)
            data = operands[position].target
            class_cell = operands[position + 0x1A].target
            require(relocations.get(data) == relocations.get(class_cell) == 3
                    and v.s.ptr(pe, class_cell) == vm, 'File stream exception references differ')
            require(resource_string_identity(pe, v.s.ptr(pe, data)) == (module, {0: text}),
                    'File stream error resource or module differs')
            resource_cells.append(data)
            class_cells.append(class_cell)
        yield *resource_cells, dict(kind='Complete Delphi error resource and HInstance', constant=const, text=text)
        yield *class_cells, dict(kind='Relocated Delphi exception VMT and layout', class_name=klass)


def constructor_bounds(image, at, runtime):
    code, fields = REG.code_fields(image, at, 396)
    fs = [(ins.address - at, ins.bytes.hex()) for ins in v.decode(code, at)
          if any(operand.type == X86_OP_MEM and operand.mem.segment for operand in ins.operands)]
    require(fs == [(0x34, '64ff32'), (0x37, '648922'), (0x129, '648910'),
                   (0x178, '648f0500000000')], 'Delphi constructor FS frame differs')
    relocations = relocation_types(image)
    require(fields[0x30].target == at + 0x164 and fields[0x12D].target == at + 0x16B
            and all(relocations.get(at + offset) == 3 for offset in (0x30, 0x12D))
            and fields[0x165].target == runtime and fields[0x16A].target == at + 0x131
            and code[0x163:0x165] == b'\xc3\xe9' and code[0x169] == 0xEB and
            code[-3:] == b'\xc2\x04\x00', 'Delphi constructor cleanup or exit differs')
    graph = dict(end=at+396, frames=[dict(register=at+0x2E, handler=at+0x164, unlink=at+0x129,
                                          cleanup=at+0x131, continuation=at+0x16B)],
                 constructor_unlink=at+0x178)
    return code, graph


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    va, size = item['va'], item['size']
    if va != CONSTRUCTOR:
        return REG.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
    chunks = index['ranges'][str(va)]['chunks']
    require(size == 396 and chunks == item['native_chunks'] and item['native_bound'] == va + size
            and ca + size <= bounds[ca]['upper_bound']
            and not any(chunk['start'] < va + size and va < chunk['end'] for key, row in index['ranges'].items()
                        if int(key) != va for chunk in row['chunks']), 'Constructor extent overlaps an owner')
    handler, = mapped[1, 'system.@handlefinally']
    code, graph = constructor_bounds(compiled, ca, handler)
    raw, native_graph = constructor_bounds(native, va, KERNEL)
    patches = v.prove_body(code, ca, compiled, raw, va, native, pairs, finally_handlers=(KERNEL,))
    indexed = sum(chunk['end'] - chunk['start'] for chunk in chunks)
    symbol = item['symbol']
    row = dict(symbol=symbol, map_symbol=symbol, name=symbol.partition('.')[2], va=va, compiled_va=ca,
               size=size, indexed_bytes=indexed, outside_index_bytes=size-indexed, native_chunks=chunks,
               profile='ordinary', status='full_pascal_exact', code=code.hex(), native=raw.hex(),
               compiled_sha256=v.sha(code), native_sha256=v.sha(raw), patches=patches, graph=graph,
               native_graph=native_graph, compiled_finally_handlers=[handler],
               instruction_sizes=[ins.size for ins in v.decode(code, ca)])
    require(v.replay_link(code, ca, compiled, va, v.proof(row)) == raw, 'File stream constructor replay differs')
    return row


def primitive_and_file_bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from bind_primitives(compiled, native, mapped, idr, map_text, pairs, index)

def scalar_bindings(compiled, native, mapped):
    cells = []
    for pe, at in ((compiled, 0x4881E4), (native, 0x8FBCB4)):
        require(relocation_types(pe).get(at) == 3, 'Unicode flag import is unrelocated')
        cells.append(v.s.ptr(pe, at))
    local, = mapped[2, 'tntsysutils.win32platformisunicode']
    require(cells == [local, 0x905F74], 'Unicode flag storage differs')
    version = read(VERSION)
    require(any(isinstance(value, dict) and value.get('symbol') == 'TntSysUtils.Win32PlatformIsUnicode'
                and value.get('native_cells') == [0x8FBCB4] for value in version['bindings'].values()),
            'Frozen Unicode flag initializer evidence differs')
    yield 0x4881E4, 0x8FBCB4, dict(kind='Proved relocated reference to initialized TNT Unicode platform flag')
    yield *cells, dict(kind='TNT Unicode flag storage reached through the proved import cell')
    for ca, va, label, literal in (
        (0x488100, 0x8FB97C, 'file access array', bytes.fromhex('0000008000000040000000c0')),
        (0x48810C, 0x8FB988, 'file share array', bytes.fromhex('0000000000000000010000000200000003000000')),
        (0x424690, 0x8D3BEC, 'poZeroSmallBuff set', b'\x02'),
        (0x4837B8, 0x8E54FC, 'system library name', 'system\0'.encode('utf-16le')),
        (0x4838F0, 0x8E5634, 'fallback error format', 'Unspecified error (%d) from %s.\0'.encode('utf-16le')),
    ):
        require(v.image_bytes(compiled, ca, len(literal)) == v.image_bytes(native, va, len(literal)) == literal,
                'Retained TNT file helper constant differs: ' + label)
        yield ca, va, dict(kind=label, size=len(literal), sha256=v.sha(literal))


def helper_bindings(compiled, native, mapped, idr, map_text, pairs, index):
    handlers = tuple(mapped[1, 'system.@handlefinally'])
    require(len(handlers) == 1, 'Delphi cleanup handler MAP is ambiguous')
    handler, = handlers
    imports = import_thunks(compiled), import_thunks(native)
    names = {}
    bounds = {}
    for (segment, name), addresses in mapped.items():
        if segment == 1 and len(addresses) == 1:
            address, = addresses
            names.setdefault(address, []).append(name)
    for unit in ('TntSysUtils', 'TntWindows', 'TntWideStrUtils', 'SysUtils'):
        bounds.update(v.code_symbols(map_text, compiled, unit, allow_methods=True))
    trim = TRIM_IDR.read_text()
    require(re.search(r'^\s*0001:[0-9A-Fa-f]+\s+sysutils\.Trim_0040C188\s*$', trim, re.M),
            'Pinned Trim symbol is missing')
    for symbol, va, size in (
        ('TntWideStrUtils.WStrLCopy', 0x8D3F20, 43),
        ('TntWideStrUtils.WStrScan', 0x8D3F4C, 22),
        ('TntWindows._ExactStrCopyW', 0x8D3948, 0),
        ('TntWindows._ExactCopySubPaths', 0x8D3960, 0),
        ('TntWindows._HandlePathLengthResult', 0x8D39C0, 256),
        ('TntWindows.Tnt_CreateFileW', 0x8D3BF0, 149),
        ('TntWindows.Tnt_GetFullPathNameW', 0x8D3AC0, 297),
        ('SysUtils.Trim', 0x40C188, 79),
        ('TntSysUtils.WideLibraryErrorMessage', 0x8E550C, 291),
        ('TntSysUtils.WideFileCreate', 0x8E5480, 35),
        ('TntSysUtils.WideFileOpen', 0x8E54A4, 60),
        ('TntSysUtils.WideExpandFileName', 0x8E5448, 56),
        ('TntSysUtils.WideSysErrorMessage', 0x8E54E0, 24),
        ('TntSysUtils.WideException.CreateFmt', 0x8E53BC, 139),
    ):
        candidates = mapped[1, symbol.casefold()]
        if symbol == 'SysUtils.Trim':
            # Map has both overloads. The WideString overload takes WideString
            # length, clear and copy paths, checked below against native code.
            require(0x408800 in candidates and 0x40C188 in idr[symbol.casefold()],
                    'WideString Trim overload is absent')
            ca = 0x408800
        else:
            ca, = candidates
        upper = min(int(owner) for owner in index['ranges'] if int(owner) > va)
        if va == 0x8D3F4C:
            # The historical index splits the loop at its comparison. This
            # complete byte/CFG witness binds a retained call and adds no credit.
            code, raw = (v.image_bytes(pe, at, size) for pe, at in ((compiled, ca), (native, va)))
            require(ca+size <= bounds[ca]['upper_bound'] and code == raw and raw[-1:] == b'\xc3',
                    'Complete UTF-16 character scan differs')
        elif va == 0x8E53BC:
            code, raw = (v.image_bytes(pe, at, size) for pe, at in ((compiled, ca), (native, va)))
            require(ca+size <= bounds[ca]['upper_bound'] and va+size <= upper and raw[-3:] == b'\xc2\x08\x00',
                    'Wide exception creation extent differs')
        else:
            code, _ = v.s.managed.bounded(compiled, ca, bounds[ca]['upper_bound'], handler)
            raw, _ = v.s.managed.bounded(native, va, upper, KERNEL)
        require(len(code) == len(raw) and (not size or len(code) == size), 'Helper body extent differs: ' + symbol)
        c_fields = REG.code_fields(compiled, ca, len(code))[1]
        n_fields = REG.code_fields(native, va, len(raw))[1]
        local = dict(pairs)
        for offset, field in c_fields.items():
            if ca <= field.target < ca + len(code):
                continue
            target = n_fields[offset].target
            if field.target in local:
                require(local[field.target] == target, 'Conflicting retained dependency in ' + symbol)
                continue
            win32 = imports[0](field.target)
            same_import = win32 and win32 == imports[1](target)
            same_name = any(idr[name] == {target} for name in names.get(field.target, ()))
            require(field.kind == 'relative_branch' and (same_import or same_name),
                    f'Unproved dependency in {symbol} at {offset:#x}: {field.target:#x} -> {target:#x}')
            local[field.target] = target
        if symbol == 'SysUtils.Trim':
            for offset, name in ((0xB, 'system.@wstrlen'), (0x2C, 'system.@wstrclr'),
                                 (0x46, 'system.@wstrcopy')):
                require(c_fields[offset].target in mapped[1, name] and n_fields[offset].target in idr[name],
                        'Trim is not the WideString overload')
        patches = v.prove_body(code, ca, compiled, raw, va, native, local, finally_handlers=(KERNEL,))
        evidence = dict(kind='Full retained TNT helper body with exact native call and data roles', symbol=symbol,
                        size=len(raw), native_sha256=v.sha(raw), patches=patches)
        require(pairs.setdefault(ca, va) == va, 'Conflicting retained helper owner')
        yield ca, va, evidence


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    yield from primitive_and_file_bindings(compiled, native, mapped, idr, map_text, pairs, index)
    yield LISTBOX.loader(compiled, native, mapped, idr, index)
    yield from scalar_bindings(compiled, native, mapped)
    yield from helper_bindings(compiled, native, mapped, idr, map_text, pairs, index)
    ca, = mapped[1, 'tntclasses.ttntfilestream.create']
    fields = [REG.code_fields(pe, at, 396)[1] for pe, at in ((compiled, ca), (native, CONSTRUCTOR))]
    yield from constructor_metadata(compiled, native, mapped, fields)
