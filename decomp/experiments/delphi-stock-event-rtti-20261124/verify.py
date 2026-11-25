"""Prove Delphi event-method RTTI from complete stock event units."""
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
TOTAL = 565
TAG = 'source_event_rtti_proof'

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
TYPE = re.compile(rb'(?im)^\s*([a-z_]\w*)\s*=\s*(procedure|function)\s*(?:\(([^)]*)\))?\s*(?::\s*([a-z_]\w*))?\s+of\s+object\s*;')
PARAM = re.compile(rb'(?i)\s*(?:(const|var|out)\s+)?([a-z_]\w*(?:\s*,\s*[a-z_]\w*)*)\s*:\s*([a-z_]\w*)\s*')
META = D / 'reference/delphi_metadata.json'
RESOURCE_ROOT = REC / 'pascal-fast-vcl-129'
RESOURCE_NAMES = ('CONTROLS.RES', 'BUTTONS.RES', 'EXTDLGS.RES')


def declaration(row):
    source = ROOT / row['source']
    code = COMMENT.sub(b' ', source.read_bytes())
    unit = re.search(rb'(?im)^\s*unit\s+(\w+)\s*;', code)[1].decode('ascii')
    assert unit == row['unit']
    match, = [m for m in TYPE.finditer(code) if m[1].decode('ascii') == row['type']]
    _, kind, formal, returns = match.groups()
    assert kind.decode('ascii') == row['kind']
    assert (returns.decode('ascii') if returns else None) == row['result']
    parameters = []
    if formal:
        for spec in formal.split(b';'):
            qualifier, names, typ = PARAM.fullmatch(spec).groups()
            parameters.extend([qualifier.decode('ascii') if qualifier else '',
                               n.strip().decode('ascii'), typ.decode('ascii')]
                              for n in names.split(b','))
    assert parameters == row['parameters']


def keep_typinfo(work, cases, seed, pins):
    raw_units = {}
    fields = []
    properties = []
    names = []
    for row in cases:
        source = ROOT / row['source']
        pins.add(source)
        declaration(row)
        raw_units[row['unit']] = source
        full = row['unit'] + '.' + row['type']
        name = 'Probe_' + full.replace('.', '_')
        names.append(name)
        fields.append(f'    F{name}: {full};')
        properties.append(f'    property {name}: {full} read F{name} write F{name};')
    sources = work / 'pascal'
    sources.mkdir(parents=True)
    for unit, source in sorted(raw_units.items()):
        shutil.copyfile(source, sources / (unit + '.pas'))
    for filename in RESOURCE_NAMES:
        resource = RESOURCE_ROOT / filename
        shutil.copyfile(resource, sources / filename)
        pins.add(resource)
    units = ', '.join(f"{name} in '{name}.pas'" for name in sorted(raw_units))
    dpr = f'library EventProbe;\nuses {units};\n'
    dpr += 'type\n  TEventCarrier = class(Classes.TPersistent)\n  private\n'
    dpr += '\n'.join(fields) + '\n  published\n' + '\n'.join(properties) + '\n  end;\n'
    dpr += ('function ProbeVmt: TClass;\nbegin\n  Result := TEventCarrier;\nend;\n'
            'exports ProbeVmt;\nbegin\nend.\n')
    (sources / 'EventProbe.dpr').write_bytes(dpr.encode('ascii'))
    options = {k: v for k, v in seed.items() if k not in EXCLUDED}
    options.update(source_directory='pascal', entry_point='EventProbe.dpr', output_image='EventProbe.dll',
                   unit_directories=[], sources=[])
    for key in ('compiler', 'library_directory'):
        options[key] = str((REC / seed[key]).resolve())
    pins.add(REC / seed['compiler'])
    for key in ('libraries', 'compiler_support'):
        pins.update(REC / r['path'] for r in seed.get(key, ()))
        options[key] = [dict(r, path=str((REC / r['path']).resolve())) for r in seed.get(key, ())]
    pe = compile_pascal(work, options)
    detail = (sources / 'build/EventProbe.map').read_text(encoding='latin1')
    exported, = pe.DIRECTORY_ENTRY_EXPORT.symbols
    assert exported.name == b'ProbeVmt'
    function = pe.OPTIONAL_HEADER.ImageBase + exported.address
    mapped = [row['address'] for row in map_entries(detail, pe) if row['segment'] == 1
              and row['symbol'].split('.')[-1].casefold() == 'probevmt']
    assert set(mapped) == {function}
    fixes = relocation_types(pe)

    def pointer(at):
        assert fixes.get(at) == 3
        return struct.unpack('<I', image_bytes(pe, at, 4))[0]

    code = image_bytes(pe, function, 6)
    assert [i.mnemonic for i in decode(code, function)] == ['mov', 'ret']
    assert code[0] in (0xa1, 0xb8) and code[5] == 0xc3
    vmt = pointer(function + 1)
    if code[0] == 0xa1:
        vmt = pointer(vmt)
    assert pointer(vmt - 76) == vmt
    rtti = pointer(vmt - 60)
    name = b'TEventCarrier'
    assert image_bytes(pe, rtti, 2 + len(name)) == bytes([7, len(name)]) + name
    data = rtti + 2 + len(name)
    assert pointer(data) == vmt
    unit_name = data + 10
    length, = image_bytes(pe, unit_name, 1)
    count_va = unit_name + 1 + length
    count, = struct.unpack('<H', image_bytes(pe, count_va, 2))
    assert count == len(names)
    cursor = count_va + 2
    typinfo = {}
    by_name = {name: case for name, case in zip(names, cases, strict=True)}
    common = dict(routine=function, vmt=vmt, carrier_typeinfo=rtti, code=code.hex())
    for _ in range(count):
        n, = image_bytes(pe, cursor + 26, 1)
        name = image_bytes(pe, cursor + 27, n).decode('ascii')
        case = by_name.pop(name)
        cell = pointer(cursor)
        typinfo[case['address']] = dict(common, address=pointer(cell), property_va=cursor,
                                        pointer_cell=cell, name=name)
        cursor += 27 + n
    assert not by_name
    return pe, typinfo


def method_layout(pe, address, row):
    def expect_short(va, text):
        raw = text.encode('ascii')
        assert image_bytes(pe, va, len(raw) + 1) == bytes([len(raw)]) + raw
        return va + len(raw) + 1

    assert image_bytes(pe, address, 1) == bytes([8])
    va = expect_short(address + 1, row['type'])
    kind, count = image_bytes(pe, va, 2)
    assert kind == {'procedure': 0, 'function': 1}[row['kind'].lower()]
    assert count == len(row['parameters']) == len(row['flags'])
    va += 2
    names = {(address + 1, row['type']): 'type_name'}
    for (qualifier, name, typ), flag in zip(row['parameters'], row['flags'], strict=True):
        assert image_bytes(pe, va, 1) == bytes([flag])
        assert flag & 35 == {'': 0, 'var': 1, 'const': 2, 'out': 32}[qualifier.lower()]
        names[va + 1, name] = 'param_name'
        va = expect_short(va + 1, name)
        names[va, typ] = 'param_type'
        va = expect_short(va, typ)
    if row['result']:
        names[va, row['result']] = 'return_type'
        expect_short(va, row['result'])
    return names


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
    fixes = relocation_types(native)
    meta = read(META)
    assert meta['input_sha256'] == sha(native.__data__)
    classes = {r['vmt']: r for r in meta['classes'] if r.get('vmt')}
    chunks = {row['source']: row for row in project['chunks']}
    reads = {}
    evidence = []
    objects = []
    for row in cases:
        address = row['address']
        fresh = probes[address]
        validate_property(row['anchors'], address, row['type'], native, fixes, classes)
        old_names = method_layout(native, address, row)
        fresh_names = method_layout(pe, fresh['address'], row)
        offsets = {va - fresh['address']: (text, role) for (va, text), role in fresh_names.items()}
        assert offsets == {va - address: (text, role) for (va, text), role in old_names.items()}
        evidence.append(dict(fresh, va=address, anchors=row['anchors'], parameter_flags=row['flags']))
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
            symbol = f"{row['unit']}.{row['type']}.{role}.{text}.{va:08X}"
            objects.append(dict(target, field=field, symbol=symbol, source=row['source'],
                                native_record=address, compiled_field=fresh['address'] + va - address))
    return sorted(objects, key=lambda obj: obj['va']), evidence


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
    entries = read(HERE / 'methods.json')['methods']
    claims = read(HERE / 'cases.json')['targets']
    targets = [f for row in entries for f in row['fields']]
    assert len(entries) == 8 and len(targets) == 55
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
    pins = {Path(__file__), HERE / 'methods.json', HERE / 'cases.json', HERE / 'physical.py', MIXED, COMPILER, META,
            D / 'reference/delphi7/Source/Rtl/Common/TypInfo.pas', D / 'decomp.py',
            D / 'toolchain/c3/address_link.py', ROOT / 'tools/recovery_opaque_audit.py', REC / 'tools/nasm.exe'}
    with TemporaryDirectory(prefix='d7-event-rtti-', dir=ROOT / '.local') as tmp:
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
    print(f'{TOTAL} unique bytes of Delphi event-method RTTI names from {len(entries)} stock declarations.')


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--install', action='store_true')
    p.add_argument('--prove-only', action='store_true')
    args = p.parse_args()
    verify(args.install, args.prove_only)
