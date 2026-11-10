"""Dependency, authenticated migration and cold/warm execution regressions."""
import copy
import importlib.util
import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT/'decomp/experiments/validation-policy-80'))
import policy as p
import cache as c


class Checks(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.folder = Path(self.temp.name)
        self.Store = c.store_class(ROOT)
        self.store = self.Store(self.folder/'cache')
        self.runtime = dict(implementation={'old.py':'hash'}, environment={'all':'semantic'},
                            python_inputs={'interpreter':'hash'}, tools={'dcc':'hash'},
                            reference={'index':'hash'}, native='binary')
        self.inputs = dict(schema=2,checkpoint=p.BASE,tree={'a':'blob'},scripts=['a','b'],
                           directory=str(self.folder),runtime=self.runtime,contract={'hash':'rules'})
        self.good = dict(passed=True,complete=True,head=p.BASE,
            full_EXE_sha256=p.load_json(p.BASE,'decomp/recovered/project.json')['original_sha256'],
            plan=dict(required=['a','b'],historical=['a'],additional_fresh=['b']),
            results=[dict(kind='history'),dict(kind='fresh',script='b',exit_code=0,isolated_snapshot=True)])

    def seed(self, value=None, files=None, inputs=None):
        inputs = inputs or dict(schema=1,checkpoint=p.BASE,tree={'a':'blob'},scripts=['a','b'],
            runtime=dict(self.runtime,implementation={'old.py':'hash','new-unexecuted.py':'anything'}),
            policy_sha256=c.LEGACY_POLICY_SHA)
        value = self.good if value is None else value
        files = {'execution.json.bin':p.ENC(value)} if files is None else files
        self.store.get('history80', inputs, lambda:(value,files))
        identity = self.store.key('history80',inputs)
        return self.store.root/'entries/history80'/identity

    def test_added_current_implementation_does_not_invalidate(self):
        a = dict(self.runtime,implementation={'old.py':'hash','later.py':'new'})
        self.assertTrue(c.compatible_runtime(a,self.runtime))

    def test_semantic_runtime_changes_refuse(self):
        for field in self.runtime:
            changed = copy.deepcopy(self.runtime)
            if field == 'implementation': changed[field]['old.py']='modified'
            else: changed[field]={'changed':'value'}
            self.assertFalse(c.compatible_runtime(changed,self.runtime),field)
        changed = dict(self.runtime); del changed['implementation']
        self.assertFalse(c.compatible_runtime(changed,self.runtime))

    def test_migration_requires_real_authentication(self):
        folder = self.seed()
        self.assertIsNotNone(c.legacy_certificate(p,self.store,self.inputs))
        receipt = folder/'receipt.json'
        content = json.loads(receipt.read_bytes());content['mac']='0'*64
        receipt.write_bytes(p.ENC(content))
        self.assertIsNone(c.legacy_certificate(p,self.store,self.inputs))

    def test_corrupt_artifact_refused(self):
        folder = self.seed();(folder/'execution.json.bin').write_bytes(b'{}')
        self.assertIsNone(c.legacy_certificate(p,self.store,self.inputs))

    def test_authenticated_wrong_policy_or_context_refused(self):
        for field in ('policy_sha256','checkpoint','scripts','tree','schema'):
            with self.subTest(field=field):
                store = self.Store(self.folder/field)
                inputs = dict(schema=1,checkpoint=p.BASE,tree={'a':'blob'},scripts=['a','b'],
                    runtime=self.runtime,policy_sha256=c.LEGACY_POLICY_SHA)
                inputs[field] = 'changed'
                store.get('history80',inputs,lambda:(self.good,{'execution.json.bin':p.ENC(self.good)}))
                self.assertIsNone(c.legacy_certificate(p,store,self.inputs))

    def test_authenticated_incomplete_execution_refused(self):
        for field,value in [('passed',False),('complete',False),('head','wrong'),('results',[])]:
            store = self.Store(self.folder/field)
            original = self.store;self.store=store
            bad = dict(self.good,**{field:value});self.seed(bad)
            self.assertIsNone(c.legacy_certificate(p,store,self.inputs))
            self.store=original

    def test_authenticated_payload_mismatch_refused(self):
        self.seed(files={'execution.json.bin':b'{}'})
        self.assertIsNone(c.legacy_certificate(p,self.store,self.inputs))

    def test_authenticated_missing_actual_dependency_refused(self):
        inputs = dict(schema=1,checkpoint=p.BASE,tree={'a':'blob'},scripts=['a','b'],
            runtime=dict(self.runtime,implementation={}),policy_sha256=c.LEGACY_POLICY_SHA)
        self.seed(inputs=inputs)
        self.assertIsNone(c.legacy_certificate(p,self.store,self.inputs))

    def invoke(self, certify=False):
        return c.history(p,self.folder,self.store.root,['a','b'],certify)

    def patches(self):
        from contextlib import ExitStack
        stack = ExitStack();self.addCleanup(stack.close)
        for name, replacement in [('checkpoint',self.folder),('audit',{}),('command',{})]:
            stack.enter_context(patch.object(p,name,return_value=replacement))
        stack.enter_context(patch.object(c,'runtime',return_value=copy.deepcopy(self.runtime)))
        stack.enter_context(patch.object(c,'key',return_value=self.inputs))
        stack.enter_context(patch.object(c,'store_class',return_value=self.Store))
        return stack

    def test_cold_miss_refuses_without_explicit_certify(self):
        self.patches()
        with self.assertRaisesRegex(ValueError,'explicitly use --certify'):self.invoke()
        self.assertEqual(p.command.call_count,1)  # setup only; never replay

    def test_promotion_then_warm_does_not_execute_history(self):
        self.seed();self.patches()
        a=self.invoke();b=self.invoke()
        self.assertIsNotNone(a['promoted_from_history80'])
        self.assertTrue(b['reused']);self.assertIsNone(b['promoted_from_history80'])
        self.assertEqual(p.command.call_count,2)  # two setup calls only
        self.assertEqual(a['execution_sha256'],b['execution_sha256'])

    def test_warm_runtime_mutation_refused(self):
        self.seed();self.patches()
        c.runtime.side_effect=[self.runtime,dict(self.runtime,native='changed')]
        with self.assertRaisesRegex(ValueError,'runtime changed'):self.invoke()

    def test_failed_cold_run_never_certified(self):
        self.patches()
        p.command.side_effect=[{},ValueError('command failed')]
        with self.assertRaisesRegex(ValueError,'command failed'):self.invoke(True)
        self.assertFalse(list((self.store.root/'entries/history85').glob('*/receipt.json')))

    def cold_result(self, value):
        out=self.folder/'.local';out.mkdir()
        (out/'flow63-execution.json').write_bytes(p.ENC(value))

    def test_complete_cold_execution_then_warm(self):
        self.patches();self.cold_result(self.good)
        result=self.invoke(True)
        self.assertFalse(result['reused']);self.assertIsNone(result['promoted_from_history80'])
        self.assertEqual(p.command.call_count,3)  # setup, full history, ledger
        self.assertTrue(self.invoke()['reused'])
        self.assertEqual(p.command.call_count,4)  # warm setup only

    def test_incomplete_cold_execution_never_certified(self):
        self.patches();self.cold_result(dict(self.good,complete=False))
        with self.assertRaisesRegex(ValueError,'Incomplete'):self.invoke(True)
        self.assertFalse(list((self.store.root/'entries/history85').glob('*/receipt.json')))

    def test_cold_runtime_drift_never_certified(self):
        self.patches();self.cold_result(self.good)
        c.runtime.side_effect=[self.runtime,dict(self.runtime,native='changed')]
        with self.assertRaisesRegex(ValueError,'runtime changed'):self.invoke(True)
        self.assertFalse(list((self.store.root/'entries/history85').glob('*/receipt.json')))

    def test_contract_excludes_current_routing_but_keys_proof_rules(self):
        before=c.contract(p)
        with patch.object(p,'execute',lambda:None):self.assertEqual(before,c.contract(p))
        with patch.object(p,'DOCS',p.DOCS|{'new-document.md'}):self.assertNotEqual(before,c.contract(p))
        with patch.object(p,'SHA',lambda value:'changed'):self.assertNotEqual(before,c.contract(p))

    def test_actual_key_keys_tree_scripts_directory_runtime(self):
        before=c.key(p,self.folder,['a'],self.runtime)
        for changed in (c.key(p,self.folder,['b'],self.runtime),
                        c.key(p,self.folder/'other',['a'],self.runtime),
                        c.key(p,self.folder,['a'],dict(self.runtime,native='changed'))):
            self.assertNotEqual(before,changed)


def run():
    suite=unittest.defaultTestLoader.loadTestsFromTestCase(Checks)
    result=unittest.TextTestRunner(verbosity=2).run(suite)
    p.require(result.wasSuccessful(),'Historical cache regressions failed')
    return dict(passed=True,test_methods=result.testsRun,coverage_credit=0)


if __name__=='__main__':
    result=run()
    expected=json.loads((HERE/'proof.json').read_bytes())
    p.require(result==expected['regressions'],'History85 regression proof differs')
    print(json.dumps(result))
