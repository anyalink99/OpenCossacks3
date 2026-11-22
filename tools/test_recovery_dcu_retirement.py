"""The general DCU retirement admits only exact same-interval Pascal replacements."""
from copy import deepcopy
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
from recovery_coordination import Refusal
from recovery_preflight import inspect_project
import recovery_dcu_retirement as retirement


class Repository:
    def __init__(self, project):
        self.project = project

    def json_at(self, *_):
        return self.project


def slot(va, size, unit='Variants'):
    return dict(va=va, size=size, file_offset=va - 0x400000, baseline_sha256=f'{va:064x}',
                map_symbol=f'{unit}.F{va:X}', name=f'F{va:X}', unit=unit)


def replacement(row, unit='C3StockVariants'):
    return dict(row, unit=unit, map_symbol=f'{unit}.' + row['map_symbol'].split('.', 1)[1], indexed_bytes=row['size'],
                link_proof=dict(native_va=row['va'], size=row['size'], native_sha256=row['baseline_sha256'],
                                compiled_va=row['va'] + 0x10000))


class RetirementTests(unittest.TestCase):
    def setUp(self):
        self.slots = [slot(0x41F550, 57), slot(0x41F5DC, 43)]
        self.keep = slot(0x41F440, 19)
        stock = dict(origin='stock_dcu', source_directory='pascal-stock-rtl', functions=[self.slots[0], self.keep, self.slots[1]])
        other = dict(origin='recovered_pascal', source_directory='sources', module='seed', functions=[slot(0x402000, 20)])
        self.before = dict(pascal={'functions': []}, pascal_layers=[stock, other])
        retained = dict(stock, functions=[self.keep])
        new = dict(origin='recovered_pascal', source_directory='carrier', module='new',
                   functions=[replacement(s) for s in self.slots])
        self.after = dict(self.before, pascal_layers=[retained, other, new])

    def inspect(self, candidate):
        return inspect_project(Repository(self.before), 'base', candidate)

    def test_exact_exchange_is_admitted_as_new_layer(self):
        additions, intervals = self.inspect(deepcopy(self.after))
        self.assertEqual([layer['module'] for layer in additions], ['new'])
        self.assertEqual(sorted(bounds for bounds, *_ in intervals), [(0x41F550, 0x41F589), (0x41F5DC, 0x41F607)])

    def test_overlapping_append_without_retirement_is_rejected(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][0] = deepcopy(self.before['pascal_layers'][0])
        with self.assertRaisesRegex(Refusal, 'overlaps'):
            self.inspect(candidate)

    def assertPrefixRefusal(self, candidate):
        with self.assertRaises(Refusal) as error:
            self.inspect(candidate)
        self.assertEqual(error.exception.code, 'manifest_prefix_changed')

    def test_retirement_without_replacement_is_rejected(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['functions'].pop()
        self.assertPrefixRefusal(candidate)

    def test_each_interval_field_is_pinned(self):
        for key, value in (('size', 56), ('file_offset', 1), ('baseline_sha256', 'bad'), ('map_symbol', 'C3StockVariants.Other'),
                           ('indexed_bytes', 1)):
            with self.subTest(key=key):
                candidate = deepcopy(self.after)
                candidate['pascal_layers'][2]['functions'][0][key] = value
                self.assertPrefixRefusal(candidate)
        for key in ('native_va', 'size', 'native_sha256'):
            with self.subTest(proof=key):
                candidate = deepcopy(self.after)
                candidate['pascal_layers'][2]['functions'][0]['link_proof'][key] = 0
                self.assertPrefixRefusal(candidate)

    def test_replacement_must_be_new_editable_pascal(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['origin'] = 'stock_dcu'
        self.assertPrefixRefusal(candidate)
        candidate = deepcopy(self.after)
        moved = candidate['pascal_layers'][2]['functions']
        candidate['pascal_layers'][1]['functions'].extend(moved)
        candidate['pascal_layers'].pop()
        self.assertPrefixRefusal(candidate)

    def test_duplicate_replacement_is_rejected(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'].append(dict(candidate['pascal_layers'][2], module='twin'))
        self.assertPrefixRefusal(candidate)

    def test_layer_may_only_drop_rows(self):
        for change in ('setting', 'reorder', 'edit'):
            with self.subTest(change=change):
                candidate = deepcopy(self.after)
                stock = candidate['pascal_layers'][0]
                if change == 'setting':
                    stock['claim'] = 'changed'
                elif change == 'reorder':
                    stock['functions'] = [self.keep, slot(0x41F000, 4)]
                    candidate['pascal_layers'][0]['functions'] = stock['functions']
                else:
                    stock['functions'][0]['size'] = 18
                self.assertPrefixRefusal(candidate)

    def test_non_dcu_layers_stay_immutable(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][1]['functions'] = []
        with self.assertRaisesRegex(Refusal, 'Previously installed Pascal layers changed'):
            self.inspect(candidate)

    def test_unchanged_manifest_is_identity(self):
        self.assertIs(retirement.normalize_previous(self.before, self.before), self.before)


if __name__ == '__main__':
    unittest.main()
