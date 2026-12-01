"""Shared loader of the RULES4 test fixture (module rules4_fixture): the probe libraries (GameProbe.dll/.map per
toolchain) of the rule targets, their target list, and the native image decomp/game-g/cossacks.exe. Test helper only
(no rule logic); the MAP reader, native image cache and binders are rules3_fixture's (fixtures/d7_rules3, unchanged).
"""
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
_spec = importlib.util.spec_from_file_location('rules3_fixture_for_rules4', HERE.parent / 'd7_rules3/rules3_fixture.py')
R3 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(R3)
ROOT, NATIVE, FINALLY, native, patched = R3.ROOT, R3.NATIVE, R3.FINALLY, R3.native, R3.patched
TARGETS = HERE / 'targets.json'
READY = NATIVE.is_file() and TARGETS.is_file() and all((HERE / tc / 'GameProbe.dll').is_file() for tc in ('delphi70', 'delphi71'))
INDEX = ROOT / 'decomp/reference/native_ranges.json'


def index():
    return json.loads(INDEX.read_bytes())


class Library(R3.Library):
    """One RULES4 probe library (the rules3_fixture Library on this fixture's files)."""

    def __init__(self, toolchain):
        import pefile
        self.pe = pefile.PE(str(HERE / toolchain / 'GameProbe.dll'))
        self.text = (HERE / toolchain / 'GameProbe.map').read_text(errors='replace')
        self.entries = R3._map_entries(self.text, self.pe)
        self.names = {}
        for q in self.entries:
            self.names.setdefault(q['symbol'], q['address'])
        self.targets = {t['key']: t for t in json.loads(TARGETS.read_bytes())['targets'][toolchain]}
