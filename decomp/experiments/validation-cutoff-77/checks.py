"""Negative controls for checkpoint boundaries, proof assignments and certificates."""
import copy,io,json,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
import cutoff as c

class Checks(unittest.TestCase):
    def test_recorded_inputs(self):
        c.audit()
    def test_prefix_and_assignments(self):
        # Exercise the exact production contract with a compact representative;
        # full actual checkpoint prefixes are independently checked by preservation.
        p=dict(flags='fixed',pascal_layers=[{'module':'old'}])
        l=dict(binary_sha256='binary',index_sha256='index',denominator=2997258,
               functions=[dict(va=1,size=4)],experiments=['old-proof'],
               experiment_verifiers={'old-proof':'old-verifier',
                   'decomp/experiments/validation-flow-63/proof.json':'decomp/experiments/validation-flow-63-v2/archive_v1.py',
                   'decomp/experiments/validation-flow-63-v2/proof.json':'decomp/experiments/validation-flow-63-v2/verify.py'})
        newer=copy.deepcopy(p);newer['pascal_layers'].append({'test':'append'})
        c.epoch.metadata(p,newer,l,l)
        for key in ['binary_sha256','index_sha256','denominator']:
            bad=copy.deepcopy(l);bad[key]=None
            with self.assertRaises(ValueError):c.epoch.metadata(p,newer,l,bad)
        bad=copy.deepcopy(p);bad['pascal_layers'][0]['test']='changed'
        with self.assertRaises(ValueError):c.epoch.metadata(p,bad,l,l)
        bad=copy.deepcopy(l);bad['functions'][0]['size']=-1
        with self.assertRaises(ValueError):c.epoch.metadata(p,p,l,bad)
        bad=copy.deepcopy(l);bad['functions'].append(copy.deepcopy(bad['functions'][0]))
        with self.assertRaises(ValueError):c.epoch.metadata(p,p,l,bad)
        bad=copy.deepcopy(l);bad['experiment_verifiers']['new-proof']=next(iter(l['experiment_verifiers'].values()))
        with self.assertRaises(ValueError):c.epoch.metadata(p,p,l,bad)
        new=copy.deepcopy(l);new['experiment_verifiers'][c.REPORT]=c.VERIFY;c.assignments(new)
        new['experiment_verifiers']['hidden']=c.VERIFY
        with self.assertRaises(ValueError):c.assignments(new)
    def test_certificate_mutations(self):
        protected=dict(historical_scripts=['a','b'],prior=dict(historical_scripts=['a']))
        runtime={'context':'sealed'};native=json.loads((c.ROOT/'decomp/recovered/project.json').read_bytes())['original_sha256']
        good=dict(schema=1,epoch=c.BASE,passed=True,complete=True,preservation=protected,context=runtime,
                  historical_scripts=['a','b'],historical62=['a'],authenticated62_reused=True,ledger_checked=True,
                  full_EXE_sha256=native,fresh_projection=[dict(script='b',kind='fresh',exit_code=0,isolated_snapshot='owned',output_sha256='a'*64)])
        c.certificate(good,protected,runtime)
        for key,value in [('schema',2),('epoch','other'),('passed',False),('complete',False),('preservation',{}),('context',{}),('historical_scripts',['a']),('historical62',[]),('authenticated62_reused',False),('ledger_checked',False),('full_EXE_sha256','0'*64),('fresh_projection',[])]:
            bad=copy.deepcopy(good);bad[key]=value
            with self.assertRaises(ValueError):c.certificate(bad,protected,runtime)
        for key,value in [('script','unknown'),('kind','cached'),('exit_code',1),('isolated_snapshot',None),('output_sha256','')]:
            bad=copy.deepcopy(good);bad['fresh_projection'][0][key]=value
            with self.assertRaises(ValueError):c.certificate(bad,protected,runtime)
        bad=copy.deepcopy(good);bad['fresh_projection']*=2
        with self.assertRaises(ValueError):c.certificate(bad,protected,runtime)
    def test_real_blob_and_shadow(self):
        with tempfile.TemporaryDirectory(prefix='c377-')as temp:
            root=Path(temp);f=root/'old.py';data=b'old input';f.write_bytes(data)
            identity=c.flow.hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
            c.epoch.blob(f,identity);f.write_bytes(b'new input')
            with self.assertRaises(ValueError):c.epoch.blob(f,identity)
            f.write_bytes(data);(root/'shadow.py').write_bytes(b'shadow')
            with self.assertRaises(ValueError):c.epoch.additions(root,{'old.py':identity},lambda _:False)
    def test_missing_certificate_fails_closed(self):
        class Store:
            root=Path('nonexistent')
            def key(self,*a):return 'key'
            def read(self,*a):return None
        with patch.object(c,'preservation',return_value={'historical_scripts':[]}),patch.object(c,'context',return_value={}),patch.object(c.flow,'preflight'),patch.object(c.flow.fixed_image_cached,'configure'),patch.object(c.flow.backend,'store',return_value=Store()),patch.object(c.flow.legacy,'plan',return_value={'required':[]}),patch.object(c,'assignments'),patch.object(c.common,'execute',side_effect=AssertionError('Must not run cold')):
            with self.assertRaisesRegex(RuntimeError,'explicit certification'):c.execute(Path('cache'),Path('storage'))

def run():
    result_stream=io.StringIO();result=unittest.TextTestRunner(stream=result_stream).run(unittest.defaultTestLoader.loadTestsFromTestCase(Checks))
    if not result.wasSuccessful():raise AssertionError(result_stream.getvalue())
    return dict(passed=True,test_methods=result.testsRun,coverage_credit=0)
if __name__=='__main__':print(json.dumps(run()))
