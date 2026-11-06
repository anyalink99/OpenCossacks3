"""Real actor reset edit -> complete EXE -> revised owned CPU fixtures."""
import argparse,importlib,json,shutil,subprocess,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assets55 requires enabled assertions')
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
 with services.store().lock('workspace','model-assets55-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/model-assets55-edit');workspace.prepare();project=workspace.root/'recovered'
  shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  m=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
  baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe');assert baseline['whole_file_byte_exact']and baseline['sha256']==m['original_sha256']
  source=project/'pascal-model-assets/C3ActorState.pas';text=source.read_text();needle='procedure TActor.SetAnimations(Value:TActorAnimations);begin FAnimations:=Value;FCurrentFrameBlend:=-1;end;';assert text.count(needle)==1
  source.write_text(text.replace(needle,needle.replace(':=-1;',':=-2;')),newline='\n')
  edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
  a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
  assert len(a)==len(b)==m['original_size']and len(changes)==1
  import pefile
  pe=pefile.PE(data=a,fast_load=True);addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in changes]
  assert addresses==[0x551b4c]and all((a[i],b[i])==(255,254)for i in changes)
  fixture=project/'pascal-model-assets/AssetChecks.dpr';text=fixture.read_text();assert text.count('EditedBlend=False;')==1;fixture.write_text(text.replace('EditedBlend=False;','EditedBlend=True;'),newline='\n')
  layer=next(q for q in m['pascal_layers']if q.get('module')=='model-assets-55');cfg=dict(layer,entry_point='AssetChecks.dpr',output_image='AssetChecks.exe');backend.compile_pascal(project,cfg)
  result=subprocess.run([str(project/'pascal-model-assets/build/AssetChecks.exe')],capture_output=True,text=True,timeout=60);assert result.returncode==0 and result.stdout.strip()=='checks 1948',result.stdout+result.stderr
  proof=dict(schema=1,module='model-assets-55-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(b),changed_bytes=1,changed_vas=addresses,before=255,after=254,edited_CPU_checks=1948,game_executed=False,scope='Actual installed SetAnimations resets the inactive blend sentinel to-2 instead of-1. Exactly one immediate byte changes in the complete EXE. Revised owned CPU fixtures observe-2 and preserve all other1948 checks. Native scene/material/skeleton services remain explicit CPU models; no natural asset, GPU rendering or engine lifetime claim.')
  (ROOT/'.local/edit55-receipt.json').write_text(json.dumps(proof,indent=2)+'\n',newline='\n');print(json.dumps(proof,indent=2),flush=True);return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();proof=run(a.cache);path=EXP/'edit-demo.json'
 if a.freeze:path.write_text(json.dumps(proof,indent=2,sort_keys=True)+'\n',newline='\n')
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
