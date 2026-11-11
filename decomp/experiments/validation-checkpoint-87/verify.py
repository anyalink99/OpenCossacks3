"""Real authenticated Store and fail-closed checkpoint regression tests."""
import copy
import json
import tempfile
import unittest
from pathlib import Path
import runner as r


class Checks(unittest.TestCase):
    def setUp(self):
        self.expected = ['a.py','b.py']
        self.binary = 'f'*64
        self.good = dict(passed=True,complete=True,head=r.BASE,
            audit=dict(required=self.expected,historical=['a.py'],fresh=['b.py']),
            historical=dict(cache_schema=2,checkpoint=r.p.BASE,scripts=['a.py'],execution_sha256='a'*64),
            fresh=[dict(script='b.py',exit_code=0,output_sha256='b'*64)],full_EXE_sha256=self.binary)

    def validate(self, value):
        r.validate_certificate(value,self.expected,self.binary)

    def test_complete_partition(self):
        self.validate(self.good)

    def test_failed_partial_wrong_head_and_binary(self):
        for name,value in [('passed',False),('complete',False),('head','wrong'),('full_EXE_sha256','wrong')]:
            changed = dict(self.good,**{name:value})
            with self.assertRaises(ValueError):self.validate(changed)

    def test_missing_duplicate_failed_or_unhashed_rows(self):
        for rows in [[],self.good['fresh']*2,[dict(script='b.py',exit_code=1,output_sha256='b'*64)],
                     [dict(script='b.py',exit_code=0,output_sha256='')]]:
            with self.assertRaises(ValueError):self.validate(dict(self.good,fresh=rows))

    def test_partition_overlap_or_missing_obligation(self):
        for field,value in [('required',['a.py']),('historical',['a.py','b.py']),('fresh',[])]:
            changed = copy.deepcopy(self.good);changed['audit'][field] = value
            with self.assertRaises(ValueError):self.validate(changed)

    def test_parent_authentication_context(self):
        for field,value in [('cache_schema',0),('checkpoint','wrong'),('scripts',[]),('execution_sha256','')]:
            changed = copy.deepcopy(self.good);changed['historical'][field] = value
            with self.assertRaises(ValueError):self.validate(changed)

    def test_real_store_hit_input_change_and_tamper(self):
        helper = r.load('_test87_helper',r.ROOT/'decomp/experiments/validation-history-85/cache.py')
        with tempfile.TemporaryDirectory() as folder:
            store = helper.store_class(r.ROOT)(Path(folder)/'cache')
            calls = []
            def produce():
                calls.append(1);self.validate(self.good)
                return self.good,{'execution.json.bin':r.p.ENC(self.good)}
            key = dict(tree={'source':'one'},runtime={'compiler':'one'},scripts=self.expected,implementation='one')
            first = store.get('checkpoint87',key,produce)
            second = store.get('checkpoint87',key,produce)
            self.assertFalse(first[2]);self.assertTrue(second[2]);self.assertEqual(len(calls),1)
            for field in key:
                changed = dict(key,**{field:'different'})
                identity = store.key('checkpoint87',changed)
                self.assertIsNone(store.read(store.root/'entries/checkpoint87'/identity,'checkpoint87',identity,changed))
            identity = store.key('checkpoint87',key);entry = store.root/'entries/checkpoint87'/identity
            (entry/'execution.json.bin').write_bytes(b'{}')
            self.assertIsNone(store.read(entry,'checkpoint87',identity,key))
            store.get('checkpoint87',key,produce)
            envelope = json.loads((entry/'receipt.json').read_bytes());envelope['mac'] = '0'*64
            (entry/'receipt.json').write_bytes(r.p.ENC(envelope))
            self.assertIsNone(store.read(entry,'checkpoint87',identity,key))

    def test_failed_producer_never_becomes_certificate(self):
        helper = r.load('_test87_failure_helper',r.ROOT/'decomp/experiments/validation-history-85/cache.py')
        with tempfile.TemporaryDirectory() as folder:
            store = helper.store_class(r.ROOT)(Path(folder)/'cache');inputs = {'partial':True}
            def produce():raise ValueError('incomplete execution')
            with self.assertRaises(ValueError):store.get('checkpoint87',inputs,produce)
            identity = store.key('checkpoint87',inputs)
            self.assertIsNone(store.read(store.root/'entries/checkpoint87'/identity,'checkpoint87',identity,inputs))

    def test_old_proof_code_and_shadow_protection(self):
        old = {'decomp/experiments/old/proof.json':'one','decomp/recovered/old/Unit.pas':'two'}
        for name in old:
            with self.assertRaises(ValueError):r.p.compare_trees(old,dict(old,**{name:'changed'}))
        with self.assertRaises(ValueError):
            r.p.compare_trees(old,dict(old,**{'decomp/recovered/old/shadow.pas':'new'}))


def run():
    suite = unittest.defaultTestLoader.loadTestsFromTestCase(Checks)
    result = unittest.TextTestRunner(verbosity=2).run(suite)
    r.p.require(result.wasSuccessful(),'Checkpoint87 regressions failed')
    return dict(methods=result.testsRun,passed=True)


if __name__ == '__main__':
    regressions = run()
    expected = json.loads(Path(__file__).with_name('proof.json').read_bytes())
    r.p.require(expected['regressions'] == regressions,'Checkpoint87 proof differs')
    r.p.raw_git_environment()
    checked,historical,fresh = r.audit()
    print(json.dumps(dict(passed=True,regressions=regressions,historical=len(historical),fresh=fresh,coverage_credit=0)))
