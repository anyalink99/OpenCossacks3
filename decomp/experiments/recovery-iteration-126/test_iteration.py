import hashlib
import json
import unittest

import admit
import baseline
import batch
from timing import summary


class IterationTests(unittest.TestCase):
    def test_tracing_and_catalog_are_scoped_only_for_leaf_keys(self):
        def key(env, catalog='v1', source='a', other='kept', claimed=None):
            full = {k:v for k,v in env.items() if k != 'CODEX_TOOL_CALL_ID'}
            digest = hashlib.sha256(admit.ENC(full)).hexdigest()
            inputs = dict(compiler=source, context=dict(environment=dict(
                excluded_transport_metadata=['CODEX_TOOL_CALL_ID'], environment=claimed or digest),
                reference_inputs={baseline.CATALOG:catalog, 'native_ranges.json':other}))
            return baseline.leaf_key(inputs, 'compiler', env, admit.ENC)
        env = dict(CODEX_SESSION_ID='1', CODEX_THREAD_ID='2', INCLUDE='stock')
        self.assertEqual(key(env), key({**env,'CODEX_SESSION_ID':'b','CODEX_THREAD_ID':'c'}, 'v2'))
        self.assertNotEqual(key(env), key({**env,'INCLUDE':'changed'}))
        self.assertNotEqual(key(env), key(env, source='changed'))
        self.assertNotEqual(key(env), key(env, other='changed'))
        with self.assertRaises(ValueError):
            key(env, claimed='invalid')
        self.assertEqual(baseline.tool_environment({**env, 'CODEX_TOOL_CALL_ID':'t'}),
                         {'INCLUDE':'stock','CODEX_TOOL_CALL_ID':'t'})

    def test_map_normalization_never_changes_a_symbol(self):
        a = b'C:\\Temp\\dtf2FA.tmp\r\n 0001:00000000 Foo\r\n'
        self.assertEqual(admit.normalized_map(a), admit.normalized_map(a.replace(b'2FA',b'AB')))
        self.assertNotEqual(admit.normalized_map(a), admit.normalized_map(a.replace(b'Foo',b'Bar')))
        inventory = json.loads((baseline.HERE/'admitted-tasks.json').read_bytes())
        self.assertEqual((len(set(inventory['compile'])), len(set(inventory['assembly']))), (278,83))

    def test_overlap_and_time_to_first_failure(self):
        rows = [dict(phase='a', start_seconds=2, seconds=6, passed=True),
                dict(phase='b', start_seconds=4, seconds=2, passed=False)]
        data = summary(rows, 10)
        self.assertEqual((data['observed_wall_seconds'],data['uninstrumented_seconds'],
                          data['seconds_to_first_failure']), (6,4,6))

    def test_carrier_retention_is_additive_and_repeatable(self):
        initial = 'var Refs: array[0..0] of TClass;\nbegin\n Refs[0]:=TA;\nend;'
        seed = initial.replace('0..0','0..1').replace('end;', ' Refs[1]:=TB;\nend;')
        updated, added = batch.retention(initial, seed)
        self.assertEqual(added, ['TB'])
        self.assertEqual(batch.retention(updated, seed), (updated, []))
        with self.assertRaises(ValueError):
            batch.retention(initial.replace('Refs[0]', 'Refs[5]'), seed)


if __name__=='__main__':
    unittest.main()
