"""Fixed-slot installer based on the pinned 3DS50 apply path.

Named Pascal rows use proof-bound MAP lookups. The SetDown layer also owns
its compiled DownMessage table. Historical replay/placement checks apply.
"""
import sys
from bisect import bisect_left
from functools import partial
from pathlib import Path
from types import FunctionType

REPOSITORY = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(REPOSITORY / 'decomp/toolchain/c3'))
import fixed_image_3ds_material as legacy
from fixed_image_3ds_material import (
    ROOT, compile_pascal, digest, exported_body, inside, pascal_sets, pefile, reference_free,
)
from carrier_sources import compile_layer
from map_binding import MapBindings, MapCache
import mixed_data_image
import setdown_data


def build_function(compile_fn=compile_pascal, assemble_fn=legacy.assemble, *, legacy_without_owner=False):
    def apply_with_data(project, manifest, rebuilt, allow_changes):
        owner = setdown_data.owner(manifest)
        if owner is None and legacy_without_owner:
            return legacy.apply_pascal(project, manifest, rebuilt, allow_changes), None
        emitted = []

        def compile_project_layer(project, settings):
            compiled = compile_layer(project, settings, compile_fn, compile_pascal)
            if owner is not None and settings is owner:
                emitted.append(setdown_data.emission(project, settings, compiled, allow_changes))
            return compiled

        namespace = dict(globals(), compile_pascal=compile_project_layer)
        apply = FunctionType(apply_pascal.__code__, namespace)
        namespace['apply_pascal'] = apply
        coverage = apply(project, manifest, rebuilt, allow_changes)
        if owner is None:
            return coverage, None
        # Commit the data only after the original installer accepted the setter.
        (payload, report), = emitted
        rebuilt[setdown_data.OFFSET:setdown_data.OFFSET+setdown_data.SIZE] = payload
        return coverage, report

    return partial(mixed_data_image.build_project, apply_pascal=apply_with_data, assemble=assemble_fn)


def validate_ranges(settings_list, image_size):
    intervals = sorted((row['file_offset'], row['file_offset'] + row['size'])
                       for settings in settings_list for row in settings['functions'])
    last_end = 0
    for offset, end in intervals:
        if offset < 0 or end > image_size or end <= offset:
            raise ValueError('Invalid Pascal output range')
        if offset < last_end:
            raise ValueError('Pascal layers have overlapping output ranges')
        last_end = end


class FallbackIndex:
    def __init__(self, chunks):
        entries = sorted((item['va'], item['size']) for chunk in chunks for item in chunk['fallbacks'])
        self.starts = []
        self.sizes = [0]
        for va, size in entries:
            self.starts.append(va)
            self.sizes.append(self.sizes[-1] + size)

    def totals(self, row):
        first = bisect_left(self.starts, row['va'])
        last = bisect_left(self.starts, row['va'] + row['size'], first)
        return self.sizes[last] - self.sizes[first], last - first


def apply_pascal(project, manifest, rebuilt, allow_changes):
    # Only edited camera sources need the camera placement backend. Untouched
    # camera layers keep their normal pinned replay proofs when another module
    # is edited; reinterpreting them as camera edits can reject valid SEH bodies.
    camera_layers = [s for s in pascal_sets(manifest) if s.get('module')=='camera']
    camera_changed = allow_changes and any(
        digest(inside(project, source['path']).read_bytes()) != source['sha256']
        for settings in camera_layers for source in settings['sources'])
    if camera_changed:
        ordinary={**manifest,'pascal_layers':[s for s in manifest.get('pascal_layers',[])if s.get('module')!='camera']}
        coverage=apply_pascal(project,ordinary,rebuilt,allow_changes)
        from camera_edit import apply_camera
        return apply_camera(project,manifest,rebuilt,coverage)
    settings_list = pascal_sets(manifest)
    if not settings_list:
        return dict(manifest['coverage'])
    total, instructions, opaque_bytes, opaque_instructions, bodies = 0, 0, 0, 0, 0
    stock_bytes, stock_bodies = 0, 0
    validate_ranges(settings_list, len(rebuilt))
    fallbacks = FallbackIndex(manifest['chunks'])
    maps = MapCache()
    layout = pefile.PE(data=bytes(rebuilt), fast_load=True)
    for settings in settings_list:
        layer_allow_changes = allow_changes and settings.get('module') != 'camera'
        for source in settings['sources']:
            if not layer_allow_changes and digest(inside(project, source['path']).read_bytes()) != source['sha256']:
                raise ValueError('Pascal source changed: pass --allow-changes')
        compiled = compile_pascal(project, settings)
        mapped = None
        if any('map_symbol' in r for r in settings['functions']):
            directory = inside(project, settings.get('source_directory', 'pascal'))
            map_path = directory / 'build' / (Path(settings.get('entry_point', 'Cossacks.dpr')).stem + '.map')
            mapped = maps.load(map_path, compiled)
        for row in settings['functions']:
            offset, end = row['file_offset'], row['file_offset'] + row['size']
            # The file offset must represent this VA in the pinned PE layout,
            # not an arbitrary header/data overwrite selected by a manifest.
            expected = layout.get_offset_from_rva(row['va'] - manifest['image_base'])
            if expected != offset:
                raise ValueError('Pascal VA/file offset mismatch')
            if 'map_symbol' in row:
                target = mapped.resolve(row)
            else:
                try:
                    target = exported_body(compiled, row['name'])
                except ValueError:
                    if 'link_proof' not in row:
                        raise
                    target = row['link_proof']['compiled_va']
            code = compiled.get_data(target - compiled.OPTIONAL_HEADER.ImageBase, row['size'])
            if 'link_proof' in row:
                if row['link_proof'].get('cfg_profile') == 'd7-3ds-material-typed-except-finally-v1':
                    from d7_material_typed_link import replay as replay_material
                    code = replay_material(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)
                elif row['link_proof'].get('cfg_profile') == 'd7-guarded-dense-case-copy-v1':
                    from d7_case_copy_link import replay as replay_copy_case
                    code = replay_copy_case(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)
                elif row['link_proof'].get('cfg_profile') in ('d7-single-empty-except-save-tail-v1','d7-player-managed-constructor-finally-bounds-v1'):
                    from importlib import import_module
                    import types
                    package='_c3_save_replay_38'
                    if package not in sys.modules:
                        namespace=types.ModuleType(package)
                        namespace.__path__=[str(ROOT/'experiments/save-replay-38')]
                        sys.modules[package]=namespace
                    which='empty_except' if row['link_proof']['cfg_profile']=='d7-single-empty-except-save-tail-v1' else 'managed_constructor_bounds'
                    checker=import_module(package+'.'+which)
                    native_layout=pefile.PE(data=bytes(rebuilt),fast_load=True)
                    native_layout.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
                    code=checker.replay(code,target,compiled,row['va'],row['link_proof'],native_layout,layer_allow_changes)
                elif row['link_proof'].get('cfg_profile') == 'd7-guarded-dense-case-finally-v1':
                    from importlib import import_module
                    import types
                    package='_c3_save_replay_19'
                    if package not in sys.modules:
                        namespace=types.ModuleType(package)
                        namespace.__path__=[str(ROOT/'experiments/save-replay-19')]
                        sys.modules[package]=namespace
                    checker=import_module(package+'.case_finally')
                    code=checker.replay(code,target,compiled,row['va'],row['link_proof'],layer_allow_changes)
                elif row['link_proof'].get('cfg_profile') == 'd7-guarded-dense-case-v1':
                    from d7_case_link import replay as replay_case
                    code = replay_case(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)
                elif 'cfg_profile' in row['link_proof']:
                    from nested_save_link import replay as replay_nested
                    native_layout=pefile.PE(data=bytes(rebuilt),fast_load=True)
                    native_layout.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
                    code = replay_nested(code, target, compiled, row['va'], row['link_proof'], native_layout, layer_allow_changes)
                else:
                    from address_link import replay_link
                    code = replay_link(code, target, compiled, row['va'], row['link_proof'], layer_allow_changes)
            elif not reference_free(code, target, compiled):
                raise ValueError('Pascal edit introduces unproven external references: ' + row['name'])
            if not layer_allow_changes and digest(code) != row['baseline_sha256']:
                raise ValueError('Pascal function differs from verified baseline: ' + row['name'])
            # A fixed-slot edit cannot grow/shrink a function; CFG and reference
            # validation reject overflow or an unproven new dependency.
            rebuilt[offset:end] = code
            total += row['size']
            instructions += row['instructions']
            bodies += 1
            if settings.get('origin') == 'stock_dcu':
                stock_bytes += row['size']
                stock_bodies += 1
            fallback_bytes, fallback_count = fallbacks.totals(row)
            opaque_bytes += fallback_bytes
            opaque_instructions += fallback_count
    result = dict(manifest['coverage'])
    result['pascal_recompiled_bodies'] = bodies - stock_bodies
    result['pascal_recompiled_bytes'] = total - stock_bytes
    result['stock_dcu_linked_bodies'] = stock_bodies
    result['stock_dcu_linked_bytes'] = stock_bytes
    result['nasm_reassembled_bytes'] -= total - opaque_bytes
    result['nasm_reassembled_instructions'] -= instructions - opaque_instructions
    result['opaque_indexed_instruction_bytes'] -= opaque_bytes
    return result
