"""Owned terrain dirty policy edit -> full EXE -> revised CPU behavior."""
import argparse,copy,json,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from address_link import load_pe
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--storage',type=Path,required=True);a=ap.parse_args()
    common=Path(subprocess.check_output(['git','rev-parse','--git-common-dir'],cwd=D.parent,text=True).strip());common=(common if common.is_absolute()else D.parent/common).resolve()
    storage=a.storage.resolve();relative=storage.relative_to(common.parent)
    if not relative.parts or common==storage or common in storage.parents:raise ValueError('Use owned short storage inside the owning clone, outside Git metadata')
    marker=storage/'.recovery-short-validation.json'
    if not marker.is_file()or json.loads(marker.read_bytes())!={'schema':1,'purpose':'recovery-short-validation','git_common_dir':str(common)}:raise ValueError('Initialize owned short storage with the guarded validation driver first')
    holder=Path(tempfile.mkdtemp(prefix='schema-edit-',dir=storage));project=holder/'project'
    (holder/'.owned-state-edit.json').write_text(json.dumps({'schema':1,'purpose':'save-replay-37-owned-edit'}))
    shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
    source=project/'pascal-save-tail/C3TailTerrain.pas';original=source.read_bytes()
    before=b'C.Dirty:=False';after=b'C.Dirty:=True';assert original.count(before)==1;source.write_bytes(original.replace(before,after))
    with(holder/'edit-build.log').open('w',encoding='utf-8')as log:
      result=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
    assert result.returncode==0,'Edited EXE failed; see owned edit-build.log'
    baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
    proof=json.loads((EXP/'proof.json').read_bytes());row=next(x for x in proof['functions']if x['va']==0x8305a0);raw=bytes.fromhex(row['native']);native=load_pe(baseline)
    pattern=bytes.fromhex('c6400c00');assert raw.count(pattern)==1
    delta=raw.index(pattern)+3;va=row['va']+delta;offset=native.get_offset_from_rva(va-native.OPTIONAL_HEADER.ImageBase)
    diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b];assert diffs==[offset] and baseline[offset]==0 and edited[offset]==1,diffs
    fixture=project/'pascal-save-tail/SaveTailChecks.dpr';text=fixture.read_bytes();text=text.replace(b'Check(not T.Cells^[0]^[0].Dirty)',b'Check(T.Cells^[0]^[0].Dirty)').replace(b'Check(Bytes[60]=0)',b'Check(Bytes[60]=1)');fixture.write_bytes(text)
    m=json.loads((project/'project.json').read_bytes());cfg=copy.deepcopy(next(x for x in m['pascal_layers']if x.get('module')=='save-replay-37-tail'))
    sources=cfg['sources'];cfg.update(source_directory='src',entry_point='SaveTailChecks.dpr',output_image='SaveTailChecks.exe',unit_directories=[])
    for key in ['compiler','library_directory']:cfg[key]=str(project/cfg[key])
    for key in ['libraries','compiler_support']:
      for item in cfg.get(key,[]):item['path']=str(project/item['path'])
    with tempfile.TemporaryDirectory(prefix='c3-tail-edit-')as folder:
      root=Path(folder);dest=root/'src';dest.mkdir()
      for q in sources:shutil.copy2(project/q['path'],dest/Path(q['path']).name)
      compile_pascal(root,cfg);test=subprocess.run([str(root/'src/build/SaveTailChecks.exe')],capture_output=True,text=True,timeout=45)
    assert test.returncode==0,test.stdout+test.stderr
    words=next(x for x in test.stdout.splitlines()if x.startswith('checks ')).split();checks=int(words[1]);models=int(words[3]);assert(checks,models)==(131172,21)
    report={'status':'passed','source':'pascal-save-tail/C3TailTerrain.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'policy':'Preserve dirty=True when writing a terrain cell; revised CPU goldens observe the written byte and write-failure state.','before':False,'after':True},'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'whole_exe_size':len(edited),'differences':[{'file_offset':offset,'native_va':va,'before':0,'after':1}],'all_other_exe_bytes_unchanged':True,'fixture_checks':checks,'model_calls':models,'runtime_tested':False,'scope':'Owned source/project copy and full EXE. Revised CPU goldens exercise the edited terrain output and nontransactional failure state. No game, assets, profiles or natural save/replay execution.'}
    (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
