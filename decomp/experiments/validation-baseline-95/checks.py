"""Routing, freshness and real authenticated-cache rejection regressions."""
import copy,json,tempfile,unittest
from pathlib import Path
import runner as v
b=v.load('_baseline95_checked_builder',Path(__file__).with_name('baseline.py'))

class Checks(unittest.TestCase):
 def setUp(self):
  self.calls=[]
  def command(*args):self.calls.append(args);return dict(exit_code=0)
  self.command=command;self.cache=v.ROOT/'.local/test95';self.router=v.CurrentBaseline(command,self.cache,'n'*32);self.argv=[v.sys.executable,'decomp/decomp.py','mixed','build','--project','recovered'];self.log=v.ROOT/'.local/policy80/baseline.log'
 def test_only_current_baseline_is_replaced(self):
  result=self.router(self.argv,v.ROOT,self.log);self.assertEqual(result,dict(exit_code=0));args,root,log=self.calls[0];self.assertEqual(args[:2],[v.sys.executable,v.BASELINE]);self.assertIn(str(self.cache.resolve()),args);self.assertEqual(args[-2:],['--nonce','n'*32]);self.assertEqual(root,v.ROOT);self.assertEqual(log,self.log)
 def test_every_verifier_and_history_command_is_forwarded(self):
  for args in [[v.sys.executable,'decomp/experiments/old/verify.py'],[v.sys.executable,'tools/recovery.py','ledger','--check'],[v.sys.executable,'tools/recovery_validate.py','execute']]:
   self.router(args,v.ROOT/'other',self.log);self.assertEqual(self.calls[-1],(args,v.ROOT/'other',self.log))
  self.assertEqual(self.router.calls,0)
 def test_duplicate_baseline_fails_closed(self):
  self.router(self.argv,v.ROOT,self.log)
  with self.assertRaises(ValueError):self.router(self.argv,v.ROOT,self.log)
  self.assertEqual(len(self.calls),1)
 def test_unknown_args_scope_and_log_fail_closed(self):
  for args,root,log in [(self.argv+['--allow-changes'],v.ROOT,self.log),(self.argv,v.ROOT/'other',self.log),(self.argv,v.ROOT,self.log.with_name('different.log'))]:
   with self.assertRaises(ValueError):self.router(args,root,log)
  self.assertEqual(self.calls,[])
 def test_route_restores_command_on_success(self):
  before=v.p.command
  with v.route(self.cache):self.assertIsNot(v.p.command,before)
  self.assertIs(v.p.command,before);self.assertFalse(v.active)
 def test_route_restores_command_after_exception(self):
  before=v.p.command
  with self.assertRaises(RuntimeError):
   with v.route(self.cache):raise RuntimeError('failed build')
  self.assertIs(v.p.command,before);self.assertFalse(v.active)
 def test_nested_routes_are_rejected(self):
  with v.route(self.cache):
   with self.assertRaises(ValueError):
    with v.route(self.cache):pass
 def test_stale_or_partial_evidence_is_rejected(self):
  good=dict(route='canonical-cache95',request_nonce='new',whole_file_byte_exact=True,sha256='f'*64);v.check_evidence(good,'new','f'*64)
  for key,value in [('route','legacy'),('request_nonce','old'),('whole_file_byte_exact',False),('sha256','wrong')]:
   with self.assertRaises(ValueError):v.check_evidence(dict(good,**{key:value}),'new','f'*64)
 def test_full_output_must_match_actual_bytes(self):
  data=b'complete bytes';m=dict(original_sha256=b.SHA(data),original_size=len(data));out=v.ROOT/'build/test.exe';good=dict(whole_file_byte_exact=True,source_edits_allowed=False,sha256=m['original_sha256'],size=len(data),output=str(out));b.verify_output(good,data,m,out)
  for key,value in [('whole_file_byte_exact',False),('source_edits_allowed',True),('sha256','wrong'),('size',1),('output',str(out.with_name('other.exe')))]:
   with self.assertRaises(ValueError):b.verify_output(dict(good,**{key:value}),data,m,out)
  with self.assertRaises(ValueError):b.verify_output(good,data+b'x',m,out)
 def test_real_store_rejects_poison_and_wrong_key(self):
  with tempfile.TemporaryDirectory(prefix='baseline95-store-')as folder:
   store=b.services.Store(Path(folder)/'cache');calls=[];inputs=dict(source='original',compiler='pinned')
   def producer():calls.append(1);return dict(exit_code=0),{'image.bin':b'owned artifact'}
   self.assertFalse(store.get('route95',inputs,producer)[2]);self.assertTrue(store.get('route95',inputs,producer)[2]);self.assertEqual(len(calls),1)
   key=store.key('route95',inputs);entry=store.root/'entries/route95'/key;(entry/'image.bin').write_bytes(b'poison')
   self.assertFalse(store.get('route95',inputs,producer)[2]);self.assertEqual(len(calls),2)
   self.assertIsNone(store.read(entry,'route95',key,dict(inputs,source='changed')))
   receipt=json.loads((entry/'receipt.json').read_bytes());receipt['mac']='0'*64;(entry/'receipt.json').write_bytes(b.ENC(receipt));self.assertIsNone(store.read(entry,'route95',key,inputs))
 def test_source_scope_and_raw_inventory(self):
  with tempfile.TemporaryDirectory(prefix='baseline95-inputs-')as folder:
   root=Path(folder);source=root/'source';source.mkdir();(source/'unit.pas').write_bytes(b'old')
   before=b.services.inputs.files(source);(source/'unit.pas').write_bytes(b'new')
   self.assertNotEqual(before,b.services.inputs.files(source))
   (source/'build').mkdir();(source/'build/generated.exe').write_bytes(b'ignored output')
   self.assertEqual(list(b.services.inputs.files(source)),['unit.pas'])
   with self.assertRaises(ValueError):b.build(source,root/'cache')
   self.assertFalse((root/'cache').exists())
 def test_failed_producer_is_not_cached(self):
  with tempfile.TemporaryDirectory(prefix='baseline95-failure-')as folder:
   store=b.services.Store(Path(folder)/'cache');inputs={'test':'failure'}
   def failed():raise ValueError('compiler failed')
   with self.assertRaises(ValueError):store.get('route95',inputs,failed)
   key=store.key('route95',inputs);self.assertIsNone(store.read(store.root/'entries/route95'/key,'route95',key,inputs))

def run():
 suite=unittest.defaultTestLoader.loadTestsFromTestCase(Checks);result=unittest.TextTestRunner(verbosity=2).run(suite)
 if not result.wasSuccessful():raise ValueError('Baseline95 regressions failed')
 return dict(methods=result.testsRun,passed=True)
if __name__=='__main__':print(json.dumps(run()))
