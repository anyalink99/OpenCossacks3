"""Owned TokenCount whitespace-boundary edit -> full EXE -> fixture behavior."""
import argparse,copy,json,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--project',default='.local/e7');ap.add_argument('--nasm',type=Path);a=ap.parse_args()
    project=(D/a.project).resolve();project.relative_to((D/'.local').resolve())
    if project.exists():raise ValueError('Preserve existing edit project; choose a fresh short --project')
    shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
    source=project/'pascal-osw-indices/C3OSWIndices.pas';original=source.read_bytes()
    start=original.index(b'function TokenCount',original.index(b'implementation'));end=original.index(b'function TokenAt',start)
    block=original[start:end];assert block.count(b'#32')==4
    source.write_bytes(original[:start]+block.replace(b'#32',b'#33')+original[end:])
    with (project/'edit-build.log').open('w',encoding='utf-8')as log:
        done=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((a.nasm or D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
    if done.returncode:raise ValueError('Edited full EXE failed; see owned edit-build.log')
    baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
    diffs=[i for i,(x,y)in enumerate(zip(baseline,edited))if x!=y]
    manifest=json.loads((project/'project.json').read_bytes());layer=next(s for s in manifest['pascal_layers']if s.get('module')=='object-graph-07');row=next(r for r in layer['functions']if r['va']==0x89afc0)
    assert len(diffs)==4 and all(row['file_offset']<=off<row['file_offset']+row['size']and baseline[off]==32 and edited[off]==33 for off in diffs)
    fixture_source=project/'pascal-osw-indices/IndicesChecks.dpr';fixture_bytes=fixture_source.read_bytes()
    needle=b'''Check(TokenCount('a!b,c',',','"')=2)''';assert fixture_bytes.count(needle)==1
    fixture_source.write_bytes(fixture_bytes.replace(needle,needle[:-2]+b'3)'))
    fixture=copy.deepcopy(layer);fixture.update(source_directory='src',entry_point='IndicesChecks.dpr',output_image='IndicesChecks.exe')
    for key in ['compiler','library_directory']:fixture[key]=str(project/fixture[key])
    for key in ['libraries','compiler_support']:
        for item in fixture.get(key,[]):item['path']=str(project/item['path'])
    with tempfile.TemporaryDirectory(prefix='c3edit-')as directory:
        root=Path(directory)
        for folder in ['pascal-osw-indices','pascal-osw-search','pascal-osw-graph']:
            dest=root/('src'if folder=='pascal-osw-indices'else folder);dest.mkdir()
            for path in (project/folder).iterdir():
                if path.suffix in ['.pas','.inc','.dpr']:shutil.copy2(path,dest/path.name)
        compile_pascal(root,fixture)
        result=subprocess.run([str(root/'src/build/IndicesChecks.exe')],capture_output=True,text=True,timeout=35)
    if result.returncode:raise ValueError('Edited fixtures failed: '+result.stdout+result.stderr)
    count=int(result.stdout.strip().rsplit(' ',1)[1]);assert count==166
    report={'status':'passed','source':'pascal-osw-indices/C3OSWIndices.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'method':'TokenCount','whitespace_max_before':32,'whitespace_max_after':33},'whole_exe_size':len(edited),'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'differences':[{'file_offset':off,'native_va':row['va']+off-row['file_offset'],'before':32,'after':33}for off in diffs],'all_other_exe_bytes_unchanged':True,'fixture_checks':count,'runtime_tested':False,'scope':'Only an owned source copy changes. Full EXE compared bytewise; 166 fixtures execute revised TokenCount expectations. Quoted extraction uses an explicit D7 model, not native quote validation. No game/assets/profile changes.'}
    (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
