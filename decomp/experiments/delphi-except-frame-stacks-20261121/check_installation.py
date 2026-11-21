"""Exercise the production switch apply callback on the exception and switch slots only."""
import argparse
from copy import deepcopy
from functools import partial
from pathlib import Path
import shutil
import sys
import tempfile

from verify import HERE, EXP, ROOT, read

sys.path.insert(0, str(EXP/'fixed-map-bindings-127'))
from install import FallbackIndex, legacy
from d7_except_install_v2 import extend_builder
from d7_except_link_v2 import PROFILE
from d7_except_link import PROFILE as EXCEPT_PROFILE
from d7_switch_link import PROFILE as SWITCH_PROFILE


def check(project, baseline, scratch):
    manifest = read(project/'project.json')
    def profile_layer(layer):
        name=layer.get('module','')
        return name.startswith((HERE.name+'-', 'delphi-synedit-switch-tables-20261121-',
                                'delphi-except-multiframe-20261121-', 'delphi-exception-data-bindings-20261121-'))

    selected = [layer for layer in manifest['pascal_layers']
                if profile_layer(layer)]
    rows = [row for layer in selected for row in layer['functions']]
    assert len(selected) == 11 and len(rows) == 55
    baseline = baseline.read_bytes()
    image = bytearray(baseline)
    for row in rows:
        offset, size = row['file_offset'], row['size']
        image[offset:offset+size] = b'\xCC'*size
    fixture = deepcopy(manifest)
    for layer in selected:
        for item in layer['sources']:
            source, target = project/item['path'], scratch/item['path']
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, target)
        for key in ('compiler', 'library_directory'):
            layer[key] = str((project/layer[key]).resolve())
        for key in ('libraries', 'compiler_support'):
            layer[key] = [{**item, 'path': str((project/item['path']).resolve())}
                          for item in layer.get(key, [])]
    ordinary = [layer for layer in fixture['pascal_layers']
                if not profile_layer(layer)]
    fixture['pascal_layers'] = [*ordinary, *selected]
    previous = dict(fixture['coverage'])
    previous['pascal_recompiled_bodies'] = 100
    previous['pascal_recompiled_bytes'] = 100000
    called = []

    def existing_apply(root, filtered, rebuilt, allow_changes):
        assert root == scratch and filtered['pascal_layers'] == ordinary
        assert not allow_changes and rebuilt == image
        called.append(True)
        return dict(previous), {'existing': True}

    def unused(*args, **kwargs):
        raise AssertionError('Only the fixed-slot callback should run')

    builder = extend_builder(partial(unused, apply_pascal=existing_apply), unused)
    apply = builder.keywords['apply_pascal']
    actual, source_data = apply(scratch, fixture, image, False)
    nbytes = sum(row['size'] for row in rows)
    ninsns = sum(row['instructions'] for row in rows)
    index = FallbackIndex(fixture['chunks'])
    fbytes, finsns = map(sum, zip(*(index.totals(row) for row in rows)))
    assert {row['link_proof']['cfg_profile'] for row in rows} == {PROFILE, EXCEPT_PROFILE, SWITCH_PROFILE}
    assert called == [True] and image == baseline and source_data == {'existing': True}
    assert actual['pascal_recompiled_bodies'] == previous['pascal_recompiled_bodies'] + len(rows)
    assert actual['pascal_recompiled_bytes'] == previous['pascal_recompiled_bytes'] + nbytes
    assert actual['nasm_reassembled_bytes'] == previous['nasm_reassembled_bytes'] - nbytes + fbytes
    assert actual['nasm_reassembled_instructions'] == previous['nasm_reassembled_instructions'] - ninsns + finsns
    assert actual['opaque_indexed_instruction_bytes'] == previous['opaque_indexed_instruction_bytes'] - fbytes
    print(f'Fixed-slot adapter compiled both sets of probes and restored {len(rows)} slots / {nbytes} exact bytes')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('baseline', type=Path)
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='dsw-', dir=ROOT/'.local') as folder:
        check(ROOT/'decomp/recovered', args.baseline, Path(folder))
