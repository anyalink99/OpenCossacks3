"""Actual water name-routing source edit -> complete EXE -> owned dataflow fixture."""
from pathlib import Path
import argparse,importlib,json,shutil,sys
if sys.flags.optimize:raise RuntimeError('Water84 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
fixture=build.load('_water84_edit_fixture',EXP/'water84_fixture.py')
previous=build.load('_water84_cache58',D/'experiments/script-api-58/edit_demo.py')
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
from address_link import load_pe
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()

def run(cache=None):
    backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
    with services.store().lock('workspace','canonical-edit'):
        workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered'
        shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
        manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe';baseline_path=project/'build/water84-baseline.exe';edited_path=project/'build/water84-edited.exe'
        baseline=backend.build_project(project,nasm,output=baseline_path)
        assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
        path=project/build.UNIT/'WaterUniformEdits84.pas';original=path.read_bytes()
        try:
            old=b'fReflectTex:=Source.fReflectTex;';new=b'fReflectTex:=Source.fWaveTex;'
            assert original.count(old)==1;path.write_bytes(original.replace(old,new))
            edited=backend.build_project(project,nasm,output=edited_path,allow_changes=True)
            a=baseline_path.read_bytes();b=edited_path.read_bytes();positions=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
            assert len(a)==len(b)==manifest['original_size']and len(positions)==1
            pe=load_pe(a);vas=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in positions]
            assert all(0x853ef0<=va<0x853ef0+353 for va in vas)
            cfg=build.settings(manifest)
            for key in ['compiler','library_directory']:cfg[key]=str((project/manifest['pascal'][key]).resolve())
            for key in ['libraries','compiler_support']:
                for row,oldrow in zip(cfg.get(key,[]),manifest['pascal'].get(key,[])):row['path']=str((project/oldrow['path']).resolve())
            defaults=build.read('defaults.json')
            cpu=fixture.run(ROOT,project,cfg,build.base.carrier_compile.compile_carrier,[(baseline_path,'0'),(edited_path,'1')],build.read('api.json'),defaults['fields'],defaults['flags'])
            return dict(schema=1,module='water-resources84-full-EXE-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(b),changed_bytes=1,changed_vas=vas,
                        mapped_CPU=cpu,entry_executed=False,game_executed=False,GL_executed=False,
                        scope='Actual Pascal clone uses source wave-name for reflection sampler; one byte changes in complete EXE, and installed parameter-to-runtime-to-uniform dataflow follows the changed name. Explicit external GL/text/material/custom/shadow models, guarded borrowed buffers and unchanged selected bytes; no native factories/lifetimes, natural rendering or game entry.')
        finally:
            path.write_bytes(original);extra=project/build.UNIT/'Water84OwnedChecks.dpr'
            if extra.exists():extra.unlink()

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();report=run(a.cache);path=EXP/'edit-demo.json'
    if a.freeze:assert not path.exists();path.write_bytes(ENC(report))
    elif a.draft:(ROOT/'.local/water84-edit-draft.json').write_bytes(ENC(report))
    else:assert json.loads(path.read_bytes())==report
    print(ENC(report).decode(),flush=True)
if __name__=='__main__':main()
