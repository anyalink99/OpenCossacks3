"""The five reviewed documents cannot exempt executable or other inputs."""
import importlib.util
from pathlib import Path
import unittest

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('_docs124_policy', HERE / 'runner.py')
policy = importlib.util.module_from_spec(spec)
spec.loader.exec_module(policy)
process = policy.configure()
compare = process.legacy.original_compare


class NarrativePolicy(unittest.TestCase):
    def test_exact_narrative_paths_can_be_added_and_edited(self):
        before = {'decomp/toolchain/c3/address_link.py': 'checker'}
        after = {**before, **{name: 'document' for name in policy.NARRATIVE}}
        compare(before, after)
        compare(after, {**after, **{name: 'revised' for name in policy.NARRATIVE}})

    def test_no_directory_or_extension_wildcards(self):
        for name in ('docs/unreviewed.md', 'docs/RECOVERY_TOOLCHAIN_ROADMAP.py',
                     'docs/RECOVERY_TOOLCHAIN_ROADMAP.md/payload.py',
                     'docs/RECOVERY_TOOLCHAIN_ROADMAP.md.exe',
                     'tools/unreviewed.py'):
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, 'New input'):
                compare({}, {name: 'new'})

    def test_existing_executable_and_proof_inputs_remain_immutable(self):
        for name in ('decomp/toolchain/c3/address_link.py',
                     'decomp/experiments/validation-policy-80/policy.py',
                     'decomp/recovered/example/Source.pas',
                     'decomp/experiments/example/proof.json',
                     'decomp/reference/native_ranges.json'):
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, 'Historical input changed'):
                compare({name: 'old'}, {name: 'new'})

    def test_historical_deletion_remains_forbidden(self):
        for name in (*policy.NARRATIVE, 'decomp/toolchain/c3/address_link.py'):
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, 'Historical input removed'):
                compare({name: 'old'}, {})

    def test_parent_and_child_use_same_policy_and_run_tests(self):
        self.assertEqual(process.SCRIPT, policy.SCRIPT)
        self.assertEqual(process.legacy.old.SCRIPT, policy.SCRIPT)
        self.assertIn(policy.TEST, process.legacy.TESTS)
        self.assertEqual(process.legacy.old.DOCS - process.p.DOCS,
                         policy.NARRATIVE | {
                             'decomp/recovered/FAST_RECOVERY_20261115.md',
                             'decomp/recovered/VCL110.md',
                             'decomp/recovered/VCL114.md',
                             'decomp/recovered/VCL116.md',
                         })


if __name__ == '__main__':
    unittest.main()
