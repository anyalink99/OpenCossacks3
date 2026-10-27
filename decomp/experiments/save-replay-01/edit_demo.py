"""One owned format edit -> full EXE -> byte scope and owned CPU behavior."""
import argparse,json,shutil,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--project',default='.local/save-replay-edit-01');a=ap.parse_args()
    project=(D/a.project).resolve();project.relative_to((D/'.local').resolve())
    if project.exists():raise ValueError('Preserve existing owned edit project; choose a fresh --project')
    shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
    source=project/'pascal-save-replay/C3ReplayPackages.pas';original=source.read_bytes()
    needle=b'begin Result := WriteBytes(Value, 3); end;'
    if original.count(needle)!=1:raise ValueError('Int24 edit scope changed')
    source.write_bytes(original.replace(needle,b'begin Result := WriteBytes(Value, 2); end;'))
    with (project/'edit-build.log').open('w',encoding='utf-8')as log:
        done=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes'],stdout=log,stderr=subprocess.STDOUT)
    if done.returncode:raise ValueError('Edited full EXE build failed; see owned edit-build.log')
    baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes()
    if len(baseline)!=len(edited):raise ValueError('Edited EXE changed size')
    diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b]
    manifest=json.loads((project/'project.json').read_bytes());layer=next(s for s in manifest['pascal_layers']if s.get('module')=='save-replay-01')
    row=next(r for r in layer['functions']if r['va']==0x5b4788)
    if len(diffs)!=1 or not row['file_offset']<=diffs[0]<row['file_offset']+row['size']:raise ValueError('Edit escaped the single source body')
    off=diffs[0]
    if baseline[off]!=3 or edited[off]!=2:raise ValueError('Unexpected edited operand')
    (project/'pascal-save-replay/EditChecks.dpr').write_bytes((EXP/'EditChecks.dpr').read_bytes())
    fixture=dict(layer,entry_point='EditChecks.dpr',output_image='EditChecks.exe')
    compile_pascal(project,fixture)
    done=subprocess.run([str(project/'pascal-save-replay/build/EditChecks.exe')],capture_output=True,text=True,timeout=30)
    if done.returncode:raise ValueError('Edited fixture failed: '+done.stdout+done.stderr)
    report={'status':'passed','source':'pascal-save-replay/C3ReplayPackages.pas',
      'original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),
      'edit':{'method':'TXPackageView.WriteInt24','byte_count_before':3,'byte_count_after':2},
      'whole_exe_size':len(edited),'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),
      'differences':[{'file_offset':off,'native_va':row['va']+off-row['file_offset'],'before':3,'after':2}],
      'all_other_exe_bytes_unchanged':True,'fixture_checks':5,'runtime_tested':False,
      'scope':'Intentional wire-format change in an owned copy only. Full EXE compared bytewise; edited routine executed in owned compiler fixtures. Game and installed assets were not launched or changed.'}
    (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()
