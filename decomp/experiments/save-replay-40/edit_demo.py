"""Actual child writer source edit -> complete EXE -> 4414 owned CPU assertions."""
import argparse,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Child40 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_save_closure as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p40-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-child-streams/C3ChildStreams.pas';text=source.read_text();needle='Value:=axisX in Rotation;Stream.Write(Value,1);'
 assert text.count(needle)==1;source.write_text(text.replace(needle,'Value:=axisY in Rotation;Stream.Write(Value,1);'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0])
 assert 0x84de08<=va<0x84df37 and(a[changes[0]],b[changes[0]])==(1,2)
 fixture=project/'pascal-child-streams/ChildChecks.dpr';text=fixture.read_text();assert text.count('const ExpectedRotationXFromY=False;')==1
 fixture.write_text(text.replace('const ExpectedRotationXFromY=False;','const ExpectedRotationXFromY=True;'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='save-replay-40-child-streams')
 cfg=dict(layer,entry_point='ChildChecks.dpr',output_image='ChildChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-child-streams/build/ChildChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks 4414',result.stdout+result.stderr
 proof={'schema':1,'module':'save-replay-40-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':1,'after':2,'edited_CPU_checks':4414,'game_executed':False,'scope':'Actual TFormation.Save first flag expression selects axisY instead of axisX. Complete baseline/edited EXEs differ at exactly one TEST mask immediate byte (1->2), preserving every instruction boundary. Owned fixtures verify the changed first flag across all 256 combinations, other flags and unspecified bits unchanged, plus all other child round trips and I/O exception checks. Native factory/lifetime and natural game files are not executed.'}
 (ROOT/'.local/edit40-receipt.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2));return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();proof=run();path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
