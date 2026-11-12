"""Source mipmap default edit -> complete EXE -> owned mapped CPU checks."""
from pathlib import Path
import argparse,copy,importlib,json,shutil
import build,fixture
previous=build.load('_texture90_cache',build.D/'experiments/script-api-58/edit_demo.py')
import sys
sys.path.insert(0,str(build.D/'toolchain/c3'))
import fixed_image_cached as backend
ROOT=build.ROOT;EXP=build.EXP


def behavior(project,cfg,images,report):
    report['mapped_CPU']=fixture.run(project,cfg,images)
    return report


def run(cache=None,pilot=False):
    backend.configure(previous.cache_location(cache))
    services=importlib.import_module('_c3_validation54.backend');engine=importlib.import_module('_c3_validation54.engine')
    with services.store().lock('workspace','canonical-edit'):
        workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered'
        shutil.copytree(build.D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
        manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
        a=project/'build/texture90-baseline.exe';b=project/'build/texture90-edited.exe'
        baseline=backend.build_project(project,nasm,output=a)
        assert baseline['whole_file_byte_exact'] and baseline['sha256']==manifest['original_sha256']
        source=project/build.UNIT/'TextureControl90.pas';original=source.read_bytes()
        try:
            old=b'class function TMipmapView.DefaultMaxLOD:Single;begin Result:=1000;end;'
            new=b'class function TMipmapView.DefaultMaxLOD:Single;begin Result:=999;end;'
            assert original.count(old)==1;source.write_bytes(original.replace(old,new))
            edited=backend.build_project(project,nasm,output=b,allow_changes=True)
            aa,bb=a.read_bytes(),b.read_bytes();positions=[i for i,(x,y)in enumerate(zip(aa,bb)) if x!=y]
            assert len(aa)==len(bb)==manifest['original_size'] and len(positions)==2
            from address_link import load_pe
            pe=load_pe(aa);vas=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i) for i in positions]
            assert all(0x4eb900<=v<0x4eb90d for v in vas)
            report=dict(schema=1,module='texture-controls90-full-EXE-source-edit',functions=[],
                baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],baseline_size=len(aa),edited_size=len(bb),
                changed_bytes=len(positions),changed_vas=vas,edit='Mipmap DefaultMaxLOD Single1000 ->999; Reset consumes the edited result',game_executed=False,entry_executed=False)
            source.write_bytes(original)
            cfg=build.settings(manifest)
            for key in ['compiler','library_directory']:cfg[key]=str((project/manifest['pascal'][key]).resolve())
            for key in ['libraries','compiler_support']:
                for row,oldrow in zip(cfg.get(key,[]),manifest['pascal'].get(key,[])):row['path']=str((project/oldrow['path']).resolve())
            if pilot:
                folder=ROOT/'.local/probe90/pilot';folder.mkdir(parents=True,exist_ok=True);assert not folder.is_symlink()
                shutil.copyfile(a,folder/'baseline.exe');shutil.copyfile(b,folder/'edited.exe')
                from verify import sources
                report.update(source_inputs=sources(),pilot_only=True,behavior_executed=False)
                (folder/'pair.json').write_bytes(build.ENC(report));return report
            return behavior(project,cfg,[(a,'0'),(b,'1')],report)
        finally:source.write_bytes(original)


def main():
    p=argparse.ArgumentParser();p.add_argument('--cache',type=Path);p.add_argument('--pilot',action='store_true')
    p.add_argument('--draft',action='store_true');p.add_argument('--freeze',action='store_true');args=p.parse_args()
    assert not args.pilot or args.draft and not args.freeze
    report=run(args.cache,args.pilot)
    if args.freeze:
        assert not(EXP/'edit-demo.json').exists();(EXP/'edit-demo.json').write_bytes(build.ENC(report))
    elif args.draft:
        folder=ROOT/'.local/probe90';folder.mkdir(exist_ok=True);(folder/'edit-draft.json').write_bytes(build.ENC(report))
    else:assert json.loads((EXP/'edit-demo.json').read_bytes())==report
    print(json.dumps(dict(passed=True,changed_bytes=report['changed_bytes'],pilot_only=args.pilot,CPU=report.get('mapped_CPU'))),flush=True)


if __name__=='__main__':main()
