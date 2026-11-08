import copy,io,json,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
import common

class Checks(unittest.TestCase):
    def test_append_only_pilot_project(self):
        base=dict(original_sha256='native',pascal_layers=[{'module':'old'}],flags='fixed')
        original=common.flow.ENC(base);pilot=dict(source_project_sha256=common.flow.SHA(original),full_EXE_sha256='native')
        current=copy.deepcopy(base);current['pascal_layers'].append({'module':'new'})
        common.pilot_project(pilot,current,original)
        for change in [lambda p:p['pascal_layers'][0].update(module='changed'),lambda p:p.update(flags='changed'),lambda p:p.update(original_sha256='other'),lambda p:p['pascal_layers'].clear()]:
            bad=copy.deepcopy(current);change(bad)
            with self.assertRaises(ValueError):common.pilot_project(pilot,bad,original)
        bad=dict(pilot,source_project_sha256='0'*64)
        with self.assertRaises(ValueError):common.pilot_project(bad,current,original)

    def test_context_extension_preserves_original_code(self):
        self.assertIs(common.execute.__code__,common.epoch62.execute.__code__)
        self.assertIs(common.epoch62.execute.__globals__['context'],common.epoch62.context)
        self.assertIs(common.execute.__globals__['context'],common.context)

    def test_assignment_scope_cannot_hide_new_proofs(self):
        mapping={
            'decomp/experiments/validation-flow-63/proof.json':'decomp/experiments/validation-flow-63-v2/archive_v1.py',
            'decomp/experiments/validation-flow-63-v2/proof.json':'decomp/experiments/validation-flow-63-v2/verify.py'}
        common.assignments({'experiment_verifiers':mapping})
        for script in list(mapping.values()):
            bad=dict(mapping,hidden=script)
            with self.assertRaises(ValueError):common.assignments({'experiment_verifiers':bad})
        bad=dict(mapping);bad.pop(next(iter(bad)))
        with self.assertRaises(ValueError):common.assignments({'experiment_verifiers':bad})

def run():
    suite=unittest.defaultTestLoader.loadTestsFromTestCase(Checks);stream=io.StringIO()
    result=unittest.TextTestRunner(stream=stream).run(suite)
    if not result.wasSuccessful():raise AssertionError(stream.getvalue())
    return dict(passed=True,tests=result.testsRun)

if __name__=='__main__':print(json.dumps(run()))
