"""Owned corrupted-input trials against the original, unchanged real verifier20."""
import json,subprocess,sys,time,uuid
from pathlib import Path
import dominance,runner
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[2]

def run():
 runner.require_assertions();old=runner.legacy();archive=old.materialize();storage=ROOT/'.local'/('dag-negative-'+uuid.uuid4().hex);storage.mkdir(parents=True)
 script=dominance.SCRIPT(20);rows=[]
 def execute(label,expected,markers=()):
  p=subprocess.run([sys.executable,script],cwd=archive,capture_output=True,text=True,errors='replace',timeout=240)
  text=p.stdout+p.stderr;(storage/(label+'.log')).write_text(text,encoding='utf8')
  if expected:
   if p.returncode:raise ValueError('Positive control failed '+label+': '+text[-1000:])
  elif not p.returncode or not any(m in text for m in markers):raise ValueError('Bad rejection '+label+': '+text[-1500:])
  rows.append({'case':label,'exit_code':p.returncode,'expected_success':expected,'matched_expected_diagnostic':True})
 def mutate(label,rel,change,markers):
  p=(archive/rel).resolve()
  if not p.is_relative_to(archive.resolve()):raise ValueError('Mutation escaped owned archive')
  before=p.read_bytes();after=change(before)
  if before==after:raise ValueError('No mutation applied '+label)
  try:p.write_bytes(after);execute(label,False,markers)
  finally:p.write_bytes(before)
  if p.read_bytes()!=before:raise ValueError('Restore failed '+label)
 def json_change(raw,change):
  q=json.loads(raw);change(q);return(json.dumps(q,indent=2)+'\n').encode()
 setup=subprocess.run([sys.executable,'tools/recovery.py','setup','--skip-venv'],cwd=archive,capture_output=True,text=True,errors='replace',timeout=180)
 (storage/'setup.log').write_text(setup.stdout+setup.stderr,encoding='utf8')
 if setup.returncode:raise ValueError('Owned mutation archive setup failed')
 execute('positive_before',True)
 mutate('changed_source_literal','decomp/recovered/pascal-topology-storage/C3TopologyStorage.pas',lambda b:b.replace(b'Version:=1;',b'Version:=2;'),['non_address_bytes_differ'])
 mutate('changed_frozen_proof','decomp/experiments/save-replay-20/proof.json',lambda b:json_change(b,lambda q:q['functions'][0].update(native_sha256='0'*64)),['Fresh proof differs'])
 def wrong_layer(q):
  layer=next(x for x in q['pascal_layers']if x.get('module')=='save-replay-20-storage');layer['functions'][0]['link_proof']['native_sha256']='0'*64
 mutate('changed_installation','decomp/recovered/project.json',lambda b:json_change(b,wrong_layer),['Production whitelist differs'])
 mutate('changed_metadata','decomp/reference/delphi_metadata.json',lambda b:json_change(b,lambda q:q['classes'][0].update(size=q['classes'][0]['size']+4)),['input_hashes'])
 def wrong_index(q):
  row=next(r for r in q['ranges'].values()if r['chunks']);row['chunks'][0]['start']+=1
 mutate('changed_index','decomp/reference/native_ranges.json',lambda b:json_change(b,wrong_index),['input_hashes'])
 mutate('changed_checker','decomp/toolchain/c3/address_link.py',lambda b:b+b'\n# deliberately changed input\n',['input_hashes'])
 mutate('missing_input_hash','decomp/experiments/save-replay-20/inputs-sha256.json',lambda b:json_change(b,lambda q:q.pop(next(iter(q)))),['input_hashes'])
 mutate('changed_binary','decomp/game/cossacks.exe',lambda b:b[:4096]+bytes([b[4096]^1])+b[4097:],['Reference binary changed'])
 execute('positive_after',True)
 result={'schema':1,'cases':rows,'all_passed':True,'game_executed':False,'original_checker_unchanged':True,'mutations_restored':True}
 (ROOT/'.local/dag-integration-negatives.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2));return result
if __name__=='__main__':run()
