"""Keep the compact Delphi relocation profile equivalent at padding and layout boundaries."""
import struct
import unittest

import recovery_prebind  # initialize the frozen VCL verifier's module search paths
from recovery_pe_index import highlow_index


def page(rva, *words):
    return struct.pack('<II' + 'H'*len(words), rva, 8 + 2*len(words), *words)


class RelocationIndexTests(unittest.TestCase):
    def test_repeated_trailing_padding_and_next_page(self):
        data = page(0x1000,0x3000,0x3004,0,0) + page(0x2000,0x3ffc,0)
        result = highlow_index(data,0x400000,0x3000)
        self.assertEqual(list(result.items()),[(0x401000,3),(0x401004,3),(0x402ffc,3)])

    def test_noncanonical_pages_use_the_reference_reader(self):
        for data in (page(0x1000,0,0x3000), page(0x1000,0x3000,0x3000),
                     page(0x1000,0x3004,0x3000), page(0x1000,0x2004,0),
                     page(0x1000,0x3000,0) * 2, page(0x2000,0x3fff,0)):
            with self.subTest(data=data):
                self.assertIsNone(highlow_index(data,0x400000,0x3000))

    def test_incomplete_headers_and_blocks_are_refused(self):
        for data in (b'\0'*7, page(0x1000,0x3000,0)[:-1], struct.pack('<II',0x1000,0)):
            with self.subTest(data=data), self.assertRaises(ValueError):
                highlow_index(data,0x400000,0x3000)


if __name__ == '__main__':
    unittest.main()
