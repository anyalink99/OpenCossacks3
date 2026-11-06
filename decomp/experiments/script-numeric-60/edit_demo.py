"""Actual group direction-policy edit -> complete EXE -> owned CPU behavior."""
import sys,json,shutil,argparse,importlib,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Numeric60 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 sp=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
build=module('_numeric60_edit_build',EXP/'build.py');fixture=module('_numeric60_edit_fixture',EXP/'fixture.py')
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
previous=module('_numeric60_cache_location',D/'experiments/script-api-58/edit_demo.py')
def run(cache=None):
 backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
 with services.store().lock('workspace','numeric60-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/numeric60-edit');workspace.prepare();project=workspace.root/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  m=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe';baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe');assert baseline['whole_file_byte_exact']and baseline['sha256']==m['original_sha256']
  source=project/build.UNIT/'GroupGeometry.pas';text=source.read_text();start=text.index('function TopLeft',text.index('implementation'));stop=text.index('\nend;',start);block=text[start:stop];assert block.count('DirectionCount>0')==1
  source.write_text(text[:start]+block.replace('DirectionCount>0','DirectionCount>=0')+text[stop:])
  edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True);a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y];assert len(a)==len(b)==m['original_size']and len(changes)==1
  import pefile
  pe=pefile.PE(data=a,fast_load=True);addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in changes];assert 0x7be1c0<=addresses[0]<0x7be1c0+232
  assert a[changes[0]]==0x7e and b[changes[0]]==0x7c
  layer=next(q for q in m['pascal_layers']if q.get('module')=='script-numeric-60');cpu,_=fixture.run(project,layer,build.carrier_compile.compile_carrier,build.SPEC,build.API,build.KERNELS,edited=True)
  return dict(schema=1,module='script-numeric-60-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(b),changed_bytes=1,changed_vas=addresses,before=[a[i]for i in changes],after=[b[i]for i in changes],edited_CPU_checks=cpu['checks'],API_bodies_exercised=88,geometry_bodies_exercised=6,game_executed=False,scope='Installed TopLeft chooses the primary direction also when DirectionCount=0. One complete-EXE JLE becomes JL. Revised CPU expectations sweep all six geometry kernels and all88 actual numeric APIs. Native services/math are explicit uninstalled models; no natural game frame, VM, renderer or native object lifetime.')
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();proof=run(a.cache);encoded=(json.dumps(proof,indent=2,sort_keys=True)+'\n').encode();path=EXP/'edit-demo.json'
 if a.freeze:assert not path.exists();path.write_bytes(encoded)
 else:assert json.loads(path.read_bytes())==proof
 print(encoded.decode(),flush=True)
if __name__=='__main__':main()
