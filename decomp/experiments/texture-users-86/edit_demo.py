"""Caller subscription-policy edit -> complete EXE -> installed adapters."""
from pathlib import Path
import argparse,copy,importlib,json,shutil,sys
if sys.flags.optimize:raise RuntimeError('Texture86 requires enabled assertions')
import build,fixture
ROOT=build.ROOT;D=build.D;EXP=build.EXP;ENC=build.ENC
previous=build.load('_texture86_cache58',D/'experiments/script-api-58/edit_demo.py')
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
from address_link import load_pe,image_bytes

def run(cache=None):
 backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
 with services.store().lock('workspace','canonical-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered'
  shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
  a=project/'build/texture86-baseline.exe';b=project/'build/texture86-edited.exe'
  baseline=backend.build_project(project,nasm,output=a);assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
  source=project/'pascal-save-extensions/C3ArchiveLookup.pas';original=source.read_bytes()
  try:
   old=b'and Registered then Current.';new=b'and Notify then Current.'
   assert original.count(old)==2;source.write_bytes(original.replace(old,new))
   edited=backend.build_project(project,nasm,output=b,allow_changes=True)
   before,after=load_pe(a.read_bytes()),load_pe(b.read_bytes())
   assert image_bytes(before,0x4f051c,9)==image_bytes(after,0x4f051c,9)
   assert image_bytes(before,0x4f0528,9)==image_bytes(after,0x4f0528,9)
   aa,bb=a.read_bytes(),b.read_bytes();positions=[i for i,(x,y)in enumerate(zip(aa,bb))if x!=y]
   assert len(aa)==len(bb)==manifest['original_size'] and len(positions)==2
   vas=[before.OPTIONAL_HEADER.ImageBase+before.get_rva_from_offset(i)for i in positions]
   assert all(0x4ef2c0<=va<0x4ef2c0+107 for va in vas)
   cfg=build.settings(manifest)
   for key in ['compiler','library_directory']:cfg[key]=str((project/manifest['pascal'][key]).resolve())
   for key in ['libraries','compiler_support']:
    for row,oldrow in zip(cfg.get(key,[]),manifest['pascal'].get(key,[])):row['path']=str((project/oldrow['path']).resolve())
   # Execution uses the actual caller and both new adapters from each full EXE.
   source.write_bytes(original)
   cpu=fixture.run(ROOT,project,cfg,[(a,'0'),(b,'1')])
   return dict(schema=1,module='texture-users86-full-EXE-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],
     baseline_size=a.stat().st_size,edited_size=b.stat().st_size,changed_bytes=2,changed_vas=vas,
     edit='Existing caller gates both subscriptions by Notify instead of Registered; new adapters remain byte-exact',mapped_CPU=cpu,
     game_executed=False,entry_executed=False)
  finally:
   source.write_bytes(original)
   extra=project/build.UNIT/'TextureUsersOwnedChecks86.dpr'
   if extra.exists():extra.unlink()

def main():
 p=argparse.ArgumentParser();p.add_argument('--cache',type=Path);p.add_argument('--freeze',action='store_true');p.add_argument('--draft',action='store_true');a=p.parse_args();report=run(a.cache);target=EXP/'edit-demo.json'
 if a.freeze:assert not target.exists();target.write_bytes(ENC(report))
 elif a.draft:
  folder=ROOT/'.local/micro86';folder.mkdir(exist_ok=True);(folder/'edit-draft.json').write_bytes(ENC(report))
 else:assert json.loads(target.read_bytes())==report
 print(json.dumps(dict(passed=True,baseline_sha256=report['baseline_sha256'],edited_sha256=report['edited_sha256'],CPU=report['mapped_CPU']['results'])),flush=True)
if __name__=='__main__':main()
