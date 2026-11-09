"""Actual empty-list edit -> full EXE -> owned serializer behavior."""
import sys,json,shutil,argparse,importlib,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Queue76 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build,fixture
spec=importlib.util.spec_from_file_location('_queue76_cache',D/'experiments/script-api-58/edit_demo.py');previous=importlib.util.module_from_spec(spec);spec.loader.exec_module(previous)
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
from address_link import load_pe
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run(cache=None):
    backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
    with services.store().lock('workspace','canonical-edit'):
        workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'));manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
        a=project/'build/queue76-baseline.exe';b=project/'build/queue76-edited.exe';baseline=backend.build_project(project,nasm,output=a);assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
        source=project/build.UNIT/'Serializers76.pas';text=source.read_bytes()
        try:
            old=b'if Count>0 then Reader.Read(Data^,Count*ItemSize);';new=b'if Count>=0 then Reader.Read(Data^,Count*ItemSize);';assert text.count(old)==1;source.write_bytes(text.replace(old,new));edited=backend.build_project(project,nasm,output=b,allow_changes=True)
            original,changed=a.read_bytes(),b.read_bytes();positions=[i for i,(x,y)in enumerate(zip(original,changed))if x!=y];assert len(original)==len(changed)==manifest['original_size']and len(positions)==1
            pe=load_pe(original);addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in positions];assert addresses==[0x4a9591]
            layer=next(q for q in manifest['pascal_layers']if q.get('module')==build.MODULE);cpu=fixture.mapped(project,layer,build.base.carrier_compile.compile_carrier,a,b)
            return dict(schema=1,module='sequential-recovery-76-full-EXE-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(changed),changed_bytes=1,changed_vas=addresses,mapped_CPU=cpu,entry_executed=False,game_executed=False,scope='Actual Pascal Count>0 changed to Count>=0; exactly one complete EXE byte changes. All 26 installed bodies execute with real pinned RTL stream methods and explicit object/error/accessor models. Empty records now issue one zero-byte raw read; positive records and all serializers retain their wire behavior. No natural engine/lifetime/helper semantics or installed game execution.')
        finally:
            source.write_bytes(text);extra=project/build.UNIT/'QueueChecks.dpr'
            if extra.exists():extra.unlink()
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--draft',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();r=run(a.cache);path=EXP/'edit-demo.json'
    if a.freeze:assert not path.exists();path.write_bytes(ENC(r))
    elif a.draft:(ROOT/'.local/queue76-pilot-edit.json').write_bytes(ENC(r))
    else:assert json.loads(path.read_bytes())==r
    print(ENC(r).decode(),flush=True)
if __name__=='__main__':main()
