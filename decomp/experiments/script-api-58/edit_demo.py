"""Real registration-status edit -> complete EXE -> revised independent CPU trace."""
import argparse,importlib,json,shutil,subprocess,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Script58 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
def cache_location(explicit=None):
 if explicit:return Path(explicit)
 owners=[ROOT]
 common=Path(subprocess.check_output(['git','rev-parse','--git-common-dir'],cwd=ROOT,text=True).strip())
 if not common.is_absolute():common=ROOT/common
 common=common.resolve()
 # Isolated verifier archives use a local Git object alternate. Resolve only
 # its owning repository config; no environment mutation or checker adapter.
 objects=[common/'objects'];alternates=common/'objects/info/alternates'
 if alternates.exists():
  for line in alternates.read_text().splitlines():
   path=Path(line)
   if not path.is_absolute():path=common/'objects'/path
   objects.append(path.resolve())
 original=json.loads((D/'recovered/project.json').read_bytes())['original_sha256']
 for path in objects:
  owner=path.parent.parent;manifest=owner/'decomp/recovered/project.json'
  if path.name=='objects'and(owner/'tools/recovery.py').is_file()and manifest.is_file()and json.loads(manifest.read_bytes())['original_sha256']==original:
   owners.append(owner)
 for owner in owners:
  config=owner/'.local/recovery-config.json';settings=json.loads(config.read_bytes())if config.exists()else{}
  if settings.get('validation_cache'):return Path(settings['validation_cache'])
 return ROOT/'.local/validation-cache'

def run(cache=None):
 backend.configure(cache_location(cache))
 services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
 with services.store().lock('workspace','script58-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/script58-edit');workspace.prepare();project=workspace.root/'recovered'
  shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  m=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
  baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe');assert baseline['whole_file_byte_exact']and baseline['sha256']==m['original_sha256']
  source=project/'pascal-script-api/C3ScriptWorld.pas';text=source.read_text();start=text.index('function RegisterEnvironment',text.index('implementation'));stop=text.index('\nend;',start);block=text[start:stop];assert block.count('Result:=True;')==1
  source.write_text(text[:start]+block.replace('Result:=True;','Result:=False;')+text[stop:],newline='\n')
  edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
  a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
  assert len(a)==len(b)==m['original_size']and len(changes)==2
  import pefile
  pe=pefile.PE(data=a,fast_load=True);addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in changes]
  assert all(0x601140<=v<0x601140+1539 for v in addresses)
  sys.path.insert(0,str(D/'toolchain/c3'));from address_link import decode
  va=0x601140;offset=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)
  old=list(decode(a[offset:offset+1539],va));new=list(decode(b[offset:offset+1539],va));pairs=[(x,y)for x,y in zip(old,new)if x.bytes!=y.bytes]
  assert len(pairs)==1 and pairs[0][0].mnemonic=='mov'and pairs[0][0].op_str=='al, 1'and pairs[0][1].mnemonic=='xor'and pairs[0][1].op_str=='eax, eax'
  fixture=project/'pascal-script-api/ScriptChecks.dpr';text=fixture.read_text();assert text.count('EditedEnvironmentReturn=False;')==1;fixture.write_text(text.replace('EditedEnvironmentReturn=False;','EditedEnvironmentReturn=True;'),newline='\n')
  layer=next(q for q in m['pascal_layers']if q.get('module')=='script-api-58');cfg=dict(layer,entry_point='ScriptChecks.dpr',output_image='ScriptChecks.exe');backend.compile_pascal(project,cfg)
  result=subprocess.run([str(project/'pascal-script-api/build/ScriptChecks.exe')],capture_output=True,text=True,timeout=60);assert result.returncode==0 and result.stdout.strip()=='checks 39017',result.stdout+result.stderr
  proof=dict(schema=1,module='script-api-58-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(b),changed_bytes=2,changed_vas=addresses,before=[a[i]for i in changes],after=[b[i]for i in changes],edited_CPU_checks=39017,game_executed=False,scope='Installed RegisterEnvironment returns AL status0 instead of1 after registering the same90 declarations. Exactly two opcode bytes change in the complete EXE; all other bytes, callbacks, strings and instruction/address layout are preserved. Revised owned CPU expectations pass for every declaration/handler/order, chained registration and exception propagation. No compiler/VM or original handlers are executed.')
  (ROOT/'.local/edit58-receipt.json').write_text(json.dumps(proof,indent=2)+'\n',newline='\n');print(json.dumps(proof,indent=2),flush=True);return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();proof=run(a.cache);path=EXP/'edit-demo.json'
 if a.freeze:path.write_text(json.dumps(proof,indent=2,sort_keys=True)+'\n',newline='\n')
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
