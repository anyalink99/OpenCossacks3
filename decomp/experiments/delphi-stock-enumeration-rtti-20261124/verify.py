"""Prove Delphi enumeration metadata from isolated stock declarations."""
import argparse
from collections import defaultdict
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
REC = D / 'recovered'
COMPILER = HERE.parent / 'save-replay-38/carrier_compile.py'
MIXED = HERE.parent / 'fixed-map-bindings-127/mixed_data_image.py'
TOTAL = 244
TAG = 'source_enum_rtti_proof'

sys.path[:0] = [str(ROOT / 'tools'), str(D / 'toolchain/c3'), str(COMPILER.parent), str(MIXED.parent)]
from address_link import decode, image_bytes, relocation_types, sha
from carrier_compile import compile_pascal
from fixed_image import inside
from mixed_data_image import opaque_reads, validate_string_ownership
from operand_storage_fields import validate as validate_operand_fields
from project_manifest import encode
from recovery_carriers import EXCLUDED
from recovery_opaque_audit import dependencies
from recovery_scan_engine import load_image, map_entries
from recovery_scan_inputs import Intervals, read
from typed_opaque_fields import validate as validate_typed_fields


COMMENT = re.compile(rb"(?s)'(?:[^']|'')*'|\(\*.*?\*\)|\{.*?\}|//[^\r\n]*")
ENUM = re.compile(rb'(?m)^\s*([a-zA-Z_]\w*)\s*=\s*\(\s*([a-zA-Z_]\w*(?:\s*,\s*[a-zA-Z_]\w*)+)\s*\)\s*;')


def declaration(row):
    source = ROOT / row['source']
    code = COMMENT.sub(b' ', source.read_bytes())
    unit = re.search(rb'(?im)^\s*unit\s+(\w+)\s*;', code)[1].decode('ascii')
    assert unit == row['unit']
    match, = [m for m in ENUM.finditer(code) if m[1].decode('ascii') == row['name']]
    names = [v.strip().decode('ascii') for v in match[2].split(b',')]
    assert names == row['items']
    return f"{row['name']} = ({', '.join(names)});"


def keep_typinfo(work, cases, seed, pins):
    unit_types = defaultdict(list)
    routines = []
    names = []
    for row in cases:
        pins.add(ROOT / row['source'])
        unit_types[row['unit']].append(declaration(row))
        full = row['unit'] + '.' + row['name']
        name = 'Probe_' + full.replace('.', '_')
        names.append(name)
        routines.append(f'function {name}: Pointer;\nbegin\n  Result := TypeInfo({full});\nend;\n')
    sources = work / 'pascal'
    sources.mkdir(parents=True)
    for unit, types in sorted(unit_types.items()):
        code = f'unit {unit};\ninterface\ntype\n  ' + '\n  '.join(types) + '\nimplementation\nend.\n'
        (sources / (unit + '.pas')).write_bytes(code.encode('ascii'))
    units = ', '.join(f"{name} in '{name}.pas'" for name in sorted(unit_types))
    dpr = f'library EnumProbe;\nuses {units};\n' + '\n'.join(routines)
    dpr += '\nexports\n  ' + ',\n  '.join(names) + ';\nbegin\nend.\n'
    (sources / 'EnumProbe.dpr').write_bytes(dpr.encode('ascii'))
    options = {k: v for k, v in seed.items() if k not in EXCLUDED}
    options.update(source_directory='pascal', entry_point='EnumProbe.dpr', output_image='EnumProbe.dll',
                   unit_directories=[], sources=[])
    for key in ('compiler', 'library_directory'):
        options[key] = str((REC / seed[key]).resolve())
    pins.add(REC / seed['compiler'])
    for key in ('libraries', 'compiler_support'):
        pins.update(REC / r['path'] for r in seed.get(key, ()))
        options[key] = [dict(r, path=str((REC / r['path']).resolve())) for r in seed.get(key, ())]
    pe = compile_pascal(work, options)
    detail = (sources / 'build/EnumProbe.map').read_text(encoding='latin1')
    exports = {sym.name.decode('ascii').lower(): pe.OPTIONAL_HEADER.ImageBase + sym.address
               for sym in pe.DIRECTORY_ENTRY_EXPORT.symbols}
    assert exports.keys() == {name.lower() for name in names}
    mapped = defaultdict(set)
    for item in map_entries(detail, pe):
        if item['segment'] == 1:
            mapped[item['symbol'].split('.')[-1].casefold()].add(item['address'])
    relocations = relocation_types(pe)
    typinfo = {}
    for name, case in zip(names, cases, strict=True):
        function = exports[name.lower()]
        assert mapped[name.lower()] == {function}, (name, mapped[name.lower()], hex(function))
        code = image_bytes(pe, function, 6)
        assert [i.mnemonic for i in decode(code, function)] == ['mov', 'ret']
        assert code[0] == 0xa1 and code[5] == 0xc3 and relocations.get(function + 1) == 3
        cell = struct.unpack_from('<I', code, 1)[0]
        assert relocations.get(cell) == 3
        address = struct.unpack('<I', image_bytes(pe, cell, 4))[0]
        typinfo[case['header']] = dict(address=address, routine=function, pointer_cell=cell,
                                       name=name, code=code.hex())
    return pe, typinfo


def enum_layout(pe, relocations, address, row):
    def expect_short(va, text):
        raw = text.encode('ascii')
        assert image_bytes(pe, va, len(raw) + 1) == bytes([len(raw)]) + raw
        return va + len(raw) + 1

    assert image_bytes(pe, address, 1) == bytes([3])
    data = expect_short(address + 1, row['name'])
    ord_type, lo, hi, indirect = struct.unpack('<BiiI', image_bytes(pe, data, 13))
    assert ord_type <= 5 and (lo, hi) == (0, len(row['items']) - 1)
    assert relocations.get(data + 9) == relocations.get(indirect) == 3
    assert struct.unpack('<I', image_bytes(pe, indirect, 4))[0] == address
    names = {(address + 1, row['name']): 'type_name'}
    va = data + 13
    for text in row['items']:
        names[va, text] = 'enumerators'
        va = expect_short(va, text)
    if row['enum_unit']:
        names[va, row['unit']] = 'unit'
        expect_short(va, row['unit'])
    return ord_type, indirect, names


def plan_objects(project, native, pe, probes, cases, pins):
    native_relocations = relocation_types(native)
    probe_relocations = relocation_types(pe)
    chunks = {row['source']: row for row in project['chunks']}
    observed = {}
    reads = {}
    objects = []
    for row in cases:
        address = row['header']
        fresh = probes[address]
        n_ord, n_back, native_names = enum_layout(native, native_relocations, address, row)
        c_ord, c_back, compiled_names = enum_layout(pe, probe_relocations, fresh['address'], row)
        assert n_ord == c_ord
        offsets = {va - fresh['address']: (text, role) for (va, text), role in compiled_names.items()}
        assert offsets == {va - address: (text, role) for (va, text), role in native_names.items()}
        observed[address] = dict(fresh, native_base_cell=n_back, compiler_base_cell=c_back, ordinal_type=n_ord)
        for target in row['fields']:
            va, size = target['va'], target['size']
            text, role = offsets[va - address]
            assert text == target['text'] and role == target['role'] and size == len(text) + 1
            off = native.get_offset_from_rva(va - project['image_base'])
            assert off == target['file_offset']
            chunk = chunks[target['chunk']]
            if chunk['source'] not in reads:
                path = REC / chunk['source']
                pins.add(path)
                reads[chunk['source']] = opaque_reads(path, chunk)
            start = off - chunk['file_offset']
            assert any(a <= start < start + size <= b for a, b in reads[chunk['source']])
            field = dict(type='ShortString', offset=start, size=size, text=text)
            objects.append(dict(target, field=field, symbol=f"{row['unit']}.{row['name']}.{role}.{text}",
                                source=row['source'], native_record=address,
                                compiled_field=fresh['address'] + va - address))
    links = [dict(va=va, **evidence) for va, evidence in observed.items()]
    return sorted(objects, key=lambda obj: obj['va']), links


def install_plan(project, objects):
    groups = defaultdict(list)
    for obj in objects:
        groups[obj['chunk']].append(obj['field'])
    prior, final = [], []
    for row in project['chunks']:
        before = dict(row)
        owned = groups.get(row['source'])
        if owned:
            fields = before.get('source_strings', [])
            if before.get(TAG) == HERE.name:
                assert all(field in fields for field in owned)
                fields = [f for f in fields if f not in owned]
                del before[TAG]
                if fields:
                    before['source_strings'] = fields
                else:
                    del before['source_strings']
            else:
                assert TAG not in before and all(field not in fields for field in owned)
            after = dict(before, **{TAG: HERE.name, 'source_strings': sorted(
                [*fields, *owned], key=lambda f: f['offset'])})
        else:
            after = before
        prior.append(before)
        final.append(after)
    final = dict(project, chunks=final)
    validate_operand_fields(final, lambda manifest: validate_typed_fields(manifest, validate_string_ownership))
    return dict(project, chunks=prior), final, dict(groups)


def challenge(work, prior, final, original, objects, groups):
    work.mkdir()
    control = bytearray(original)
    for obj in objects:
        a, b = obj['file_offset'], obj['file_offset'] + obj['size']
        control[a:b] = bytes(x ^ 255 for x in original[a:b])
    assert sum(a != b for a, b in zip(control, original, strict=True)) == TOTAL
    (work / 'opaque.bin').write_bytes(control)
    for source in groups:
        target = inside(work, source)
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(REC / source, target)
    command = [sys.executable, '-B', str(D / 'decomp.py'), 'mixed', 'build', '--project', str(work),
               '--nasm', str(REC / 'tools/nasm.exe'), '--workers', '2']

    def build(expected, manifest):
        scoped = []
        for row in manifest['chunks']:
            if row['source'] in groups:
                start = row['file_offset']
                scoped.append(dict(row, baseline_sha256=sha(expected[start:start + row['size']])))
        fixture = dict(manifest, pascal=None, pascal_layers=[], chunks=scoped,
                       original_sha256=sha(expected), opaque_sha256=sha(control))
        (work / 'project.json').write_bytes(encode(fixture))
        child = subprocess.run(command, capture_output=True, text=True, encoding='utf8', errors='replace')
        if child.returncode:
            raise ValueError((child.stdout + child.stderr)[-3000:])
        assert (work / 'build/cossacks.exe').read_bytes() == expected
        return sha(expected)

    return dict(inverted_bytes=TOTAL, control_sha256=build(control, prior), restored_sha256=build(original, final))


def verify(install, preview):
    assert not sys.flags.optimize and not (install and preview)
    manifest = REC / 'project.json'
    project = read(manifest)
    entries = read(HERE / 'enums.json')['enums']
    claims = read(HERE / 'cases.json')['targets']
    targets = [f for row in entries for f in row['fields']]
    assert len(entries) == 4 and len(targets) == 21
    claimed = {va for r in claims for va in range(r['va'], r['va'] + r['size'])}
    needed = {va for r in targets for va in range(r['va'], r['va'] + r['size'])}
    assert claimed == needed and len(needed) == sum(r['size'] for r in targets) == TOTAL
    ledger = read(ROOT / 'recovery/accepted.json')
    code = Intervals([tuple(p) for row in ledger['functions'] for p in row['ranges']])
    assert all(not code.overlaps(t['va'], t['va'] + t['size']) for t in targets)
    native = load_image()
    image = bytes(native.__data__)
    assert sha(image) == project['original_sha256']
    seed, = [row for row in project['pascal_layers'] if row.get('module') == 'fast-rtl-123']
    pins = {Path(__file__), HERE / 'enums.json', HERE / 'cases.json', HERE / 'physical.py', MIXED, COMPILER,
            D / 'reference/delphi7/Source/Rtl/Common/TypInfo.pas', D / 'decomp.py',
            D / 'toolchain/c3/address_link.py', ROOT / 'tools/recovery_opaque_audit.py', REC / 'tools/nasm.exe'}
    with TemporaryDirectory(prefix='d7-enum-rtti-', dir=ROOT / '.local') as tmp:
        work = Path(tmp)
        probe, links = keep_typinfo(work / 'compiled', entries, seed, pins)
        objects, evidence = plan_objects(project, native, probe, links, entries, pins)
        before, after, groups = install_plan(project, objects)
        assert project == (before if install or preview else after)
        low, _ = dependencies(before, image, 2, False)
        high, _ = dependencies(after, image, 2, False)
        assert sum(low) - sum(high) == TOTAL
        for obj in objects:
            offset, size = obj['file_offset'], obj['size']
            assert all(low[offset:offset + size]) and not any(high[offset:offset + size])
        substituted = challenge(work / 'fixture', before, after, image, objects, groups)
    report = dict(module=HERE.name, functions=[], physical_bytes=TOTAL, image_sha256=sha(image),
                  objects=objects, groups=groups, typeinfo_links=evidence, substitution=substituted,
                  inputs={p.relative_to(ROOT).as_posix(): sha(p.read_bytes()) for p in sorted(pins)},
                  pins=dict(index_sha256=sha((D / 'reference/native_ranges.json').read_bytes())))
    output = HERE / 'proof.json'
    if install:
        assert not output.exists()
        manifest.write_bytes(encode(after))
        output.write_bytes(encode(report))
    elif not preview:
        assert output.read_bytes() == encode(report)
    print(f'{TOTAL} unique bytes of Delphi enumeration RTTI names from {len(entries)} stock declarations.')


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--install', action='store_true')
    p.add_argument('--prove-only', action='store_true')
    args = p.parse_args()
    verify(args.install, args.prove_only)
