"""One owned imported logical-index edit -> full EXE -> byte scope and owned behavior."""
import argparse,copy,json,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--project',default='.local/p3');a=ap.parse_args()
    project=(D/a.project).resolve();project.relative_to((D/'.local').resolve())
    if project.exists():raise ValueError('Preserve existing owned edit project; choose a fresh --project')
    shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
    source=project/'pascal-castle-presets/C3CastlePresets.pas';original=source.read_bytes()
    needle=b'with Self.Item(Self.Count-1) do CastleIndex:=Self.Count-1'
    if original.count(needle)!=1:raise ValueError('Preset index edit scope changed')
    source.write_bytes(original.replace(needle,b'with Self.Item(Self.Count-1) do CastleIndex:=Self.Count+1'))
    with (project/'edit-build.log').open('w',encoding='utf-8')as log:
        done=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes'],stdout=log,stderr=subprocess.STDOUT)
    if done.returncode:raise ValueError('Edited full EXE build failed; see owned edit-build.log')
    baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes()
    if len(baseline)!=len(edited):raise ValueError('Edited EXE changed size')
    diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b]
    manifest=json.loads((project/'project.json').read_bytes());layer=next(s for s in manifest['pascal_layers']if s.get('module')=='object-graph-03')
    row=next(r for r in layer['functions']if r['va']==0x74a658)
    if len(diffs)!=1 or not row['file_offset']<=diffs[0]<row['file_offset']+row['size']:raise ValueError('Edit escaped the single source body')
    off=diffs[0]
    if baseline[off]!=0x48 or edited[off]!=0x40:raise ValueError('Unexpected edited operand')
    fixture_source=project/'pascal-castle-presets/PresetChecks.dpr'
    fixture_bytes=fixture_source.read_bytes()
    needle=b'Check(C.Item(0).CastleIndex=0)'
    if fixture_bytes.count(needle)!=1:raise ValueError('Edited golden check scope changed')
    fixture_bytes=fixture_bytes.replace(needle,b'Check(C.Item(0).CastleIndex=2)')
    for before,after in [(b'Check(C.Item(1).CastleIndex=1)',b'Check(C.Item(1).CastleIndex=3)'),(b'Check(C.Item(2).CastleIndex=2)',b'Check(C.Item(2).CastleIndex=4)'),(b'Check(C.Item(3).CastleIndex=3)',b'Check(C.Item(3).CastleIndex=5)')]:
        if fixture_bytes.count(before)!=1:raise ValueError('Edited logical-index golden scope changed')
        fixture_bytes=fixture_bytes.replace(before,after)
    fixture_source.write_bytes(fixture_bytes)
    # Delphi 7 can fault on deeply nested source paths for the fixture's large
    # retained graph unit. Compile the same edited sources in a short owned TEMP
    # directory; the full EXE above is still built from the actual edit project.
    fixture=copy.deepcopy(layer)
    fixture.update(source_directory='src',entry_point='PresetChecks.dpr',output_image='PresetChecks.exe')
    for key in ['compiler','library_directory']:fixture[key]=str(project/fixture[key])
    for key in ['libraries','compiler_support']:
        for item in fixture.get(key,[]):item['path']=str(project/item['path'])
    with tempfile.TemporaryDirectory(prefix='c3edit-') as directory:
        root=Path(directory)
        for folder in ['pascal-castle-presets','pascal-castle-import','pascal-castle-graph','pascal-map-io']:
            destination=root/('src'if folder=='pascal-castle-presets'else folder)
            destination.mkdir()
            for path in (project/folder).iterdir():
                if path.suffix in ['.pas','.inc','.dpr']:shutil.copy2(path,destination/path.name)
        compile_pascal(root,fixture)
        done=subprocess.run([str(root/'src/build/PresetChecks.exe')],capture_output=True,text=True,timeout=45)
    if done.returncode:raise ValueError('Edited fixture failed: '+done.stdout+done.stderr)
    count=int(done.stdout.strip().rsplit(' ',1)[1])
    report={'status':'passed','source':'pascal-castle-presets/C3CastlePresets.pas',
      'original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),
      'edit':{'method':'TCastleCollectionMethods.ReadCastlePresets','first_castle_index_before':0,'first_castle_index_after':2},
      'whole_exe_size':len(edited),'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),
      'differences':[{'file_offset':off,'native_va':row['va']+off-row['file_offset'],'before':72,'after':64}],
      'all_other_exe_bytes_unchanged':True,'fixture_checks':count,'runtime_tested':False,
      'scope':'Intentional imported castle logical-index offset change in an owned copy only. Full EXE compared bytewise; edited routine executed in owned compiler fixtures. Game and installed assets were not launched or changed.'}
    (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()
