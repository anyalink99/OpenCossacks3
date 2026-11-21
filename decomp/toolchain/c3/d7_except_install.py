"""Add exact Delphi exception replay to the fixed-slot production builder."""
from functools import partial
from types import FunctionType

from d7_except_link import PROFILE, replay
from d7_switch_install import extend_builder as extend_switch, source_data_backend as switch_source_data


def extend_builder(builder, compile_fn):
    # The previous installer is a frozen proof input. Bind its existing
    # fixed-slot policy to the new graph without changing either proof checker.
    extend_except = FunctionType(extend_switch.__code__, {
        **extend_switch.__globals__, 'PROFILE': PROFILE, 'replay': replay,
    })
    return extend_except(extend_switch(builder, compile_fn), compile_fn)


def source_data_backend(original, binder):
    from json import loads
    from types import SimpleNamespace

    switch_backend = switch_source_data(original, binder)

    def apply(project, manifest, rebuilt, allow_changes):
        return original.apply_pascal(project, manifest, rebuilt, allow_changes), None

    builder = extend_builder(partial(binder.mixed_data_image.build_project, apply_pascal=apply,
                                     assemble=original.assemble), original.compile_pascal)

    def build(project, nasm, output=None, allow_changes=False, workers=4):
        manifest = loads((project/'project.json').read_bytes())
        contains_except = any(row.get('link_proof', {}).get('cfg_profile') == PROFILE
                              for layer in manifest.get('pascal_layers', []) for row in layer['functions'])
        target = builder if contains_except else switch_backend.build_project
        return target(project, nasm, output, allow_changes, workers)

    return SimpleNamespace(nasm_path=original.nasm_path, build_project=build)
