"""Build the recovered fixed-address project with proof-bound MAP entries."""
import sys
from types import FunctionType

from install import REPOSITORY, build_function, legacy
from carrier_sources import compile_layer as compile_declared_sources


def proof_compiler(default):
    # These proofs expose only their declared VCL units. Resolving siblings
    # from a populated checkout can silently select different Delphi units.
    scoped = FunctionType(compile_declared_sources.__code__, {
        **compile_declared_sources.__globals__, 'SCOPED_CARRIERS': {
            ('pascal-vcl-nxt', 'VCLWindowGraphicsProbe.dpr'),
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
    return run(args)


if __name__ == '__main__':
    sys.path.insert(0, str(REPOSITORY / 'tools'))
    from project_manifest import ensure

    ensure(REPOSITORY / 'decomp/recovered')
    main()
