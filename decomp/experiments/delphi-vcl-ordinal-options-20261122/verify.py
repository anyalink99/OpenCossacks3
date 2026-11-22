"""Bind Delphi VCL table storage to detailed MAP and native consumers."""
import argparse
import csv
import importlib.util
from pathlib import Path
import re
import shutil
import struct
import subprocess
import tempfile

import pefile


HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent / 'delphi-dialogs-panel-data-20261122'
spec = importlib.util.spec_from_file_location('delphi_panel_ordinal_support', PREVIOUS / 'verify.py')
previous = importlib.util.module_from_spec(spec)
spec.loader.exec_module(previous)
from pascal_batch import ROOT, PROJECT, base, digest, read
from address_link import image_bytes, relocation_types
from recovery_scan_inputs import BASELINE
from physical import PREFIX, TOTAL, assembly, owners, payload


SEED = PROJECT / 'pascal-vcl-142'
SOURCES = {
    'Classes': PROJECT / 'pascal-fast-rtl-123/Classes.pas',
    'Graphics': SEED / 'Graphics.pas',
    'ToolWin': PROJECT / 'pascal-fast-vcl-129/ToolWin.pas',
    'Dialogs': SEED / 'Dialogs.pas',
    'ComCtrls': SEED / 'ComCtrls.pas',
}


def declarations(rows):
    texts = {unit: path.read_text(encoding='latin1') for unit, path in SOURCES.items()}
    for row in rows:
        pascal = texts[row['unit']]
        if row['method']:
            pascal = pascal.split(row['method'], 1)[1].split('\nbegin', 1)[0]
        pattern = rf'^\s*({row["symbol"]}\s*:\s*array\b[^=]+?=\s*\(([^)]+)\)\s*;)'
        (declaration, members), = re.findall(pattern, pascal, re.MULTILINE)
        yield declaration, [name.strip() for name in members.split(',')]


def compile_tables(rows, definitions, stage):
    names = [row['symbol'] for row in rows]
    slots = [f'(Addr:@{name}; Extent:SizeOf({name}))' for name in names]
    program = '\n'.join(['library VclOptionTables;', '{$H+}{$J+}',
        'uses Windows, CommCtrl, CommDlg, Classes, Graphics, Controls, Forms, ToolWin, Dialogs, ComCtrls;',
        'const', *(definition for definition, _ in definitions),
        'type TSlot = packed record Addr: Pointer; Extent: Cardinal; end;',
        f'const Slots: array[0..{len(names)-1}] of TSlot = (', ',\n'.join(slots), ');',
        'function GetSlots: Pointer; begin Result := @Slots; end;',
        'exports GetSlots; begin end.', ''])
    body = program.encode('latin1')
    (stage / 'VclOptionTables.dpr').write_bytes(body)
    compiler = PROJECT / 'tools/Delphi7/bin/DCC32.EXE'
    layer = read(PROJECT / 'project-manifest/layers/base-pascal.json')
    assert digest(compiler.read_bytes()) == layer['compiler_sha256']
    resources = [PROJECT / 'pascal-fast-rtl-123' / name
                 for name in ('BUTTONS.RES', 'EXTDLGS.RES', 'CONTROLS.RES')]
    for resource in resources:
        shutil.copyfile(resource, stage / resource.name)
    lib = PROJECT / 'tools/Delphi7/lib'
    command = [str(compiler), '-B', '-Q', '-GD', '-U' + str(lib), 'VclOptionTables.dpr']
    result = subprocess.run(command, cwd=stage, capture_output=True, check=False)
    if result.returncode:
        raise ValueError((result.stdout + result.stderr).decode(errors='replace'))
    image = pefile.PE(data=(stage/'VclOptionTables.dll').read_bytes())
    entries = base.map_entries((stage/'VclOptionTables.map').read_text(encoding='latin1'), image)
    exp, = [entry for entry in image.DIRECTORY_ENTRY_EXPORT.symbols if entry.name == b'GetSlots']
    at = exp.address + image.OPTIONAL_HEADER.ImageBase
    relocs = relocation_types(image)
    code = image_bytes(image, at, 6)
    assert code[0] == 0xb8 and code[5] == 0xc3 and relocs.get(at+1) == 3
    symbols = {row['symbol'].casefold(): row['address'] for row in entries
               if row['symbol'].casefold().startswith('vcloptiontables.')}
    table, = struct.unpack_from('<I', code, 1)
    assert symbols['vcloptiontables.getslots'] == at and symbols['vcloptiontables.slots'] == table
    compiled = {}
    for i, name in enumerate(names):
        slot = table + i*8
        addr, size = struct.unpack('<II', image_bytes(image, slot, 8))
        assert relocs.get(slot) == 3 and addr == symbols['vcloptiontables.' + name.casefold()]
        assert size == rows[i]['size'] and all(addr+j not in relocs for j in range(size))
        compiled[name] = addr, image_bytes(image, addr, size)
    return compiled, digest(body), [compiler, *resources]


def materialize(project, native, opaque, rows, definitions, compiled, taken):
    native_relocs = relocation_types(native)
    with previous.RESIDUE.open(encoding='ascii', newline='') as handle:
        residual = list(csv.DictReader(handle, delimiter='\t'))
    spans = [r for row in read(ROOT/'recovery/accepted.json')['functions'] for r in row['ranges']]
    for row, (_, members) in zip(rows, definitions):
        name, unit, size = row['symbol'], row['unit'], row['size']
        va, witness = int(row['va'], 16), int(row['witness'], 16)
        lo = native.get_offset_from_rva(va-project['image_base'])
        addr, data = compiled[name]
        assert len(data) == size == 4*len(members)
        assert native_relocs.get(witness) == 3
        assert previous.shared.word(native, witness) == va
        assert image_bytes(native, witness-4, 11) == bytes.fromhex(row['context'])
        assert all(va+j not in native_relocs for j in range(size))
        assert opaque[lo:lo+size] == image_bytes(native, va, size) == data
        assert any(int(d['start_va'], 16) <= va and va+size <= int(d['end_va_exclusive'], 16)
                   and d['reason'] == 'unbound storage' for d in residual)
        assert not any(a < va+size and va < b for a,b in spans)
        assert not any(a < lo+size and lo < b for a,b in taken)
        taken.append((lo, lo+size))
        values = [v for (v,) in struct.iter_unpack('<I', data)]
        assert payload(values) == data
        if name == 'IconIDs':
            assert all(0 <= value <= 0xffff for value in values)
        symbol = f'{unit}.{name}'
        asm = assembly(symbol, members, values)
        interval = dict(source=PREFIX+f'{va:08x}.asm', va=va, file_offset=lo, size=size,
            source_sha256=digest(asm), baseline_sha256=digest(data), instructions=0,
            reassembled_instructions=0, reassembled_bytes=0, opaque_instruction_bytes=0, fallbacks=[])
        yield dict(symbol=symbol, source=SOURCES[unit].relative_to(ROOT).as_posix(), interval=interval,
            member_names=members, values=values, compiled_map_symbol='VclOptionTables.'+name,
            compiled_va=addr, native_relocation=witness)


def verify(install):
    manifest = PROJECT/'project.json'
    project = read(manifest)
    native = base.engine.load_image()
    baseline = bytes(native.__data__)
    assert digest(baseline) == BASELINE == project['original_sha256']
    opaque = (PROJECT/'opaque.bin').read_bytes()
    assert digest(opaque) == project['opaque_sha256']
    old = [row for row in project['chunks'] if row['source'].startswith(PREFIX)]
    taken = [(r['file_offset'], r['file_offset']+r['size']) for r in project['chunks']
             if not r['source'].startswith(PREFIX)]
    proof = HERE/'proof.json'
    if install:
        assert not old and not proof.exists()
    rows = read(HERE/'tables.json')
    assert read(HERE/'cases.json') == [dict(va=int(row['va'], 16), size=row['size'],
        symbol=f"{row['unit']}.{row['symbol']}") for row in rows]
    definitions = list(declarations(rows))
    with tempfile.TemporaryDirectory(prefix='vcl-options-', dir=ROOT/'.local') as folder:
        compiled, source_hash, pins = compile_tables(rows, definitions, Path(folder))
    tables = list(materialize(project, native, opaque, rows, definitions, compiled, taken))
    poison = previous.poison_test(project, opaque, tables)
    assert poison['restored_byte_count'] == TOTAL
    files = [Path(__file__), HERE/'physical.py', HERE/'cases.json', HERE/'tables.json',
             PREVIOUS/'verify.py', PREVIOUS/'physical.py', previous.RESIDUE,
             ROOT/'decomp/decomp.py', *SOURCES.values(), *pins]
    # The local pinned compiler binary is independently checked by the
    # fresh verifier and its hash is carried in the proof.
    compiler = pins[0]
    inputs = {p.relative_to(ROOT).as_posix():digest(p.read_bytes()) for p in files if p != compiler}
    receipt = dict(module=HERE.name, functions=[], physical_bytes=TOTAL, image_sha256=BASELINE,
        tables=tables, poison=poison, inputs=inputs, probe_source_sha256=source_hash,
        compiler_sha256=digest(compiler.read_bytes()),
        pins=dict(index_sha256=digest(previous.shared.FIXED_INDEX.read_bytes())))
    raw = base.encode(receipt)
    chunks = [table['interval'] for table in tables]
    if install:
        assert all(not (PROJECT / row['source']).exists() for row in chunks)
        for table in tables:
            (PROJECT/table['interval']['source']).write_bytes(
                assembly(table['symbol'], table['member_names'], table['values']))
        project['chunks'].extend(chunks)
        proof.write_bytes(raw)
        manifest.write_bytes(base.v.ENC(project))
    else:
        assert old == chunks and proof.read_bytes() == raw
    result = owners(lambda path:(ROOT/path).read_bytes(), project, baseline)
    assert len(result) == len(rows) and sum(row['size'] for row in result) == TOTAL
    print(f'{TOTAL} unique Delphi option DATA bytes from typed MAP slots and poisoned replay')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    verify(parser.parse_args().install)
