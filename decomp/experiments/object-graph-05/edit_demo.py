"""One owned parser constructor sentinel edit -> full EXE -> byte scope and owned behavior."""
import argparse,copy,json,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--project',default='.local/e5');ap.add_argument('--nasm',type=Path);a=ap.parse_args()
    project=(D/a.project).resolve();project.relative_to((D/'.local').resolve())
    if project.exists():raise ValueError('Preserve existing owned edit project; choose a fresh --project')
    shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
    source=project/'pascal-osw-graph/C3OSWGraph.pas';original=source.read_bytes()
    needle=b'begin ErrorLine:=-1;Nodes:='
    replacement=b'begin ErrorLine:=-2;Nodes:='
    if original.count(needle)!=1:raise ValueError('Parser constructor sentinel edit scope changed')
    source.write_bytes(original.replace(needle,replacement))
    with (project/'edit-build.log').open('w',encoding='utf-8')as log:
        done=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes', '--nasm',str((a.nasm or D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
    if done.returncode:raise ValueError('Edited full EXE build failed; see owned edit-build.log')
    baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes()
    if len(baseline)!=len(edited):raise ValueError('Edited EXE changed size')
    diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b]
    manifest=json.loads((project/'project.json').read_bytes());layer=next(s for s in manifest['pascal_layers']if s.get('module')=='object-graph-05')
    row=next(r for r in layer['functions']if r['va']==0x8986c0)
    if len(diffs)!=1 or not row['file_offset']<=diffs[0]<row['file_offset']+row['size']:raise ValueError('Edit escaped the single source body')
    off=diffs[0]
    if baseline[off]!=255 or edited[off]!=254:raise ValueError('Unexpected edited operand')
    fixture_source=project/'pascal-osw-graph/GraphChecks.dpr'
    fixture_bytes=fixture_source.read_bytes()
    needle=b'Check(P.ErrorLine=-1)'
    if fixture_bytes.count(needle)!=1:raise ValueError('Parser constructor golden scope changed')
    fixture_bytes=fixture_bytes.replace(needle,b'Check(P.ErrorLine=-2)')
    fixture_source.write_bytes(fixture_bytes)
    # Delphi 7 can fault on deeply nested source paths for the fixture's large
    # retained graph unit. Compile the same edited sources in a short owned TEMP
    # directory; the full EXE above is still built from the actual edit project.
    fixture=copy.deepcopy(layer)
    fixture.update(source_directory='src',entry_point='GraphChecks.dpr',output_image='GraphChecks.exe')
    for key in ['compiler','library_directory']:fixture[key]=str(project/fixture[key])
    for key in ['libraries','compiler_support']:
        for item in fixture.get(key,[]):item['path']=str(project/item['path'])
    with tempfile.TemporaryDirectory(prefix='c3edit-') as directory:
        root=Path(directory)
        for folder in ['pascal-osw-graph','pascal-osw-codecs','pascal-castle-import','pascal-map-io']:
            destination=root/('src'if folder=='pascal-osw-graph'else folder)
            destination.mkdir()
            for path in (project/folder).iterdir():
                if path.suffix in ['.pas','.inc','.dpr']:shutil.copy2(path,destination/path.name)
        compile_pascal(root,fixture)
        done=subprocess.run([str(root/'src/build/GraphChecks.exe')],capture_output=True,text=True,timeout=45)
    if done.returncode:raise ValueError('Edited fixture failed: '+done.stdout+done.stderr)
    count=int(done.stdout.strip().rsplit(' ',1)[1])
    report={'status':'passed','source':'pascal-osw-graph/C3OSWGraph.pas',
      'original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),
      'edit':{'method':'TOSWParserEx.Create','error_line_sentinel_before':-1,'error_line_sentinel_after':-2},
      'whole_exe_size':len(edited),'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),
      'differences':[{'file_offset':off,'native_va':row['va']+off-row['file_offset'],'before':255,'after':254}],
      'all_other_exe_bytes_unchanged':True,'fixture_checks':count,'runtime_tested':False,
      'scope':'Intentional parser initial error-line sentinel change in an owned copy only. Full EXE compared bytewise; edited routine executed in owned compiler fixtures. Game and installed assets were not launched or changed.'}
    (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()
