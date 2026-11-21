"""Install MAP-owned Delphi unit startup and shutdown code in its fixed slots."""
from functools import partial
from pathlib import Path
from types import FunctionType

from address_link import image_bytes
from d7_except_install_v4 import extend_builder as extend_prior, source_data_backend as prior_source_data
from d7_unit_lifecycle import PROFILE, replay, resolve_layer


def extend_builder(builder, compile_fn):
    """Add dedicated lifecycle layers and delegate the other proof profiles."""
    builder = extend_prior(builder, compile_fn)
    from install import FallbackIndex, MapCache, compile_layer, digest, inside, legacy, validate_ranges

    previous_apply = builder.keywords['apply_pascal']

    def apply(project, manifest, rebuilt, allow_changes):
        layers = manifest.get('pascal_layers', [])
        selected = [item for item in layers if any(row.get('link_proof', {}).get('cfg_profile') == PROFILE
                                                    for row in item['functions'])]
        if not selected:
            return previous_apply(project, manifest, rebuilt, allow_changes)
        if any(item.get('origin') == 'stock_dcu' or any(
                row.get('link_proof', {}).get('cfg_profile') != PROFILE or not row.get('map_symbol')
                for row in item['functions']) for item in selected):
            raise ValueError('Delphi unit lifecycle bodies require a dedicated editable MAP-owned layer')

        validate_ranges(legacy.pascal_sets(manifest), len(rebuilt))
        layout = legacy.pefile.PE(data=bytes(rebuilt), fast_load=True)
        if layout.OPTIONAL_HEADER.ImageBase != manifest['image_base']:
            raise ValueError('Different PE image base for Delphi unit lifecycle bodies')
        # Match the proof's declared source tree even in a populated workspace.
        scoped = FunctionType(compile_layer.__code__, {
            **compile_layer.__globals__,
            'SCOPED_CARRIERS': {(item['source_directory'], item['entry_point']) for item in selected},
        })
        fallback = FallbackIndex(manifest['chunks'])
        maps = MapCache()
        replacements = []
        body_count = instruction_count = byte_count = fallback_bytes = fallback_count = 0
        for setting in selected:
            for item in setting['sources']:
                if not allow_changes and digest(inside(project, item['path']).read_bytes()) != item['sha256']:
                    raise ValueError('Different Pascal source for Delphi unit lifecycle body: ' + item['path'])
            compiled = scoped(project, setting, compile_fn, legacy.compile_pascal)
            directory = inside(project, setting['source_directory'])
            map_path = directory/'build'/(Path(setting['entry_point']).stem+'.map')
            mapped = maps.load(map_path, compiled)
            locations = resolve_layer(mapped, compiled, setting['functions'])
            for row in setting['functions']:
                at = locations[row['va']]
                va, size, offset = row['va'], row['size'], row['file_offset']
                if layout.get_offset_from_rva(va-manifest['image_base']) != offset:
                    raise ValueError('Different Delphi lifecycle VA/file offset')
                generated = image_bytes(compiled, at, size)
                linked = replay(generated, at, compiled, va, row['link_proof'], allow_changes)
                if digest(linked) != row['baseline_sha256'] or len(linked)!=size:
                    raise ValueError('Different Delphi unit lifecycle body baseline')
                replacements.append((offset, linked))
                body_count += 1
                instruction_count += row['instructions']
                byte_count += size
                opaque_bytes, opaque_instructions = fallback.totals(row)
                fallback_bytes += opaque_bytes
                fallback_count += opaque_instructions

        ordinary = {**manifest, 'pascal_layers': [item for item in layers if item not in selected]}
        coverage, source_data = previous_apply(project, ordinary, rebuilt, allow_changes)
        coverage['pascal_recompiled_bodies'] += body_count
        coverage['pascal_recompiled_bytes'] += byte_count
        coverage['nasm_reassembled_bytes'] -= byte_count - fallback_bytes
        coverage['nasm_reassembled_instructions'] -= instruction_count - fallback_count
        coverage['opaque_indexed_instruction_bytes'] -= fallback_bytes
        for offset, data in replacements:
            rebuilt[offset:offset+len(data)] = data
        return coverage, source_data

    return partial(builder.func, *builder.args, **{**builder.keywords, 'apply_pascal': apply})


def source_data_backend(original, binder):
    from json import loads
    from types import SimpleNamespace

    previous_backend = prior_source_data(original, binder)

    def apply(project, manifest, rebuilt, allow_changes):
        return original.apply_pascal(project, manifest, rebuilt, allow_changes), None

    builder = extend_builder(partial(binder.mixed_data_image.build_project, apply_pascal=apply,
                                     assemble=original.assemble), original.compile_pascal)

    def build(project, nasm, output=None, allow_changes=False, workers=4):
        manifest = loads((project/'project.json').read_bytes())
        contains_lifecycle = any(row.get('link_proof', {}).get('cfg_profile') == PROFILE
                              for layer in manifest.get('pascal_layers', []) for row in layer['functions'])
        target = builder if contains_lifecycle else previous_backend.build_project
        return target(project, nasm, output, allow_changes, workers)

    return SimpleNamespace(nasm_path=original.nasm_path, build_project=build)
