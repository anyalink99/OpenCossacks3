"""Mutation controls for the optional saved-carrier table profile."""
import argparse
from pathlib import Path
import sys
import unittest
from unittest.mock import patch

from bisect import bisect_right
from map_requirements import reference
from property_tables import PropertyGraph, image_bytes


class TableControls(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.graph = PropertyGraph(cls.archive,reference())
        cls.contracts = cls.graph.property_contracts()

    def test_enum_and_default_cases(self):
        for contract in self.contracts:
            rows = contract['type_kinds']
            self.assertEqual(len(rows),18)
            self.assertEqual((rows[12]['kind'],rows[12]['ordinal']),('tkVariant',12))
            self.assertEqual(rows[17]['target'],contract['table']['default'])

    def test_any_missing_relocation_refuses_whole_table(self):
        g = self.graph
        for contract in self.contracts:
            t = contract['table']
            a = int(t['compare'],16)
            ins = next(g.decoder.disasm(image_bytes(g.pe,a,8),a))
            start = g.symbols[t['owner']]
            upper = g.points[bisect_right(g.points,start)]
            self.assertEqual(len(g.case_arms(start,upper,ins)),17)
            for i in (0,12,16):
                with patch.dict(g.reloc,{int(t['table'],16)+4*i:0}):
                    self.assertEqual(g.case_arms(start,upper,ins),[])
            self.assertEqual(g.case_arms(start,int(t['default'],16),ins),[])

    def test_default_arm_must_match_pascal(self):
        g = self.graph
        t = self.contracts[0]['table']
        bad = list(t['arms'])
        bad[0] = bad[12]
        with patch.dict(g.tables,{int(t['jump'],16):dict(t,arms=bad)}), self.assertRaisesRegex(ValueError,'Default property case'):
            g.property_contracts()

    def test_class_pointer_requires_both_relocations(self):
        g = self.graph
        path = g.paths(['tlist'])['Classes.TWriter.WriteString']
        edge = next(e for e in path if 'class_self_pointer' in e)
        at,cell = (int(edge[k],16) for k in ('site','class_self_pointer'))
        ins = next(g.decoder.disasm(image_bytes(g.pe,at,15),at))
        self.assertEqual(g.vmt_cell_target(ins),cell)
        for location in (cell,at+ins.disp_offset):
            with patch.dict(g.reloc,{location:0}):
                self.assertIsNone(g.vmt_cell_target(ins))


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rtl-archive',type=Path,required=True)
    TableControls.archive = parser.parse_args().rtl_archive
    unittest.main(argv=[sys.argv[0]])
