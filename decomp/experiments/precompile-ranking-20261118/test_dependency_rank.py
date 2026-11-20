import json
import unittest
from unittest.mock import patch

from backtest import evaluate, summarize
from dependency_rank import family_plan, inspect_body, mark_conflicts, order_key, source_route
from snapshot import HERE, datasets


def binding(compiled, native):
    return dict(compiled=compiled, native=native, statuses=['native_only'], names=['target'], storage_sites=[])


def body(va, size, *bindings):
    return dict(va=va, size=size, bindings=bindings, blocked=False)


class BindingOpportunities(unittest.TestCase):
    def test_source_route_rejects_assembly_and_separates_constructor_profile(self):
        self.assertEqual(source_route(''), 'source_review')
        self.assertEqual(source_route('function F: Integer; begin asm nop end; end;'), 'inline_asm')
        self.assertEqual(source_route('procedure P; assembler;'), 'inline_asm')
        self.assertEqual(source_route("procedure P; begin S := 'asm'; { assembler } end;"), 'ordinary')
        self.assertEqual(source_route('constructor T.Create; begin inherited; end;'), 'constructor_profile')

    def test_only_shared_last_binding_pools_bytes(self):
        a, b = binding(10, 20), binding(30, 20)
        known = dict(binding(40, 50), statuses=['recorded_pair'])
        bodies = [body(100, 6, known), body(200, 10, a), body(300, 12, a), body(400, 18, b),
                  body(500, 50, a, b)]
        plan = family_plan(bodies, 1)
        self.assertEqual(plan['one_away_bytes'], 40)
        self.assertEqual(plan['one_away_bodies'], 3)
        self.assertEqual(plan['review_bytes'], 6+22)
        self.assertEqual(plan['best_binding']['consumers'], [200, 300])

    def test_unidentified_xref_is_a_lead_only_with_a_decoded_effect(self):
        b = dict(binding(10, 20), statuses=['unresolved'], names=[])
        item = body(100, 12, b)
        b['storage_sites'] = [dict(effect='unknown')]
        self.assertEqual(family_plan([item], 1)['review_bytes'], 0)
        b['storage_sites'] = [dict(effect='read')]
        plan = family_plan([item], 1)
        self.assertEqual((plan['review_bytes'], plan['ready_bytes']), (12, 0))

    def test_conflicting_address_across_consumers_blocks_both(self):
        bodies = [body(1, 9, binding(10, 20)), body(2, 12, binding(10, 30))]
        mark_conflicts(bodies)
        self.assertEqual([b['conflicting_compiled_targets'] for b in bodies], [[10], [10]])
        plan = family_plan(bodies, 1)
        self.assertEqual(plan['review_bytes'], 0)
        self.assertIsNone(plan['nearest_path'])

    @patch('dependency_rank.storage_sites', return_value={})
    def test_gaps_ambiguous_and_alternative_rows_do_not_earn_review_bytes(self, _):
        c = dict(va=100, size=12, symbol='Unit.Test')
        dep = dict(compiled_target=10, native_target=20, kind='image_memory', status='recorded_pair',
                   sites=[dict(offset=4,width=4)], names=[], source_hints=[])
        row = dict(dependencies=[dep], unmatched_sites=[])
        for rows in ([dict(row,unmatched_sites=[dict(offset=5)])],
                     [dict(row,dependencies=[dict(dep,status='ambiguous')])],
                     [row, dict(row,dependencies=[dict(dep,native_target=30)])]):
            item = inspect_body(None,c,rows)
            self.assertTrue(item['blocked'])
            self.assertEqual(family_plan([item], 1)['review_bytes'], 0)
        item = inspect_body(None,c,[row,row])
        self.assertFalse(item['blocked'])
        self.assertEqual(family_plan([item], 1)['ready_bytes'], 12)

    def test_previous_rank_breaks_exact_tie(self):
        b = body(1, 20, binding(10, 20))
        self.assertLess(order_key(family_plan([b], 3)), order_key(family_plan([b], 7)))


class HistoricalRanking(unittest.TestCase):
    def test_three_way_replay_and_original_controls(self):
        rows = [evaluate(case, dependencies=True) for case in datasets()]
        expected = json.loads((HERE/'dependency-results.json').read_bytes())
        self.assertEqual(dict(summary=summarize(rows), decisions=rows), expected)
        old = json.loads((HERE/'results.json').read_bytes())['decisions']
        self.assertEqual(len(old), len(rows))
        for previous, current in zip(old, rows):
            for key in ('label','selection','observation','eligible','accepted_new_bytes','proof_sha256'):
                self.assertEqual(previous[key], current[key])
            for method in ('selector','bytes'):
                self.assertEqual(previous['top'][method], current['top'][method])
            for match in previous['matches']:
                self.assertTrue(any(all(m[k] == v for k,v in match.items()) for m in current['matches']))
        sd = next(r for r in rows if r['label']=='setdown')['matches'][0]['position_explained']
        self.assertEqual(sum(sd['ahead_by_first_difference'].values()), sd['rank']-1)
        b, = sd['bodies']
        table, = [p for p in b['bindings'] if p['native']==0x008F39F0]
        access, = table['storage_sites']
        self.assertEqual((access['effect'], access['access_bytes'], access['index'], access['scale']),
                         ('read',4,'eax',4))
        self.assertEqual(b['open_count'], 3)
        self.assertEqual(table['statuses'], ['unresolved'])


if __name__ == '__main__':
    unittest.main()
