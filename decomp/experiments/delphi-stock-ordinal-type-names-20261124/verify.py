"""Prove short Delphi ordinal and AnsiString type names from archived declarations."""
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
TOTAL = 38
TAG = 'source_ordinal_name_proof'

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
META = D / 'reference/delphi_metadata.json'


def declarations_for(cases, pins):
    definitions = []
    for row in cases:
        archive = ROOT / row['source']
        code = COMMENT.sub(b' ', archive.read_bytes()).decode('latin1')
        unit = re.search(r'(?im)^\s*unit\s+(\w+)\s*;', code)[1]
        assert unit == row['unit']
        typed = re.search(r'(?im)^\s*' + row['type'] + r'\s*=\s*([^;]+);', code)[1].strip()
        assert typed == row['lexical']
        definitions.append(f"  {row['type']} = {typed};")
        pins.add(archive)
    return definitions


def keep_typinfo(work, cases, seed, pins):
    src = work / 'pascal'
    src.mkdir(parents=True)
    names = ['Probe_' + row['type'] for row in cases]
    source = ['library OrdinalProbe;', '{$H+}', 'type', *declarations_for(cases, pins), '']
    for name, row in zip(names, cases, strict=True):
        source.extend((f'function {name}: Pointer;', 'begin',
                       f"  Result := TypeInfo({row['type']});", 'end;', ''))
    source += ['exports', '  ' + ', '.join(names) + ';', 'begin', 'end.', '']
    (src / 'OrdinalProbe.dpr').write_text('\n'.join(source), encoding='ascii', newline='\n')
    options = {k: v for k, v in seed.items() if k not in EXCLUDED}
    options.update(source_directory='pascal', entry_point='OrdinalProbe.dpr', output_image='OrdinalProbe.dll',
                   unit_directories=[], sources=[])
    for key in ('compiler', 'library_directory'):
        options[key] = str((REC / seed[key]).resolve())
    pins.add(REC / seed['compiler'])
    for key in ('libraries', 'compiler_support'):
        pins.update(REC / r['path'] for r in seed.get(key, ()))
        options[key] = [dict(r, path=str((REC / r['path']).resolve())) for r in seed.get(key, ())]
    pe = compile_pascal(work, options)
    detail = (src / 'build/OrdinalProbe.map').read_text(encoding='latin1')
    exports = {r.name.decode('ascii').casefold(): pe.OPTIONAL_HEADER.ImageBase + r.address
               for r in pe.DIRECTORY_ENTRY_EXPORT.symbols}
    assert exports.keys() == {name.casefold() for name in names}
    fixes = relocation_types(pe)
    positions = {}
    for name, row in zip(names, cases, strict=True):
        function = exports[name.casefold()]
        assert any(r['address'] == function and r['segment'] == 1 and
                   r['symbol'].split('.')[-1].casefold() == name.casefold() for r in map_entries(detail, pe))
        code = image_bytes(pe, function, 6)
        assert [i.mnemonic for i in decode(code, function)] == ['mov', 'ret']
        assert fixes.get(function + 1) == 3 and code[0] == 0xa1 and code[5] == 0xc3
        cell, = struct.unpack_from('<I', code, 1)
        assert fixes.get(cell) == 3
        record, = struct.unpack('<I', image_bytes(pe, cell, 4))
        positions[row['va']] = dict(compiled_va=record, function=function, relocated_cell=cell, code=code.hex())
    return pe, positions


def validate_property(anchors, address, kind, native, fixes, classes):
    def ptr(va):
        return struct.unpack('<I', image_bytes(native, va, 4))[0]

    for entry in anchors:
        vmt = entry['class_vmt']
        cl = classes[vmt]
        assert cl['name'] == entry['class_name'] and cl['unit'] == entry['unit']
        assert cl['rtti'] == entry['class_typeinfo'] and fixes.get(vmt - 60) == 3
        assert ptr(vmt - 60) == cl['rtti']
        prop, = [p for p in cl['properties'] if p['address'] == entry['prop_va']]
        assert prop['name'] == entry['prop'] and prop['type'] == kind
        loc = prop['address']
        cell = entry['pointer_cell']
        assert fixes.get(loc) == fixes.get(cell) == 3 and ptr(loc) == cell and ptr(cell) == address
        name = entry['prop'].encode('ascii')
        assert image_bytes(native, loc + 26, 1 + len(name)) == bytes([len(name)]) + name


def plan_objects(project, native, pe, probes, cases, pins):
    metadata = read(META)
    assert metadata['input_sha256'] == sha(native.__data__)
    classes = {r['vmt']: r for r in metadata['classes'] if r.get('vmt')}
    chunks = {r['source']: r for r in project['chunks']}
    native_fixes = relocation_types(native)
    objects = []
    observed = []
    for case in cases:
        native_record = case['va'] - 1
        compiled = probes[case['va']]
        compiled_record = compiled['compiled_va']
        validate_property(case['anchors'], native_record, case['type'], native, native_fixes, classes)
        typ = case['type'].encode('ascii')
        blob = bytes([case['kind'], len(typ)]) + typ
        assert image_bytes(native, native_record, len(blob)) == image_bytes(pe, compiled_record, len(blob)) == blob
        ordinal = b''
        if case['kind'] == 1:
            count = len(blob)
            ordinal = image_bytes(native, native_record + count, 9)
            assert ordinal[0] <= 5 and ordinal == image_bytes(pe, compiled_record + count, 9)
        c = chunks[case['chunk']]
        path = REC / c['source']
        pins.add(path)
        off = native.get_offset_from_rva(case['va'] - project['image_base'])
        inside = off - c['file_offset']
        size = case['size']
        assert size == len(blob)-1
        assert any(a <= inside and inside + size <= b for a, b in opaque_reads(path, c))
        field = dict(type='ShortString', text=case['type'], size=size, offset=inside)
        objects.append(dict(case, field=field, file_offset=off, text=case['type']))
        observed.append(dict(compiled, native_record=native_record, ordinal_metadata=ordinal.hex()))
    return sorted(objects, key=lambda r: r['va']), observed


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
    entries = read(HERE / 'declarations.json')['types']
    claims = read(HERE / 'cases.json')['targets']
    targets = entries
    assert len(entries) == len(targets) == 4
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
    pins = {Path(__file__), HERE / 'declarations.json', HERE / 'cases.json', HERE / 'physical.py', MIXED, COMPILER, META,
            D / 'reference/delphi7/Source/Rtl/Common/TypInfo.pas', D / 'decomp.py',
            D / 'toolchain/c3/address_link.py', ROOT / 'tools/recovery_opaque_audit.py', REC / 'tools/nasm.exe'}
    with TemporaryDirectory(prefix='d7-ordinal-names-', dir=ROOT / '.local') as tmp:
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
    print(f'{TOTAL} unique bytes of Delphi ordinal and AnsiString RTTI names from {len(entries)} stock declarations.')


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--install', action='store_true')
    p.add_argument('--prove-only', action='store_true')
    args = p.parse_args()
    verify(args.install, args.prove_only)
