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
        # Acceptance removes candidates from the default view; the count is not frozen.
        output=io.StringIO()
        with contextlib.redirect_stdout(output):
            self.assertEqual(recovery.main(['catalog','--limit','0']),0)
        full=json.loads(output.getvalue())
        self.assertEqual(full['matched'],len(full['rows']))
        self.assertGreater(full['matched'],0)
        for row in full['rows']:
            self.assertNotIn(row['ownership_status'],('frozen_owner','accepted_owner'))
            self.assertIn('mapped_executable_unindexed_candidate',
                          row['evidence']['observations']['classifications'])
        for args, expected in [(['--limit','1'],full['matched']), (['--va','0x7A6430'],1)]:
            output=io.StringIO()
            with contextlib.redirect_stdout(output):
                self.assertEqual(recovery.main(['catalog',*args]),0)
            result=json.loads(output.getvalue())
            self.assertEqual(result['matched'],expected)
            self.assertEqual(result['shown'],1)
            if '--va' in args:
                self.assertEqual(result['rows'][0]['ownership_status'],'accepted_owner')
                self.assertTrue(result['rows'][0]['ranges'])
            else:
                self.assertFalse(result['rows'][0]['ranges'])

    def test_default_tracks_new_acceptance(self):
        import native_index
        candidate=lambda va,status,classes:dict(va=va,names=[],ownership_status=status,
            ranges=[],evidence={'observations':{'classifications':classes}})
        classification=['mapped_executable_unindexed_candidate']
        rows=[candidate(0x401000,'accepted_owner',classification),
              candidate(0x401010,'frozen_owner',classification),
              candidate(0x401020,'conditional',classification),
              candidate(0x401030,'conditional',[])]
        def query(args):
            output=io.StringIO()
            with (patch.object(native_index,'load_index',return_value={'rows':rows}),
                  patch('native_catalog_overlay.load_verified',return_value={'rows':rows}),
                  contextlib.redirect_stdout(output)):
                self.assertEqual(recovery.main(['catalog',*args]),0)
            return json.loads(output.getvalue())
        self.assertEqual([r['va'] for r in query([])['rows']],[0x401020])
        rows[2]['ownership_status']='accepted_owner'
        self.assertEqual(query([])['matched'],0)
        self.assertEqual(query(['--all'])['matched'],4)
        self.assertEqual(query(['--va','0x401020'])['rows'][0]['ownership_status'],'accepted_owner')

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
        from native_catalog_overlay import load_verified
        data=load_verified(Path(__file__).resolve().parents[1])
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
