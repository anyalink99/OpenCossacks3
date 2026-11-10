"""Fresh source-data compiler contract, rejection tests, two full EXEs and real CPU behavior."""
import json
import os
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
import source_data as data
from fixture import run as behavior


def rejected(action, text):
    try:
        action()
    except (ValueError, RuntimeError) as error:
        data.require(text in str(error), 'Wrong refusal: ' + str(error))
        return
    raise AssertionError('Expected refusal: ' + text)


def verify():
    parent = Path(os.environ.get('C3_SOURCE_DATA_STORAGE', tempfile.gettempdir()))
    parent.mkdir(parents=True, exist_ok=True)
    work = Path(tempfile.mkdtemp(prefix='c3d-', dir=parent))
    original = ROOT / 'decomp/recovered'
    source = work / 'source'
    data.clone(original, source)
    manifest = json.loads((source / 'project.json').read_bytes())
    opaque = source / 'opaque.bin'
    payload = bytearray(opaque.read_bytes())
    lo = data.EXPECTED['file_offset']
    for poison in (b'\xA5' * 4, b'\xFF' * 4, bytes(4)):
        payload[lo:lo + 4] = poison
        opaque.write_bytes(payload)
        data.masked_input(source, manifest)
    payload[lo:lo + 4] = b'\xA5' * 4
    payload[lo + 4] ^= 1
    opaque.write_bytes(payload)
    rejected(lambda: data.masked_input(source, manifest), 'outside source-owned data changed')
    payload[lo + 4] ^= 1
    opaque.write_bytes(payload)
    spec_path = source / 'source-data.json'
    spec = spec_path.read_bytes()
    wrong = json.loads(spec)
    wrong['size'] = 8
    data.write_json(spec_path, wrong)
    rejected(lambda: data.masked_input(source, manifest), 'Unreviewed source-data binding')
    spec_path.write_bytes(spec)
    unit = source / 'pascal-math-transform/TransformMath.pas'
    old = unit.read_bytes()
    data.require(old.count(b'EPSILON2:Single=1e-30;') == 1, 'Source edit anchor changed')
    unit.write_bytes(old.replace(b'EPSILON2:Single=1e-30;', b'EPSILON2:Double=1e-30;'))
    rejected(lambda: data.materialize(source, True), 'Incompatible types')
    unit.write_bytes(old.replace(b'EPSILON2:Single=1e-30;', b'EPSILON2:Single=0.25;'))
    rejected(lambda: data.materialize(source), 'Pascal data source changed')
    unit.write_bytes(old)
    baseline_dir, edited_dir = work / 'baseline', work / 'edited'
    baseline = data.build(source, baseline_dir)
    data.require(baseline['whole_file_byte_exact'], 'Baseline EXE mismatch')
    data.require(opaque.read_bytes() == payload, 'Build modified source opaque input')
    unit.write_bytes(old.replace(b'EPSILON2:Single=1e-30;', b'EPSILON2:Single=0.25;'))
    edited = data.build(source, edited_dir, True)
    a, b = baseline_dir / 'build/cossacks.exe', edited_dir / 'build/cossacks.exe'
    before, after = a.read_bytes(), b.read_bytes()
    differences = [i for i, (x, y) in enumerate(zip(before, after)) if x != y]
    data.require(len(before) == len(after) and differences and
                 all(lo <= i < lo + 4 for i in differences), 'Edit escaped owned data span')
    cpu = behavior(edited_dir, data.settings(manifest), data.compile_pascal, a, b)
    report = dict(module='source-data-79', functions=[],
                  baseline_sha256=baseline['sha256'], edited_sha256=edited['sha256'],
                  original_input_poison='a5a5a5a5', emitted=baseline['source_data'],
                  edited_emitted=edited['source_data'], changed_file_offsets=differences,
                  rejected=['opaque corruption outside owned span', 'binding width mutation',
                            'Pascal Single to Double type drift', 'source edit without allow-changes'],
                  poison_patterns_checked=3, cpu=cpu, source_coverage_credit=0,
                  claim='Four bytes of shared data generated from Pascal before unchanged full mixed build; '
                        'fixed-address storage and all other original dependencies remain.')
    data.write_json(work / 'report.json', report)
    frozen = Path(__file__).with_name('proof.json')
    if frozen.exists():
        data.require(json.loads(frozen.read_bytes()) == report, 'Fresh source-data proof differs')
    print(json.dumps(report, indent=2), flush=True)
    print('Evidence: ' + str(work / 'report.json'), flush=True)
    return report


if __name__ == '__main__':
    verify()
