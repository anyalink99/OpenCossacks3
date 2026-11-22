"""Check the production placement of the Pascal Error body in a poisoned slot."""
from pathlib import Path
import tempfile

from verify import EXP, MODULE, ROOT, common
from d7_regexpr_raise_install import extend_builder
from d7_regexpr_switch import specialize


fixture = common.load('_regex_error_placement', EXP / 'regex-bitset-switch-20261122/check_installation.py')
check = specialize(fixture.check, MODULE=MODULE, extend_builder=extend_builder)


if __name__ == '__main__':
    with tempfile.TemporaryDirectory(prefix='regex-error-place-', dir=ROOT / '.local') as folder:
        check(Path(folder))
