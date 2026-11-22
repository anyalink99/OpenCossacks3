"""Extend the checked assembly route with source-owned Pascal string operands."""
from functools import partial
from json import loads
from types import FunctionType, SimpleNamespace

import d7_system_install as previous
from operand_storage_fields import KEY, emit, validate


def specialize(function, **bindings):
    rebound = FunctionType(function.__code__, dict(function.__globals__, **bindings), function.__name__,
                           function.__defaults__, function.__closure__)
    rebound.__kwdefaults__ = function.__kwdefaults__
    return rebound


def wrap_builder(builder):
    from mixed_data_image import build_project

    ordinary = builder.func
    if ordinary.__code__ is not build_project.__code__:
        raise ValueError('Source string operands require the checked mixed-image builder')
    context = ordinary.__globals__
    patched = specialize(ordinary,
                         validate_string_ownership=partial(validate, previous=context['validate_string_ownership']),
                         emit_source_strings=partial(emit, previous=context['emit_source_strings']))
    return partial(patched, *builder.args, **builder.keywords)


def extend_builder(builder, compile_fn):
    return wrap_builder(previous.extend_builder(builder, compile_fn))


def mixed_main(args, *, legacy_without_owner=False):
    from mixed import baseline_compilers, build_function, legacy, proof_compiler

    exact = '--allow-changes' not in args
    with baseline_compilers(exact):
        compile_fn = proof_compiler(legacy.compile_pascal, exact=exact)
        builder = extend_builder(build_function(compile_fn, legacy_without_owner=legacy_without_owner), compile_fn)
        return specialize(legacy.main, build_project=builder)(args)


def source_data_backend(original, binder):
    fallback = previous.source_data_backend(original, binder)

    def apply_pascal(project, manifest, rebuilt, allow_changes):
        return original.apply_pascal(project, manifest, rebuilt, allow_changes), None

    builder = extend_builder(
        partial(binder.mixed_data_image.build_project, apply_pascal=apply_pascal, assemble=original.assemble),
        original.compile_pascal,
    )

    def build(project, nasm, output=None, allow_changes=False, workers=4):
        manifest = loads((project / 'project.json').read_bytes())
        target = builder if any(chunk.get(KEY) for chunk in manifest['chunks']) else fallback.build_project
        return target(project, nasm, output, allow_changes, workers)

    return SimpleNamespace(nasm_path=fallback.nasm_path, build_project=build)
