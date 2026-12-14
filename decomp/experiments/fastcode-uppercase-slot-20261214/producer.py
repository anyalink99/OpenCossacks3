"""Compile FastcodeUpperCaseIA32 and its GCFastCodeDispatchInit import cell with Delphi 7."""
import hashlib
import json
import struct
import subprocess
import sys
from pathlib import Path

import pefile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'
SYSUTILS_SRC = 'decomp/reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
RTL_LAYER = 'decomp/recovered/project-manifest/layers/0804-pascal-rtl-ansi-buffers-20261121.json'
FASTCODE_LAYER = 'decomp/recovered/project-manifest/layers/1271-pascal-game-template-bodies-FastCodeDispatch-20261128.json'
PREFIX = 'fastcode-uppercase-data/'
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from library_batch import map_entries
from source_data import require

UPPERCASE_VA = 0x0040BCEC
SLOT_VA = 0x008F2C9C
SLOT_OFF = 0x4F1E9C
CELL_VA = 0x008FC01C
CELL_OFF = 0x4FB21C
READER_VA = 0x00417930
READER_PATCH_OFF = 250


def relocated_data_offset(pe, va, size=4):
    base = pe.OPTIONAL_HEADER.ImageBase
    rva = va - base
    sec, = (s for s in pe.sections if s.Name.rstrip(b'\0') == b'DATA')
    require(sec.VirtualAddress <= rva and rva + size <= sec.VirtualAddress + sec.SizeOfRawData,
            f'Address {va:#x} outside DATA section')
    return sec.PointerToRawData + (rva - sec.VirtualAddress)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def sources():
    return (
        b'library FastcodeUpperCaseSlot;\n'
        b'type\n'
        b'  FastcodeUpperCaseFunction = function(const S: string): string;\n'
        b'function UpperCase(const S: string): string;\n'
        b'var Ch: Char; L: Integer; SourceCursor, DestCursor: record P: PChar end;\n'
        b'begin\n'
        b'  L := Length(S); SetLength(Result, L);\n'
        b'  SourceCursor.P := Pointer(S); DestCursor.P := Pointer(Result);\n'
        b'  while L <> 0 do begin\n'
        b'    Ch := SourceCursor.P^;\n'
        b'    if (Ch >= \'a\') and (Ch <= \'z\') then Dec(Ch, 32);\n'
        b'    DestCursor.P^ := Ch; Inc(SourceCursor.P); Inc(DestCursor.P); Dec(L);\n'
        b'  end;\n'
        b'end;\n'
        b'function AltUpperCase(const S: string): string;\n'
        b'begin\n'
        b'  Result := S;\n'
        b'end;\n'
        b'const\n'
        b'  FastcodeUpperCaseIA32: FastcodeUpperCaseFunction = UpperCase;\n'
        b'  dep_008F2C9C: Pointer = @@FastcodeUpperCaseIA32;\n'
        b'function SlotAddress: Pointer; begin Result := @@FastcodeUpperCaseIA32 end;\n'
        b'function CellAddress: Pointer; begin Result := @dep_008F2C9C end;\n'
        b'exports UpperCase, AltUpperCase, SlotAddress, CellAddress;\n'
        b'begin end.\n'
    )


def compile_slots(directory, program):
    directory.mkdir(parents=True, exist_ok=False)
    cfg = json.loads((REC / 'project-manifest/layers/base-pascal.json').read_bytes())
    dcc = REC / cfg['compiler']
    require(sha(dcc.read_bytes()) == cfg['compiler_sha256'], 'Different Delphi compiler')
    for key in ('compiler_support', 'libraries'):
        ref = cfg[key]
        contents = (REC / ref['path']).read_bytes()
        require(sha(contents) == ref['sha256'], 'Changed toolchain inventory')
        for item in json.loads(contents):
            require(sha((REC / item['path']).read_bytes()) == item['sha256'],
                    'Changed compiler input ' + item['path'])
    (directory / 'FastcodeUpperCaseSlot.dpr').write_bytes(program)
    require(not (dcc.parent / 'dcc32.cfg').exists(), 'Unexpected compiler configuration')
    command = [str(dcc), '-B', '-Q', '-GD', '-U' + str(dcc.parents[1] / 'lib'), 'FastcodeUpperCaseSlot.dpr']
    result = subprocess.run(command, cwd=directory, capture_output=True, timeout=60)
    log = result.stdout + result.stderr
    (directory / 'compiler.log').write_bytes(log)
    require(result.returncode == 0, log.decode('latin1'))
    dll = (directory / 'FastcodeUpperCaseSlot.dll').read_bytes()
    mp = (directory / 'FastcodeUpperCaseSlot.map').read_bytes()
    with pefile.PE(data=dll) as pe:
        base = pe.OPTIONAL_HEADER.ImageBase
        entries = map_entries(mp.decode('latin1'), pe)
        getters = {e.name.decode(): e.address for e in pe.DIRECTORY_ENTRY_EXPORT.symbols}
        relocs = {base + e.rva for block in pe.DIRECTORY_ENTRY_BASERELOC for e in block.entries if e.type == 3}
        fn_va = base + getters['UpperCase']
        alt_va = base + getters['AltUpperCase']
        objects = {}
        for name, getter in (('FastcodeUpperCaseIA32', 'SlotAddress'), ('dep_008F2C9C', 'CellAddress')):
            addr, = {r['address'] for r in entries
                     if r['symbol'].lower() == 'fastcodeuppercaseslot.' + name.lower() and r['segment'] == 2}
            require(pe.get_data(getters[getter], 6) == b'\xb8' + addr.to_bytes(4, 'little') + b'\xc3',
                    'MAP and exported address disagree: ' + name)
            require(addr in relocs, 'Compiled DATA pointer lacks HIGHLOW: ' + name)
            offset = relocated_data_offset(pe, addr, 4)
            target = struct.unpack_from('<I', dll, offset)[0]
            objects[name] = dict(address=addr, target=target, data=dll[offset:offset + 4])
    return objects, dict(upper_va=fn_va, alt_va=alt_va, compiler_sha256=cfg['compiler_sha256'],
                         dpr_sha256=sha(program), dll_sha256=sha(dll), map_sha256=sha(mp))


def bind(objects, info, manifest, native):
    require(sha(native) == manifest['original_sha256'], 'Different native reference')
    require(objects['FastcodeUpperCaseIA32']['target'] == info['upper_va'], 'Slot does not target UpperCase')
    require(objects['dep_008F2C9C']['target'] == objects['FastcodeUpperCaseIA32']['address'],
            'Import cell does not target FastcodeUpperCaseIA32')
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    bodies = [r for layer in layers for r in layer['functions']]
    accepted = json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions']
    uc_matches = [r for r in bodies if r.get('va') == UPPERCASE_VA and r.get('map_symbol') == 'RTLAnsiBuffersProbe.UpperCase']
    require(len(uc_matches) == 1, 'Installed RTLAnsiBuffersProbe.UpperCase missing at 0x0040BCEC')
    fc_matches = [r for r in bodies if r.get('va') == READER_VA and r.get('name') == 'FastCodeDispatchInit']
    require(len(fc_matches) == 1, 'Installed FastCodeDispatchInit missing at 0x00417930')
    patches = [pt for pt in fc_matches[0]['link_proof']['patches']
               if pt.get('offset') == READER_PATCH_OFF and pt.get('native_target') == CELL_VA]
    require(len(patches) == 1, 'Pinned FastCodeDispatchInit reader patch for 0x008FC01C missing')
    rows = []
    with pefile.PE(data=native) as pe:
        base = pe.OPTIONAL_HEADER.ImageBase
        relocs = {base + e.rva for block in pe.DIRECTORY_ENTRY_BASERELOC for e in block.entries if e.type == 3}
        reader_bytes = pe.get_data(READER_VA + READER_PATCH_OFF - 1 - base, 7)
        require(reader_bytes == b'\xa1' + struct.pack('<I', CELL_VA) + b'\x8b\x00',
                'Native mov eax,[0x8FC01C]; mov eax,[eax] differs')
        specs = (
            ('FastcodeUpperCaseIA32', SLOT_VA, SLOT_OFF, UPPERCASE_VA, 'FastcodeUpperCaseUnit.FastcodeUpperCaseIA32',
             'RTLAnsiBuffersProbe.UpperCase'),
            ('dep_008F2C9C', CELL_VA, CELL_OFF, SLOT_VA, 'GCFastCodeDispatchInit.dep_008F2C9C',
             'FastcodeUpperCaseUnit.FastcodeUpperCaseIA32'),
        )
        for name, va, offset, target_va, symbol, target_sym in specs:
            require(va in relocs, 'Native pointer cell lacks HIGHLOW: ' + name)
            require(relocated_data_offset(pe, va, 4) == offset, 'DATA offset mismatch: ' + name)
            payload = struct.pack('<I', target_va)
            require(native[offset:offset + 4] == payload, 'Native bytes differ: ' + name)
            path = PREFIX + name + '.asm'
            others = [r for r in manifest['chunks'] if r['source'] != path] + bodies
            require(all(r['file_offset'] >= offset + 4 or r['file_offset'] + r['size'] <= offset for r in others),
                    'Overlapping installed owner: ' + name)
            require(all(hi <= va or va + 4 <= lo for r in accepted for lo, hi in r['ranges']),
                    'Overlapping accepted body: ' + name)
            asm = (f'; Generated by Delphi 7 from {symbol} -> {target_sym}\n'
                   f'bits 32\ndd 0x{target_va:08x}\n').encode('ascii')
            row = dict(source=path, va=va, file_offset=offset, size=4, baseline_sha256=sha(payload),
                       source_sha256=sha(asm), fallbacks=[], instructions=0, opaque_instruction_bytes=0,
                       reassembled_bytes=0, reassembled_instructions=0)
            rows.append((row, asm, dict(name=name, symbol=symbol, target_symbol=target_sym,
                                        compiled_va=objects[name]['address'], compiled_target=objects[name]['target'],
                                        va=va, file_offset=offset, target_va=target_va,
                                        installed_bytes=payload.hex())))
    return rows
