"""Migration must not exempt historical code or weaken expanded metadata."""
import copy
import unittest
import runner


class Migration(unittest.TestCase):
    def test_only_explicit_storage_and_tool_paths_can_change(self):
        before = {name: 'old' for name in runner.MIGRATION}
        before.update({runner.LEGACY: 'monolith', 'decomp/toolchain/c3/fixed_image.py': 'frozen'})
        after = {name: 'new' for name in runner.MIGRATION}
        after.update({runner.INDEX: 'index', runner.PREFIX + 'base.json': 'part',
                      'decomp/toolchain/c3/fixed_image.py': 'frozen'})
        runner.compare(before, after)
        after['decomp/toolchain/c3/fixed_image.py'] = 'changed'
        with self.assertRaisesRegex(ValueError, 'Historical input changed'):
            runner.compare(before, after)

    def test_monolith_cannot_remain_tracked(self):
        tree = {name: 'hash' for name in runner.MIGRATION}
        tree.update({runner.INDEX: 'index', runner.LEGACY: 'huge'})
        with self.assertRaisesRegex(ValueError, 'Track the bundle'):
            runner.compare(tree, tree)

    def test_original_metadata_rejects_changed_proof_or_library(self):
        project = {'pascal': {'libraries': [{'path': 'library', 'sha256': 'old'}]},
                   'pascal_layers': [{'functions': [{'va': 123, 'link_proof': {'compiled_va': 456}}]}]}
        ledger = {'functions': [], 'binary_sha256': 'binary', 'index_sha256': 'index',
                  'denominator': 10, 'experiment_verifiers': {}, 'experiments': []}
        runner.p.metadata(project, copy.deepcopy(project), ledger, ledger)
        for key in ('library', 'proof'):
            changed = copy.deepcopy(project)
            if key == 'library':
                changed['pascal']['libraries'][0]['sha256'] = 'bad'
            else:
                changed['pascal_layers'][0]['functions'][0]['link_proof']['compiled_va'] = 999
            with self.assertRaisesRegex(ValueError, 'project prefix changed'):
                runner.p.metadata(project, changed, ledger, ledger)


if __name__ == '__main__':
    unittest.main()
