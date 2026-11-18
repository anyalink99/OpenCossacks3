"""Build the recovered fixed-address project with proof-bound MAP entries."""
import sys
from types import FunctionType

from install import REPOSITORY, build_function, legacy


if __name__ == '__main__':
    sys.path.insert(0, str(REPOSITORY / 'tools'))
    from project_manifest import ensure

    ensure(REPOSITORY / 'decomp/recovered')
    run = FunctionType(legacy.main.__code__, dict(vars(legacy), build_project=build_function()),
                       argdefs=legacy.main.__defaults__)
    run()
