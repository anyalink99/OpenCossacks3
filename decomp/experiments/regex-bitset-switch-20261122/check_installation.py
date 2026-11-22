"""Verify the production installer restores both matcher slots from fresh Pascal."""
from functools import partial
from pathlib import Path
import shutil
import sys
import tempfile

from verify import MODULE, REC, ROOT, common, read, require


sys.path.insert(0, str(ROOT / 'decomp/experiments/fixed-map-bindings-127'))
from install import FallbackIndex, legacy
from d7_regexpr_switch_install import extend_builder


def check(stage):
    project = read(REC / 'project.json')
    layer, = [item for item in project['pascal_layers'] if item.get('module') == MODULE]
    for item in layer['sources']:
        target = stage / item['path']
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(REC / item['path'], target)
    for key in ('compiler', 'library_directory'):
        layer[key] = str(REC / layer[key])
    for key in ('libraries', 'compiler_support'):
        layer[key] = [dict(item, path=str(REC / item['path'])) for item in layer.get(key, ())]
    native = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    image = bytearray(native)
    rows = layer['functions']
    for row in rows:
        off, size = row['file_offset'], row['size']
        image[off:off + size] = bytes(value ^ 255 for value in image[off:off + size])
    fixture = dict(project, pascal=None, pascal_layers=[layer])
    original = dict(fixture['coverage'], pascal_recompiled_bodies=100, pascal_recompiled_bytes=100_000)
    called = []

    def apply_ordinary(path, manifest, output, allow_changes):
        require(path == stage and not manifest['pascal_layers'] and not allow_changes
                and output is image and output != native, 'Unexpected legacy callback inputs')
        called.append(True)
        return dict(original), {'delegated': True}

    def unused(*_args, **_kwargs):
        raise AssertionError('Fixture runs only the production apply callback')

    compiler = common.load('_matcher_placement_compiler', common.COMPILER).compile_pascal
    builder = extend_builder(partial(unused, apply_pascal=apply_ordinary), compiler)
    coverage, data = builder.keywords['apply_pascal'](stage, fixture, image, False)
    sizes = sum(row['size'] for row in rows)
    instructions = sum(row['instructions'] for row in rows)
    fallback = FallbackIndex(project['chunks'])
    indexed_bytes, indexed_instructions = map(sum, zip(*(fallback.totals(row) for row in rows)))
    expected = dict(original)
    expected['pascal_recompiled_bodies'] += len(rows)
    expected['pascal_recompiled_bytes'] += sizes
    expected['nasm_reassembled_bytes'] -= sizes - indexed_bytes
    expected['nasm_reassembled_instructions'] -= instructions - indexed_instructions
    expected['opaque_indexed_instruction_bytes'] -= indexed_bytes
    require(called == [True] and image == native and coverage == expected and data == {'delegated': True},
            'Different fixed-slot image, delegation, or accounting')
    print(f'Production apply generated and placed {sizes} exact bytes into {len(rows)} poisoned slots')


if __name__ == '__main__':
    with tempfile.TemporaryDirectory(prefix='regexpr-place-', dir=ROOT / '.local') as folder:
        check(Path(folder))
