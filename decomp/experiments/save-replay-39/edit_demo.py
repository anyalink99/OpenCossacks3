"""Owned optional-formation edit -> complete EXE -> source CPU round trip."""
import argparse,json,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import fixed_image_save_closure as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p39-'))/'recovered'
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-group-streams/C3GroupStreams.pas';text=source.read_text();needle='B:=False;Stream.Write(B,1);if B then'
 assert text.count(needle)==1;source.write_text(text.replace(needle,'B:=True;Stream.Write(B,1);if B then'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0])
 assert 0x7b0e38<=va<0x7b15d7 and(a[changes[0]],b[changes[0]])==(0,1)
 fixture=project/'pascal-group-streams/GroupChecks.dpr';text=fixture.read_text();assert text.count('const ExpectedFormation=False;')==1
 fixture.write_text(text.replace('const ExpectedFormation=False;','const ExpectedFormation=True;'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='save-replay-39-groups')
 cfg=dict(layer,entry_point='GroupChecks.dpr',output_image='GroupChecks.exe');backend.compile_pascal(project,cfg)
 test=subprocess.run([str(project/'pascal-group-streams/build/GroupChecks.exe')],capture_output=True,text=True,timeout=45)
 assert test.returncode==0 and test.stdout.strip()=='checks 409',test.stdout+test.stderr
 result={'schema':1,'module':'save-replay-39-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':0,'after':1,'edited_CPU_checks':409,'game_executed':False,'scope':'Actual recovered group writer optional-formation flag False->True; complete EXEs differ at exactly one immediate byte. Owned CPU fixtures execute both formation callbacks, emit/read their two marker chunks, and preserve version0..7/name/ID round trips. Original child implementations, natural game files and engine lifetime are not exercised.'}
 (ROOT/'.local/edit39-receipt.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2));return result

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();result=run();path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(result,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==result
if __name__=='__main__':main()
