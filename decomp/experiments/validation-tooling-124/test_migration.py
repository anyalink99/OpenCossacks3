"""Regression checks for exact transitions and the root-relative proof contract."""
import hashlib
import json
from pathlib import Path
import tempfile
import unittest
import runner as r


class MigrationTests(unittest.TestCase):
    def test_exact_transition_and_published_identity(self):
        rows = {'tools/example.py': dict(before='old', after='new')}
        for before in ('old', 'new'):
            r.reviewed({'tools/example.py': before}, {'tools/example.py': 'new'}, rows)

    def test_unreviewed_hash_base_and_deletion_fail(self):
        rows = {'tools/example.py': dict(before='old', after='new')}
        for old, new in [({'tools/example.py': 'other'}, {'tools/example.py': 'new'}),
                         ({'tools/example.py': 'old'}, {'tools/example.py': 'other'}),
                         ({'tools/example.py': 'old'}, {})]:
            with self.assertRaises(ValueError):
                r.reviewed(old, new, rows)

    def test_unlisted_historical_change_and_addition_fail(self):
        for old, new in [({'tools/old.py': 'a'}, {'tools/old.py': 'b'}),
                         ({}, {'tools/shadow.py': 'a'})]:
            with self.assertRaises(ValueError):
                r.reviewed(old, new, {})

    def test_root_pins_and_mutation(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            script = root / r.ACTION
            script.parent.mkdir(parents=True)
            script.write_bytes(b'proof')
            helper = root / 'tools/helper.py'
            helper.parent.mkdir()
            helper.write_bytes(b'helper')
            initial = script.parent / 'inputs-sha256.json'
            digest = lambda path: hashlib.sha256(path.read_bytes()).hexdigest()
            initial.write_text(json.dumps({'tools/helper.py': digest(helper)}))
            entries = {r.ACTION: digest(script), 'tools/helper.py': digest(helper),
                       initial.relative_to(root).as_posix(): digest(initial)}
            pins = root / r.ACTION_PINS
            pins.write_text(json.dumps(entries))
            tracked = set(entries) | {r.ACTION_PINS}
            self.assertEqual(r.root_pins(root, r.ACTION, tracked)['count'], 3)
            helper.write_bytes(b'changed')
            with self.assertRaises(ValueError):
                r.root_pins(root, r.ACTION, tracked)
            helper.write_bytes(b'helper')
            del entries['tools/helper.py']
            pins.write_text(json.dumps(entries))
            with self.assertRaises(ValueError):
                r.root_pins(root, r.ACTION, tracked)


if __name__ == '__main__':
    unittest.main()
