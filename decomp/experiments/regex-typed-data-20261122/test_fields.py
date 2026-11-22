"""Exercise typed emission along the legacy string route and reject conflicting owners."""
from pathlib import Path
import sys
import unittest


ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / 'decomp/toolchain/c3'), str(ROOT / 'decomp/experiments/fixed-map-bindings-127')]
from mixed_data_image import emit_source_strings, validate_string_ownership
from typed_opaque_fields import KEY, char_set_bytes, emit, validate


class TypedFieldTests(unittest.TestCase):
    def setUp(self):
        self.old = {'type': 'ShortString', 'offset': 0, 'size': 2, 'text': 'A'}
        self.new = {'type': 'ByteCharSet', 'offset': 4, 'size': 32, 'ranges': [[48, 58]]}
        self.chunk = {'file_offset': 100, 'size': 40, 'source_strings': [self.old], KEY: [self.new]}
        self.original = b'\xa5' * 40

    def test_typed_overlay_preserves_old_producers_and_untouched_bytes(self):
        built = emit(self.chunk, self.original, [(0, 40)], emit_source_strings)
        self.assertEqual(built, b'\x01A\xa5\xa5' + b'\0' * 6 + b'\xff\x03' + b'\0' * 24 + b'\xa5' * 4)

    def test_ranges_must_preserve_delphi_byte_set_width_and_order(self):
        for ranges in ([[0, 257]], [[50, 60], [53, 54]], [[10, 10]], [[False, 11]]):
            with self.subTest(ranges=ranges), self.assertRaises(ValueError):
                char_set_bytes(ranges)

    def test_original_opaque_ownership_is_required(self):
        with self.assertRaisesRegex(ValueError, 'opaque ownership'):
            emit(self.chunk, self.original, [(0, 30)], emit_source_strings)

    def test_two_producers_and_code_cannot_overlap(self):
        self.new['offset'] = 1
        with self.assertRaisesRegex(ValueError, 'Overlapping'):
            emit(self.chunk, self.original, [(0, 40)], emit_source_strings)
        self.new['offset'] = 4
        manifest = {'chunks': [self.chunk], 'pascal_layers': [{'functions': [{'file_offset': 134, 'size': 4}]}]}
        with self.assertRaisesRegex(ValueError, 'overlaps an installed Pascal body'):
            validate(manifest, validate_string_ownership)


if __name__ == '__main__':
    unittest.main()
