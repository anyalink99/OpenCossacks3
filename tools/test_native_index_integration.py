import copy
import importlib.util
import json
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[1]
EXP = ROOT / 'decomp/experiments/native-index-integration-20261116'
# Version 2 reuses the historical generator unchanged and admits only install-only reuse labels.
spec = importlib.util.spec_from_file_location('_index_integration_v2',
                                              ROOT / 'decomp/experiments/native-index-integration-20261122/generate.py')
integration = importlib.util.module_from_spec(spec)
spec.loader.exec_module(integration)


class IntegrationTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.base = json.loads((EXP / 'audited-ledger.json').read_bytes())
        cls.current = json.loads((ROOT / 'recovery/accepted.json').read_bytes())

    def test_all_local_owners_preserved(self):
        added = integration.validate_extension(self.base, self.current)
        audited = {f['va'] for f in self.base['functions']}
        self.assertEqual({f['va'] for f in added}, {f['va'] for f in self.current['functions']} - audited)
        from native_catalog_overlay import load_verified
        catalog = load_verified(ROOT)
        owners = {r['va']: r for r in catalog['rows']}
        for f in added:
            row = owners[f['va']]
            self.assertEqual(row['ownership_status'], 'accepted_owner')
            self.assertFalse(row['candidate_ranges'])
            for lo, hi in f['ranges']:
                self.assertTrue(any(r['start'] <= lo < hi <= r['end'] for r in row['ranges']))
        # Both previously unindexed entry candidates now have complete proofs.
        for va in (0x51f804, 0x51fb6c):
            self.assertEqual(owners[va]['ownership_status'], 'accepted_owner')

    def test_install_only_reuse_label_is_admitted(self):
        current = copy.deepcopy(self.current)
        va = self.base['functions'][0]['va']
        entry = next(f for f in current['functions'] if f['va'] == va)
        entry['proof_sources'] = sorted(set(entry['proof_sources']) | {'recovered/project.json:set99999'})
        self.assertEqual(len(integration.validate_extension(self.base, current)),
                         len(integration.validate_extension(self.base, self.current)))

    def test_historical_owner_change_rejected(self):
        bad = copy.deepcopy(self.current)
        va = self.base['functions'][0]['va']
        next(f for f in bad['functions'] if f['va'] == va)['ranges'][0][1] += 1
        with self.assertRaisesRegex(ValueError, 'Historical accepted owner changed'):
            integration.validate_extension(self.base, bad)

    def test_verifier_replacement_rejected(self):
        bad = copy.deepcopy(self.current)
        report = next(iter(self.base['experiment_verifiers']))
        bad['experiment_verifiers'][report] = 'unproved.py'
        with self.assertRaisesRegex(ValueError, 'Historical verifier changed'):
            integration.validate_extension(self.base, bad)

    def test_new_owner_overlap_rejected(self):
        bad = copy.deepcopy(self.current)
        extra = copy.deepcopy(self.base['functions'][0])
        extra['va'] = 1
        bad['functions'].append(extra)
        with self.assertRaisesRegex(ValueError, 'Accepted ranges overlap'):
            integration.validate_extension(self.base, bad)


if __name__ == '__main__':
    unittest.main()
