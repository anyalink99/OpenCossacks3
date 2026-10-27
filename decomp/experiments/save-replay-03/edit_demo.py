"""One owned format edit -> full EXE -> byte scope and owned behavior."""
import argparse,json,shutil,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--project',default='.local/loader-edit-01');a=ap.parse_args()
    project=(D/a.project).resolve();project.relative_to((D/'.local').resolve())
    if project.exists():raise ValueError('Preserve existing owned edit project; choose a fresh --project')
    shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
    source=project/'pascal-map-loader/LoadMapStream.inc';original=source.read_bytes()
    needle=b'      RCI.DPI := 96;'
    if original.count(needle)!=1:raise ValueError('Loader DPI edit scope changed')
    source.write_bytes(original.replace(needle,b'      RCI.DPI := 120;'))
    with (project/'edit-build.log').open('w',encoding='utf-8')as log:
        done=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes'],stdout=log,stderr=subprocess.STDOUT)
    if done.returncode:raise ValueError('Edited full EXE build failed; see owned edit-build.log')
    baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes()
    if len(baseline)!=len(edited):raise ValueError('Edited EXE changed size')
    diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b]
    manifest=json.loads((project/'project.json').read_bytes());layer=next(s for s in manifest['pascal_layers']if s.get('module')=='save-replay-03')
    row=next(r for r in layer['functions']if r['va']==0x714940)
    if len(diffs)!=1 or not row['file_offset']<=diffs[0]<row['file_offset']+row['size']:raise ValueError('Edit escaped the single source body')
    off=diffs[0]
    if baseline[off]!=96 or edited[off]!=120:raise ValueError('Unexpected edited operand')
    fixture_source=project/'pascal-map-loader/LoaderChecks.dpr'
    fixture_bytes=fixture_source.read_bytes()
    needle=b'Check(R^.DPI=96)'
    if fixture_bytes.count(needle)!=1:raise ValueError('Edited golden check scope changed')
    fixture_source.write_bytes(fixture_bytes.replace(needle,b'Check(R^.DPI=120)'))
    fixture=dict(layer,entry_point='LoaderChecks.dpr',output_image='LoaderChecks.exe')
    compile_pascal(project,fixture)
    done=subprocess.run([str(project/'pascal-map-loader/build/LoaderChecks.exe')],capture_output=True,text=True,timeout=45)
    if done.returncode:raise ValueError('Edited fixture failed: '+done.stdout+done.stderr)
    count=int(done.stdout.strip().rsplit(' ',1)[1])
    report={'status':'passed','source':'pascal-map-loader/LoadMapStream.inc',
      'original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),
      'edit':{'method':'TLoadProject.LoadMapStream','render_context_dpi_before':96,'render_context_dpi_after':120},
      'whole_exe_size':len(edited),'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),
      'differences':[{'file_offset':off,'native_va':row['va']+off-row['file_offset'],'before':96,'after':120}],
      'all_other_exe_bytes_unchanged':True,'fixture_checks':count,'runtime_tested':False,
      'scope':'Intentional loading render-context DPI change in an owned copy only. Full EXE compared bytewise; edited routine executed in owned compiler fixtures. Game and installed assets were not launched or changed.'}
    (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()
