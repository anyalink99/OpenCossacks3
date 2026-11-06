"""Actual missing-object fallback edit -> complete EXE -> revised owned CPU."""
import sys,argparse,json,shutil,importlib,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Script59 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build,fixture
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
# The unchanged repository helper resolves explicit/local/common-Git cache owners,
# including detached verifier archives; importing it runs no proof/build witness.
sp=importlib.util.spec_from_file_location('_script59_cache_location',D/'experiments/script-api-58/edit_demo.py');previous=importlib.util.module_from_spec(sp);sp.loader.exec_module(previous)

def run(cache=None):
 backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
 with services.store().lock('workspace','script59-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/script59-edit');workspace.prepare();project=workspace.root/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
  m=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe';baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe');assert baseline['whole_file_byte_exact']and baseline['sha256']==m['original_sha256']
  h=next(q for q in build.HANDLERS if q['name']=='GetGameObjectPickedByHandle');source=project/build.UNIT/(h['unit']+'.pas');text=source.read_text();start=text.index('function '+h['name'],text.index('implementation'));stop=text.index('\nend;',start);block=text[start:stop];assert block.count('Result:=False;')==1
  source.write_bytes((text[:start]+block.replace('Result:=False;','Result:=True;')+text[stop:]).encode())
  edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
  a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y];assert len(a)==len(b)==m['original_size']and len(changes)==2
  import pefile
  pe=pefile.PE(data=a,fast_load=True);addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in changes];assert all(h['va']<=va<h['va']+h['size']for va in addresses)
  from address_link import decode
  at=pe.get_offset_from_rva(h['va']-pe.OPTIONAL_HEADER.ImageBase);old=list(decode(a[at:at+h['size']],h['va']));new=list(decode(b[at:at+h['size']],h['va']));pairs=[(x,y)for x,y in zip(old,new)if x.bytes!=y.bytes]
  assert len(pairs)==1 and pairs[0][0].mnemonic=='xor'and pairs[0][0].op_str=='eax, eax'and pairs[0][1].mnemonic=='mov'and pairs[0][1].op_str=='al, 1'
  layer=next(q for q in m['pascal_layers']if q.get('module')=='script-gameplay-59');cpu,exe=fixture.run(project,layer,build.carrier_compile.compile_carrier,build.SPEC,edited=True);assert cpu['checks']==16306
  proof=dict(schema=1,module='script-gameplay-59-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(b),changed_bytes=2,changed_vas=addresses,before=[a[i]for i in changes],after=[b[i]for i in changes],edited_CPU_checks=cpu['checks'],game_executed=False,VM_executed=False,scope='Actual installed GetGameObjectPickedByHandle returns True rather than False for a missing object; positive-object field reads remain unchanged. Exactly two opcode bytes change in the complete EXE; all other bytes, instruction/address layout, registration strings and original native bindings remain unchanged. The revised owned CPU fixture, managed fields, virtual slot, byref forwarding and all registration traces pass; no original VM/engine helper is executed.')
  (ROOT/'.local/edit59-receipt.json').write_bytes((json.dumps(proof,indent=2)+'\n').encode());print(json.dumps(proof,indent=2),flush=True);return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);args=ap.parse_args();proof=run(args.cache);path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
