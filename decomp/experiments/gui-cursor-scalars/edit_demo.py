"""Nondecreasing cursor-index policy through full EXEs and real-source CPU checks."""
import argparse,importlib,json,shutil
from pathlib import Path
import build,fixture
ROOT,D,EXP,ENC=build.ROOT,build.D,build.EXP,build.ENC
previous=build.load('_cursor_edit_cache',D/'experiments/script-api-58/edit_demo.py')
import fixed_image_cached as backend
from address_link import load_pe

def run(cache=None,baseline_only=False):
 current=json.loads((D/'recovered/project.json').read_bytes())
 assert any(q.get('module')==build.MODULE for q in current['pascal_layers']),'Candidate layer must be installed in an owned development checkout first'
 backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
 with services.store().lock('workspace','canonical-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered'
  shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
  a=project/'build/cursor-baseline.exe';b=project/'build/cursor-edited.exe'
  baseline=backend.build_project(project,nasm,output=a)
  assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
  if baseline_only:return baseline
  source=project/build.UNIT/'CursorScalars.pas';original=source.read_bytes();cfg=build.settings(manifest)
  try:
   baseline_cpu=fixture.run(project,cfg)
   baseline_runtime=fixture.run_runtime(project,cfg)
   old=b'if Value<>CursorIndex then';new=b'if Value>=CursorIndex then'
   assert original.count(old)==1;source.write_bytes(original.replace(old,new))
   edited=backend.build_project(project,nasm,output=b,allow_changes=True)
   aa,bb=a.read_bytes(),b.read_bytes();positions=[i for i,(x,y)in enumerate(zip(aa,bb))if x!=y]
   assert len(aa)==len(bb)==manifest['original_size']and len(positions)==1
   pe=load_pe(aa);vas=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in positions]
   assert vas==[0x5a6b66]and[(aa[i],bb[i])for i in positions]==[(0x74,0x7c)]
   edited_cpu=fixture.run(project,cfg,edited=True)
   edited_runtime=fixture.run_runtime(project,cfg,edited=True)
   return dict(schema=1,module=build.MODULE,functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],baseline_size=len(aa),edited_size=len(bb),changed_bytes=1,changed_vas=vas,edit='Allow nondecreasing cursor indices, refreshing also on equality; reject smaller indices',baseline_source_CPU=baseline_cpu,edited_source_CPU=edited_cpu,baseline_runtime_CPU=baseline_runtime,edited_runtime_CPU=edited_runtime,full_image_executed=False,game_executed=False)
  finally:source.write_bytes(original)

def main():
 p=argparse.ArgumentParser();p.add_argument('--cache',type=Path);p.add_argument('--draft',action='store_true');p.add_argument('--freeze',action='store_true');p.add_argument('--baseline-only',action='store_true');a=p.parse_args()
 report=run(a.cache,a.baseline_only);target=EXP/'edit-demo.json'
 if a.baseline_only:print(json.dumps(dict(passed=True,whole_file_byte_exact=report['whole_file_byte_exact'],sha256=report['sha256'])),flush=True);return
 if a.freeze:assert not target.exists();target.write_bytes(ENC(report))
 elif a.draft:
  folder=ROOT/'.local/gui-cursor-scalars';folder.mkdir(exist_ok=True);(folder/'edit-draft.json').write_bytes(ENC(report))
 else:assert json.loads(target.read_bytes())==report
 print(json.dumps(dict(passed=True,changed_bytes=report['changed_bytes'],baseline_CPU=report['baseline_source_CPU']['results'],edited_CPU=report['edited_source_CPU']['results'])),flush=True)
if __name__=='__main__':main()
