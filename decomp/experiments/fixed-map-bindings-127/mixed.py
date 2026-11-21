"""Build the recovered fixed-address project with proof-bound MAP entries."""
import sys
from types import FunctionType

from install import REPOSITORY, build_function, legacy


def main(args=None, *, legacy_without_owner=False):
    from d7_unit_lifecycle_install import extend_builder

    builder = extend_builder(build_function(legacy_without_owner=legacy_without_owner), legacy.compile_pascal)
    run = FunctionType(legacy.main.__code__, dict(vars(legacy), build_project=builder),
                       argdefs=legacy.main.__defaults__)
    return run(args)


if __name__ == '__main__':
    sys.path.insert(0, str(REPOSITORY / 'tools'))
    from project_manifest import ensure

    ensure(REPOSITORY / 'decomp/recovered')
    main()
