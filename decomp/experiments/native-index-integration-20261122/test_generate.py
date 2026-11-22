"""Version 2 admits only install-only proof labels on audited historical owners."""
import copy
import importlib.util
from pathlib import Path
import unittest

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('_catalog_v2', HERE / 'generate.py')
v2 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v2)

PILOT = 'experiments/pilot/summary.json'
REPORT = 'decomp/experiments/pilot-bodies/proof.json'


def owner(va, sources=(PILOT,)):
    return dict(va=va, ranges=[[va, va + 8]], indexed_ranges=[[va, va + 8]], proof_sources=sorted(sources))


class Reuse(unittest.TestCase):
    def setUp(self):
        self.base = dict(experiments=[PILOT], experiment_verifiers={}, functions=[owner(0x401000), owner(0x402000)])
        self.current = copy.deepcopy(self.base)
        self.current['functions'][0]['proof_sources'] = sorted([PILOT, 'recovered/project.json:set1011', REPORT])
        self.current['experiments'] = [PILOT, REPORT]
        self.current['experiment_verifiers'] = {REPORT: 'decomp/experiments/pilot-bodies/verify.py'}

    def normalized(self, current):
        result, reused = v2.normalize(self.base, current)
        return result['functions'] == self.base['functions'], reused

    def test_layer_and_verified_new_report_labels_revert_to_audit(self):
        self.assertEqual(self.normalized(self.current), (True, 1))

    def test_unverified_or_audited_report_is_not_a_reuse_label(self):
        unverified = copy.deepcopy(self.current)
        unverified['experiment_verifiers'] = {}
        self.assertEqual(self.normalized(unverified), (False, 0))
        audited = copy.deepcopy(self.current)
        self.base['experiments'].append(REPORT)
        self.assertEqual(self.normalized(audited), (False, 0))

    def test_dropped_source_or_changed_interval_stays_a_change(self):
        dropped = copy.deepcopy(self.current)
        dropped['functions'][0]['proof_sources'] = ['recovered/project.json:set1011']
        widened = copy.deepcopy(self.current)
        widened['functions'][0]['ranges'] = [[0x401000, 0x401009]]
        other = copy.deepcopy(self.current)
        other['functions'][0]['proof_sources'] = sorted([PILOT, 'recovered/project.json:other'])
        for ledger in (dropped, widened, other):
            self.assertEqual(self.normalized(ledger), (False, 0))

    def test_historical_rejection_still_applies(self):
        bad = copy.deepcopy(self.current)
        bad['functions'][1]['ranges'] = [[0x402000, 0x402009]]
        with self.assertRaisesRegex(ValueError, 'Historical accepted owner changed'):
            v2.validate_extension(dict(self.base, schema=1, binary_sha256='b', index_sha256='i', denominator=1,
                                       claim='c'), dict(bad, schema=1, binary_sha256='b', index_sha256='i',
                                                        denominator=1, claim='c'))

    def test_generation_restores_the_historical_function(self):
        self.assertIs(v2.v1.validate_extension, v2._historical_validate)


if __name__ == '__main__':
    unittest.main()
