"""Cover exact aliases, overloads, and the unchanged fixed-slot checks."""
import inspect
import unittest
from unittest.mock import patch

from install import apply_pascal, legacy
from map_binding import MapBindings


class MapBindingTests(unittest.TestCase):
    def setUp(self):
        rows = [
            ('Windows._CreateWindowEx', 0x100, 1),
            ('Windows.CreateWindowEx', 0x108, 1),
            ('Themes.GetElementDetails', 0x200, 1),
            ('Themes.GetElementDetails', 0x210, 1),
            ('Windows.GetObject', 0x300, 1),
            ('Unit.Value', 0x400, 2),
        ]
        with patch('map_binding.map_entries', return_value=[
            dict(symbol=name, address=va, segment=segment) for name, va, segment in rows
        ]):
            self.mapping = MapBindings('', None)

    def resolve(self, name, va):
        return self.mapping.resolve(dict(map_symbol=name, link_proof=dict(compiled_va=va)))

    def test_exact_alias_and_proved_overload(self):
        self.assertEqual(self.resolve('windows.CreateWindowEx', 0x108), 0x108)
        self.assertEqual(self.resolve('Windows._CreateWindowEx', 0x100), 0x100)
        for va in (0x200, 0x210):
            self.assertEqual(self.resolve('Themes.GetElementDetails', va), va)

    def test_does_not_move_or_guess_proved_body(self):
        for name, va in (
            ('Windows.CreateWindowEx', 0x100),
            ('Windows.__CreateWindowEx', 0x100),
            ('Themes.GetElementDetails', 0x220),
            ('Unit.Value', 0x400),
        ):
            with self.subTest(name=name, va=va), self.assertRaises(ValueError):
                self.resolve(name, va)

    def test_legacy_alias_and_ambiguous_unproved_name(self):
        self.assertEqual(self.resolve('Windows._GetObject', 0x300), 0x300)
        self.assertEqual(self.mapping.resolve(dict(map_symbol='Windows._GetObject')), 0x300)
        with self.assertRaises(ValueError):
            self.mapping.resolve(dict(map_symbol='Windows.CreateWindowEx'))

    def test_installation_checks_match_pinned_builder(self):
        expected = inspect.getsource(legacy.apply_pascal)
        expected = expected.replace(
            '            from library_batch import map_entries, unique_names\n'
            '            from rtl_catalog import canonical\n', '')
        expected = expected.replace(
            "unique_names(map_entries(map_path.read_text(encoding='utf-8'), compiled))",
            "MapBindings(map_path.read_text(encoding='utf-8'), compiled)")
        expected = expected.replace(
            "                target = mapped.get(canonical(row['map_symbol']))\n"
            "                if target is None:\n"
            "                    raise ValueError('Linked library symbol no longer unique: ' + row['name'])\n",
            '                target = mapped.resolve(row)\n')
        self.assertEqual(inspect.getsource(apply_pascal), expected)


if __name__ == '__main__':
    unittest.main()
