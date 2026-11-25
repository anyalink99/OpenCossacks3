"""Checkpoint transition test of 2026-11-25.

1. The wave-2 transition test, unchanged, on the predecessor of this batch: the five composed
   source-data overlays peeled from the manifest, and the router without the two lines that put
   alignment_fill_install on top of the zlib chain (the router its pins review).
2. This batch's own checks: declared neighbours and relocated fields against a fresh physical
   inventory, the enumeration encoder against the Delphi 7 compiler, and the C relocation sites
   against a fresh Borland compile.
"""
import importlib.util
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
WAVE2 = HERE.parent / 'delphi-wave2-checkpoint-20261124'
OVERLAYS = ('niotid-chunk-fields-20261124', 'pascal-literal-constants-20261125', 'enum-typeinfo-20261125', 'linker-alignment-fill-2-20261125',
            'linker-alignment-fill-20261125', 'pascal-operand-relocations-2-20261125')


BRANCH_DATA = ('niotid-chunk-fields-20261124', 'delphi-resource-array-initial-storage-20261124',
               'delphi-sysutils-and-buttons-initial-arrays-20261124', 'delphi-sysutils-calendar-file-constants-20261124',
               'delphi-sysutils-pe-initial-state-20261124', 'delphi-vcl-ordinal-and-initial-state-20261124')


def module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    result = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


def file_read(path):
    return (ROOT / path).read_bytes()


def peel(manifest):
    for name in OVERLAYS:
        manifest = module('_peel_' + name.replace('-', '_'), HERE.parent / name / 'physical.py').prior_manifest(file_read, manifest)
    return manifest


sys.path.insert(0, str(WAVE2))
import checkpoint_transition_test as wave2  # noqa: E402

fill = module('_alignment_router', HERE.parent / 'linker-alignment-fill-20261125' / 'physical.py')
original_load = wave2.load
wave2.load = lambda path: peel(original_load(path))
wave2.read = fill.historic_reader(file_read)


class Wave2OnPredecessor(wave2.SourceData):
    pass


class NewSourceData(unittest.TestCase):
    def run_script(self, *args):
        subprocess.run([sys.executable, *map(str, args)], cwd=ROOT, check=True)

    def test_inventory_neighbours_and_compilers(self):
        with tempfile.TemporaryDirectory() as temp:
            self.run_script(HERE.parent / 'native-index-audit-20261116/physical/inventory.py', '--output', temp)
            self.run_script(HERE.parent / 'linker-alignment-fill-2-20261125/verify.py', temp)
            self.run_script(HERE.parent / 'pascal-operand-relocations-2-20261125/verify.py', temp)
        self.run_script(HERE.parent / 'enum-typeinfo-20261125/verify.py')

    def test_branch_data(self):
        # Same DCC path transport the proof workers use (validation-process-123/workers.py): the
        # branch's typed-storage compiles exceed Delphi 7's absolute search-path limit in deep checkouts.
        transport = HERE.parent / 'validation-catalog-122/compiler_paths.py'
        for name in BRANCH_DATA:
            self.run_script(transport, HERE.parent / name / 'verify.py')



if __name__ == '__main__':
    unittest.main()
