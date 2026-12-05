"""Tests of the CLP-8 tail rule (discover.tail_span) and of the tail anchor in verify.witness.

python tests.py
"""
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import discover  # noqa: E402


def world(free_ranges, owned, reads=((0, 64),)):
    """free bytes, owned rows (start, end, owner) and run() over opaque reads."""
    free = bytearray(64)
    for a, b in free_ranges:
        free[a:b] = b'\1' * (b - a)
    rows = sorted(owned)
    starts = [a for a, _, _ in rows]

    def run(off):
        if not free[off]:
            return None
        for lo, hi in reads:
            if lo <= off < hi:
                a = off
                while a > lo and free[a - 1]:
                    a -= 1
                b = off
                while b < hi and free[b]:
                    b += 1
                return a, b
        return None
    return free, rows, starts, run


class TailSpan(unittest.TestCase):
    def test_set_tail_after_width_binding(self):
        # 4-byte binding at 16 (bt dword ptr [16]) + 12 unowned bytes up to the next owned literal at 32
        free, rows, starts, run = world([(20, 32)], [(16, 20, 'a'), (32, 36, 'b')])
        self.assertEqual(discover.tail_span(16, free, rows, starts, run, {}), (20, 32))

    def test_owned_item_split_in_rows_of_one_owner(self):
        free, rows, starts, run = world([(24, 28)], [(16, 20, 'a'), (20, 24, 'a'), (28, 40, 'c')])
        self.assertEqual(discover.tail_span(16, free, rows, starts, run, {}), (24, 28))

    def test_target_not_at_item_start(self):
        free, rows, starts, run = world([(20, 32)], [(12, 20, 'a')])
        self.assertIsNone(discover.tail_span(16, free, rows, starts, run, {}))

    def test_unowned_target_is_base_rule(self):
        free, rows, starts, run = world([(16, 32)], [])
        self.assertIsNone(discover.tail_span(16, free, rows, starts, run, {}))

    def test_owned_item_too_long(self):
        free, rows, starts, run = world([(36, 40)], [(16, 36, 'a')])
        self.assertIsNone(discover.tail_span(16, free, rows, starts, run, {}))

    def test_other_owner_in_between(self):
        # the item at the target is followed by another family's item: the run is not this literal's tail
        free, rows, starts, run = world([(24, 32)], [(16, 20, 'a'), (20, 24, 'b')])
        self.assertIsNone(discover.tail_span(16, free, rows, starts, run, {}))

    def test_run_holding_a_read_target_belongs_to_the_base_rule(self):
        free, rows, starts, run = world([(20, 32)], [(16, 20, 'a')])
        self.assertIsNone(discover.tail_span(16, free, rows, starts, run, {(20, 32): {24: []}}))

    def test_installed_body_is_not_a_front_item(self):
        # owner_rows holds source_owned_data rows only: a read target at the start of a small installed body (e.g. a
        # try/finally label) whose row is absent has no tail
        free, rows, starts, run = world([(20, 24)], [])
        self.assertIsNone(discover.tail_span(12, free, rows, starts, run, {}))

    def test_run_outside_opaque_read(self):
        free, rows, starts, run = world([(20, 32)], [(16, 20, 'a')], reads=((0, 18),))
        self.assertIsNone(discover.tail_span(16, free, rows, starts, run, {}))

    def test_run_ends_at_opaque_read_end(self):
        free, rows, starts, run = world([(20, 40)], [(16, 20, 'a')], reads=((0, 28), (28, 64)))
        self.assertEqual(discover.tail_span(16, free, rows, starts, run, {}), (20, 28))


class VerifyAnchor(unittest.TestCase):
    def test_verify_keeps_old_anchor_and_adds_tail_anchor(self):
        text = (HERE / 'verify.py').read_text(encoding='utf-8')
        self.assertIn('nt <= t <= nt + width and t - nt == ct - compiled', text)
        self.assertIn('nt - discover.TAIL_MAX <= t < nt and t - nt == ct - compiled', text)
        self.assertIn('Owned literal in front of a tail not reproduced', text)
        self.assertIn('Literal not reproduced by the fresh compile', text)


if __name__ == '__main__':
    unittest.main()
