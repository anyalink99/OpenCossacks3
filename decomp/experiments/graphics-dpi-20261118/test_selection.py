"""Replay the pre-claim selection and exercise independent exclusion by intervals and ledger."""
import json
from pathlib import Path
import unittest

import select_batches as selector


class Selection(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.plan = json.loads(Path(__file__).with_name('forecast.json').read_bytes())
        local = selector.git('show', cls.plan['head']+':'+selector.LEDGER)
        assert selector.x.old.sha(local) == cls.plan['local_ledger_sha256']
        cls.ledger = json.loads(local)
        cls.remote = json.loads(selector.git('show', cls.plan['remote_main']+':'+selector.LEDGER))
        cls.claims = json.loads(selector.git('show', cls.plan['coordination']+':claims.json'))['claims']
        cls.bank = selector.read(selector.ROOT,selector.BANK)

    def families(self, local, claims):
        return {f['storage_va']:f for f in selector.rank_families(self.bank,[local,self.remote],claims)}

    def test_forecast_and_previous_acceptance(self):
        families = self.families(self.ledger, self.claims)
        self.assertEqual(len(families),self.plan['total_families'])
        self.assertEqual(families[0x8ffd58],self.plan['families'][0])
        self.assertNotIn(0x90004c,families)

    def test_partial_overlap(self):
        # An interior byte owned under a different entry must exclude the whole candidate.
        va = 0x4391a0+2
        claim = dict(status='active',targets=[dict(va=va,ranges=[[va,va+1]])])
        family = self.families(self.ledger,[*self.claims,claim])[0x8ffd58]
        self.assertEqual((family['bodies'],family['bytes'],family['api_stores']),(2,179,[]))

    def test_accepted_without_new_claim(self):
        self.assertNotIn(0x8ffd58,self.families(selector.read(selector.ROOT,selector.LEDGER),self.claims))


if __name__=='__main__':
    unittest.main()
