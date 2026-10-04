"""Mass scheduling metrics remain distinct from source-recovery evidence."""
import unittest

from address_link import load_pe
from recovery_census import inspect_body, strongly_connected, summarize
from test_fixed_image import fixture


class CensusTests(unittest.TestCase):
    def inspect(self,code,known=()):
        return inspect_body(load_pe(fixture(bytes.fromhex(code))),0x401000,
                            [{'start':0x401000,'end':0x401000+len(bytes.fromhex(code))}],set(known))

    def test_direct_call_classification_preserves_unknown_targets(self):
        row=self.inspect('e80b000000c3',{0x401010})
        self.assertEqual(row['direct_dependencies'],[0x401010])
        self.assertEqual(row['unresolved_direct_targets'],[])
        self.assertEqual(row['features'],['direct_calls'])
        unknown=self.inspect('e80b000000c3')
        self.assertEqual(unknown['unresolved_direct_targets'],[0x401010])

    def test_indirect_calls_x87_and_seh_are_separate_features(self):
        row=self.inspect('558becffd0d9e864a1000000005dc3')
        self.assertTrue({'stack','indirect_calls','x87','segmented_memory_or_seh','absolute_memory'}<=set(row['features']))

    def test_loop_cfg_is_observation_not_recovery(self):
        row=self.inspect('ba0400000035df9b57134a75f8c3')
        self.assertIn('back_edges',row['features'])
        self.assertEqual(row['cfg'],'closed_under_supported_static_rules')
        report=summarize([row],set(),set())
        self.assertEqual(report['known_pascal_bodies'],0)
        self.assertEqual(report['dependency_frontier']['bodies'],1)

    def test_dependency_frontier_excludes_unknown_and_indirect_calls(self):
        caller=self.inspect('e80b000000c3',{0x401010})
        callee={**self.inspect('c3'),'va':0x401010}
        report=summarize([caller,callee],set(),set())
        self.assertEqual(report['dependency_frontier']['bodies'],1)
        report=summarize([caller,callee],{0x401010},set())
        self.assertEqual(report['dependency_frontier']['bodies'],1)
        self.assertEqual(report['dependency_frontier']['examples'][0]['va'],0x401000)
        for row in (self.inspect('ffd0c3'),self.inspect('e80b000000c3')):
            self.assertEqual(summarize([row],set(),set())['dependency_frontier']['bodies'],0)

    def test_scc_supports_long_dependency_chains_without_recursion(self):
        graph={i:{i+1} for i in range(4000)}
        graph[4000]={3999}
        components=strongly_connected(graph)
        self.assertIn([3999,4000],components)
        self.assertEqual(len(components),4000)

    def test_feature_bytes_are_not_disjoint_coverage(self):
        row=self.inspect('558bec83f80174015d5dc3')
        report=summarize([row],set(),set())
        flags=report['overlapping_feature_totals']
        self.assertEqual(flags['stack']['declared_bytes'],row['declared_bytes'])
        self.assertEqual(flags['conditional_branches']['declared_bytes'],row['declared_bytes'])
        self.assertEqual(report['remaining_declared_bytes'],row['declared_bytes'])


if __name__=='__main__':
    unittest.main()
