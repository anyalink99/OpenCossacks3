"""Actual Pascal edits, complete EXEs and owned mapped installed-method fixtures."""
from pathlib import Path
import argparse,importlib,json,shutil,sys
if sys.flags.optimize:raise RuntimeError('Assets83 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
tiles=build.load('_assets83_tiles_fixture',EXP/'tiles_fixture.py')
cliffs=build.load('_assets83_cliffs_fixture',EXP/'cliff_fixture.py')
catalog=build.load('_assets83_catalog_fixture',EXP/'catalog_fixture.py')
previous=build.load('_assets83_edit_cache58',D/'experiments/script-api-58/edit_demo.py')
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_cached as backend
from address_link import load_pe
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()

def run(cache=None):
    backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
    with services.store().lock('workspace','canonical-edit'):
        workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered'
        shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
        manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
        a=project/'build/assets83-baseline.exe';b=project/'build/assets83-edited.exe'
        baseline=backend.build_project(project,nasm,output=a)
        assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
        path=project/build.UNIT/'AssetLibraries83.pas';cliffpath=project/build.UNIT/'CliffBlocks83.pas';original=path.read_bytes();cliff=cliffpath.read_bytes()
        try:
            old=b'then SelectedIndex:=-1;';new=b'then SelectedIndex:=-2;'
            assert original.count(old)==1;path.write_bytes(original.replace(old,new))
            old=b'(Value.X<>0)';new=b'(Value.X>0)'
            assert cliff.count(old)==1;cliffpath.write_bytes(cliff.replace(old,new))
            edited=backend.build_project(project,nasm,output=b,allow_changes=True)
            before,after=a.read_bytes(),b.read_bytes();positions=[i for i,(x,y)in enumerate(zip(before,after))if x!=y]
            assert len(before)==len(after)==manifest['original_size']
            pe=load_pe(before);vas=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in positions]
            assert len(positions)==2 and sum(0x82e414<=va<0x82e414+36 for va in vas)==1 and sum(0x84f690<=va<0x84f690+81 for va in vas)==1
            cfg=build.settings(manifest);cfg['compiler']=str((project/manifest['pascal']['compiler']).resolve());cfg['library_directory']=str((project/manifest['pascal']['library_directory']).resolve())
            for key in ['libraries','compiler_support']:
                for row,oldrow in zip(cfg.get(key,[]),manifest['pascal'].get(key,[])):row['path']=str((project/oldrow['path']).resolve())
            api=build.read('api.json')
            assert len(api)==44 and len({q['va']for q in api})==44
            tilecpu=tiles.run(ROOT,project,cfg,build.base.carrier_compile.compile_carrier,a,b,[q for q in api if q['symbol'].startswith('AssetLibraries83.')])
            cliffcpu=cliffs.run(ROOT,project,cfg,build.base.carrier_compile.compile_carrier,[(a,'0'),(b,'1')],[q for q in api if q['symbol'].startswith('CliffBlocks83.')])
            catalogcpu=catalog.run(ROOT,project,cfg,build.base.carrier_compile.compile_carrier,[a,b],[q for q in api if not q['symbol'].startswith(('AssetLibraries83.','CliffBlocks83.'))])
            return dict(schema=1,module='asset-libraries83-full-EXE-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(after),
                        changed_bytes=len(positions),changed_vas=vas,tile_CPU=tilecpu,cliff_CPU=cliffcpu,catalog_CPU=catalogcpu,entry_executed=False,game_executed=False,
                        scope='Actual Pascal invalid tile selection -1 to -2 and cliff negative-X scale rejection; two bytes differ in complete EXEs. Installed bodies execute in owned CPU fixtures with explicit native models. No natural GUI, factories, renderer, game or owning borrowed-view lifetime execution.')
        finally:
            path.write_bytes(original);cliffpath.write_bytes(cliff)
            for name in ['Assets83OwnedChecks.dpr','Cliff83OwnedChecks.dpr','Assets83CatalogChecks.dpr']:
                extra=project/build.UNIT/name
                if extra.exists():extra.unlink()

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--draft',action='store_true');ap.add_argument('--freeze',action='store_true');ap.add_argument('--cache',type=Path);a=ap.parse_args();report=run(a.cache);path=EXP/'edit-demo.json'
    if a.freeze:assert not path.exists();path.write_bytes(ENC(report))
    elif a.draft:(ROOT/'.local/assets83-edit-draft.json').write_bytes(ENC(report))
    else:assert json.loads(path.read_bytes())==report
    print(ENC(report).decode(),flush=True)
if __name__=='__main__':main()
