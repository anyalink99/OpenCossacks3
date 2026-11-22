"""Keep previous mixed-image producers and add typed opaque field emission."""
from functools import partial
from json import loads
from types import SimpleNamespace

import d7_regexpr_raise_install as previous
from d7_regexpr_switch import specialize
from typed_opaque_fields import KEY, emit, validate


def extend_builder(builder, compile_fn):
    import mixed_data_image as slots

    result = previous.extend_builder(builder, compile_fn)
    if result.func is not slots.build_project:
        raise ValueError('Typed fields require the checked mixed-image assembly route')
    checked = specialize(slots.build_project,
                         validate_string_ownership=partial(validate, validate_strings=slots.validate_string_ownership),
                         emit_source_strings=partial(emit, emit_strings=slots.emit_source_strings))
    return partial(checked, *result.args, **result.keywords)


mixed_main = specialize(previous.mixed_main, extend_builder=extend_builder)


def source_data_backend(original, binder):
    fallback = previous.source_data_backend(original, binder)

    def apply(project, manifest, rebuilt, allow_changes):
        return original.apply_pascal(project, manifest, rebuilt, allow_changes), None

    base = partial(binder.mixed_data_image.build_project, apply_pascal=apply, assemble=original.assemble)
    extended = extend_builder(base, original.compile_pascal)

    def build(project, nasm, output=None, allow_changes=False, workers=4):
        manifest = loads((project / 'project.json').read_bytes())
        target = extended if any(chunk.get(KEY) for chunk in manifest['chunks']) else fallback.build_project
        return target(project, nasm, output, allow_changes, workers)

    return SimpleNamespace(nasm_path=fallback.nasm_path, build_project=build)
