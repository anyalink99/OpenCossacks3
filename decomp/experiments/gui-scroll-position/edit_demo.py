"""Swap scalar axis policy -> full EXEs -> actual unpatched mapped entries."""
import argparse,copy,importlib,json,shutil
from pathlib import Path
import build,fixture
ROOT,D,EXP,ENC=build.ROOT,build.D,build.EXP,build.ENC
previous=build.load('_scroll_edit_cache',D/'experiments/script-api-58/edit_demo.py')
import fixed_image_cached as backend
from address_link import load_pe

def run(cache=None,baseline_only=False):
    backend.configure(previous.cache_location(cache));services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
    with services.store().lock('workspace','canonical-edit'):
        workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered'
        shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
        manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
        a=project/'build/scroll-baseline.exe';b=project/'build/scroll-edited.exe'
        baseline=backend.build_project(project,nasm,output=a)
        assert baseline['whole_file_byte_exact'] and baseline['sha256']==manifest['original_sha256']
        if baseline_only:return baseline
        source=project/build.UNIT/'ScrollPosition.pas';original=source.read_bytes()
        try:
            old=b'if Horizontal then begin';new=b'if not Horizontal then begin'
            assert original.count(old)==2;source.write_bytes(original.replace(old,new))
            edited=backend.build_project(project,nasm,output=b,allow_changes=True)
            before=load_pe(a.read_bytes());aa,bb=a.read_bytes(),b.read_bytes()
            positions=[i for i,(x,y) in enumerate(zip(aa,bb)) if x!=y]
            assert len(aa)==len(bb)==manifest['original_size'] and len(positions)==2
            vas=[before.OPTIONAL_HEADER.ImageBase+before.get_rva_from_offset(i) for i in positions]
            assert vas==[0x5a8c1e,0x5a8c7c]
            assert all((aa[i],bb[i])==(0x74,0x75) for i in positions)
            cfg=build.settings(manifest)
            for key in ['compiler','library_directory']:cfg[key]=str((project/manifest['pascal'][key]).resolve())
            for key in ['libraries','compiler_support']:
                for row,oldrow in zip(cfg.get(key,[]),manifest['pascal'].get(key,[])):row['path']=str((project/oldrow['path']).resolve())
            source.write_bytes(original)
            cpu=fixture.run(project,cfg,[(a,'0'),(b,'1')])
            return dict(schema=1,module=build.MODULE,functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],
                baseline_size=a.stat().st_size,edited_size=b.stat().st_size,changed_bytes=2,changed_vas=vas,
                edit='Invert orientation selection in both scalar methods, consistently swapping Width/Height policy',
                mapped_CPU=cpu,game_executed=False,entry_executed=False)
        finally:
            source.write_bytes(original)
            extra=project/build.UNIT/'ScrollPositionChecks.dpr'
            if extra.exists():extra.unlink()

def main():
    p=argparse.ArgumentParser();p.add_argument('--cache',type=Path);p.add_argument('--draft',action='store_true');p.add_argument('--freeze',action='store_true');p.add_argument('--baseline-only',action='store_true');a=p.parse_args()
    report=run(a.cache,a.baseline_only);target=EXP/'edit-demo.json'
    if a.baseline_only:
        print(json.dumps(dict(passed=True,whole_file_byte_exact=report['whole_file_byte_exact'],sha256=report['sha256'])),flush=True);return
    if a.freeze:assert not target.exists();target.write_bytes(ENC(report))
    elif a.draft:
        folder=ROOT/'.local/gui-scroll-position';folder.mkdir(exist_ok=True);(folder/'edit-draft.json').write_bytes(ENC(report))
    else:assert json.loads(target.read_bytes())==report
    print(json.dumps(dict(passed=True,changed_bytes=report['changed_bytes'],CPU=report['mapped_CPU']['results'])),flush=True)
if __name__=='__main__':main()
