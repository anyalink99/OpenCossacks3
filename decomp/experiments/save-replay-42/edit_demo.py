"""Actual child writer source edit -> complete EXE -> 3860 owned CPU assertions."""
import argparse,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Child42 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_save_closure as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p42-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-object-writer/C3ObjectWriter.pas';text=source.read_text();needle='Version:=4;Stream.Write(Version,4);'
 assert text.count(needle)==1;source.write_text(text.replace(needle,'Version:=5;Stream.Write(Version,4);'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0])
 assert 0x7c965c<=va<0x7ca2d7 and(a[changes[0]],b[changes[0]])==(4,5)
 fixture=project/'pascal-object-writer/WriterChecks.dpr';text=fixture.read_text();assert text.count('const ExpectedVersion=4;')==1
 fixture.write_text(text.replace('const ExpectedVersion=4;','const ExpectedVersion=5;'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='save-replay-42-object-writer')
 cfg=dict(layer,entry_point='WriterChecks.dpr',output_image='WriterChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-object-writer/build/WriterChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks 3860',result.stdout+result.stderr
 proof={'schema':1,'module':'save-replay-42-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':4,'after':5,'edited_CPU_checks':3860,'game_executed':False,'scope':'Actual object writer Version immediate4 to5 reaches a complete EXE with exactly one changed MOV immediate byte, preserving all instruction boundaries. The independent owned decoder observes tag5 in every root/nested stream and all3860 assertions execute. This demonstrates control of the stream version tag only; compatibility of a new version with native readers or natural files is not claimed. No game is run.'}
 (ROOT/'.local/edit42-receipt.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2));return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();proof=run();path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
