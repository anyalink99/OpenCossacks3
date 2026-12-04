"""Tests of the rule v3 pool-end literal (literal.py) and of the v3 inventory check (verify.py --inventory).

python tests.py
"""
import json
from pathlib import Path
import struct
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import literal  # noqa: E402


def obj(text):
    return b'\xff\xff\xff\xff' + struct.pack('<I', len(text)) + text + b'\x00'


class AnsiLiteral(unittest.TestCase):
    def test_single_literal(self):
        image = b'\xc3' + obj(b'CreateFileStream: ') + b'\x00'
        self.assertEqual(literal.ansi_literal(image, len(image) - 1), (1, 18))

    def test_pool_of_two_takes_the_last(self):
        first = obj(b'abc')
        image = b'\xc3' + first + obj(b'Hello') + b'\x00\x00'
        self.assertEqual(literal.ansi_literal(image, len(image) - 2), (1 + len(first), 5))

    def test_empty_payload(self):
        image = b'\x90' + obj(b'') + b'\x00'
        self.assertEqual(literal.ansi_literal(image, len(image) - 1), (1, 0))

    def test_no_terminator(self):
        image = b'\xc3' + obj(b'abc')[:-1] + b'x'
        self.assertIsNone(literal.ansi_literal(image, len(image)))

    def test_wrong_length(self):
        image = b'\xc3\xff\xff\xff\xff' + struct.pack('<I', 4) + b'abc\x00'
        self.assertIsNone(literal.ansi_literal(image, len(image)))

    def test_refcount_not_minus_one(self):
        image = b'\xc3\x01\x00\x00\x00' + struct.pack('<I', 3) + b'abc\x00'
        self.assertIsNone(literal.ansi_literal(image, len(image)))

    def test_nul_in_payload_is_not_one_literal(self):
        # a PAnsiChar constant 'xy' after the literal 'abc': the bytes before the gap are not one AnsiString object
        image = b'\xc3' + obj(b'abc') + b'xy\x00'
        self.assertIsNone(literal.ansi_literal(image, len(image)))

    def test_header_bytes_inside_payload_do_not_shift_the_start(self):
        fake = b'\xff\xff\xff\xff\x01\x01\x01\x01'
        image = b'\xc3' + obj(fake + b'tail') + b'\x00'
        self.assertEqual(literal.ansi_literal(image, len(image) - 1), (1, 12))


class InventoryCheck(unittest.TestCase):
    """verify.inventory_check on a synthetic inventory: positive case and the refusals added by v3."""

    def run_check(self, ranges, owners, image, selection):
        import verify
        with tempfile.TemporaryDirectory() as tmp:
            tmp = Path(tmp)
            head = 'file_start,file_end,bytes,va_start,section,physical_kind,build_origin,source_availability,system_hint,attribution_tier,owner_id\n'
            lines = [head] + ['%s,%s,%d,%s,CODE,x,y,%s,z,0,%d\n' % (hex(a), hex(b), b - a, hex(a + 0x1000), av, o)
                              for a, b, av, o in ranges]
            (tmp / 'physical-ranges.csv').write_text(''.join(lines))
            (tmp / 'owners.json').write_text(json.dumps(owners))
            (tmp / 'image.exe').write_bytes(image)
            (tmp / 'selection.json').write_text(json.dumps(selection))
            old_here, old_root = verify.physical.HERE, verify.physical.ROOT
            try:
                verify.physical.HERE = tmp
                verify.physical.ROOT = tmp / 'r'
                (tmp / 'r/decomp/game').mkdir(parents=True)
                (tmp / 'r/decomp/game/cossacks.exe').write_bytes(image)
                verify.inventory_check(tmp)
                return True
            except SystemExit:
                return False
            finally:
                verify.physical.HERE, verify.physical.ROOT = old_here, old_root

    def case(self, split=True, boundary=True, owned=True, literal_ok=True):
        body = b'\x55\xc3' + b'\x00' * 2
        text = b'Hello world'
        lit = obj(text) if literal_ok else b'\xff\xff\xff\xff' + struct.pack('<I', 99) + text + b'\x00'
        gap_at = len(body) + len(lit)
        pad = (-gap_at) % 4 or 4
        image = body + lit + bytes(pad) + b'\x55\xc3\x00\x00'
        s = len(body)
        owners = [{'kind': 'installed_pascal'}, {'kind': 'source_owned_data'},
                  {'kind': 'source_owned_data', 'symbol': 'Delphi literal-pool tail fill after the pool'},
                  {'kind': 'retained_original_or_unassigned'}]
        avail = 'source_owned_data' if owned else 'no_accepted_pascal'
        pieces = [(s, s + 8), (s + 8, s + 8 + len(text)), (s + 8 + len(text), gap_at)] if split else [(s, gap_at)]
        if not boundary:
            pieces = [(s - 1, s + 8)] + pieces[1:]
        ranges = [(0, pieces[0][0], 'installed_pascal', 0)]
        ranges += [(a, b, avail if k == 1 else 'source_owned_data', 1 if (avail == 'source_owned_data' or k != 1) else 3)
                   for k, (a, b) in enumerate(pieces)]
        ranges += [(gap_at, gap_at + pad, 'source_owned_data', 2), (gap_at + pad, len(image), 'installed_pascal', 0)]
        sel = [dict(file_offset=gap_at, va=gap_at + 0x1000, size=pad, body=0x1000, patch_offset=0, prev=s + 0x1000,
                    prev_symbol='', next=gap_at + pad + 0x1000)]
        return self.run_check(ranges, owners, image, sel)

    def test_split_literal_accepted(self):
        self.assertTrue(self.case())

    def test_single_item_literal_accepted(self):
        self.assertTrue(self.case(split=False))

    def test_unowned_piece_refused(self):
        self.assertFalse(self.case(owned=False))

    def test_no_item_boundary_at_literal_start_refused(self):
        self.assertFalse(self.case(boundary=False))

    def test_not_a_literal_refused(self):
        self.assertFalse(self.case(literal_ok=False))


if __name__ == '__main__':
    unittest.main()
