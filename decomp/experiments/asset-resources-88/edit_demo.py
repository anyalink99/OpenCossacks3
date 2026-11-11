"""Pascal channel-mask edit -> complete EXE -> actual closed DXT call graph."""
from pathlib import Path
import argparse,copy,importlib,json,shutil,sys
if sys.flags.optimize:raise RuntimeError('Assets88 requires enabled assertions')
import build,fixture,geometry_fixture,pfx_fixture
ROOT=build.ROOT;D=build.D;EXP=build.EXP;ENC=build.ENC
previous=build.load('_assets88_cache58',D/'experiments/script-api-58/edit_demo.py')
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
from address_link import load_pe
def run(cache=None,pilot=False):
 backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
 with services.store().lock('workspace','canonical-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered'
  shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
  a=project/'build/assets88-baseline.exe';b=project/'build/assets88-edited.exe'
  baseline=backend.build_project(project,nasm,output=a);assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
  source=project/build.UNIT/'DXTC88.pas';original=source.read_bytes()
  try:
   old=b'r:=col and $1F;';new=b'r:=col and $0F;';assert original.count(old)==1
   source.write_bytes(original.replace(old,new));edited=backend.build_project(project,nasm,output=b,allow_changes=True)
   aa,bb=a.read_bytes(),b.read_bytes();positions=[i for i,(x,y)in enumerate(zip(aa,bb))if x!=y]
   assert len(aa)==len(bb)==manifest['original_size']and len(positions)==1
   before=load_pe(aa);vas=[before.OPTIONAL_HEADER.ImageBase+before.get_rva_from_offset(i)for i in positions]
   assert vas==[0x88d9f4]and aa[positions[0]]==31 and bb[positions[0]]==15
   report=dict(schema=1,module='asset-resources88-full-EXE-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],
    baseline_size=len(aa),edited_size=len(bb),changed_bytes=1,changed_vas=vas,
    edit='DXTC DecodeColor565 low five-bit component mask31->15; all three decoders consume the edited source helper',game_executed=False,entry_executed=False)
   source.write_bytes(original)
   if pilot:
    folder=ROOT/'.local/assets88/pilot';folder.mkdir(parents=True,exist_ok=True);assert not folder.is_symlink()
    shutil.copyfile(a,folder/'baseline.exe');shutil.copyfile(b,folder/'edited.exe')
    from verify import sources
    pair=dict(report,source_inputs=sources(),behavior_executed=False,pilot_only=True)
    (folder/'pair.json').write_bytes(ENC(pair));return pair
   cfg=build.settings(manifest)
   for key in ['compiler','library_directory']:cfg[key]=str((project/manifest['pascal'][key]).resolve())
   for key in ['libraries','compiler_support']:
    for row,oldrow in zip(cfg.get(key,[]),manifest['pascal'].get(key,[])):row['path']=str((project/oldrow['path']).resolve())
   cpu=fixture.run(project,cfg,[(a,'0'),(b,'1')]);assert [q['word_witness']for q in cpu['results']]==[31,15]
   report['mapped_CPU']=cpu
   report['geometry_CPU']=geometry_fixture.run(project,cfg,[(a,'0'),(b,'1')])
   report['pfx_CPU']=pfx_fixture.run(project,cfg,[(a,'0'),(b,'1')])
   return report
  finally:source.write_bytes(original)
def main():
 p=argparse.ArgumentParser();p.add_argument('--cache',type=Path);p.add_argument('--freeze',action='store_true');p.add_argument('--draft',action='store_true');p.add_argument('--pilot',action='store_true');a=p.parse_args()
 assert not a.pilot or(a.draft and not a.freeze)
 report=run(a.cache,a.pilot);target=EXP/'edit-demo.json'
 if a.freeze:assert not target.exists();target.write_bytes(ENC(report))
 elif a.draft:
  folder=ROOT/'.local/assets88';folder.mkdir(exist_ok=True);(folder/'edit-draft.json').write_bytes(ENC(report))
 else:assert json.loads(target.read_bytes())==report
 print(json.dumps(dict(passed=True,baseline_sha256=report['baseline_sha256'],edited_sha256=report['edited_sha256'],pilot_only=a.pilot,CPU=report.get('mapped_CPU'))),flush=True)
if __name__=='__main__':main()
