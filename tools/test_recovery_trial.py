"""Check the optional trial journal with a local fixture producer and no compiler."""
import hashlib
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

import recovery
from recovery_trial import run


class JournalTest(unittest.TestCase):
    def setUp(self):
        self.temp=TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root=Path(self.temp.name)
        reports=self.root/'.local/refusal-review/reports'
        reports.mkdir(parents=True)
        raw=json.dumps(dict(cases=[dict(symbol='Fixture.One',next_check='inspect the recorded call')])).encode()
        self.pin=hashlib.sha256(raw).hexdigest()
        (reports/(self.pin+'.json')).write_bytes(raw)

    def test_guarded_entry_keeps_claim_and_passes_argv(self):
        # Exercise option parsing and the normal claim handoff without contacting a remote.
        with (patch('recovery_setup.load_config',return_value={}),
              patch('project_manifest.ensure'),patch.object(recovery,'Repository') as repo):
            repo.return_value.run.return_value={'exit_code':0}
            result=recovery.main(['--repo',str(self.root),'run','--claim','local-test','--review-report',self.pin,
                '--review-symbol','Fixture.One','--changed-fact','changed name','--capture-spec','spec.json','--','python','fixture.py'])
            claim,command=repo.return_value.run.call_args.args
            self.assertEqual((result,claim),(0,'local-test'))
            self.assertEqual(command[-5:],['--spec','spec.json','--',sys.executable,'fixture.py'])

    def test_no_receipt_keeps_launches_unknown(self):
        result=run(self.root,self.pin,'Fixture.One','new mapping',[sys.executable,'-c','raise SystemExit(7)'])
        self.assertEqual(result['exit_code'],7)
        self.assertIsNone(result['compiler_launches'])
        event=json.loads((self.root/result['trial']/'started.json').read_bytes())
        self.assertEqual(event['previous'],self.pin)
        self.assertEqual(event['changed_fact'],'new mapping')

    def test_captured_evidence_is_attributed_to_this_attempt(self):
        script=self.root/'fixture.py'
        script.write_text("from pathlib import Path\n"
                          "Path('.local/receipt.json').write_text('{\"compiler_launches\": []}')\n"
                          "Path('.local/body.json').write_text('{\"deferred\": [{\"symbol\": \"Fixture.One\"}]}')\n")
        spec=dict(schema=1,inputs=[dict(role='source',path='fixture.py')],
                  outputs=[dict(role='compiler_receipt',path='.local/receipt.json'),dict(role='report',path='.local/body.json')])
        (self.root/'spec.json').write_text(json.dumps(spec))
        result=run(self.root,self.pin,'Fixture.One','corrected operand',[sys.executable,str(script)],'spec.json')
        self.assertEqual((result['exit_code'],result['compiler_launches'],result['body_outcome']),(0,0,'deferred'))
        self.assertTrue((self.root/result['attempt']).is_file())
        other=run(self.root,None,None,None,[sys.executable,'-c','pass'],'spec.json')
        self.assertEqual(other['exit_code'],0)
        self.assertIsNone(other['compiler_launches'])
        self.assertEqual(other['body_outcome'],'unobserved')


if __name__=='__main__':
    unittest.main()
