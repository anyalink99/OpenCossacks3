"""Installing an already accepted body may only add the new layer's ledger proof label."""
import copy
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
from recovery_coordination import Refusal
from recovery_preflight import inspect_ledger, installed_labels, reused_entry

PILOT = 'experiments/pilot/summary.json'
NEW = 'recovered/project.json:set3'


class Repository:
    def __init__(self, ledger):
        self.ledger = ledger

    def json_at(self, *_):
        return self.ledger


def entry(va=0x4C00DC, size=8, sources=(PILOT,)):
    return dict(va=va, ranges=[[va, va + size]], indexed_ranges=[[va, va + size]], proof_sources=sorted(sources))


class Reuse(unittest.TestCase):
    def setUp(self):
        self.old = dict(binary_sha256='b', index_sha256='i', denominator=1, experiments=[PILOT],
                        functions=[entry(), entry(0x4D0000, 4)])
        self.fresh = [((0x4C00DC, 0x4C00E4), 'recovered_pascal', 'pilot')]

    def check(self, ledger, labels=frozenset({NEW})):
        return inspect_ledger(Repository(self.old), 'base', ledger, self.fresh, labels)

    def reused(self):
        ledger = copy.deepcopy(self.old)
        ledger['functions'][0]['proof_sources'] = sorted([PILOT, NEW])
        return ledger

    def test_labels_name_the_appended_layers(self):
        project = dict(pascal={}, pascal_layers=[{}, {}, {}])
        self.assertEqual(installed_labels(project, project['pascal_layers'][2:]), {NEW})
        self.assertEqual(installed_labels(project, []), frozenset())

    def test_new_layer_label_on_unchanged_interval_is_admitted(self):
        self.assertEqual(self.check(self.reused()), 2)

    def test_without_appended_layer_any_change_is_refused(self):
        with self.assertRaisesRegex(Refusal, 'changed'):
            self.check(self.reused(), frozenset())

    def test_other_labels_and_dropped_sources_are_refused(self):
        for sources in ([PILOT, 'recovered/project.json:set2'], [NEW], [PILOT, NEW, 'experiments/other/proof.json']):
            with self.subTest(sources=sources):
                ledger = copy.deepcopy(self.old)
                ledger['functions'][0]['proof_sources'] = sorted(sources)
                with self.assertRaisesRegex(Refusal, 'changed'):
                    self.check(ledger)

    def test_interval_fields_stay_pinned(self):
        for key, value in (('ranges', [[0x4C00DC, 0x4C00E8]]), ('indexed_ranges', [[0x4C00DC, 0x4C00E0]])):
            with self.subTest(key=key):
                ledger = self.reused()
                ledger['functions'][0][key] = value
                with self.assertRaisesRegex(Refusal, 'changed'):
                    self.check(ledger)

    def test_removed_entry_is_refused(self):
        ledger = self.reused()
        ledger['functions'].pop()
        with self.assertRaisesRegex(Refusal, 'changed'):
            self.check(ledger)

    def test_newly_registered_verified_experiment_may_label_the_reuse(self):
        report = 'decomp/experiments/pilot-bodies/proof.json'
        ledger = self.reused()
        ledger['functions'][0]['proof_sources'] = sorted([PILOT, NEW, report])
        ledger['experiments'] = [PILOT, report]
        with self.assertRaisesRegex(Refusal, 'changed'):
            self.check(ledger)                       # registered without a verifier
        ledger['experiment_verifiers'] = {report: 'decomp/experiments/pilot-bodies/verify.py'}
        self.assertEqual(self.check(ledger), 2)
        with self.assertRaisesRegex(Refusal, 'changed'):
            self.check(ledger, frozenset())          # no appended installed layer: no reuse at all
        old = copy.deepcopy(self.old)
        old['experiments'] = [PILOT, report]
        old['experiment_verifiers'] = {report: 'decomp/experiments/pilot-bodies/verify.py'}
        with self.assertRaisesRegex(Refusal, 'changed'):  # an already accepted experiment cannot relabel
            inspect_ledger(Repository(old), 'base', ledger, self.fresh, frozenset({NEW}))

    def test_unchanged_entry_is_not_a_reuse(self):
        self.assertFalse(reused_entry(entry(), entry(), {NEW}))


if __name__ == '__main__':
    unittest.main()
