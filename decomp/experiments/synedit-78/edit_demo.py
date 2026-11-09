"""Real tab-policy Pascal edit -> complete EXE -> owned CPU checks."""
from pathlib import Path
import argparse,importlib,importlib.util,json,shutil,sys
if sys.flags.optimize:raise RuntimeError('SynEdit78 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build,fixture
s=importlib.util.spec_from_file_location('_syn78_cache58',D/'experiments/script-api-58/edit_demo.py');previous=importlib.util.module_from_spec(s);s.loader.exec_module(previous)
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
from address_link import load_pe
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run(cache=None):
 backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
 with services.store().lock('workspace','canonical-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered'
  shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe';a=project/'build/syn78-baseline.exe';b=project/'build/syn78-edited.exe'
  baseline=backend.build_project(project,nasm,output=a);assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
  path=project/build.UNIT/'upstream/SynEditMiscProcs.pas';original=path.read_bytes()
  try:
   old=b'  nW := 2;';new=b'  nW := 4;';assert original.count(old)==1
   path.write_bytes(original.replace(old,new));edited=backend.build_project(project,nasm,output=b,allow_changes=True)
   before,after=a.read_bytes(),b.read_bytes();positions=[i for i,(x,y)in enumerate(zip(before,after))if x!=y]
   assert len(before)==len(after)==manifest['original_size']and len(positions)==1
   pe=load_pe(before);vas=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in positions];assert all(0x8a30b4<=x<0x8a30b4+25 for x in vas)
   layer=next(q for q in manifest['pascal_layers']if q.get('module')==build.MODULE)
   cpu=fixture.run(project,layer,build.base.carrier_compile.compile_carrier,a,b)
   return dict(schema=1,module='synedit78-full-EXE-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(after),changed_bytes=1,changed_vas=vas,mapped_CPU=cpu,entry_executed=False,game_executed=False,
               scope='Actual Pascal IsPowerOfTwo initial candidate2->4 removes width2 from the fast-tab policy; one fullEXE byte changes. Eight pure installed APIs execute on owned buffers/strings in both images. Interactive editor windows, lifetime and exception paths remain untested.')
  finally:path.write_bytes(original)
def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--freeze',action='store_true');p.add_argument('--cache',type=Path);a=p.parse_args();report=run(a.cache);path=EXP/'edit-demo.json'
 if a.freeze:assert not path.exists();path.write_bytes(ENC(report))
 elif a.draft:(ROOT/'.local/synedit78-edit-draft.json').write_bytes(ENC(report))
 else:assert json.loads(path.read_bytes())==report
 print(ENC(report).decode(),flush=True)
if __name__=='__main__':main()
