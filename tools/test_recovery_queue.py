"""Queue regressions using the ordinary preflight plan and strict verifier interface."""
import unittest
from types import SimpleNamespace
from unittest.mock import Mock

from recovery_prebind import opportunities, verify_queue
from recovery_map_bounds import MapBounds
from address_link import LinkFailure


def body(name, *targets, blocked=False):
    return dict(symbol=name, size=4, blocked=blocked,
                bindings=[dict(compiled=ca, native=va) for ca, va in targets])


class QueueTest(unittest.TestCase):
    def test_failed_group_wrong_target_duplicate_and_last_binding(self):
        first, second = (1, 10), (2, 20)
        bodies = [body('ready'), body('one',first), body('both',first,second),
                  body('refused',second), body('blocked',first,blocked=True), body('pending',(3,30))]
        plan = opportunities(bodies, {}, {}, {})
        def strict(candidate, pairs):
            if candidate['symbol'] == 'refused':
                raise ValueError('CFG differs')
            for pair in candidate['bindings']:
                self.assertEqual(pairs[pair['compiled']], pair['native'])
            return dict(status='full_pascal_exact')
        def interrupted():
            yield (*first, 'partial')
            raise ValueError('incomplete provider')
        carrier = SimpleNamespace(prove=Mock(side_effect=strict))
        providers = [('partial', interrupted), ('wrong',lambda: [(1,14,'other')]),
                     ('first',lambda: [(*first,'fact'),(*first,'duplicate')]),
                     ('second',lambda: [(*second,'fact')])]
        verdicts, report = verify_queue(carrier, bodies, plan, {}, providers)
        self.assertEqual(carrier.prove.call_count, 4)
        self.assertEqual(report['providers'][0]['error'], 'incomplete provider')
        self.assertEqual(report['providers'][1]['facts'], [])
        self.assertEqual(len(report['providers'][2]['facts']), 1)
        self.assertEqual(report['remaining'], {'pending':[(3,30)]})
        self.assertEqual(verdicts['blocked'], 'ineligible')
        self.assertEqual(verdicts['refused'], 'CFG differs')
        self.assertEqual(verdicts['both'], 'full_pascal_exact')

    def test_conflicting_checked_identities_fail_before_wakeup(self):
        bodies = [body('candidate',(1,10))]
        plan = opportunities(bodies, {}, {}, {})
        carrier = SimpleNamespace(prove=Mock())
        with self.assertRaisesRegex(ValueError, 'Conflicting'):
            verify_queue(carrier, bodies, plan, {}, [('conflict', lambda: [(1,10,'a'),(1,14,'b')])])
        carrier.prove.assert_not_called()

    def test_anonymous_boundary_and_overlapping_contributions(self):
        pe = SimpleNamespace(sections=[SimpleNamespace(Characteristics=32,VirtualAddress=0)],
                             OPTIONAL_HEADER=SimpleNamespace(ImageBase=0))
        text = '0001:00000010 20 C=CODE M=Unit\n0001:00000014 Entry\n0001:00000018 .anonymous\n'
        entries = [dict(segment=1,symbol='Unit.Entry',address=20)]
        self.assertEqual(MapBounds(text, pe, entries).for_unit('unit')[20]['upper_bound'],24)
        with self.assertRaises(LinkFailure):
            MapBounds(text+'0001:00000010 20 C=CODE M=Unit\n',pe,entries).for_unit('unit')


if __name__ == '__main__':
    unittest.main()
