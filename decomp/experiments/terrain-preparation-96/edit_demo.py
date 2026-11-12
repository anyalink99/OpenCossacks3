"""Edit a terrain list notification, build complete EXEs and execute actual bytes."""
from pathlib import Path
import argparse,importlib,json,shutil
import build
fixture=build.load('_terrain96_fixture',build.EXP/'fixture.py');previous=build.load('_terrain96_cache58',build.D/'experiments/script-api-58/edit_demo.py')
import sys
sys.path.insert(0,str(build.D/'toolchain/c3'))
import fixed_image_cached as backend
def run(cache=None,pilot=False):
 backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
 with services.store().lock('workspace','canonical-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered';shutil.copytree(build.D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'));manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe';a=project/'build/terrain96-baseline.exe';b=project/'build/terrain96-edited.exe'
  baseline=backend.build_project(project,nasm,output=a);assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
  source=project/build.UNIT/'TerrainPreparation96.pas';original=source.read_bytes()
  try:
   old=b'LayersA.Changed;';new=b'LayersB.Changed;'
   start=original.index(b'procedure TTerrainPreparation96.SetAllHeights(');stop=original.index(b'\nend;',start)+len(b'\nend;')
   body=original[start:stop];assert body.count(old)==1
   source.write_bytes(original[:start]+body.replace(old,new)+original[stop:]);edited=backend.build_project(project,nasm,output=b,allow_changes=True)
   aa,bb=a.read_bytes(),b.read_bytes();positions=[i for i,(x,y)in enumerate(zip(aa,bb))if x!=y];assert len(aa)==len(bb)==manifest['original_size']and len(positions)==1
   from address_link import load_pe
   pe=load_pe(aa);vas=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in positions];assert all(0x80c3fc<=v<0x80c46b for v in vas)
   report=dict(schema=1,module=build.MODULE,functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],baseline_size=len(aa),edited_size=len(bb),changed_bytes=len(positions),changed_vas=vas,edit='SetAllHeights notifies listB in place of listA; height values and iteration unchanged',game_executed=False,entry_executed=False)
   source.write_bytes(original);cfg=build.settings(manifest)
   for key in ['compiler','library_directory']:cfg[key]=str((project/manifest['pascal'][key]).resolve())
   for key in ['libraries','compiler_support']:
    for row,oldrow in zip(cfg.get(key,[]),manifest['pascal'].get(key,[])):row['path']=str((project/oldrow['path']).resolve())
   if pilot:
    folder=build.ROOT/'.local/terrain96/pilot';folder.mkdir(parents=True,exist_ok=True);assert not folder.is_symlink();shutil.copyfile(a,folder/'baseline.exe');shutil.copyfile(b,folder/'edited.exe');report.update(pilot_only=True,behavior_executed=False);(folder/'pair.json').write_bytes(build.ENC(report));return report
   report['mapped_CPU']=fixture.run(project,cfg,[(a,'0'),(b,'1')]);return report
  finally:source.write_bytes(original)
def main():
 p=argparse.ArgumentParser();p.add_argument('--cache',type=Path);p.add_argument('--pilot',action='store_true');p.add_argument('--draft',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args();assert not a.pilot or a.draft and not a.freeze;report=run(a.cache,a.pilot)
 if a.freeze:assert not(build.EXP/'edit-demo.json').exists();(build.EXP/'edit-demo.json').write_bytes(build.ENC(report))
 elif a.draft:
  folder=build.ROOT/'.local/terrain96';folder.mkdir(exist_ok=True);(folder/'edit-draft.json').write_bytes(build.ENC(report))
 else:assert json.loads((build.EXP/'edit-demo.json').read_bytes())==report
 print(json.dumps(report),flush=True)
if __name__=='__main__':main()
