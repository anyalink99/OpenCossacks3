"""Fresh full-EXE source-edit witness executing actual mapped function bytes."""
import sys,json,argparse,importlib,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Values61 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 sp=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
demo=module('_values61_mapped_demo',EXP/'edit_demo.py');mapped=module('_values61_mapped_fixture',EXP/'mapped_fixture.py')
from address_link import load_pe,image_bytes,sha,decode,relocation_types
from capstone.x86_const import X86_OP_MEM,X86_OP_IMM
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run(cache=None,freeze=False):
 workspace_name='values61-mapped-edit'
 result=demo.run(cache,workspace_name=workspace_name);path=EXP/'edit-demo.json'
 if path.exists():assert json.loads(path.read_bytes())==result
 else:
  assert freeze,'The original source-edit witness must exist';path.write_bytes(ENC(result))
 services=importlib.import_module('_c3_validation54.backend');store=services.store()
 with store.lock('workspace',workspace_name):
  project=store.root/'workspaces'/workspace_name/'recovered';a=project/'build/baseline.exe';b=project/'build/edited.exe';ab=a.read_bytes();bb=b.read_bytes();assert sha(ab)==result['baseline_sha256']and sha(bb)==result['edited_sha256']
  va=0x603acc;size=101;ap,bp=load_pe(ab),load_pe(bb);native,*_=demo.build.p.inputs();raw=image_bytes(ap,va,size);edited=image_bytes(bp,va,size);assert raw==image_bytes(native,va,size);assert sum(x!=y for x,y in zip(raw,edited))==1
  allowed={0x705944,0x425ddc,0x7e9e34,0x405454,0x405400}
  calls={int(z.op_str,0)for z in decode(raw,va)if z.mnemonic=='call'};assert calls==allowed
  for pe,code in[(ap,raw),(bp,edited)]:
   assert not any(va<=address<va+size for address in relocation_types(pe))
   for ins in decode(code,va):
    for op in ins.operands:
     if op.type==X86_OP_MEM:assert not op.mem.segment and(op.mem.base or op.mem.index),'Selected body needs an absolute-memory rebase'
     if op.type==X86_OP_IMM and ins.mnemonic not in['call','ret']and not ins.mnemonic.startswith('j'):assert op.imm<0x400000,'Selected body contains an absolute address immediate'
  h=next(h for h in demo.build.API if h['va']==va);demo.build.bounded(ap,va,va+size,h,0);demo.build.bounded(bp,va,va+size,h,0)
  layer=next(q for q in json.loads((project/'project.json').read_bytes())['pascal_layers']if q.get('module')=='script-values-61')
  cpu=mapped.run(project,layer,demo.build.carrier_compile.compile_carrier,a,b)
  assert sha(a.read_bytes())==result['baseline_sha256']and sha(b.read_bytes())==result['edited_sha256']
  return dict(schema=1,module='script-values-61-mapped-full-EXE-edit',functions=[],baseline_sha256=result['baseline_sha256'],edited_sha256=result['edited_sha256'],selected_native_sha256=sha(raw),selected_edited_sha256=sha(edited),changed_full_EXE_bytes=1,CPU=cpu,installed_game_touched=False)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();proof=run(a.cache,a.freeze);path=EXP/'mapped-edit-demo.json'
 if a.freeze:assert not path.exists();path.write_bytes(ENC(proof))
 else:assert json.loads(path.read_bytes())==proof
 print(ENC(proof).decode(),flush=True)
if __name__=='__main__':main()
