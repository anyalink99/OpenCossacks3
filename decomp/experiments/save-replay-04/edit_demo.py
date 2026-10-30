"""Owned short-string writer limit edit -> complete EXE -> changed fixtures."""
import argparse,copy,json,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--project',default='.local/sr4edit');a=ap.parse_args()
 project=(D/a.project).resolve();project.relative_to((D/'.local').resolve())
 if project.exists():raise ValueError('Preserve existing edit copy; choose fresh --project')
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 source=project/'pascal-replay-codecs/C3PacketCodecs.pas';original=source.read_bytes()
 needle=b'Count > 255 then Count := 255';assert original.count(needle)==1
 source.write_bytes(original.replace(needle,b'Count > 254 then Count := 254'))
 with (project/'edit-build.log').open('w',encoding='utf-8')as log:
  result=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
 assert result.returncode==0,'Edited EXE failed; see owned edit-build.log'
 baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
 diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b]
 layer=next(s for s in json.loads((project/'project.json').read_bytes())['pascal_layers']if s.get('module')=='save-replay-04')
 row=next(r for r in layer['functions']if r['va']==0x5b47f4)
 assert len(diffs)==2 and all(row['file_offset']<=i<row['file_offset']+row['size']and baseline[i]==255 and edited[i]==254 for i in diffs)
 fixture=project/'pascal-replay-codecs/CodecsChecks.dpr';text=fixture.read_bytes();needle=b'if J>255 then J:=255';assert text.count(needle)==1;fixture.write_bytes(text.replace(needle,b'if J>254 then J:=254'))
 cfg=copy.deepcopy(layer);cfg.update(source_directory='src',entry_point='CodecsChecks.dpr',output_image='CodecsChecks.exe')
 for key in ['compiler','library_directory']:cfg[key]=str(project/cfg[key])
 for key in ['libraries','compiler_support']:
  for item in cfg.get(key,[]):item['path']=str(project/item['path'])
 with tempfile.TemporaryDirectory(prefix='c3sr4-edit-')as folder:
  root=Path(folder)
  for name in ['pascal-replay-codecs','pascal-save-replay']:
   dest=root/('src'if name=='pascal-replay-codecs'else name);dest.mkdir()
   for f in (project/name).iterdir():
    if f.suffix in ['.pas','.inc','.dpr']:shutil.copy2(f,dest/f.name)
  compile_pascal(root,cfg);test=subprocess.run([str(root/'src/build/CodecsChecks.exe')],capture_output=True,text=True,timeout=35)
 assert test.returncode==0,test.stdout+test.stderr
 checks=int(test.stdout.split()[1]);assert checks>=1400
 report={'status':'passed','source':'pascal-replay-codecs/C3PacketCodecs.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'method':'TPacketWire.WriteShortString','maximum_before':255,'maximum_after':254},'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'whole_exe_size':len(edited),'differences':[{'file_offset':i,'native_va':row['va']+i-row['file_offset'],'before':255,'after':254}for i in diffs],'all_other_exe_bytes_unchanged':True,'fixture_checks':checks,'runtime_tested':False,'scope':'Owned source copy and complete EXE only. Revised Delphi fixture expectations pass. Raw reader/loading backends and child serializers use explicit fixture models; no game/assets/profile changes.'}
 (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
