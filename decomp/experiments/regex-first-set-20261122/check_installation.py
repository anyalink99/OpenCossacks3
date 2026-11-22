"""Check that the production callback restores the set-builder slot from Pascal."""
from pathlib import Path
import tempfile

from verify import EXP, MODULE, ROOT, common
from d7_regexpr_first_set_install import extend_builder
from d7_regexpr_switch import specialize


fixture = common.load('_regexpr_set_builder_placement', EXP / 'regex-bitset-switch-20261122/check_installation.py')
check = specialize(fixture.check, MODULE=MODULE, extend_builder=extend_builder)


if __name__ == '__main__':
    with tempfile.TemporaryDirectory(prefix='first-set-place-', dir=ROOT / '.local') as directory:
        check(Path(directory))
