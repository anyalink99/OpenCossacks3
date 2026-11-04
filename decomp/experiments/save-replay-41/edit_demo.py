"""Actual child writer source edit -> complete EXE -> 1870 owned CPU assertions."""
import argparse,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Child41 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_save_closure as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p41-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-state-children/C3ArchiveChildren.pas';text=source.read_text();needle='begin Reader:=TReader.Create(Stream,16384);try AttachmentA.ReadFromFiler(Reader);'
 assert text.count(needle)==1;source.write_text(text.replace(needle,'begin Reader:=TReader.Create(Stream,8192);try AttachmentA.ReadFromFiler(Reader);'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0])
 assert 0x4c9bd8<=va<0x4c9c33 and(a[changes[0]],b[changes[0]])==(64,32)
 fixture=project/'pascal-state-children/ArchiveChecks.dpr';text=fixture.read_text();assert text.count('const EditedAttachmentBuffer=False;')==1
 fixture.write_text(text.replace('const EditedAttachmentBuffer=False;','const EditedAttachmentBuffer=True;'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='save-replay-41-state-children')
 cfg=dict(layer,entry_point='ArchiveChecks.dpr',output_image='ArchiveChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-state-children/build/ArchiveChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks 1870',result.stdout+result.stderr
 proof={'schema':1,'module':'save-replay-41-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':64,'after':32,'edited_CPU_checks':1870,'game_executed':False,'scope':'Actual LoadAttachmentA source changes TReader buffer16384 to8192. Complete baseline/edited EXEs differ at exactly one PUSH immediate byte64 to32, preserving all instruction boundaries. Owned real TReader/TWriter tests observe requested read size8192 for A and unchanged16384 for B, verify reader release after normal/exception callbacks, and execute all1870 assertions. The wire format is unchanged; no game or native callback invocation.'}
 (ROOT/'.local/edit41-receipt.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2));return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();proof=run();path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
