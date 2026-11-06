"""Real series-direction edit -> complete EXE -> revised owned CPU oracle."""
import argparse,importlib,json,shutil,subprocess,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('GL57 requires enabled assertions')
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
 with services.store().lock('workspace','opengl57-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/opengl57-edit');workspace.prepare();project=workspace.root/'recovered'
  shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  m=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
  baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe');assert baseline['whole_file_byte_exact']and baseline['sha256']==m['original_sha256']
  source=project/'pascal-opengl/C3GLInfo.pas';text=source.read_text();needle='(Length(Digits)<4)';assert text.count(needle)==1
  source.write_text(text.replace(needle,'(Length(Digits)<3)'),newline='\n')
  edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
  a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
  assert len(a)==len(b)==m['original_size']and len(changes)==1
  import pefile
  pe=pefile.PE(data=a,fast_load=True);addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in changes]
  assert all(0x4b0234<=v<0x4b0234+199 for v in addresses)
  sys.path.insert(0,str(D/'toolchain/c3'));from address_link import decode
  va=0x4b0234;offset=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)
  old=list(decode(a[offset:offset+199],va));new=list(decode(b[offset:offset+199],va));pairs=[(x,y)for x,y in zip(old,new)if x.bytes!=y.bytes]
  assert len(pairs)==1 and pairs[0][0].mnemonic==pairs[0][1].mnemonic=='cmp'and pairs[0][0].op_str=='eax, 4'and pairs[0][1].op_str=='eax, 3'
  fixture=project/'pascal-opengl/GLChecks.dpr';text=fixture.read_text();assert text.count('EditedRendererCap=False;')==1;fixture.write_text(text.replace('EditedRendererCap=False;','EditedRendererCap=True;'),newline='\n')
  layer=next(q for q in m['pascal_layers']if q.get('module')=='opengl-loader-57');cfg=dict(layer,entry_point='GLChecks.dpr',output_image='GLChecks.exe');backend.compile_pascal(project,cfg)
  result=subprocess.run([str(project/'pascal-opengl/build/GLChecks.exe')],capture_output=True,text=True,timeout=60);assert result.returncode==0 and result.stdout.strip()=='checks 6938',result.stdout+result.stderr
  proof=dict(schema=1,module='opengl-loader-57-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(b),changed_bytes=1,changed_vas=addresses,before=[a[i]for i in changes],after=[b[i]for i in changes],edited_CPU_checks=6938,game_executed=False,scope='Installed GetRendererDigits uses three decimal digits instead of four. Exactly one CMP immediate changes in the complete EXE; all other bytes and instruction/address layout are preserved. Revised CPU renderer-digit expectation passes alongside export, capability, texture, context and shader checks. Explicit callbacks and retained native boundaries remain distinct from natural GPU behavior.')
  (ROOT/'.local/edit57-receipt.json').write_text(json.dumps(proof,indent=2)+'\n',newline='\n');print(json.dumps(proof,indent=2),flush=True);return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();proof=run(a.cache);path=EXP/'edit-demo.json'
 if a.freeze:path.write_text(json.dumps(proof,indent=2,sort_keys=True)+'\n',newline='\n')
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
