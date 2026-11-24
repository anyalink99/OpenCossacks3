"""Prove typed string storage in the remaining stock Delphi units behind accepted stock Pascal operands."""
import argparse
from collections import defaultdict
from pathlib import Path
import shutil
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
REC = D / 'recovered'
MIXED = HERE.parent / 'fixed-map-bindings-127/mixed_data_image.py'
TOTAL = 1341
TAG = 'source_stock_vcl_literal_proof'

sys.path[:0] = [str(ROOT / 'tools'), str(D / 'toolchain/c3'), str(MIXED.parent)]
from address_link import ansi_literal, image_bytes, relocation_types, sha
from fixed_image import inside
from mixed_data_image import opaque_reads, validate_string_ownership
from operand_storage_fields import KEY as OPERANDS, payload, validate as validate_operand_fields
from project_manifest import encode
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_opaque_audit import dependencies
from recovery_scan_engine import load_image, map_entries
from recovery_scan_inputs import Intervals, read
from typed_opaque_fields import validate as validate_typed_fields

def retained_proof(ledger_row, body, native, compiled, dcc_va, pins, historical):
    va, size = body['va'], body['size']
    proof = body['link_proof']
    assert proof['compiled_va'] == dcc_va
    native_sha = sha(image_bytes(native, va, size))
    compiled_sha = sha(image_bytes(compiled, dcc_va, size))
    assert native_sha == body['baseline_sha256'] == proof['native_sha256']
    assert compiled_sha == proof['compiled_sha256']
    assert ledger_row['ranges'] == [[va, va + size]]
    references = []
    for name in ledger_row['proof_sources']:
        if not name.startswith('decomp/experiments/') or not name.endswith('/proof.json'):
            continue
        source = ROOT / name
        if source not in historical:
            historical[source] = {r['va']: r for r in read(source).get('functions', ())}
        candidate = historical[source].get(va, {})
        if candidate.get('native_sha256') == native_sha:
            references.append(name)
            pins.add(source)
    assert references, body['map_symbol']
    return dict(native_sha256=native_sha, compiled_sha256=compiled_sha, proof_sources=references)


def source_objects(work, project, ledger, native, cases, pins):
    layers = {row['module']: row for row in project['pascal_layers'] if row.get('module')}
    chunks = {row['source']: row for row in project['chunks']}
    groups = defaultdict(list)
    for case in cases:
        groups[case['witness']['layer']].append(case)
    native_relocations = relocation_types(native)
    objects, historical, checked, opaque = [], {}, {}, {}
    for module, selected in sorted(groups.items()):
        layer = layers[module]
        settings = {key: value for key, value in layer.items() if key not in EXCLUDED}
        sources = {row['path'] for row in settings['sources']}
        pins.update(REC / path for path in sources)
        pins.add(REC / settings['compiler'])
        for key in ('libraries', 'compiler_support'):
            pins.update(REC / row['path'] for row in settings.get(key, ()))
        pe, detail = compile_workspace(work / module, settings)
        symbols = defaultdict(set)
        for entry in map_entries(detail.read_text(encoding='latin1'), pe):
            if entry['segment'] == 1:
                symbols[entry['symbol'].casefold()].add(entry['address'])
        compiled_relocations = relocation_types(pe)
        bodies = {row['va']: row for row in layer['functions']}
        for case in selected:
            w = case['witness']
            source = REC / w['source']
            assert w['source'] in sources and source.stem.casefold() == w['unit']
            archive = ROOT / case['archive']
            assert archive.is_relative_to(D / 'reference/delphi7/Source')
            assert archive.read_bytes().replace(b'\r\n', b'\n') == source.read_bytes().replace(b'\r\n', b'\n')
            pins.add(archive)
            body = bodies[w['body']]
            assert body['map_symbol'] == w['symbol']
            dcc_va = body['link_proof']['compiled_va']
            assert dcc_va in symbols[w['symbol'].casefold()], w['symbol']
            identity = (module, body['va'])
            if identity not in checked:
                checked[identity] = retained_proof(ledger[body['va']], body, native, pe, dcc_va, pins, historical)
            edge, = [row for row in body['link_proof']['patches'] if row['offset'] == w['offset']]
            indirect = w['cell'] is not None
            expected_kind = 'image_memory' if indirect else 'image_immediate'
            assert edge['kind'] == expected_kind and not edge['relative'] and edge['width'] == 4
            if indirect:
                assert edge['native_target'] == w['cell']
            assert edge['evidence'] == w['evidence']
            spelling = "'" + case['text'].replace("'", "''") + "'"
            occurrences = [i for i, line in enumerate(source.read_text(encoding='latin1').splitlines(), 1)
                           if spelling in line]
            assert occurrences
            off = native.get_offset_from_rva(case['va'] - project['image_base'])
            chunk = chunks[case['asm']]
            relative = off - chunk['file_offset']
            if case['asm'] not in opaque:
                opaque[case['asm']] = opaque_reads(REC / case['asm'], chunk)
                pins.add(REC / case['asm'])
            assert any(lo <= relative and relative + case['size'] <= hi for lo, hi in opaque[case['asm']])
            field = dict(type=case['type'], text=case['text'], offset=relative, size=case['size'])
            raw = payload(field)
            assert len(raw) == case['size']
            managed = field['type'] == 'AnsiString'
            header = 8 if managed else 0
            boundaries = []
            for image, caller, target, fixes in (
                (native, body['va'], edge['native_target'], native_relocations),
                (pe, dcc_va, edge['compiled_target'], compiled_relocations),
            ):
                operand = caller + w['offset']
                assert fixes.get(operand) == 3
                assert struct.unpack('<I', image_bytes(image, operand, 4))[0] == target
                pointer = target
                if indirect:
                    assert fixes.get(target) == 3
                    pointer = struct.unpack('<I', image_bytes(image, target, 4))[0]
                if managed:
                    assert ansi_literal(image, pointer) == raw
                else:
                    assert ansi_literal(image, pointer) is None
                    assert image_bytes(image, pointer, len(raw)) == raw
                start = pointer - header
                assert not any(start <= at < start + len(raw) for at in fixes)
                boundaries.append(start)
            native_record, compiled_record = boundaries
            assert case['va'] == native_record
            objects.append(dict(case, file_offset=off, field=field, chunk=case['asm'],
                                source=source.relative_to(ROOT).as_posix(), lexical_lines=occurrences,
                                retained_proof=checked[identity], compiled_operand=dcc_va + w['offset'],
                                compiled_reference=edge['compiled_target'], compiled_storage=compiled_record,
                                sha256=sha(raw)))
    return sorted(objects, key=lambda row: row['va'])


def install_plan(project, objects):
    groups = defaultdict(list)
    for obj in objects:
        groups[obj['chunk']].append(obj['field'])
    prior, final = [], []
    for row in project['chunks']:
        before = dict(row)
        added = groups.get(row['source'])
        if added:
            existing = before.get(OPERANDS, [])
            if before.get(TAG) == HERE.name:
                assert all(field in existing for field in added)
                existing = [field for field in existing if field not in added]
                del before[TAG], before[OPERANDS]
                if existing:
                    before[OPERANDS] = existing
            else:
                assert TAG not in before and all(field not in existing for field in added)
            fields = sorted([*existing, *added], key=lambda f: f['offset'])
            after = dict(before, **{OPERANDS: fields, TAG: HERE.name})
        else:
            after = before
        prior.append(before)
        final.append(after)
    before = dict(project, chunks=prior)
    after = dict(project, chunks=final)
    validate_operand_fields(after, lambda m: validate_typed_fields(m, validate_string_ownership))
    return before, after, dict(groups)


def challenge(work, prior, after, objects, groups, native):
    work.mkdir()
    poison = bytearray(native)
    for item in objects:
        start = item['file_offset']
        end = start + item['size']
        poison[start:end] = bytes(x ^ 255 for x in native[start:end])
    assert sum(a != b for a, b in zip(poison, native, strict=True)) == TOTAL
    (work / 'opaque.bin').write_bytes(poison)
    for source in groups:
        target = inside(work, source)
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(REC / source, target)
    command = [sys.executable, '-B', str(D / 'decomp.py'), 'mixed', 'build', '--project', str(work),
               '--nasm', str(REC / 'tools/nasm.exe'), '--workers', '2']

    def build(image, manifest):
        rows = []
        for row in manifest['chunks']:
            if row['source'] in groups:
                start = row['file_offset']
                rows.append(dict(row, baseline_sha256=sha(image[start:start + row['size']])))
        fixture = dict(manifest, pascal=None, pascal_layers=[], chunks=rows, original_sha256=sha(image),
                       opaque_sha256=sha(poison))
        (work / 'project.json').write_bytes(encode(fixture))
        done = subprocess.run(command, capture_output=True, text=True, encoding='utf8', errors='replace')
        if done.returncode:
            raise ValueError((done.stderr + done.stdout)[-3000:])
        assert (work / 'build/cossacks.exe').read_bytes() == image
        return sha(image)

    return dict(inverted_bytes=TOTAL, control_sha256=build(poison, prior), restored_sha256=build(native, after))


def verify(install, preview):
    assert not sys.flags.optimize and not (install and preview)
    manifest = REC / 'project.json'
    project = read(manifest)
    cases = read(HERE / 'declarations.json')['targets']
    assert [{k: r[k] for k in ('symbol', 'va', 'size')} for r in cases] == read(HERE / 'cases.json')['targets']
    assert len(cases) == 74 and sum(row['size'] for row in cases) == TOTAL
    native = load_image()
    snapshot = bytes(native.__data__)
    assert sha(snapshot) == project['original_sha256']
    ledger = {row['va']: row for row in read(ROOT / 'recovery/accepted.json')['functions']}
    occupied = Intervals([tuple(span) for row in ledger.values() for span in row['ranges']])
    assert all(not occupied.overlaps(row['va'], row['va'] + row['size']) for row in cases)
    pins = {Path(__file__), HERE / 'physical.py', HERE / 'cases.json', HERE / 'declarations.json',
            MIXED, D / 'decomp.py', D / 'toolchain/c3/operand_storage_fields.py',
            D / 'toolchain/c3/typed_opaque_fields.py', D / 'toolchain/c3/address_link.py',
            ROOT / 'tools/recovery_opaque_audit.py', ROOT / 'tools/recovery_carriers.py',
            REC / 'tools/nasm.exe'}
    with TemporaryDirectory(prefix='stock-vcl-string-proof-', dir=ROOT / '.local') as tmp:
        work = Path(tmp)
        objects = source_objects(work / 'carrier', project, ledger, native, cases, pins)
        prior, after, groups = install_plan(project, objects)
        assert project == (prior if install or preview else after)
        low, _ = dependencies(prior, snapshot, 2, False)
        high, _ = dependencies(after, snapshot, 2, False)
        assert sum(low) - sum(high) == TOTAL
        for obj in objects:
            start = obj['file_offset']
            end = start + obj['size']
            assert all(low[start:end]) and not any(high[start:end])
        substituted = challenge(work / 'fixture', prior, after, objects, groups, snapshot)
    report = dict(module=HERE.name, functions=[], image_sha256=sha(snapshot), physical_bytes=TOTAL,
                  objects=objects, groups=groups, substitution=substituted,
                  inputs={p.relative_to(ROOT).as_posix(): sha(p.read_bytes()) for p in sorted(pins)},
                  pins=dict(index_sha256=sha((D / 'reference/native_ranges.json').read_bytes())))
    out = HERE / 'proof.json'
    if install:
        assert not out.exists()
        manifest.write_bytes(encode(after))
        out.write_bytes(encode(report))
    elif not preview:
        assert out.read_bytes() == encode(report)
    print(f'{TOTAL} source-owned stock Delphi literal bytes; {len(cases)} distinct objects.', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--prove-only', action='store_true')
    args = parser.parse_args()
    verify(args.install, args.prove_only)
