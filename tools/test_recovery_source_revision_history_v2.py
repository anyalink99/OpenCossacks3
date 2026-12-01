import json
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import recovery_source_revision_history_v2 as history  # noqa: E402

ROOT = HERE.parent


def reader(changes=None):
    changes = changes or {}

    def read(path):
        if path in changes:
            return changes[path]
        return (ROOT / path).read_bytes()
    return read


class RecordV2Tests(unittest.TestCase):
    """Record v1 stays as route 13 pinned it; record v2 continues it; the join is record v1's form."""

    def setUp(self):
        self.first = json.loads((ROOT / history.V1_RECORD).read_bytes())
        self.second = json.loads((ROOT / history.RECORD).read_bytes())

    def test_join_is_both_lists_in_record_v1_form(self):
        record = history.load_record(reader())
        self.assertEqual(record['revisions'], self.first['revisions'] + self.second['revisions'])
        self.assertEqual({k: v for k, v in record.items() if k != 'revisions'},
                         {k: v for k, v in self.first.items() if k != 'revisions'})
        self.assertEqual(history.sha((ROOT / history.V1_RECORD).read_bytes()), history.V1_SHA256)

    def test_changed_record_v1_is_refused(self):
        changed = dict(self.first, revisions=self.first['revisions'] + self.second['revisions'][:1])
        with self.assertRaisesRegex(ValueError, 'Frozen source revision record v1 changed'):
            history.load_record(reader({history.V1_RECORD: history.encode(changed)}))

    def test_continuation_of_another_record_is_refused(self):
        for continues in (dict(history.CONTINUES, sha256='0' * 64), dict(history.CONTINUES, revisions=6),
                          dict(history.CONTINUES, record='decomp/recovered/other.json')):
            data = history.encode(dict(self.second, continues=continues))
            with self.assertRaisesRegex(ValueError, 'Invalid source revision record v2'):
                history.load_record(reader({history.RECORD: data}))

    def test_empty_or_extended_record_v2_is_refused(self):
        for value in (dict(self.second, revisions=[]), dict(self.second, extra=1)):
            with self.assertRaisesRegex(ValueError, 'Invalid source revision record v2'):
                history.load_record(reader({history.RECORD: history.encode(value)}))

    def test_revision_recorded_in_both_files_is_refused(self):
        data = history.encode(dict(self.second, revisions=self.first['revisions'][-1:] + self.second['revisions']))
        with self.assertRaisesRegex(ValueError, 'Invalid recorded revision'):
            history.load_record(reader({history.RECORD: data}))


if __name__ == '__main__':
    unittest.main()
