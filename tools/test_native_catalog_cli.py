import sys
import types
import unittest
import contextlib
import io
import json
import tempfile
from pathlib import Path
from unittest.mock import patch

import recovery


class CatalogDispatchTest(unittest.TestCase):
    def test_forwards_filters_and_return_code(self):
        calls = []
        module = types.SimpleNamespace(main=lambda args, root: calls.append((args,root)) or 7)
        with patch.dict(sys.modules, {'native_index': module}):
            result = recovery.main(['--repo','catalog-target','catalog', '--va', '0x401000', '--name', 'Foo',
                                    '--status', 'proposed', '--limit', '4', '--all','--regions'])
        self.assertEqual(result, 7)
        self.assertEqual(calls, [(['--name', 'Foo', '--va', '0x401000', '--status',
                                  'proposed', '--limit', '4', '--all','--regions'],Path('catalog-target').resolve())])

    def test_real_default_and_outside_owner(self):
        # The accepted overlay has advanced; unchanged dc97e6f6 catalog also returns 4933.
        for args, expected in [(['--limit','1'],4933), (['--va','0x7A6430'],1)]:
            output=io.StringIO()
            with contextlib.redirect_stdout(output):
                self.assertEqual(recovery.main(['catalog',*args]),0)
            result=json.loads(output.getvalue())
            self.assertEqual(result['matched'],expected)
            self.assertEqual(result['shown'],1)
            if expected==1:
                self.assertEqual(result['rows'][0]['ownership_status'],'accepted_owner')
                self.assertTrue(result['rows'][0]['ranges'])
            else:
                self.assertFalse(result['rows'][0]['ranges'])

    def test_stale_input_is_refused(self):
        import native_index
        with tempfile.TemporaryDirectory() as directory:
            root=Path(directory)
            path=root/'decomp/reference/native_index_v2.json'
            path.parent.mkdir(parents=True)
            path.write_text(json.dumps({'schema':2,'input_sha256':{'evidence':'0'*64},'rows':[]}),encoding='utf-8')
            (root/'evidence').write_bytes(b'changed')
            with self.assertRaisesRegex(ValueError,'Stale native index input'):
                native_index.load_index(root)

    def test_region_inventory_and_new_boundary_evidence(self):
        import native_index
        data=native_index.load_index()
        updated=next(r for r in data['rows'] if 'completion' in r['evidence'])
        self.assertFalse(updated['ranges'])
        for args in (['--regions','--limit','1'],['--va',hex(updated['va'])]):
            output=io.StringIO()
            with contextlib.redirect_stdout(output):
                self.assertEqual(recovery.main(['catalog',*args]),0)
            result=json.loads(output.getvalue())
            self.assertEqual(result['shown'],1)
            if '--regions' in args:
                self.assertEqual(result['summary']['total_bytes'],1391542)
                self.assertEqual(result['summary']['uncovered_bytes'],0)
                self.assertLess(result['rows'][0]['file_start'],result['rows'][0]['file_end'])
            else:
                self.assertIn('completion',result['rows'][0]['evidence'])
                self.assertFalse(result['rows'][0]['ranges'])


if __name__ == '__main__':
    unittest.main()
