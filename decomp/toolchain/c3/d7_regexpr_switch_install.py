"""Apply the RegExpr bit-test switch profile alongside the frozen installers."""
from functools import partial
from json import loads
from types import SimpleNamespace

import d7_switch_install as switch_installer
import d7_system_install as previous
from d7_regexpr_switch import PROFILE, replay, specialize


_extend_regexpr = specialize(switch_installer.extend_builder, PROFILE=PROFILE, replay=replay)


def extend_builder(builder, compile_fn):
    return _extend_regexpr(previous.extend_builder(builder, compile_fn), compile_fn)


def mixed_main(args, legacy_without_owner=False):
    from mixed import baseline_compilers, build_function, legacy, proof_compiler

    exact = '--allow-changes' not in args
    with baseline_compilers(exact):
        compile_fn = proof_compiler(legacy.compile_pascal, exact=exact)
        builder = extend_builder(build_function(compile_fn, legacy_without_owner=legacy_without_owner), compile_fn)
        return specialize(legacy.main, build_project=builder)(args)


def source_data_backend(original, binder):
    fallback = previous.source_data_backend(original, binder)

    def apply(project, manifest, rebuilt, allow_changes):
        return original.apply_pascal(project, manifest, rebuilt, allow_changes), None

    base = partial(binder.mixed_data_image.build_project, apply_pascal=apply, assemble=original.assemble)
    extended = extend_builder(base, original.compile_pascal)

    def build(project, nasm, output=None, allow_changes=False, workers=4):
        manifest = loads((project / 'project.json').read_bytes())
        active = any(row.get('link_proof', {}).get('cfg_profile') == PROFILE
                     for layer in manifest.get('pascal_layers', []) for row in layer['functions'])
        target = extended if active else fallback.build_project
        return target(project, nasm, output, allow_changes, workers)

    return SimpleNamespace(nasm_path=fallback.nasm_path, build_project=build)
