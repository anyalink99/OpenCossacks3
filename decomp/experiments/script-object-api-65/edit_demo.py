"""Actual Pascal guard edit -> complete EXE -> owned mapped reader behavior."""
import sys,json,shutil,argparse,importlib,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('ScriptObject65 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build,mapped_fixture
spec=importlib.util.spec_from_file_location('_profiles64_cache',D/'experiments/script-api-58/edit_demo.py')
previous=importlib.util.module_from_spec(spec);spec.loader.exec_module(previous)
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
from address_link import load_pe,sha,image_bytes
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()

def run(cache=None):
    backend.configure(previous.cache_location(cache))
    services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
    with services.store().lock('workspace','canonical-edit'):
        workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare()
        project=workspace.root/'recovered'
        shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
        manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
        a=project/'build/object65-baseline.exe';b=project/'build/object65-edited.exe'
        baseline=backend.build_project(project,nasm,output=a)
        assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
        source=project/build.UNIT/'ScriptObjectEffects65.pas';text=source.read_bytes()
        try:
            assert text.count(b'Result:=False;\n if Runtime.HasCurrentObject then')==1
            source.write_bytes(text.replace(b'Result:=False;\n if Runtime.HasCurrentObject then',b'Result:=False;\n if not Runtime.HasCurrentObject then'))
            edited=backend.build_project(project,nasm,output=b,allow_changes=True)
            original,changed=a.read_bytes(),b.read_bytes()
            positions=[i for i,(x,y)in enumerate(zip(original,changed))if x!=y]
            assert len(original)==len(changed)==manifest['original_size']and len(positions)==1
            pe=load_pe(original);addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in positions]
            assert addresses==[0x64eb2c]and original[positions[0]]==0x84 and changed[positions[0]]==0x85
            layer=next(q for q in manifest['pascal_layers']if q.get('module')==build.MODULE)
            native=build.base.p.inputs()[0]
            for q in layer['functions']:
                assert image_bytes(pe,q['va'],q['size'])==image_bytes(native,q['va'],q['size'])
            cpu=mapped_fixture.run(project,layer,build.base.carrier_compile.compile_carrier,a,b)
            assert sha(a.read_bytes())==baseline['sha256']and sha(b.read_bytes())==edited['sha256']
            return dict(schema=1,module=build.MODULE+'-full-EXE-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(changed),changed_bytes=1,changed_vas=addresses,before=[0x84],after=[0x85],mapped_CPU=cpu,entry_executed=False,game_executed=False,scope='Actual Pascal current-context guard reversal changes exactly one full-EXE branch byte. Both complete images execute the complete 405-byte PFX lookup callback with fourteen explicit service entry models. All eleven baseline bodies equal native bytes; all eleven have source CPU tests and strict byte/CFG/relocation proofs. Other ten callbacks are not claimed as mapped native end-to-end execution. No PE entry/game/PFX creation/rendering/native owning-lifetime claim.')
        finally:
            source.write_bytes(text)
            extra=project/build.UNIT/'MappedObjectEffectsChecks.dpr'
            if extra.exists():extra.unlink()

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();r=run(a.cache);path=EXP/'edit-demo.json'
    if a.freeze:assert not path.exists();path.write_bytes(ENC(r))
    else:assert json.loads(path.read_bytes())==r
    print(ENC(r).decode(),flush=True)
if __name__=='__main__':main()
