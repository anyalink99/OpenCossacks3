"""Identify the cached version, its Delphi string literal, and the retained RTL call."""
import re
import struct

from address_link import relocation_types
from call_bindings import import_thunks
from trial import require, v


HERE = v.D / 'experiments'
IDENTITY_MAP = HERE / 'fast-sysutils-138/native-identities.map'
NESTED_BOUNDS = HERE / 'save-replay-10/scalar_result_bounds.py'
SYSUTILS = v.D / 'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
bounded = v.load('_file_version_finally_bounds', NESTED_BOUNDS).bounded
VERSION_IMPORTS = {
    0x42: b'GetFileVersionInfoSizeA',
    0x77: b'GetFileVersionInfoA',
    0x91: b'VerQueryValueA',
}


def target(image, at):
    op, delta = struct.unpack('<Bi', v.image_bytes(image, at, 5))
    require(op == 0xE8, 'Expected direct call at ' + hex(at))
    return at + 5 + delta


def bindings(images, mapped, idr, map_text):
    source = SYSUTILS.read_text(encoding='latin1')
    implementation, = re.findall(r'function GetFileVersion\(const AFileName: string\): Cardinal;\s*var\b(.*?)\nend;', source, re.S)
    require(all(piece in implementation for piece in ('FileName := AFileName;', 'UniqueString(FileName);',
                'Result := Cardinal(-1);', 'Result:= FI.dwFileVersionMS;')), 'Retained GetFileVersion source ABI differs')
    ctrls = (v.D / 'recovered' / v.UNIT / 'ComCtrls.pas').read_text(encoding='latin1')
    require(re.search(r'\bComCtlVersion:\s*Integer;', ctrls) and
            'ComCtlVersion := GetFileVersion(comctl32);' in ctrls, 'Stock control version cache source differs')
    native_upper, = idr['sysutils.beep']
    c_fn, = mapped[1, 'sysutils.getfileversion']
    compiled_upper = v.code_symbols(map_text, images[0], 'SysUtils', allow_methods=True)[c_fn]['upper_bound']
    retained = []
    caches = []
    literals = []
    imports = []
    filename = b'comctl32.dll'
    header = struct.pack('<iI', -1, len(filename))
    for image, upper, lookup in zip(images, (compiled_upper, native_upper), (lambda name: mapped[1, name], lambda name: idr[name])):
        fn, = lookup('sysutils.getfileversion')
        handler, = lookup('system.@handlefinally')
        code, graph = bounded(image, fn, upper, handler, 2)
        require(len(code) == 229 and code[0x0C:0x0E] == b'\x8b\xd8'
                and code[0x1C:0x23] == bytes.fromhex('c745fcffffffff')
                and code[0x23:0x28] == bytes.fromhex('8d45f88bd3')
                and code[0x9A:0xA3] == bytes.fromhex('8b45ec8b40088945fc')
                and code[0xDD:] == bytes.fromhex('8b45fc5b8be55dc3'), 'GetFileVersion input or return ABI differs')
        thunks = import_thunks(image)
        for at, api in VERSION_IMPORTS.items():
            require(thunks(target(image, fn + at)) == (b'version.dll', api), 'Different version API call')
        retained.append(dict(start=fn, end=fn + len(code), graph=graph, sha256=v.sha(code)))
        caller, = lookup('comctrls.getcomctlversion')
        data = v.image_bytes(image, caller, 30)
        reloc = relocation_types(image)
        require(data[:2] == b'\x83\x3d' and data[6:10] == bytes.fromhex('00750fb8')
                and data[19] == 0xA3 and data[24] == 0xA1 and data[29] == 0xC3
                and all(reloc.get(caller + at) == 3 for at in (2, 10, 20, 25)), 'Cache test, write and result operands differ')
        cache, after_call, result = [v.s.ptr(image, caller + at) for at in (2, 20, 25)]
        require(cache == after_call == result and target(image, caller + 14) == fn, 'Version result does not populate this cache')
        section = image.get_section_by_rva(cache - image.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000,
                'Version cache is not writable data')
        literal = v.s.ptr(image, caller + 10)
        require(v.image_bytes(image, literal - 8, len(header) + len(filename) + 1) == header + filename + b'\0',
                'Control DLL Delphi string descriptor differs')
        caches.append(cache)
        literals.append(literal)
        imports.append(dict(caller=caller, operand=caller + 14))
    require(mapped[2, 'comctrls.comctlversion'] == {caches[0]}, 'Version cache MAP differs')
    yield retained[0]['start'], retained[1]['start'], dict(kind='Retained version.dll query with Delphi EAX ABI',
        addresses=retained, imports={at: name.decode('ascii') for at, name in VERSION_IMPORTS.items()})
    yield caches[0], caches[1], dict(kind='ComCtlVersion writable DWORD cache', addresses=caches, sites=imports)
    yield literals[0], literals[1], dict(kind='Pinned immutable Delphi DLL name', addresses=literals, value=filename.decode('ascii'))
