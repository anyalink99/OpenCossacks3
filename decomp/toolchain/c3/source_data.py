"""Source-owned Single data frontend; the strict mixed-code builder is unchanged.

The original four data bytes are discarded before checking the opaque input.
All other opaque bytes remain pinned. This is deliberately one reviewed binding,
not an arbitrary-data patcher or a claim of a source-only executable.
"""
import argparse
import copy
import hashlib
import json
import os
import shutil
import tempfile
from pathlib import Path

import pefile
import fixed_image_3ds_material as backend
from fixed_image import compile_pascal, inside, pascal_sets, write_json
from library_batch import map_entries

ROOT = Path(__file__).resolve().parents[3]
EXPECTED = {
    'schema': 1, 'kind': 'source-data-single-v1',
    'source_directory': 'pascal-math-transform', 'unit': 'TransformMath',
    'symbol': 'EPSILON2', 'type': 'Single', 'va': 0x8F4BD8,
    'file_offset': 5193176, 'size': 4,
    'masked_opaque_sha256': 'c8c6d2d0069df4087a3a3b7e36aef7d0490858a83a336404479a70ebd3bcf644',
    'ownership_evidence': '../experiments/math-transform-recovery-20261025/source-provenance.json',
}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def require(ok, message):
    if not ok:
        raise ValueError(message)


def data_section(pe, va, size):
    rva = va - pe.OPTIONAL_HEADER.ImageBase
    sections = [s for s in pe.sections if s.VirtualAddress <= rva and
                rva + size <= s.VirtualAddress + min(s.Misc_VirtualSize, s.SizeOfRawData)]
    require(len(sections) == 1, 'Data must fit one file-backed section')
    section = sections[0]
    require(section.Characteristics & 0x40 and section.Characteristics & 0x80000000
            and not section.Characteristics & 0x20000000, 'Expected writable initialized non-code data')
    pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
    for block in getattr(pe, 'DIRECTORY_ENTRY_BASERELOC', []):
        for entry in block.entries:
            if entry.type:
                require(not (rva < entry.rva + 4 and entry.rva < rva + size),
                        'Scalar data overlaps a relocation')
    return pe.get_offset_from_rva(rva)


def masked_input(project, manifest):
    spec = json.loads((project / 'source-data.json').read_bytes())
    require(spec == EXPECTED, 'Unreviewed source-data binding/layout')
    data = bytearray((project / 'opaque.bin').read_bytes())
    require(len(data) == manifest['original_size'], 'Opaque input size changed')
    lo, size = spec['file_offset'], spec['size']
    data[lo:lo + size] = bytes(size)  # No original payload used, even for a hash check.
    require(sha(data) == spec['masked_opaque_sha256'], 'Opaque input outside source-owned data changed')
    pe = pefile.PE(data=bytes(data), fast_load=True)
    require(data_section(pe, spec['va'], size) == lo, 'Data VA/file offset mismatch')
    for row in manifest['chunks'] + [r for s in pascal_sets(manifest) for r in s['functions']]:
        require(not (lo < row['file_offset'] + row['size'] and row['file_offset'] < lo + size),
                'Data overlaps generated code')
    return data


def settings(manifest):
    rows = [s for s in pascal_sets(manifest) if s.get('source_directory') == EXPECTED['source_directory']]
    require(len(rows) == 1, 'Missing or duplicate data owner layer')
    return rows[0]


def materialize(project, allow_changes=False):
    """Generate staged opaque input from current Pascal, before code assembly/replay."""
    manifest = json.loads((project / 'project.json').read_bytes())
    data = masked_input(project, manifest)
    cfg = copy.deepcopy(settings(manifest))
    for source in cfg['sources']:
        require(allow_changes or sha(inside(project, source['path']).read_bytes()) == source['sha256'],
                'Pascal data source changed: pass --allow-changes')
    # Typed address checking makes a width/type drift fail at compile time.
    # The initializer comes from the real unit, never a copied numeric literal.
    probe = '''library SourceDataContract;
{$T+}
uses TransformMath;
type PSourceSingle = ^Single;
function CheckType: PSourceSingle; begin Result := @EPSILON2; end;
exports Epsilon2Address, CheckType;
begin end.
'''
    directory = inside(project, cfg['source_directory'])
    (directory / 'SourceDataContract.dpr').write_text(probe, encoding='ascii')
    cfg.update(entry_point='SourceDataContract.dpr', output_image='SourceDataContract.dll')
    compiled = compile_pascal(project, cfg)
    entries = map_entries((directory / 'build/SourceDataContract.map').read_text(), compiled)
    rows = [r for r in entries if r['symbol'].lower() == 'transformmath.epsilon2']
    require(len(rows) == 1 and rows[0]['segment'] == 2, 'Expected one EPSILON2 DATA symbol')
    address = rows[0]['address']
    offset = data_section(compiled, address, 4)
    require(not any(address < r['address'] < address + 4 for r in entries), 'Overlapping compiler data symbol')
    payload = compiled.__data__[offset:offset + 4]
    require(len(payload) == 4, 'Truncated compiled Single')
    lo = EXPECTED['file_offset']
    data[lo:lo + 4] = payload
    (project / 'opaque.bin').write_bytes(data)
    manifest['opaque_sha256'] = sha(data)
    write_json(project / 'project.json', manifest)
    report = dict(symbol='TransformMath.EPSILON2', va=EXPECTED['va'], size=4,
                  compiled_va=address, emitted_bytes=payload.hex(),
                  source_sha256=sha((directory / 'TransformMath.pas').read_bytes()),
                  compiler_sha256=cfg['compiler_sha256'],
                  masked_opaque_sha256=EXPECTED['masked_opaque_sha256'],
                  source_coverage_credit=0, fixed_address_retained=True)
    write_json(project / 'build/source-data.json', report)
    return report


def clone(project, stage):
    """Private files, no hardlinks: compilers and materialization can write safely."""
    require(not stage.exists(), 'Staging directory already exists')
    require(not stage.resolve().is_relative_to(project.resolve()), 'Stage must be outside source project')
    require(len(str(stage.resolve() / 'pascal-castle-presets/C3CastlePresets.pas')) <= 125,
            'D7 source path too long; choose a shorter --stage or C3_SOURCE_DATA_STORAGE')
    shutil.copytree(project, stage, ignore=shutil.ignore_patterns('build', '__pycache__'))
    (stage / 'build').mkdir(exist_ok=True)


def build(project, stage, allow_changes=False, workers=4):
    project, stage = project.resolve(), stage.resolve()
    # Check before copying/compiling. The source project is never modified.
    masked_input(project, json.loads((project / 'project.json').read_bytes()))
    clone(project, stage)
    emitted = materialize(stage, allow_changes)
    report = backend.build_project(stage, backend.nasm_path(stage / 'tools/nasm.exe'),
                                   allow_changes=allow_changes, workers=workers)
    report['source_data'] = emitted
    write_json(stage / 'build/report.json', report)
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project', type=Path, default=ROOT / 'decomp/recovered')
    parser.add_argument('--stage', type=Path, help='New owned directory outside --project; keeps full EXE/evidence')
    parser.add_argument('--allow-changes', action='store_true')
    parser.add_argument('--workers', type=int, default=4)
    args = parser.parse_args()
    require(1 <= args.workers <= 32, 'Workers must be 1..32')
    stage = args.stage
    if stage is None:
        base = Path(os.environ.get('C3_SOURCE_DATA_STORAGE', tempfile.gettempdir()))
        base.mkdir(parents=True, exist_ok=True)
        stage = Path(tempfile.mkdtemp(prefix='c3d-', dir=base)) / 'p'
    build(args.project, stage, args.allow_changes, args.workers)
    print('Source-data EXE: ' + str(stage.resolve() / 'build/cossacks.exe'), flush=True)


if __name__ == '__main__':
    main()
