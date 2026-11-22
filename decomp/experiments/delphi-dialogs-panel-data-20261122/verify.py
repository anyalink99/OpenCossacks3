"""Compile ordinal Pascal DATA tables and test installation into poisoned storage."""
import argparse
import csv
import importlib.util
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
import tempfile

import pefile


HERE = Path(__file__).resolve().parent
EXPERIMENTS = HERE.parent
RESIDUE = EXPERIMENTS / 'data-section-20261122/residual.tsv'
spec = importlib.util.spec_from_file_location('ordinal_table_support',
    EXPERIMENTS / 'delphi-registry-close-lifecycle-20261122/verify.py')
shared = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
from pascal_batch import ROOT, PROJECT, base, digest, read
from recovery_scan_inputs import BASELINE
from address_link import image_bytes, relocation_types
from physical import PREFIX, TOTAL, assembly, owners, payload


SEED = PROJECT / 'pascal-vcl-142'
SOURCES = {
    'Dialogs.ModalResults': (SEED / 'Dialogs.pas', '', 'ModalResults'),
    'ExtCtrls.TCustomPanel.BorderStyles': (SEED / 'ExtCtrls.pas',
        'procedure TCustomPanel.CreateParams', 'BorderStyles'),
    'ExtCtrls.TCustomPanel.Alignments': (SEED / 'ExtCtrls.pas',
        'procedure TCustomPanel.Paint', 'Alignments'),
}


def read_declaration(symbol):
    path, scope, name = SOURCES[symbol]
    pascal = path.read_text(encoding='latin1')
    if scope:
        pascal = pascal.split(scope, 1)[1].split('\nbegin', 1)[0]
    expression = rf'^\s*({name}\s*:\s*array\b[^=]+?=\s*\(([^)]+)\)\s*;)'
    found, = re.findall(expression, pascal, re.MULTILINE)
    declaration, members = found
    return declaration, [value.strip() for value in members.split(',')]


def compile_tables(stage):
    names = [rule[2] for rule in SOURCES.values()]
    definitions = [read_declaration(symbol)[0] for symbol in SOURCES]
    slots = [f'(Addr:@{name}; Extent:SizeOf({name}))' for name in names]
    source = '\n'.join(['library OrdinalTables;', '{$H+}{$J+}',
        'uses Windows, Classes, Controls, Forms, Dialogs;',
        'const', *definitions,
        'type TSlot = packed record Addr: Pointer; Extent: Cardinal; end;',
        'const Slots: array[0..2] of TSlot = (', ',\n'.join(slots), ');',
        'function GetSlots: Pointer; begin Result := @Slots; end;',
        'exports GetSlots; begin end.', ''])
    (stage / 'OrdinalTables.dpr').write_bytes(source.encode('latin1'))
    compiler = PROJECT / 'tools/Delphi7/bin/DCC32.EXE'
    layer = read(PROJECT / 'project-manifest/layers/base-pascal.json')
    assert digest(compiler.read_bytes()) == layer['compiler_sha256']
    resources = [PROJECT / 'pascal-fast-rtl-123' / name
                 for name in ('BUTTONS.RES', 'EXTDLGS.RES', 'CONTROLS.RES')]
    for resource in resources:
        shutil.copyfile(resource, stage / resource.name)
    command = [str(compiler), '-B', '-Q', '-GD', '-U' + str(PROJECT / 'tools/Delphi7/lib'),
               'OrdinalTables.dpr']
    result = subprocess.run(command, cwd=stage, capture_output=True, check=False)
    if result.returncode:
        raise ValueError((result.stdout + result.stderr).decode(errors='replace'))
    image = pefile.PE(data=(stage / 'OrdinalTables.dll').read_bytes())
    entries = base.map_entries((stage / 'OrdinalTables.map').read_text(encoding='latin1'), image)
    exp, = [entry for entry in image.DIRECTORY_ENTRY_EXPORT.symbols if entry.name == b'GetSlots']
    at = exp.address + image.OPTIONAL_HEADER.ImageBase
    code = image_bytes(image, at, 6)
    assert code[0] == 0xb8 and code[5] == 0xc3
    symbols = {row['symbol'].casefold(): row['address']
               for row in entries if row['symbol'].casefold().startswith('ordinaltables.')}
    table, = struct.unpack_from('<I', code, 1)
    relocs = relocation_types(image)
    assert symbols['ordinaltables.getslots'] == at and relocs.get(at+1) == 3
    assert symbols['ordinaltables.slots'] == table
    compiled = {}
    for i, name in enumerate(names):
        addr, size = struct.unpack('<II', image_bytes(image, table + i*8, 8))
        assert relocs.get(table + i*8) == 3 and symbols['ordinaltables.'+name.lower()] == addr
        assert size in (8, 12, 44)
        assert all(addr + off not in relocs for off in range(size))
        compiled[name] = addr, image_bytes(image, addr, size)
    return compiled, digest(source.encode('latin1')), resources


def native_witnesses(native):
    relocs = relocation_types(native)
    locations = [0x44096f, 0x4447ce, 0x444aaf]
    assert [relocs.get(site) for site in locations] == [3, 3, 3]
    steps = {
        0x44096c: 'c7 45 b0 70 36 8f 00',
        0x4409c5: '8b 45 b0 8b 00 8b 55 b8 89 82 14 02 00 00',
        0x440a35: '83 45 b0 04',
        0x4447c3: '33 c0 8a 83 1c 02 00 00 8b 04 85 9c 36 8f 00 09 46 04',
        0x444aa4: '33 c0 8a 83 20 02 00 00 8b 3c 85 a4 36 8f 00 83 cf 44',
    }
    for va, code in steps.items():
        witness = bytes.fromhex(code)
        assert image_bytes(native, va, len(witness)) == witness
    return {shared.word(native, site): site for site in locations}


def poison_test(project, opaque, tables):
    with tempfile.TemporaryDirectory(prefix='ordinal-poison-', dir=ROOT/'.local') as folder:
        work = Path(folder)
        (work/'asm').mkdir()
        corrupted = bytearray(opaque)
        rows = []
        spans = []
        for table in tables:
            row = table['interval']
            start, end = row['file_offset'], row['file_offset'] + row['size']
            corrupted[start:end] = bytes(value ^ 0xff for value in opaque[start:end])
            spans.append([start, end])
            (work/row['source']).write_bytes(
                assembly(table['symbol'], table['member_names'], table['values']))
            rows.append(row)
        poisoned = bytes(corrupted)
        (work/'opaque.bin').write_bytes(poisoned)

        def run(chunks, target):
            config = dict(project, chunks=chunks, pascal=None, pascal_layers=[],
                          opaque_sha256=digest(poisoned), original_sha256=digest(target))
            (work/'project.json').write_bytes(base.v.ENC(config))
            args = [sys.executable, '-B', str(ROOT/'decomp/decomp.py'), 'mixed', 'build',
                    '--project', str(work), '--nasm', str(PROJECT/'tools/nasm.exe'), '--workers', '1']
            subprocess.run(args, check=True, capture_output=True)
            output = (work/'build/cossacks.exe').read_bytes()
            assert output == target
            return digest(output)

        blank = run([], poisoned)
        restored = run(rows, opaque)
        assert blank != restored
    return dict(poisoned_template_sha256=digest(poisoned), retained_without_producers_sha256=blank,
                restored_template_sha256=restored, restored_byte_count=sum(b-a for a,b in spans),
                distinct_file_intervals=spans, mutation='xor ff in each owned interval')


def verify(install):
    manifest = PROJECT/'project.json'
    project = read(manifest)
    original = base.engine.load_image()
    baseline = bytes(original.__data__)
    assert digest(baseline) == BASELINE == project['original_sha256']
    opaque = (PROJECT/'opaque.bin').read_bytes()
    assert digest(opaque) == project['opaque_sha256']
    old = [row for row in project['chunks'] if row['source'].startswith(PREFIX)]
    proof = HERE/'proof.json'
    if install:
        assert not old and not proof.exists()
    taken = [(row['file_offset'], row['file_offset'] + row['size']) for row in project['chunks']
             if not row['source'].startswith(PREFIX)]
    with RESIDUE.open(encoding='ascii', newline='') as handle:
        residual = list(csv.DictReader(handle, delimiter='\t'))
    cases = read(HERE/'cases.json')
    assert [case['symbol'] for case in cases] == list(SOURCES)
    spans = [r for row in read(ROOT/'recovery/accepted.json')['functions'] for r in row['ranges']]
    refs = native_witnesses(original)
    native_relocs = relocation_types(original)
    with tempfile.TemporaryDirectory(prefix='ordinal-tables-', dir=ROOT/'.local') as folder:
        compiled, source_hash, resources = compile_tables(Path(folder))
    tables = []
    for case in cases:
        symbol, va, size = (case[key] for key in ('symbol', 'va', 'size'))
        source, _, name = SOURCES[symbol]
        _, members = read_declaration(symbol)
        addr, data = compiled[name]
        assert len(data) == size == len(members)*4
        off = original.get_offset_from_rva(va-project['image_base'])
        end = off+size
        assert not any(va+i in native_relocs for i in range(size))
        assert opaque[off:end] == baseline[off:end] == data
        assert any(int(d['start_va'], 16) <= va and va+size <= int(d['end_va_exclusive'], 16)
                   and d['reason'] == 'unbound storage' for d in residual)
        assert not any(a < end and off < b for a,b in taken)
        assert not any(a < va+size and va < b for a,b in spans)
        taken.append((off, end))
        values = [value for (value,) in struct.iter_unpack('<I', data)]
        assert payload(values) == data
        asm = assembly(symbol, members, values)
        row = dict(source=PREFIX+f'{va:08x}.asm', va=va, file_offset=off, size=size,
                   source_sha256=digest(asm), baseline_sha256=digest(data), instructions=0,
                   reassembled_instructions=0, reassembled_bytes=0, opaque_instruction_bytes=0, fallbacks=[])
        tables.append(dict(symbol=symbol, source=source.relative_to(ROOT).as_posix(), interval=row,
                           member_names=members, values=values, compiled_map_symbol='OrdinalTables.'+name,
                           compiled_va=addr, native_relocation=refs[va]))
    poison = poison_test(project, opaque, tables)
    assert poison['restored_byte_count'] == TOTAL
    inputs = {}
    for path in (Path(__file__), HERE/'cases.json', HERE/'physical.py', RESIDUE,
                 ROOT/'decomp/decomp.py', *resources, *(value[0] for value in SOURCES.values())):
        inputs[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
    receipt = dict(module=HERE.name, functions=[], physical_bytes=TOTAL, image_sha256=BASELINE,
                   tables=tables, poison=poison, inputs=inputs, probe_source_sha256=source_hash,
                   pins=dict(index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    raw = base.encode(receipt)
    rows = [table['interval'] for table in tables]
    if install:
        assert all(not (PROJECT / row['source']).exists() for row in rows)
        for table in tables:
            (PROJECT/table['interval']['source']).write_bytes(
                assembly(table['symbol'], table['member_names'], table['values']))
        project['chunks'].extend(rows)
        proof.write_bytes(raw)
        manifest.write_bytes(base.v.ENC(project))
    else:
        assert old == rows and proof.read_bytes() == raw
    result = owners(lambda path: (ROOT/path).read_bytes(), project, baseline)
    assert len(result) == 3 and sum(row['size'] for row in result) == TOTAL
    print(f'{TOTAL} unique ordinal DATA bytes from Delphi MAP and a poisoned mixed template')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    verify(parser.parse_args().install)
