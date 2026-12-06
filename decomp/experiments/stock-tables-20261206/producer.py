"""Compile the two stock Delphi local constants and bind their owned DATA slices."""
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

import pefile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'
STOCK = ROOT / 'decomp/reference/delphi7/Source'
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from library_batch import map_entries
from source_data import data_section, require

# size in Delphi, owned prefix, native VA, file offset, relocated indexed-read field
TABLES = (
    ('CRangeToType', 18, 8, 0x8F2FF0, 0x4F21F0, 0x41DFF7),
    ('ModeMap', 8, 8, 0x8F3F84, 0x4F3184, 0x497079),
)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def declaration(text, pattern):
    result, = re.findall(pattern, text, re.S | re.M)
    return result


def sources():
    variants = (STOCK / 'Rtl/Sys/Variants.pas').read_bytes()
    controls = (STOCK / 'Vcl/Controls.pas').read_bytes()
    vr = declaration(variants, rb'^procedure _VarFromInt\([^;\n]+;[^\n]+\);\s+const\s+(CRangeToType:\s*array\s*\[-4\.\.4\] of TVarType\s*=\s*\(.*?\);)')
    cm = declaration(controls, rb'^procedure SetImeMode\([^\n]+\);\s+const\s+(ModeMap:\s*array\s*\[imSAlpha\.\.imHanguel\] of Byte\s*=.*?\);)')
    enum = declaration(controls, rb'^  (TImeMode = \(imDisable.*?\);)')
    return (b'library StockTables;\nuses Imm;\ntype ' + enum + b'\nconst ' + vr + b'\n' + cm +
            b'\nfunction RangeAddress: Pointer; begin Result := @CRangeToType end;\n'
            b'function ModeAddress: Pointer; begin Result := @ModeMap end;\n'
            b'exports RangeAddress, ModeAddress;\nbegin end.\n')


def compile_tables(directory, program):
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
    (directory / 'StockTables.dpr').write_bytes(program)
    require(not (dcc.parent / 'dcc32.cfg').exists(), 'Unexpected compiler configuration')
    command = [str(dcc), '-B', '-Q', '-GD', '-U' + str(dcc.parents[1] / 'lib'), 'StockTables.dpr']
    result = subprocess.run(command, cwd=directory, capture_output=True, timeout=60)
    log = result.stdout + result.stderr
    (directory / 'compiler.log').write_bytes(log)
    require(result.returncode == 0, log.decode('latin1'))
    dll = (directory / 'StockTables.dll').read_bytes()
    mp = (directory / 'StockTables.map').read_bytes()
    with pefile.PE(data=dll) as pe:
        entries = map_entries(mp.decode('latin1'), pe)
        getters = {e.name.decode(): e.address for e in pe.DIRECTORY_ENTRY_EXPORT.symbols}
        objects = []
        for (name, extent, *_), getter in zip(TABLES, ('RangeAddress', 'ModeAddress')):
            address, = {r['address'] for r in entries if r['symbol'].lower() == 'stocktables.' + name.lower()
                        and r['segment'] == 2}
            require(pe.get_data(getters[getter], 6) == b'\xb8' + address.to_bytes(4, 'little') + b'\xc3',
                    'MAP and exported address disagree: ' + name)
            offset = data_section(pe, address, extent)
            objects.append((address, dll[offset:offset + extent]))
    return objects, dict(compiler_sha256=cfg['compiler_sha256'], dpr_sha256=sha(program),
                         dll_sha256=sha(dll), map_sha256=sha(mp))


def bind(objects, manifest, native):
    require(sha(native) == manifest['original_sha256'], 'Different native reference')
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    bodies = [r for layer in layers for r in layer['functions']]
    accepted = json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions']
    idr = (ROOT / 'derived/cossacks_idr.map').read_text(encoding='latin1')
    rows = []
    with pefile.PE(data=native) as pe:
        base = pe.OPTIONAL_HEADER.ImageBase
        relocs = {base + e.rva for block in pe.DIRECTORY_ENTRY_BASERELOC for e in block.entries if e.type == 3}
        for spec, (compiled, data), opcode, bias, reader in zip(
                TABLES, objects, (bytes.fromhex('0fbec3668b0445'), bytes.fromhex('33d28ad30fb692')),
                (8, -4), ('variants.@VarFromInt_0041DFD0', 'Controls.SetImeMode_00496FC8')):
            name, extent, size, va, offset, field = spec
            require(reader in idr and field in relocs and
                    pe.get_data(field - base - len(opcode), len(opcode) + 4) ==
                    opcode + (va + bias).to_bytes(4, 'little'), 'Native indexed read differs: ' + name)
            require(data_section(pe, va, extent) == offset and len(data) == extent and
                    native[offset:offset + extent] == data, 'Native table differs: ' + name)
            path = 'stock-table-data/' + name + '.asm'
            others = [r for r in manifest['chunks'] if r['source'] != path] + bodies
            require(all(r['file_offset'] >= offset + size or r['file_offset'] + r['size'] <= offset
                        for r in others), 'Overlapping installed owner: ' + name)
            require(all(hi <= va or va + size <= lo for r in accepted for lo, hi in r['ranges']),
                    'Overlapping accepted body: ' + name)
            payload = data[:size]
            asm = ('; Generated by Delphi 7 from ' + reader.split('.')[0] + '.' + name +
                   '\nbits 32\ndb ' + ', '.join(str(x) for x in payload) + '\n').encode('ascii')
            row = dict(source=path, va=va, file_offset=offset, size=size, baseline_sha256=sha(payload),
                       source_sha256=sha(asm), fallbacks=[], instructions=0, opaque_instruction_bytes=0,
                       reassembled_bytes=0, reassembled_instructions=0)
            rows.append((row, asm, dict(symbol=name, compiled_va=compiled, compiled_size=extent,
                                        va=va, file_offset=offset, reader=reader, relocation=field,
                                        installed_bytes=payload.hex())))
    return rows
