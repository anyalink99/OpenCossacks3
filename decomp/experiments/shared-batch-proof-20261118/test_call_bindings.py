"""Conflict, chronology, artifact and saved-harness controls for call preflight."""
import argparse
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
import unittest

from action_archive import checked
from call_bindings import resolve
from run import HERE, ROOT, digest, read


class Decisions(unittest.TestCase):
    def setUp(self):
        self.entries=[dict(segment=1,symbol='Unit.Proc',address=11)]
        self.report=dict(pins=dict(binary_sha256='image'),sources={'Unit.pas':'source'},
                         functions=[dict(va=22,size=1,symbol='Unit.Proc',native='c3',status='full_pascal_exact')])
        self.ledger=dict(binary_sha256='image',functions=[dict(va=22,ranges=[[22,23]],proof_sources=['old'])])
        self.needs={(11,22):{'A','B'}}

    def check(self,expected,**options):
        args=dict(consumers=self.needs,entries=self.entries,established={},ledger=self.ledger,
                  reports={'old':self.report},sources={'Unit.pas':'source'},native_bytes=lambda *_:b'\xc3',
                  replay_callee=lambda *_:False,source_units=('unit.pas',))
        additions,rows=resolve(**dict(args,**options))
        self.assertTrue(all(r['status']==expected for r in rows))
        self.assertEqual(additions,{11:22} if expected=='reused' else {})
        return rows

    def test_fans_out_to_two_consumers(self):
        self.assertEqual(self.check('reused')[0]['consumers'],['A','B'])

    def test_conflicting_maps_or_requests(self):
        self.check('conflict',established={11:25})
        self.check('conflict',consumers={**self.needs,(11,25):{'C'}})
        self.check('ambiguous_or_missing_map',entries=self.entries+[dict(self.entries[0],symbol='Alias')])
        self.check('ambiguous_or_missing_map',entries=self.entries+[dict(self.entries[0],address=12)])
        self.check('ambiguous_or_missing_map',entries=self.entries+[dict(self.entries[0],address=12,symbol='unit.proc')])

    def test_prior_proof_and_compatible_source_required(self):
        self.check('no_prior_owner',ledger=dict(self.ledger,functions=[]))
        self.check('native_only',reports={})
        self.check('native_only',native_bytes=lambda *_:b'\xcc')
        self.check('native_only',sources={'Unit.pas':'modified'})
        self.check('native_only',source_units=())
        self.check('native_only',reports={'old':dict(self.report,pins={'binary_sha256':'different'})})

    def test_import_identity_includes_library_and_name(self):
        endpoint=lambda _: (b'first.dll',b'Proc')
        self.check('reused',imports=(endpoint,endpoint))
        self.check('conflict',imports=(endpoint,lambda _:(b'second.dll',b'Proc')))
        self.check('conflict',imports=(endpoint,lambda _:None))

    def test_mutation_refused(self):
        with TemporaryDirectory(dir=ROOT/'.local') as temp:
            path=Path(temp)/'carrier.map'
            path.write_bytes(b'original')
            expected=digest(path)
            path.write_bytes(b'modified')
            with self.assertRaisesRegex(ValueError,'Digest mismatch'):
                checked(path,expected)


def saved_controls():
    run_id='e1198ed549fb42b58bd01f2d676df905'
    receipt='d3296685ed3ac855713ff3f33babce71c64a13bd26fe4986c6435274489ad6b1'
    for scenario,name,symbol in [('missing','Windows.CallNextHookEx','Forms.HintGetMsgHook'),
                                  ('missing-2','Windows.GetDeviceCaps','Graphics.InitScreenLogPixels')]:
        data=json.loads(subprocess.check_output([sys.executable,str(HERE/'retry.py'),run_id,'--receipt',receipt,
                                                 '--scenario',scenario,'--reuse-calls'],cwd=ROOT))
        result=read(Path(data['summary']))
        old=read(ROOT/'.local/shared-batch-proof'/run_id/scenario/'summary.json')
        assert result['status']=='passed' and result['verified_symbols']==[symbol] and result['proved_bytes']==504
        assert not result['compiler_launches'] and not result['blocked_process_attempts']
        for other,row in old['bodies'].items():
            if other!=symbol:
                assert result['bodies'][other]['sha256']==row['sha256']
        row,=[r for r in result['call_preflight'] if r.get('symbol')==name]
        assert row['status']=='reused' and row['basis']=='identical_relocated_import_thunks'
        print(symbol,name,row['library'],result['bodies'][symbol]['sha256'])


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--saved',action='store_true')
    args=p.parse_args()
    if not unittest.TextTestRunner().run(unittest.defaultTestLoader.loadTestsFromTestCase(Decisions)).wasSuccessful():
        sys.exit(1)
    if args.saved:
        saved_controls()
