"""Real index policy edit -> complete EXE -> owned CPU string/lifetime checks."""
import sys,json,shutil,argparse,importlib,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Values61 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 sp=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
build=module('_values61_edit_build',EXP/'build.py');fixture=module('_values61_edit_fixture',EXP/'fixture.py');previous=module('_values61_cache_location',D/'experiments/script-api-58/edit_demo.py')
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
def run(cache=None,workspace_name='values61-edit'):
 assert workspace_name in {'values61-edit','values61-mapped-edit'}
 backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
 with services.store().lock('workspace',workspace_name):
  workspace=engine.Workspace(services.store().root/'workspaces'/workspace_name);workspace.prepare();project=workspace.root/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  m=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe';baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe');assert baseline['whole_file_byte_exact']and baseline['sha256']==m['original_sha256']
  source=project/build.UNIT/'ScriptEnvironment.pas';text=source.read_text();start=text.index('function GetLightPatternID(',text.index('implementation'));stop=text.index('\nend;',start);block=text[start:stop];assert block.count('(Input0<0)')==1;source.write_text(text[:start]+block.replace('(Input0<0)','(Input0<=0)')+text[stop:])
  edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True);a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y];assert len(a)==len(b)==m['original_size']and len(changes)==1
  import pefile
  pe=pefile.PE(data=a,fast_load=True);addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in changes];assert 0x603acc<=addresses[0]<0x603acc+101 and a[changes[0]]==0x7c and b[changes[0]]==0x7e
  layer=next(q for q in m['pascal_layers']if q.get('module')=='script-values-61');cpu,_=fixture.run(project,layer,build.carrier_compile.compile_carrier,build.SPEC,build.API,edited=True)
  return dict(schema=1,module='script-values-61-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(b),changed_bytes=1,changed_vas=addresses,before=[a[i]for i in changes],after=[b[i]for i in changes],edited_CPU=cpu,game_executed=False,scope='GetLightPatternID rejects index0 as well as negative indices. Actual Pascal edit changes one full-EXE JL to JLE. Owned CPU checks updated string-return policy and unchanged managed cleanup behavior/layouts. Explicit uninstalled native service models; no game entry, VM, natural frame, renderer or native object allocation/lifetime.')
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();proof=run(a.cache);encoded=(json.dumps(proof,indent=2,sort_keys=True)+'\n').encode();path=EXP/'edit-demo.json'
 if a.freeze:assert not path.exists();path.write_bytes(encoded)
 else:assert json.loads(path.read_bytes())==proof
 print(encoded.decode(),flush=True)
if __name__=='__main__':main()
