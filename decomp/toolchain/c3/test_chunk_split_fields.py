"""Tests of chunk_split_fields (version 1): split, no-split, NASM replay of the pieces, and refusals.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_chunk_split_fields   (from decomp/toolchain/c3)
"""
import struct
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import chunk_split_fields as S  # noqa: E402

NASM = HERE.parents[1] / 'recovered/tools/nasm.exe'
ROWS = [dict(file_offset=0x1000, size=0x100), dict(file_offset=0x1100, size=0x100), dict(file_offset=0x1300, size=0x10)]
CLBLUE = struct.pack('<iI', -1, 6) + b'clBlue\0'


def assemble(lines):
    with tempfile.TemporaryDirectory(prefix='split-test-') as tmp:
        src, out = Path(tmp) / 'p.asm', Path(tmp) / 'p.bin'
        src.write_text('bits 32\n' + '\n'.join(lines) + '\n')
        subprocess.run([str(NASM), '-O0', '-f', 'bin', str(src), '-o', str(out)], check=True,
                       capture_output=True, creationflags=0x08000000)
        return out.read_bytes()


class ChunkSplit(unittest.TestCase):
    def test_split_at_row_boundary(self):
        got = S.pieces(0x10F6, CLBLUE, 'Graphics.Colors.clBlue', 'ansi', ROWS, "dd -1, 6 / db 'clBlue', 0")
        self.assertEqual([(e[0], len(e[3])) for e in got], [(0x10F6, 10), (0x1100, 5)])
        self.assertIn('bytes 0..10 of 15', got[0][1])
        self.assertIn('bytes 10..15 of 15', got[1][1])
        self.assertEqual(S.join(got, 0x10F6, CLBLUE), 2)

    def test_whole_field_inside_one_row(self):
        got = S.pieces(0x1010, CLBLUE, 'x', 'ansi', ROWS)
        self.assertEqual(len(got), 1)
        self.assertEqual(got[0][1], 'x')
        self.assertEqual(S.join(got, 0x1010, CLBLUE), 1)

    @unittest.skipUnless(NASM.is_file(), 'nasm missing')
    def test_nasm_restores_each_piece(self):
        payload = struct.pack('<i', 1)
        got = S.pieces(0x10FD, payload, 'TX.P.default', 'default', ROWS, 'dd 1')
        self.assertEqual([len(e[3]) for e in got], [3, 1])
        self.assertEqual(b''.join(assemble([e[4]]) for e in got), payload)

    def test_refuses_gap_between_rows(self):
        with self.assertRaisesRegex(ValueError, 'outside every chunk row|adjacent'):
            S.pieces(0x11FE, b'\1\2\3\4', 'gap', 'x', ROWS)

    def test_refuses_outside_rows(self):
        with self.assertRaisesRegex(ValueError, 'outside every chunk row'):
            S.pieces(0x0FFE, b'\1\2\3\4', 'before', 'x', ROWS)

    def test_refuses_overlapping_rows(self):
        with self.assertRaisesRegex(ValueError, 'Overlapping'):
            S.pieces(0x1000, b'\1', 'o', 'x', [dict(file_offset=0, size=0x1001), dict(file_offset=0x1000, size=4)])

    def test_refuses_empty_and_bad_label(self):
        with self.assertRaises(ValueError):
            S.pieces(0x1000, b'', 'e', 'x', ROWS)
        with self.assertRaises(ValueError):
            S.pieces(0x1000, b'\1', 'a;b', 'x', ROWS)

    def test_join_detects_changed_piece(self):
        got = S.pieces(0x10F6, CLBLUE, 'c', 'ansi', ROWS)
        bad = [got[0], (got[1][0], got[1][1], got[1][2], b'Blux\0', got[1][4])]
        with self.assertRaises(ValueError):
            S.join(bad, 0x10F6, CLBLUE)
        with self.assertRaises(ValueError):
            S.join(got[1:], 0x10F6, CLBLUE)
        with self.assertRaises(ValueError):
            S.join(got, 0x10F6, CLBLUE[:-1] + b'x')


if __name__ == '__main__':
    unittest.main()
