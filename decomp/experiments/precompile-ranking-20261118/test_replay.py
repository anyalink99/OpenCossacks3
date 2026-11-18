import json
import unittest

from backtest import by_bytes, evaluate, score, summarize
from dependencies import Evidence, aligned_refs, archived_group
from snapshot import HERE, Snapshot, datasets, decision


class DependencyPreview(unittest.TestCase):
    def preview(self, case, storage):
        snap = Snapshot(decision(case))
        evidence = Evidence(snap)
        report = evidence.describe(archived_group(snap,storage))
        self.assertFalse(any('graphics-dpi-20261118' in p for p in evidence.inputs))
        return report

    def test_graphics_later_operands(self):
        report = self.preview('graphics',0x008FFD58)
        open_items = {n:d for d in report['remaining'] for n in d['names']}
        for name in ('Pal16','SystemPalette16','DefFontData.Name shortstring','ScreenLogPixels'):
            self.assertEqual(open_items[name]['status'],'candidate')
        self.assertEqual(len(open_items['ScreenLogPixels']['consumers']),3)
        recorded = {n for b in report['bodies'] for d in b['dependencies']
                    if d['status']=='recorded_pair' and d['pair_evidence'] for n in d['names']}
        self.assertTrue({'Graphics.DefFontData','Graphics.FontManager','SysUtils.SysLocale.cell'} <= recorded)
        self.assertFalse(any(b['unmatched_sites'] for b in report['bodies']))

    def test_forms_unknown_is_preserved(self):
        report = self.preview('forms',0x0090004C)
        targets = {d['native_target']:d for d in report['remaining']}
        self.assertEqual(targets[0x0090004C]['names'],['HintHook'])
        self.assertEqual(targets[0x00900044]['status'],'unresolved')

    def test_incompatible_or_missing_sites_are_preserved(self):
        a = dict(kind='image_memory',offset=7,operand_width=4,target=100)
        b = dict(a,kind='direct_call',target=200)
        result = list(aligned_refs([a],[b,dict(b,offset=10)]))
        self.assertEqual(result[0],(7,None,None,dict(compiled=[a],native=[b])))
        self.assertEqual(result[1][3]['compiled'],[])
        self.assertEqual(result[1][3]['native'][0]['offset'],10)


class HistoricalSelection(unittest.TestCase):
    def test_replay_matches_saved_results(self):
        rows = [evaluate(case) for case in datasets()]
        expected = json.loads((HERE/'results.json').read_bytes())
        self.assertEqual(dict(summary=summarize(rows),decisions=rows),expected)
        self.assertEqual(expected['summary']['top1_observed_hits'],dict(selector=2,bytes=0))
        self.assertTrue(rows[-1]['saved_forecast_reproduced'])

    def test_baseline_tie_breaks_on_address(self):
        families = [dict(storage_va=2,bytes=4,bodies=4),dict(storage_va=1,bytes=4,bodies=1),
                    dict(storage_va=3,bytes=6,bodies=1)]
        self.assertEqual([f['storage_va'] for f in by_bytes(families)],[3,1,2])

    def test_partial_outcomes_keep_forecast_error_unknown(self):
        family = dict(storage_va=300,bodies=2,bytes=5,candidates=[
            dict(va=50,symbol='X',size=3),dict(va=60,symbol='Y',size=2)])
        actual = {50:dict(symbol='X',size=2,ranges=[[50,52]])}
        partial = score(family,actual)
        self.assertEqual(partial['observed_accepted_bytes'],2)
        self.assertEqual(partial['unlabeled_bodies'],1)
        self.assertFalse(partial['exact_matches'])
        self.assertIsNone(partial['forecast_minus_accepted_bytes'])
        actual[60] = dict(symbol='Y',size=2,ranges=[[60,62]])
        self.assertEqual(score(family,actual)['forecast_minus_accepted_bytes'],1)


if __name__=='__main__':
    unittest.main()
