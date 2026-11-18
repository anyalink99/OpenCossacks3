"""Coverage for forecasts made before MAP or compiler output exists."""
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from map_requirements import forecast, keep, lex, reference, sha


DPR = b"""library Sample;
uses Classes in 'Classes.pas';
var Refs: array[0..0] of TClass;
procedure Keep; begin Refs[0]:=TList; end;
exports Keep; begin end.
"""


class MapRequirements(unittest.TestCase):
    def test_prediction_without_compiler_artifacts(self):
        with TemporaryDirectory() as folder:
            p = Path(folder)/'sample.dpr'
            unit = p.with_name('Classes.pas')
            unit.write_bytes(b'test Classes')
            ref = dict(classes=['tlist','tcollection'], unit_sha256=sha(unit.read_bytes()), inputs={},
                       required=['Classes.TCollection.Count','Classes.TList.Clear','System.Count'])
            p.write_bytes(DPR)
            first = forecast(p, ref)
            self.assertEqual(first['warning_by_symbol'], {'Classes.TCollection.Count':'tcollection'})
            second_dpr = DPR.replace(b'0..0', b'0..1').replace(b'TList;', b'TList; Refs[1]:=TCollection;')
            self.assertEqual(first['proposed_dpr_tokens_sha256'], sha(lex(second_dpr).encode()))
            p.write_bytes(second_dpr)
            self.assertEqual(forecast(p, ref)['warning_by_symbol'], {})
            unit.write_bytes(b'changed')
            with self.assertRaisesRegex(ValueError, 'Classes.pas differs'):
                forecast(p, ref)

    def test_unsupported_carriers(self):
        for old, new in [(b'0..0', b'0..1'), (b'exports Keep', b'exports Other'),
                         (b'Refs[0]', b'if enabled then Refs[0]'), (b'procedure Keep', b'{$IFDEF X} procedure Keep')]:
            with self.subTest(new=new), self.assertRaises(ValueError):
                keep(DPR.replace(old, new))
        self.assertEqual(keep(DPR.replace(b'procedure Keep', b'{Refs[7]:=TCollection;} procedure Keep'))[0], ['tlist'])

    def test_mandatory_scope(self):
        ref = reference()
        self.assertEqual(len(ref['required']), 95)
        self.assertIn('Classes.TCollection.GetCount', ref['required'])
        self.assertNotIn('Classes.TBasicAction.Execute', ref['required'])


if __name__ == '__main__':
    unittest.main()
