"""Bind the list-index resource and the retained Delphi RTL error path."""
from pathlib import Path
import re

from address_link import address_fields, closed_cfg, relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import read, require, v


DELPHI = v.D / 'reference/delphi7/Source/Rtl'
SYSTEM = DELPHI / 'Sys/System.pas'
CLASSES = DELPHI / 'Common/Classes.pas'
CONSTS = DELPHI / 'Common/RTLConsts.pas'
METADATA = v.D / 'reference/delphi_metadata.json'
CLASS_CHECK = v.D / 'experiments/vcl-registry-data-contract-20261119/registry_data.py'
INPUTS = Path(__file__).resolve(), SYSTEM, CLASSES, CONSTS, METADATA, CLASS_CHECK


def loader(compiled, native, mapped, idr, index):
    ca, = mapped[1, 'system.loadresstring']
    va, = idr['system.loadstr']
    require(va == 0x407AE0 and index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va + 87)],
            'Native resource loader extent differs')
    expected = [
        ('system.findresourcehinstance', 0x406F64),
        ('system.loadstring', 0x4013D0),
        ('system.@lstrfrompcharlen', 0x4054F0),
        ('system.@lstrfrompchar', 0x4055F8),
    ]
    normalized = []
    for image, at, size in ((compiled, ca, 86), (native, va, 87)):
        raw = v.image_bytes(image, at, size)
        code = bytearray(raw)
        decoded = v.decode(raw, at)
        fields = address_fields(decoded, at, image)
        closed_cfg(decoded, at, fields)
        calls = [field for field in fields if not at <= field.target < at + size]
        require(len(calls) == len(expected), 'Unexpected resource loader dependency')
        for field, (name, n_target) in zip(calls, expected):
            c_target, = mapped[1, name]
            require(field.kind == 'relative_branch' and field.target == (c_target if image is compiled else n_target),
                    'Wrong resource loader branch: ' + name)
            if name == 'system.loadstring':
                require(import_thunks(image)(field.target) == (b'user32.dll', b'LoadStringA'), 'Wrong Win32 string API')
            else:
                require(idr[name] == {n_target}, 'Ambiguous retained RTL call ' + name)
            code[field.offset:field.offset + field.width] = bytes(field.width)
        if image is native:
            require(code[:9] == bytes.fromhex('535681c404f0ffff50') and code[-9:-3] == bytes.fromhex('81c400100000') and
                    code[26:31] == bytes.fromhex('6800100000'), 'Native 4096-byte resource buffer differs')
            code[:9] = bytes.fromhex('535681c400fcffff')
            code[25:30] = bytes.fromhex('6800040000')
            code[-9:-3] = bytes.fromhex('81c400040000')
        normalized.append(bytes(code))
    require(normalized[0] == normalized[1], 'Resource loader instructions outside buffer sizing differ')
    return ca, va, dict(kind='Complete resource loader CFG and ANSI buffer roles',
                        compiled_size=86, native_size=87, compiled_buffer=1024, native_buffer=4096,
                        calls=expected, normalized_sha256=v.sha(normalized[0]))


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    system = SYSTEM.read_text(encoding='latin1')
    classes = CLASSES.read_text(encoding='latin1')
    require('LoadString(FindResourceHInstance(ResStringRec.Module^)' in system and
            'Result := PChar(ResStringRec.Identifier);' in system, 'Delphi loader roles differ')
    yield loader(compiled, native, mapped, idr, index)

    require('raise EStringListError.CreateFmt(Msg, [Data]) at ReturnAddr;' in classes and
            'EStringListError = class(Exception);' in classes, 'Typed string-list exception declaration differs')
    error_native = 0x4264D0
    match = mapped[1, 'classes.tstrings.error']
    error_compiled = 0x41A698
    require(error_compiled in match and error_native in idr['classes.tstrings.error'] and
            index['ranges'][str(error_native)]['chunks'] == [dict(start=error_native, end=error_native + 50)],
            'String-list error overload extent differs')
    extra = dict(pairs)
    for name, target in (('sysutils.exception.createfmt', 0x410E10), ('system.@raiseexcept', 0x404D54)):
        ca, = mapped[1, name]
        require(idr[name] == {target}, 'Ambiguous error runtime call')
        extra[ca] = target
    return_ca = error_compiled - 4
    require(return_ca in mapped[1, 'classes.returnaddr'], 'Nested ReturnAddr MAP entry changed')
    for image, at in ((compiled, return_ca), (native, error_native - 4)):
        require(v.image_bytes(image, at, 4) == bytes.fromhex('8b4504c3'),
                'Nested routine does not return parent frame caller')
    extra[return_ca] = error_native - 4
    exceptions = v.load('_listbox_exception_vmt', CLASS_CHECK)
    cc, nc = 0x416498, 0x4221DC
    c_class = exceptions.class_header(compiled, cc, 'EStringListError')
    n_class = exceptions.class_header(native, nc, 'EStringListError')
    metadata = read(METADATA)
    require(metadata['input_sha256'] == v.sha(native.__data__), 'Native exception metadata input changed')
    row, = [entry for entry in metadata['classes'] if entry['vmt'] == n_class['vmt']]
    require(row['name'] == n_class['name'] and row['size'] == n_class['size'] and row['parent_name'] == 'Exception',
            'Native string-list exception metadata differs')
    extra[cc] = nc
    left = v.image_bytes(compiled, error_compiled, 50)
    right = v.image_bytes(native, error_native, 50)
    patches = v.prove_body(left, error_compiled, compiled, right, error_native, native, extra)
    yield error_compiled, error_native, dict(kind='Complete TStrings.Error string overload and exception tail',
        compiled_class=c_class, native_class=n_class, patches=patches,
        compiled_sha256=v.sha(left), native_sha256=v.sha(right))

    literal, = re.findall(r"^\s*SListIndexError\s*=\s*'([^']+)';", CONSTS.read_text(encoding='latin1'), re.M)
    source = (v.D / 'recovered/pascal-vcl-142/StdCtrls.pas').read_text(encoding='latin1')
    require('if Len = LB_ERR then Error(SListIndexError, Index);' in source, 'Pascal bounds error role differs')
    cells = 0x4C58D0, 0x8FC920
    hinstance, = mapped[2, 'sysinit.hinstance']
    evidence = []
    for image, cell, owner in ((compiled, cells[0], hinstance), (native, cells[1], 0x8FD668)):
        require(relocation_types(image).get(cell) == 3, 'List error resource cell is not relocated')
        descriptor = v.s.ptr(image, cell)
        require(resource_string_identity(image, descriptor) == (owner, {0: literal}),
                'List index error string or owning module differs')
        evidence.append(dict(cell=cell, descriptor=descriptor, owner=owner, text=literal))
    yield *cells, dict(kind='Complete SListIndexError resource', evidence=evidence)
