"""Record v6: Git manifests of the build share equal Pascal layers; values and every other binding are record v5's."""
import hashlib
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import recovery_source_revision_history_v6 as history


class RecordV6Tests(unittest.TestCase):
    def test_v5_is_pinned(self):
        data = (Path(history.__file__).parent / 'recovery_source_revision_history_v5.py').read_bytes()
        self.assertEqual(hashlib.sha256(data).hexdigest(), history.V5_SHA256)

    def test_equal_layers_are_shared_and_values_kept(self):
        intern = history.Interner()
        a = {'pascal_layers': [{'module': 'x', 'functions': [{'va': 1}]}, {'module': 'y', 'functions': []}], 'k': 1}
        b = {'pascal_layers': [{'module': 'x', 'functions': [{'va': 1}]}, {'module': 'y', 'functions': [{'va': 2}]}]}
        before_a, before_b = repr(a), repr(b)
        a, b = intern(a), intern(b)
        self.assertEqual(repr(a), before_a)
        self.assertEqual(repr(b), before_b)
        self.assertIs(a['pascal_layers'][0], b['pascal_layers'][0])
        self.assertIsNot(a['pascal_layers'][1], b['pascal_layers'][1])
        self.assertEqual(intern.shared, 1)

    def test_key_order_does_not_split_equal_layers(self):
        intern = history.Interner()
        a = intern({'pascal_layers': [{'module': 'x', 'a': 1}]})
        b = intern({'pascal_layers': [{'a': 1, 'module': 'x'}]})
        self.assertIs(a['pascal_layers'][0], b['pascal_layers'][0])

    def test_load_git_is_restored_after_build(self):
        import project_manifest
        original = project_manifest.load_git
        calls = []
        history.v5.build, saved = (lambda: calls.append(project_manifest.load_git) or {}), history.v5.build
        try:
            history.build()
        finally:
            history.v5.build = saved
        self.assertIsNot(calls[0], original)
        self.assertIs(project_manifest.load_git, original)

    def test_check_and_format_are_record_v5s(self):
        for name in ('check_record', 'load_record', 'encode', 'split', 'compose', 'pre_revision_manifest'):
            self.assertIs(getattr(history, name), getattr(history.v5, name))


if __name__ == '__main__':
    unittest.main(verbosity=2)
