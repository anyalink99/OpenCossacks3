"""The sparse-case exception profile admits exactly the two-level Delphi dispatch and recursion."""
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from address_link import LinkFailure

RUNTIMES = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0,
            'raise': 0x404D7C, 'exit_finally': 0x404E00}
SMALLINT = (0x41ADB4, 0x41ADB4 + 247)    # _VarToSmallInt: sparse case inside try/except
INTEGER = (0x41A80C, 0x41A80C + 1097)    # _VarToInteger: sparse case, self-recursive varByRef


class Patched:
    """A read-only view of the pinned image with chosen bytes replaced."""
    def __init__(self, pe, changes):
        self.pe, self.changes = pe, changes

    def __getattr__(self, name):
        return getattr(self.pe, name)

    def get_data(self, rva, length):
        data = bytearray(self.pe.get_data(rva, length))
        base = self.pe.OPTIONAL_HEADER.ImageBase
        for va, value in self.changes.items():
            if 0 <= va - base - rva < length:
                data[va - base - rva] = value
        return bytes(data)


class SparseCase(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        if not (ROOT / 'decomp/game/cossacks.exe').is_file():
            raise unittest.SkipTest('pinned game image is not materialized')
        from recovery_compile_group import base
        import d7_except_sparse_cfg as sparse
        import d7_except_cfg_v2 as frozen
        cls.native, cls.sparse, cls.frozen = base.engine.load_image(), sparse, frozen

    def test_two_level_dispatch_is_admitted_with_selector_table(self):
        body, shape, _, _ = self.sparse.bounded(self.native, *SMALLINT, RUNTIMES)
        self.assertEqual(len(body), 247)
        table, = [t for t in shape['branch_tables'] if t.get('sparse')]
        self.assertEqual(table['sparse']['count'], 18)
        self.assertEqual(table['limit'], max(table['sparse']['picks']) + 1)

    def test_frozen_v2_still_refuses_the_same_body(self):
        with self.assertRaisesRegex(LinkFailure, 'indexed_branch_guard'):
            self.frozen.bounded(self.native, *SMALLINT, RUNTIMES)

    def test_selector_pointing_past_the_target_table_is_refused(self):
        body, shape, _, _ = self.sparse.bounded(self.native, *SMALLINT, RUNTIMES)
        table, = [t for t in shape['branch_tables'] if t.get('sparse')]
        selector = SMALLINT[0] + table['sparse']['offset']
        image = Patched(self.native, {selector: table['limit']})      # selects a non-existent cell
        with self.assertRaises(LinkFailure):
            self.sparse.bounded(image, *SMALLINT, RUNTIMES)

    def test_self_recursion_is_a_fresh_activation(self):
        body, shape, _, _ = self.sparse.bounded(self.native, *INTEGER, RUNTIMES)
        self.assertEqual((len(body), len(shape['frames'])), (1097, 1))
        with self.assertRaisesRegex(LinkFailure, 'duplicated_live_registration'):
            self.frozen.bounded(self.native, *INTEGER, RUNTIMES)


if __name__ == '__main__':
    unittest.main()
