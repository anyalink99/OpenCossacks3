"""Replay the LoadNewStyle layer through the canonical whole-image installer chain on its fixed slot only.

    python decomp/experiments/synedit-load-new-style-xpvm-20261204/check_installation.py decomp/game/cossacks.exe

The canonical builder (checkpoint-speed-3 -> recovery-iteration-149 -> ... -> fixed-map-bindings-127) installs Pascal
rows through decomp/toolchain/c3/d7_case_record_copy_install.extend_builder. This check builds that head over the
mixed-image builder (the route typed_opaque_install requires) with a stub apply path that must receive no layer,
gives it a manifest with only this experiment's layer (base fields from the sharded manifest), fills the layer's
slot of the pinned image with int3 and requires the head to
compile the layer (delphi71-xpvm compiler, the layer's declared sources copied into a fresh scoped carrier exactly as
the canonical build does), replay the row's d7-except-pop-leave-v1 link proof and restore the original bytes.
"""
import argparse
from functools import partial
import hashlib
import json
from pathlib import Path
import shutil
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
RECOVERED = ROOT / 'decomp/recovered'
MODULE = HERE.name + '-01'
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
sys.path.insert(0, str(EXP / 'fixed-map-bindings-127'))
sys.path.insert(0, str(ROOT / 'tools'))
import project_manifest  # noqa: E402
from install import FallbackIndex  # noqa: E402
import mixed_data_image  # noqa: E402
import d7_case_record_copy_install as head  # noqa: E402
from d7_except_pop_leave import PROFILE  # noqa: E402


def layer_and_base():
    """This experiment's layer and the manifest base fields, read from the sharded manifest only."""
    index = json.loads((RECOVERED / project_manifest.INDEX).read_bytes())
    read = lambda ref: json.loads((RECOVERED / ref['path']).read_bytes())
    for ref in reversed(index['pascal_layers']):
        layer = read(ref)
        if layer.get('module') == MODULE:
            break
    else:
        raise SystemExit('Layer not installed: ' + MODULE)
    for field in project_manifest.SHARED:
        if isinstance(layer.get(field), dict):
            layer[field] = read(layer[field])
    return layer, read(index['base'])


def check(baseline_path, scratch):
    layer, base = layer_and_base()
    rows = layer['functions']
    assert {row['link_proof']['cfg_profile'] for row in rows} == {PROFILE} and len(rows) == 1
    baseline = baseline_path.read_bytes()
    assert hashlib.sha256(baseline).hexdigest() == base['original_sha256'], 'not the pinned image'
    image = bytearray(baseline)
    for row in rows:
        image[row['file_offset']:row['file_offset'] + row['size']] = b'\xCC' * row['size']
    for item in layer['sources']:
        target = scratch / item['path']
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(RECOVERED / item['path'], target)
    for key in ('compiler', 'library_directory'):
        layer[key] = str((RECOVERED / layer[key]).resolve())
    for key in ('libraries', 'compiler_support'):
        layer[key] = [{**item, 'path': str((RECOVERED / item['path']).resolve())} for item in layer.get(key, [])]
    fixture = dict(base, pascal=None, pascal_layers=[layer])
    previous = dict(fixture['coverage'], pascal_recompiled_bodies=100, pascal_recompiled_bytes=100000)
    called = []

    def existing_apply(root, filtered, rebuilt, allow_changes):
        assert root == scratch and filtered['pascal_layers'] == []
        assert not allow_changes and rebuilt == image
        called.append(True)
        return dict(previous), {'existing': True}

    def unused(*args, **kwargs):
        raise AssertionError('Only the fixed-slot callbacks should run')

    # the chain requires the checked mixed-image assembly route (typed_opaque_install): its builder function is
    # mixed_data_image.build_project; only the fixed-slot apply_pascal callback runs here
    builder = head.extend_builder(partial(mixed_data_image.build_project, apply_pascal=existing_apply, assemble=unused),
                                  unused)
    actual, source_data = builder.keywords['apply_pascal'](scratch, fixture, image, False)
    nbytes = sum(row['size'] for row in rows)
    ninsns = sum(row['instructions'] for row in rows)
    fbytes, finsns = map(sum, zip(*(FallbackIndex(fixture['chunks']).totals(row) for row in rows)))
    assert called == [True] and source_data == {'existing': True}
    assert image == baseline, 'installer replay did not restore the pinned bytes'
    assert actual['pascal_recompiled_bodies'] == previous['pascal_recompiled_bodies'] + len(rows)
    assert actual['pascal_recompiled_bytes'] == previous['pascal_recompiled_bytes'] + nbytes
    assert actual['nasm_reassembled_bytes'] == previous['nasm_reassembled_bytes'] - nbytes + fbytes
    assert actual['nasm_reassembled_instructions'] == previous['nasm_reassembled_instructions'] - ninsns + finsns
    log = next(scratch.rglob('compiler.log'), None)
    print(json.dumps(dict(passed=True, module=MODULE, compiler=layer['compiler'], profile=PROFILE, slots=len(rows),
                          bytes=nbytes, fallback_bytes=fbytes,
                          scoped_compile_log=str(log.relative_to(scratch)) if log else None)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('baseline', type=Path)
    args = parser.parse_args()
    (ROOT / '.local').mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='lns-', dir=ROOT / '.local') as folder:
        check(args.baseline, Path(folder))
