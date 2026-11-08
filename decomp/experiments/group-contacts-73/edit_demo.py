"""Contact default edit -> full EXE -> real mapped pure-query behavior."""
import sys,json,shutil,argparse,importlib,importlib.util,struct
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('GroupContacts73 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build,mapped_fixture
spec=importlib.util.spec_from_file_location('_contacts73_cache',D/'experiments/script-api-58/edit_demo.py');previous=importlib.util.module_from_spec(spec);spec.loader.exec_module(previous)
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
from address_link import load_pe,sha,image_bytes
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def run(cache=None):
    backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
    with services.store().lock('workspace','canonical-edit'):
        workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'));manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
        a=project/'build/contacts73-baseline.exe';b=project/'build/contacts73-edited.exe';baseline=backend.build_project(project,nasm,output=a);assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
        source=project/build.UNIT/'GroupContacts73.pas';text=source.read_bytes()
        try:
            start=text.index(b'function TGroupView.FriendDistance',text.index(b'implementation'));stop=text.index(b'function ',start+10);block=text[start:stop];assert block.count(b'3.4e38')==1
            source.write_bytes(text[:start]+block.replace(b'3.4e38',b'3.3e38')+text[stop:]);edited=backend.build_project(project,nasm,output=b,allow_changes=True);original,changed=a.read_bytes(),b.read_bytes();positions=[i for i,(x,y)in enumerate(zip(original,changed))if x!=y];assert len(original)==len(changed)==manifest['original_size']and len(positions)==3
            pe=load_pe(original);addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in positions];assert addresses==[0x7b25d7,0x7b25d8,0x7b25d9]
            layer=next(q for q in manifest['pascal_layers']if q.get('module')==build.MODULE);cpu=mapped_fixture.run(project,layer,build.base.carrier_compile.compile_carrier,a,b)
            return dict(schema=1,module='group-contacts-73-full-EXE-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(changed),changed_bytes=3,changed_vas=addresses,mapped_CPU=cpu,entry_executed=False,game_executed=False,scope='Actual Pascal out-of-range distance default3.4e38->3.3e38 changes exactly three complete-EXE bytes. Real installed pure helpers/selectors execute from both owned images with no native-entry patches or service models; finite buffers only, native production/ownership and game not executed.')
        finally:
            source.write_bytes(text);extra=project/build.UNIT/'MappedContactChecks.dpr'
            if extra.exists():extra.unlink()
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--draft',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();r=run(a.cache);path=EXP/'edit-demo.json'
    if a.freeze:assert not path.exists();path.write_bytes(ENC(r))
    elif a.draft:(ROOT/'.local/contact73-pilot-edit.json').write_bytes(ENC(r))
    else:assert json.loads(path.read_bytes())==r
    print(ENC(r).decode(),flush=True)
if __name__=='__main__':main()
