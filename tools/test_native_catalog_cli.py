import sys
import types
import unittest
from unittest.mock import patch

import recovery


class CatalogDispatchTest(unittest.TestCase):
    def test_forwards_filters_and_return_code(self):
        calls = []
        module = types.SimpleNamespace(main=lambda args: calls.append(args) or 7)
        with patch.dict(sys.modules, {'native_index': module}):
            result = recovery.main(['catalog', '--va', '0x401000', '--name', 'Foo',
                                    '--status', 'proposed', '--limit', '4', '--all'])
        self.assertEqual(result, 7)
        self.assertEqual(calls, [['--name', 'Foo', '--va', '0x401000', '--status',
                                  'proposed', '--limit', '4', '--all']])


if __name__ == '__main__':
    unittest.main()
