"""Build the recovered fixed-address project with proof-bound MAP entries."""
import sys
from contextlib import contextmanager
from pathlib import Path
from types import FunctionType

from install import REPOSITORY, build_function, legacy
from carrier_sources import compile_layer as compile_declared_sources
from map_binding import MapBindings


SYNEDIT_CARRIERS = {('pascal-synedit78', 'SynProbe.dpr'), ('pascal-synedit79', 'SynLocaleProbe.dpr'),
                    ('pascal-synfind', 'SynLocaleProbe.dpr')}
SYNEDIT_SCOPED_MODULES = {
    'synedit79-restored-20261120',
    'synedit-keycmds-finalization-20261122',
    'synedit-tnt-counter-finalization-20261122-synedit',
    'synedit-tnt-counter-finalization-20261122-synhighlighterpas',
    'paired-library-counters-20261122-synedit-78',
}


def needs_synedit_scope(settings):
    return ((settings.get('source_directory'), settings.get('entry_point')) in SYNEDIT_CARRIERS
            and (settings.get('module', '').startswith('delphi-')
                 or settings.get('module') in SYNEDIT_SCOPED_MODULES))


def synedit_artifact(compile):
    """Select the pinned link layout when DCC emits either of two layouts."""
    def fresh(project, settings):
        directory = settings.get('source_directory')
        entry = settings.get('entry_point')
        if not needs_synedit_scope(settings):
            return compile(project, settings)
        from d7_unit_lifecycle import PROFILE as lifecycle_profile, resolve_layer
        # Lifecycle finalizers are addressed by the Delphi startup table.
        # Their MAP name points to the initializer, not always to the body.
        rows = [r for r in settings['functions'] if r.get('map_symbol')
                and r.get('link_proof', {}).get('compiled_sha256') and
                r['link_proof'].get('cfg_profile') in (None, 'd7-guarded-switch-multiframe-v1', lifecycle_profile)]
        if not rows:
            return compile(project, settings)
        lifecycle = [r for r in rows if r['link_proof'].get('cfg_profile') == lifecycle_profile]
        path = project/directory/'build'/Path(entry).with_suffix('.map')
        for _ in range(5):
            image = compile(project, settings)
            bindings = MapBindings(path.read_text(), image)
            try:
                locations = resolve_layer(bindings,image,lifecycle) if lifecycle else {}
                addresses = [locations[r['va']] if r['va'] in locations else bindings.resolve(r) for r in rows]
            except ValueError:
                continue
            if all(legacy.digest(image.get_data(at-image.OPTIONAL_HEADER.ImageBase, r['size']))
                   == r['link_proof']['compiled_sha256'] for at, r in zip(addresses, rows)):
                return image
        raise ValueError('Fresh Delphi output failed the pinned SynEdit MAP/body checks: '
                         + str(settings.get('module')))
    return fresh


def compile_with_verified_layout(project, settings, compile_project, compile_fresh):
    source_globals = _carrier.__globals__
    carrier = FunctionType(_carrier.__code__, dict(source_globals, SCOPED_CARRIERS=SCOPED_CARRIERS))
    return carrier(project, settings, compile_project, synedit_artifact(compile_fresh))


@contextmanager
def baseline_compilers(enabled=True):
    import install
    original = install.compile_layer
    if enabled:
        install.compile_layer = FunctionType(compile_with_verified_layout.__code__, dict(
            globals(), _carrier=original, SCOPED_CARRIERS=original.__globals__['SCOPED_CARRIERS']))
    try:
        yield
    finally:
        install.compile_layer = original


def proof_compiler(default, *, exact=True):
    # These proofs expose only their declared VCL units. Resolving siblings
    # from a populated checkout can silently select different Delphi units.
    declared_modules = {
        'delphi-listbox-hint-clipboard-20261121-01',
        'delphi-list-stream-and-window-hooks-20261121-01',
        'delphi-vector-lists-and-win32-queries-20261121-01',
        'delphi-vector-reader-and-null-predicate-20261121-01',
    }
    fresh = synedit_artifact(legacy.compile_pascal) if exact else legacy.compile_pascal

    def compile(project, settings):
        if settings.get('module') not in declared_modules and not needs_synedit_scope(settings):
            return default(project, settings)
        scoped = FunctionType(compile_declared_sources.__code__, {
            **compile_declared_sources.__globals__,
            'SCOPED_CARRIERS': {(settings['source_directory'], settings['entry_point'])},
        })
        return scoped(project, settings, default, fresh)
    return compile


def main(args=None, *, legacy_without_owner=False):
    from d7_system_install import extend_builder
    from d7_except_sparse_install import extend_builder as extend_sparse

    exact = '--allow-changes' not in (sys.argv[1:] if args is None else args)
    with baseline_compilers(exact):
        compile = proof_compiler(legacy.compile_pascal, exact=exact)
        builder = extend_builder(build_function(compile, legacy_without_owner=legacy_without_owner), compile)
        # Dedicated layers of the versioned sparse-case exception profile; all other rows
        # are delegated unchanged to the existing chain.
        builder = extend_sparse(builder, compile, chained=True)
        run = FunctionType(legacy.main.__code__, dict(vars(legacy), build_project=builder),
                           argdefs=legacy.main.__defaults__)
        return run(args)


if __name__ == '__main__':
    sys.path.insert(0, str(REPOSITORY / 'tools'))
    from project_manifest import ensure

    ensure(REPOSITORY / 'decomp/recovered')
    main()
