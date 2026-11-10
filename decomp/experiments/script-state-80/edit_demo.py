"""Actual source edit -> complete fixed EXE -> owned installed-body behavior."""
from pathlib import Path
import argparse,importlib,json,shutil,sys
if sys.flags.optimize:raise RuntimeError('Script80 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
fixture=build.load('_script80_edit_fixture',EXP/'script80_fixture.py')
previous=build.load('_script80_edit_cache58',D/'experiments/script-api-58/edit_demo.py')
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
from address_link import load_pe
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()

def run(cache=None):
    backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
    with services.store().lock('workspace','canonical-edit'):
        workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered'
        shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
        manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
        a=project/'build/script80-baseline.exe';b=project/'build/script80-edited.exe'
        baseline=backend.build_project(project,nasm,output=a)
        assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
        path=project/build.UNIT/'ScriptObjects80.pas';original=path.read_bytes()
        try:
            old=b'begin if A>B then Result:=A else Result:=B;';new=b'begin if A<B then Result:=A else Result:=B;'
            assert original.count(old)==1;path.write_bytes(original.replace(old,new))
            edited=backend.build_project(project,nasm,output=b,allow_changes=True)
            before,after=a.read_bytes(),b.read_bytes();positions=[i for i,(x,y)in enumerate(zip(before,after))if x!=y]
            assert len(before)==len(after)==manifest['original_size']and len(positions)==1
            pe=load_pe(before);vas=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in positions]
            assert all(0x60e264<=va<0x60e264+37 for va in vas)
            cpu=fixture.run(project,build.settings(manifest),a,b)
            return dict(schema=1,module='script-state80-full-EXE-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(after),
                        changed_bytes=len(positions),changed_vas=vas,mapped_CPU=cpu,entry_executed=False,game_executed=False,
                        scope='Editable Pascal ScriptMaxFloat comparison changes from greater-than to less-than; exactly one byte changes in the full EXE. Twelve installed callbacks execute from both EXEs in owned CPU fixtures. This is not natural GUI/VM/game execution.')
        finally:
            path.write_bytes(original);extra=project/build.UNIT/'Script80MappedChecks.dpr'
            if extra.exists():extra.unlink()

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();report=run(a.cache);path=EXP/'edit-demo.json'
    if a.freeze:assert not path.exists();path.write_bytes(ENC(report))
    elif a.draft:(ROOT/'.local/script80-edit-draft.json').write_bytes(ENC(report))
    else:assert json.loads(path.read_bytes())==report
    print(ENC(report).decode(),flush=True)
if __name__=='__main__':main()
