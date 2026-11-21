"""Install source-compiled System bodies alongside other Delphi profiles."""
from functools import partial
from json import loads
from pathlib import Path
from types import FunctionType, SimpleNamespace

from address_link import image_bytes, replay_link
from d7_ctor_catch_install import extend_builder as prior_builder, source_data_backend as prior_backend
from d7_system_compile import compile_pascal


PROFILE = 'd7-system-source-fixed-slot-v1'


def replay(code, at, image, va, proof, allow_changes=False):
    if proof.get('cfg_profile') != PROFILE:
        raise ValueError('Different Delphi System exact replay profile')
    return replay_link(code,at,image,va,proof,allow_changes)


def extend_builder(builder, compile_fn):
    from install import FallbackIndex, MapCache, compile_layer, digest, inside, legacy, validate_ranges

    builder = prior_builder(builder, compile_fn)
    previous = builder.keywords['apply_pascal']

    def apply(project, manifest, rebuilt, allow_changes):
        layers = manifest.get('pascal_layers', [])
        scopes = [layer for layer in layers if any(
            row.get('link_proof', {}).get('cfg_profile') == PROFILE for row in layer['functions'])]
        if not scopes:
            return previous(project, manifest, rebuilt, allow_changes)
        if any(layer.get('origin') == 'stock_dcu' or any(
                row.get('link_proof', {}).get('cfg_profile') != PROFILE or not row.get('map_symbol')
                for row in layer['functions']) for layer in scopes):
            raise ValueError('System bodies require a dedicated editable MAP-owned layer')

        validate_ranges(legacy.pascal_sets(manifest), len(rebuilt))
        layout = legacy.pefile.PE(data=bytes(rebuilt), fast_load=True)
        if layout.OPTIONAL_HEADER.ImageBase != manifest['image_base']:
            raise ValueError('Different System replay image base')
        scoped = FunctionType(compile_layer.__code__, {
            **compile_layer.__globals__,
            'SCOPED_CARRIERS': {(layer['source_directory'], layer['entry_point']) for layer in scopes},
        })
        fallback = FallbackIndex(manifest['chunks'])
        maps = MapCache()
        replacements = []
        body_count = code_bytes = instruction_count = indexed_bytes = indexed_instructions = 0
        for layer in scopes:
            compiled = scoped(project, layer, compile_pascal, compile_pascal)
            directory = inside(project, layer['source_directory'])
            map_path = directory/'build'/Path(layer['entry_point']).with_suffix('.map')
            mapped = maps.load(map_path, compiled)
            for row in layer['functions']:
                ca = mapped.resolve(row)
                va, size, offset = row['va'], row['size'], row['file_offset']
                if layout.get_offset_from_rva(va-manifest['image_base']) != offset:
                    raise ValueError('Different System VA and file offset')
                code = image_bytes(compiled, ca, size)
                linked = replay(code, ca, compiled, va, row['link_proof'], allow_changes)
                if len(linked) != size or digest(linked) != row['baseline_sha256']:
                    raise ValueError('Different System fixed-slot baseline')
                replacements.append((offset, linked))
                body_count += 1
                code_bytes += size
                instruction_count += row['instructions']
                covered, count = fallback.totals(row)
                indexed_bytes += covered
                indexed_instructions += count

        ordinary = {**manifest, 'pascal_layers': [layer for layer in layers if layer not in scopes]}
        coverage, data = previous(project, ordinary, rebuilt, allow_changes)
        coverage['pascal_recompiled_bodies'] += body_count
        coverage['pascal_recompiled_bytes'] += code_bytes
        coverage['nasm_reassembled_bytes'] -= code_bytes-indexed_bytes
        coverage['nasm_reassembled_instructions'] -= instruction_count-indexed_instructions
        coverage['opaque_indexed_instruction_bytes'] -= indexed_bytes
        for offset, code in replacements:
            rebuilt[offset:offset+len(code)] = code
        return coverage, data

    return partial(builder.func,*builder.args,**{**builder.keywords, 'apply_pascal':apply})


def source_data_backend(original, binder):
    fallback = prior_backend(original, binder)

    def apply_pascal(project, manifest, rebuilt, allow_changes):
        return original.apply_pascal(project, manifest, rebuilt, allow_changes), None

    builder = extend_builder(
        partial(binder.mixed_data_image.build_project, apply_pascal=apply_pascal, assemble=original.assemble),
        original.compile_pascal,
    )

    def build(project, nasm, output=None, allow_changes=False, workers=4):
        manifest = loads((project / 'project.json').read_bytes())
        has_system_source = any(
            row.get('link_proof', {}).get('cfg_profile') == PROFILE
            for layer in manifest.get('pascal_layers', [])
            for row in layer['functions']
        )
        target = builder if has_system_source else fallback.build_project
        return target(project, nasm, output, allow_changes, workers)

    return SimpleNamespace(nasm_path=original.nasm_path, build_project=build)
