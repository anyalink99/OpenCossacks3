"""Verify the registry exception class, resources and live locale dependencies."""
from pathlib import Path
import re

from address_link import address_fields, relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import read, require, v


DELPHI = v.D / 'reference/delphi7/Source'
CONSTS = DELPHI / 'Vcl/Consts.pas'
RTL_CONSTS = DELPHI / 'Rtl/Common/RTLConsts.pas'
REGISTRY = v.D / 'recovered/pascal-fast-vcl-129/Registry.pas'
SYSUTILS = v.D / 'recovered/pascal-fast-sysutils-106/SysUtils.pas'
EXPERIMENTS = v.D / 'experiments'
LOCALE = EXPERIMENTS / 'fast-rtl-123/typed_locale.py'
IDR = LOCALE.with_name('native-identities.map')
FROZEN = EXPERIMENTS / 'fast-vcl-129/proof.json'
METADATA = v.D / 'reference/delphi_metadata.json'
INPUTS = Path(__file__).resolve(), CONSTS, RTL_CONSTS, SYSUTILS, LOCALE, IDR, FROZEN, METADATA


def class_header(image, cell, expected):
    relocs = relocation_types(image)
    vmt = v.s.ptr(image, cell)
    require(cell == vmt - 76 and relocs.get(cell) == 3 and relocs.get(vmt - 44) == 3,
            'Class does not have relocated self and name slots')
    text = v.s.ptr(image, vmt - 44)
    length = v.image_bytes(image, text, 1)[0]
    name = v.image_bytes(image, text + 1, length).decode('ascii')
    size = v.s.ptr(image, vmt - 40)
    require(name == expected and size == 12, 'Registry exception layout differs: ' + name)
    return dict(vmt=vmt, cell=cell, name=name, size=size,
                sha256=v.sha(v.image_bytes(image, cell, 76)))


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = REGISTRY.read_text(encoding='latin1')
    require('ERegistryException = class(Exception);' in source, 'Registry exception class has a different parent')
    meta = read(METADATA)
    require(meta['input_sha256'] == v.sha(native.__data__), 'Registry VMT metadata input changed')
    metadata, = [row for row in meta['classes'] if row['name'] == 'ERegistryException' and row['vmt_header'] == 0x449D98]
    classes = []
    for image, cell in ((compiled, 0x428FDC), (native, 0x449D98)):
        child = class_header(image, cell, 'ERegistryException')
        parent_cell = v.s.ptr(image, child['vmt'] - 36)
        require(relocation_types(image).get(child['vmt'] - 36) == 3, 'Missing relocated parent class')
        parent = class_header(image, parent_cell, 'Exception')
        classes.append(dict(child=child, parent=parent))
    require(classes[1]['child']['vmt'] == metadata['vmt'] and classes[1]['parent']['vmt'] == metadata['parent'],
            'Native Registry exception metadata disagrees with VMTs')
    yield 0x428FDC, 0x449D98, dict(kind='Named ERegistryException and Exception VMTs', classes=classes)

    hinstance, = mapped[2, 'sysinit.hinstance']
    for method, offset, name, constants, expected_cell in (
        ('ReadError', 0x13, 'SInvalidRegType', CONSTS, 0x8FC0EC),
        ('TRegistry.PutData', 0x49, 'SRegSetDataFailed', RTL_CONSTS, 0x8FC464),
        ('TRegistry.GetData', 0x43, 'SRegGetDataFailed', RTL_CONSTS, 0x8FCDF8),
    ):
        body = source.split(method + '(', 1)[1].split('\nend;', 1)[0]
        require(f'CreateResFmt(@{name}' in body, 'Pascal registry error changed')
        literal, = re.findall(r"^\s*" + name + r"\s*=\s*'((?:''|[^'])*)';", constants.read_text(encoding='latin1'), re.M)
        expected_text = literal.replace("''", "'")
        symbol = 'registry.' + method.casefold()
        ca, = mapped[1, symbol]
        va, = idr[symbol]
        size = index['ranges'][str(va)]['chunks'][0]['end'] - va
        evidence = []
        for image, at, owner in ((compiled, ca, hinstance), (native, va, 0x8FD668)):
            code = v.image_bytes(image, at, size)
            field, = [entry for entry in address_fields(v.decode(code, at), at, image) if entry.offset == offset]
            require(field.kind == 'image_memory' and field.read_width == 4 and
                    relocation_types(image).get(field.target) == 3, 'Wrong resource descriptor load')
            descriptor = v.s.ptr(image, field.target)
            require(resource_string_identity(image, descriptor) == (owner, {0: expected_text}),
                    'Registry error text or module differs')
            evidence.append(dict(cell=field.target, descriptor=descriptor, owner=owner, text=expected_text))
        require(evidence[1]['cell'] == expected_cell, 'Native registry error cell moved')
        yield evidence[0]['cell'], evidence[1]['cell'], dict(kind='Complete registry error resource', name=name,
                                                           evidence=evidence)

    entries = v.s.base.b.b.b.map_entries(map_text, compiled)
    names = {row['symbol']: row['address'] for row in entries}
    sysutils = SYSUTILS.read_text(encoding='latin1')
    locale = v.load('_registry_locale_contract', LOCALE)
    spans, evidence = locale.pin(compiled, native, names, index, v.s, sysutils, IDR.read_text(), FROZEN)
    row, = [span for span in spans if span['symbol'] == 'SysUtils.SysLocale']
    require(v.s.ptr(compiled, 0x459248) == row['rebuilt'] and v.s.ptr(native, 0x8FCDE0) == row['native'],
            'GetKeyInfo locale cell references a different structure')
    require(relocation_types(compiled).get(0x459248) == relocation_types(native).get(0x8FCDE0) == 3,
            'GetKeyInfo locale cell lacks HIGHLOW relocation')
    yield 0x459248, 0x8FCDE0, dict(kind='Initialized SysLocale with FarEast byte at offset 12', evidence=evidence[0])

    require('Win32Platform := dwPlatformId;' in sysutils and 'if GetVersionEx(OSVersionInfo) then' in sysutils,
            'Win32Platform initializer differs')
    evidence = []
    for image, (at,), cell in ((compiled, mapped[1, 'sysutils.initplatformid'], 0x45923C),
                               (native, idr['sysutils.initplatformid'], 0x8FCDB8)):
        code = v.image_bytes(image, at, 32)
        relocs = relocation_types(image)
        require(code[:15] == bytes.fromhex('81c46cffffffc704249400000054e8') and
                code[19:28] == bytes.fromhex('85c074508b442410a3') and
                relocs.get(at + 28) == relocs.get(cell) == 3, 'OSVERSIONINFOA platform store differs')
        thunk = at + 19 + int.from_bytes(code[15:19], 'little', signed=True)
        require(import_thunks(image)(thunk) == (b'kernel32.dll', b'GetVersionExA'), 'Wrong platform API')
        target = v.s.ptr(image, at + 28)
        require(v.s.ptr(image, cell) == target, 'Wrong Win32Platform import cell')
        locale.writable(image, target, 4)
        evidence.append(dict(initializer=at, variable=target, cell=cell, thunk=thunk))
    require(mapped[2, 'sysutils.win32platform'] == {evidence[0]['variable']}, 'Win32Platform MAP differs')
    yield 0x45923C, 0x8FCDB8, dict(kind='Live OSVERSIONINFOA dwPlatformId', evidence=evidence)
