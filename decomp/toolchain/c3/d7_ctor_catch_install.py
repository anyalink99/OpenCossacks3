"""Install typed Delphi class-constructor catch layers with existing replay policies."""
from functools import partial
from json import loads
from types import FunctionType, SimpleNamespace

from d7_ctor_catch_link import PROFILE, replay
from d7_switch_install import extend_builder as fixed_slot_policy
from d7_except_near_install import extend_builder as prior_builder, source_data_backend as prior_backend


def extend_builder(builder, compile_fn):
    attach = FunctionType(fixed_slot_policy.__code__, {
        **fixed_slot_policy.__globals__,
        'PROFILE': PROFILE,
        'replay': replay,
    })
    return attach(prior_builder(builder, compile_fn), compile_fn)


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
        has_constructor_catch = any(
            row.get('link_proof', {}).get('cfg_profile') == PROFILE
            for layer in manifest.get('pascal_layers', [])
            for row in layer['functions']
        )
        target = builder if has_constructor_catch else fallback.build_project
        return target(project, nasm, output, allow_changes, workers)

    return SimpleNamespace(nasm_path=original.nasm_path, build_project=build)
