"""Prove immutable AnsiString storage behind accepted SynEdit and GLScene operands."""
import argparse
from collections import defaultdict
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
REC = D / 'recovered'
MIXED = HERE.parent / 'fixed-map-bindings-127/mixed_data_image.py'
TOTAL = 153

sys.path[:0] = [str(ROOT / 'tools'), str(D / 'toolchain/c3'), str(MIXED.parent)]
from address_link import sha
from fixed_image import inside
from mixed_data_image import validate_string_ownership
from operand_storage_fields import KEY as OPERANDS, validate as validate_operand_fields
from project_manifest import encode
from recovery_opaque_audit import dependencies
from recovery_scan_engine import load_image
from recovery_scan_inputs import Intervals, read
from typed_opaque_fields import KEY as TYPED, validate as validate_typed_fields

TAGS = {OPERANDS: 'source_operand_proof', TYPED: 'source_typed_proof'}


CARRIER_PROOF = HERE.parent / 'delphi-library-ansi-operands-20261124/verify.py'
spec = spec_from_file_location('_verified_library_ansi_operands', CARRIER_PROOF)
carrier_proof = module_from_spec(spec)
spec.loader.exec_module(carrier_proof)


def install_plan(project, objects):
    grouping = defaultdict(list)
    for obj in objects:
        grouping[obj['chunk']].append(obj['field'])
    prior, final, manifest_fields = [], [], {}
    for row in project['chunks']:
        before = dict(row)
        fields = grouping.get(row['source'])
        if fields:
            existing = [key for key, tag in TAGS.items() if before.get(tag) == HERE.name]
            assert len(existing) <= 1
            if existing:
                key, = existing
                del before[TAGS[key]], before[key]
            key = OPERANDS if OPERANDS not in before else TYPED
            assert key not in before and TAGS[key] not in before
            fields = sorted(fields, key=lambda field: field['offset'])
            manifest_fields[row['source']] = {key: fields}
            after = dict(before, **{key: fields, TAGS[key]: HERE.name})
        else:
            after = before
        prior.append(before)
        final.append(after)
    before = dict(project, chunks=prior)
    after = dict(project, chunks=final)
    validate_operand_fields(after, lambda m: validate_typed_fields(m, validate_string_ownership))
    return before, after, manifest_fields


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
    assert len(cases) == 6 and sum(row['size'] for row in cases) == TOTAL
    native = load_image()
    snapshot = bytes(native.__data__)
    assert sha(snapshot) == project['original_sha256']
    ledger = {row['va']: row for row in read(ROOT / 'recovery/accepted.json')['functions']}
    occupied = Intervals([tuple(span) for row in ledger.values() for span in row['ranges']])
    assert all(not occupied.overlaps(row['va'], row['va'] + row['size']) for row in cases)
    pins = {Path(__file__), HERE / 'physical.py', HERE / 'cases.json', HERE / 'declarations.json',
            MIXED, CARRIER_PROOF, D / 'decomp.py', D / 'toolchain/c3/operand_storage_fields.py',
            D / 'toolchain/c3/typed_opaque_fields.py', D / 'toolchain/c3/address_link.py',
            ROOT / 'tools/recovery_opaque_audit.py', ROOT / 'tools/recovery_carriers.py',
            REC / 'tools/nasm.exe'}
    with TemporaryDirectory(prefix='library-ansi-operand-', dir=ROOT / '.local') as tmp:
        work = Path(tmp)
        objects = carrier_proof.source_objects(work / 'carrier', project, ledger, native, cases, pins)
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
    print(f'{TOTAL} source-owned immutable Delphi AnsiString bytes; {len(cases)} distinct objects.', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--prove-only', action='store_true')
    args = parser.parse_args()
    verify(args.install, args.prove_only)
