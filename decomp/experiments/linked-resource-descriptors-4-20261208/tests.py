"""linked-resource-descriptors-4-20261208 tests: rule.import_cell on a synthetic image (the native reader pattern of
TSynPasSyn.Create: lea edx,[ebp-28h]; mov eax,[C]; call LoadResString). python tests.py"""
from pathlib import Path
import struct
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import rule  # noqa: E402

DESC, CELL, BODY, LRS = 0x8A2D94, 0x8FC90C, 0x8BF208, 0x407AE0
MOV = BODY + 0x1E9  # mov eax, [CELL]; operand at MOV + 1


def call(at, target):
    return b'\xe8' + struct.pack('<i', target - (at + 5))


class Img:
    def __init__(self, after=None, cell_value=DESC, relocs=None, extra=()):
        self.mem = {}
        self.put(MOV - 3, b'\x8d\x55\xd8\xa1' + struct.pack('<I', CELL))
        self.put(MOV + 5, after if after is not None else call(MOV + 5, LRS))
        self.put(CELL, struct.pack('<I', cell_value))
        for va, raw in extra:
            self.put(va, raw)
        self.relocs = set(relocs if relocs is not None else (CELL, MOV + 1))

    def put(self, va, raw):
        for i, b in enumerate(raw):
            self.mem[va + i] = b

    def read(self, va, n):
        return bytes(self.mem.get(va + i, 0) for i in range(n))

    def u32(self, va):
        return struct.unpack('<I', self.read(va, 4))[0]

    def secname(self, va):
        return 'CODE' if va < 0x8F2000 else 'DATA'


PATCH = dict(offset=MOV + 1 - BODY, native_target=CELL, evidence='pinned_symbol_binding', width=4, relative=False,
             kind='image_memory')


def run(img=None, functions=None):
    return rule.import_cell(img or Img(), DESC, functions if functions is not None else [(BODY, 779, [PATCH])], LRS)


class ImportCellTests(unittest.TestCase):
    def test_accepts_single_load_res_string_reader(self):
        cell, reader = run()
        self.assertEqual((cell, reader['instruction'], reader['load_res_string']), (CELL, MOV, LRS))

    def test_refuses_no_reader(self):
        self.assertEqual(run(Img(relocs=(CELL,))), 'no_reader')

    def test_refuses_reader_of_another_type(self):
        self.assertEqual(run(Img(after=b'\x8b\x00')), 'reader_of_another_type')  # mov eax, [eax]

    def test_refuses_call_of_another_routine(self):
        self.assertEqual(run(Img(after=call(MOV + 5, LRS + 0x10))), 'reader_of_another_type')

    def test_refuses_unrelocated_cell(self):
        self.assertEqual(run(Img(relocs=(MOV + 1,))), 'no_import_cell')

    def test_refuses_second_cell(self):
        img = Img(extra=[(CELL + 8, struct.pack('<I', DESC))], relocs=(CELL, CELL + 8, MOV + 1))
        self.assertEqual(run(img), 'several_import_cells')

    def test_refuses_second_reference(self):
        img = Img(extra=[(BODY + 0x100, b'\xa1' + struct.pack('<I', CELL))], relocs=(CELL, MOV + 1, BODY + 0x101))
        self.assertEqual(run(img), 'several_references')

    def test_refuses_other_instruction(self):
        img = Img(extra=[(MOV - 1, b'\xff\x35')])  # push dword ptr [CELL]
        self.assertEqual(run(img), 'reader_not_mov_eax')

    def test_refuses_reader_outside_installed_bodies(self):
        self.assertEqual(run(functions=[]), 'reader_not_in_one_installed_body')

    def test_refuses_unpinned_reader(self):
        self.assertEqual(run(functions=[(BODY, 779, [dict(PATCH, evidence='other')])]), 'reader_not_pinned')
        self.assertEqual(run(functions=[(BODY, 779, [dict(PATCH, native_target=CELL + 4)])]), 'reader_not_pinned')


if __name__ == '__main__':
    unittest.main()
