"""Apply Delphi exception graphs with two-level sparse case tables on top of the current builder chain."""
from functools import partial
from types import FunctionType

from d7_except_sparse_link import PROFILE, replay
from d7_switch_install import extend_builder as fixed_slot_policy
from d7_system_install import extend_builder as previous_builder, source_data_backend as previous_source_data


def extend_builder(builder, compile_fn, chained=False):
    # Bind the existing fixed-slot policy to the new profile without changing any
    # earlier proof checker. With chained=True the caller already applied the
    # current chain (d7_system_install), so only this profile is added on top.
    extend_except = FunctionType(fixed_slot_policy.__code__, {
        **fixed_slot_policy.__globals__, 'PROFILE': PROFILE, 'replay': replay,
    })
    return extend_except(builder if chained else previous_builder(builder, compile_fn), compile_fn)


def source_data_backend(original, binder):
    from json import loads
    from types import SimpleNamespace

    previous_backend = previous_source_data(original, binder)

    def apply(project, manifest, rebuilt, allow_changes):
        return original.apply_pascal(project, manifest, rebuilt, allow_changes), None

    builder = extend_builder(partial(binder.mixed_data_image.build_project, apply_pascal=apply,
                                     assemble=original.assemble), original.compile_pascal)

    def build(project, nasm, output=None, allow_changes=False, workers=4):
        manifest = loads((project/'project.json').read_bytes())
        contains_except = any(row.get('link_proof', {}).get('cfg_profile') == PROFILE
                              for layer in manifest.get('pascal_layers', []) for row in layer['functions'])
        target = builder if contains_except else previous_backend.build_project
        return target(project, nasm, output, allow_changes, workers)

    return SimpleNamespace(nasm_path=original.nasm_path, build_project=build)
