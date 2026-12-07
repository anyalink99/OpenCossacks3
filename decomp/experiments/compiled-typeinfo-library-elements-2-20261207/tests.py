"""Tests of the name+unit rebinding (libpair.py) of compiled-typeinfo-library-elements-2-20261207.

python tests.py   (compiles the paired layer once with its own profile)
"""
import json
from pathlib import Path
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import libpair  # noqa: E402

dsc, plan, elements = libpair.dsc, libpair.plan, libpair.elements
NATIVE = dsc.Image((ROOT / 'decomp/game/cossacks.exe').read_bytes())
LO, HI = dsc.code_range(NATIVE)
NNAMED = dsc.named_cells(NATIVE, LO, HI)
PAIR = json.loads((HERE / 'pairings.json').read_bytes())
CELL, Q = next(iter(PAIR.items()))
CELL = int(CELL, 16)
MANIFEST = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
INSTALLED = plan.layers(MANIFEST)
SETTINGS, FUNCTIONS = INSTALLED[Q['layer']]
SCRATCH = Path(tempfile.mkdtemp(prefix='le2t', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
IMAGE = plan.compile_layer(SETTINGS, SCRATCH)


def rebound(settings=SETTINGS, functions=FUNCTIONS, image=IMAGE, native=NATIVE):
    return libpair.rebind(native, NNAMED, settings, functions, image)


class Rule(unittest.TestCase):
    def test_rebinds_to_library_copy(self):
        functions, done = rebound()
        self.assertEqual([(f, lc, nt) for f, ct, lc, nt in done], [('Finalization', Q['compiled'], CELL)])
        compiled = dsc.Image(IMAGE)
        self.assertEqual(libpair.unit_field(compiled, Q['compiled']), libpair.unit_field(NATIVE, CELL))
        self.assertNotEqual(libpair.unit_field(compiled, done[0][1]), libpair.unit_field(NATIVE, CELL))
        extra = [f for f in functions if f['name'].endswith('#unit')]
        self.assertEqual(len(extra), 1)

    def test_unit_not_a_library_dcu(self):
        old = libpair.library_units
        try:
            libpair.library_units = lambda settings: set()
            self.assertEqual(rebound()[1], [])
            self.assertFalse(libpair.candidate(NATIVE, SETTINGS, FUNCTIONS))
        finally:
            libpair.library_units = old

    def test_native_unit_compiled_from_source(self):
        unit = libpair.unit_field(NATIVE, CELL)
        settings = dict(SETTINGS, sources=SETTINGS['sources'] + [dict(path='x/%s.pas' % unit)])
        self.assertEqual(rebound(settings=settings)[1], [])

    def test_two_library_copies_refused(self):
        old = libpair.unit_field
        unit = old(NATIVE, CELL)
        try:  # every compiled record of the name reports the native unit: L is no longer unique
            libpair.unit_field = lambda img, cell: unit if img is not NATIVE else old(img, cell)
            self.assertEqual(libpair.rebind(NATIVE, NNAMED, SETTINGS, FUNCTIONS, IMAGE)[1], [])
        finally:
            libpair.unit_field = old

    def test_whole_record_still_compared(self):
        place = plan.Placements(NATIVE, NNAMED)
        got = libpair.derive(NATIVE, NNAMED, place, Q['layer'], SETTINGS, FUNCTIONS, IMAGE,
                             {CELL: dsc.target_head(NATIVE, CELL, Q['kind'])})
        self.assertNotIn(CELL, elements.unfaithful(NATIVE, got, place))
        data = bytearray((ROOT / 'decomp/game/cossacks.exe').read_bytes())
        at = NATIVE.off(CELL + 25, 9)          # unit name 'Variants' -> 'Variantz' in a copy of the native image
        data[at + 8] ^= 0x03
        bent = dsc.Image(bytes(data))
        place2 = plan.Placements(bent, NNAMED)
        got2 = libpair.derive(bent, NNAMED, place2, Q['layer'], SETTINGS, FUNCTIONS, IMAGE,
                              {CELL: dsc.target_head(bent, CELL, Q['kind'])})
        self.assertTrue(CELL not in got2 or CELL in elements.unfaithful(bent, got2, place2))

    def test_without_rebinding_version_2_refuses(self):
        place = plan.Placements(NATIVE, NNAMED)
        got = elements.derive(NATIVE, NNAMED, place, Q['layer'], SETTINGS, FUNCTIONS, IMAGE,
                              {CELL: dsc.target_head(NATIVE, CELL, Q['kind'])}, library=True)
        self.assertTrue(CELL not in got or CELL in elements.unfaithful(NATIVE, got, place))


if __name__ == '__main__':
    result = unittest.main(exit=False, verbosity=0).result
    print(json.dumps(dict(tests=result.testsRun, passed=result.testsRun - len(result.failures) - len(result.errors))))
    sys.exit(not result.wasSuccessful())
