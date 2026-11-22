"""Build the recovered fixed-address project with proof-bound MAP entries."""
import sys
from contextlib import contextmanager
from pathlib import Path
from types import FunctionType

from install import REPOSITORY, build_function, legacy
from carrier_sources import compile_layer as compile_declared_sources
from map_binding import MapBindings


def synedit_artifact(compile):
    """Select the pinned link layout when DCC emits either of two layouts."""
    def fresh(project, settings):
        directory = settings.get('source_directory')
        entry = settings.get('entry_point')
        if directory not in {'pascal-synedit78', 'pascal-synedit79', 'pascal-synfind'}:
            return compile(project, settings)
        rows = [r for r in settings['functions'] if r.get('map_symbol')
                and r.get('link_proof', {}).get('compiled_sha256')]
        if not rows:
            return compile(project, settings)
        path = project/directory/'build'/Path(entry).with_suffix('.map')
        for _ in range(5):
            image = compile(project, settings)
            bindings = MapBindings(path.read_text(), image)
            try:
                addresses = [bindings.resolve(r) for r in rows]
            except ValueError:
                continue
            if all(legacy.digest(image.get_data(at-image.OPTIONAL_HEADER.ImageBase, r['size']))
                   == r['link_proof']['compiled_sha256'] for at, r in zip(addresses, rows)):
                return image
        raise ValueError('Fresh Delphi output failed the pinned SynEdit MAP/body checks: '
                         + str(settings.get('module')))
    return fresh


@contextmanager
def baseline_compilers(enabled=True):
    original = legacy.compile_pascal
    if enabled:
        legacy.compile_pascal = synedit_artifact(original)
    try:
        yield
    finally:
        legacy.compile_pascal = original


def proof_compiler(default):
    # These proofs expose only their declared VCL units. Resolving siblings
    # from a populated checkout can silently select different Delphi units.
    scoped = FunctionType(compile_declared_sources.__code__, {
        **compile_declared_sources.__globals__, 'SCOPED_CARRIERS': {
            ('pascal-vcl-nxt', 'VCLWindowGraphicsProbe.dpr'),
            ('pascal-synfind', 'SynLocaleProbe.dpr'),
        },
    })

    def compile(project, settings):
        return scoped(project, settings, default, legacy.compile_pascal)
    return compile


def main(args=None, *, legacy_without_owner=False):
    from d7_system_install import extend_builder

    compile = proof_compiler(legacy.compile_pascal)
    builder = extend_builder(build_function(compile, legacy_without_owner=legacy_without_owner), compile)
    run = FunctionType(legacy.main.__code__, dict(vars(legacy), build_project=builder),
                       argdefs=legacy.main.__defaults__)
    with baseline_compilers('--allow-changes' not in (sys.argv[1:] if args is None else args)):
        return run(args)


if __name__ == '__main__':
    sys.path.insert(0, str(REPOSITORY / 'tools'))
    from project_manifest import ensure

    ensure(REPOSITORY / 'decomp/recovered')
    main()
