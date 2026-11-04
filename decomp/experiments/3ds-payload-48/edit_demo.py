"""Actual box-map wire-name count edit -> full EXE ->3582 owned CPU assertions."""
import argparse,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('3DS48 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_3ds_payload as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p48-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-3ds-payload/C3Payload3DS.pas';text=source.read_text();needle='for I := 0 to 5 do Chunk.Data.MshBoxmap[I] := ReadString;'
 assert text.count(needle)==1;source.write_text(text.replace(needle,'for I := 0 to 4 do Chunk.Data.MshBoxmap[I] := ReadString;'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0])
 assert va==0x54d7f0 and(a[changes[0]],b[changes[0]])==(6,5)
 fixture=project/'pascal-3ds-payload/PayloadChecks.dpr';text=fixture.read_text();assert text.count('ExpectedBoxNames=6;')==1
 fixture.write_text(text.replace('ExpectedBoxNames=6;','ExpectedBoxNames=5;'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='3ds-payload-48')
 cfg=dict(layer,entry_point='PayloadChecks.dpr',output_image='PayloadChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-3ds-payload/build/PayloadChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks 3582',result.stdout+result.stderr
 proof={'schema':1,'module':'3ds-payload-48-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':6,'after':5,'edited_CPU_checks':3582,'game_executed':False,'scope':'Actual MSH_BOXMAP Pascal loop edited from six names to five reaches a complete EXE as one immediate byte.3582 revised owned CPU assertions check changed stream position and five decoded names. Explicit native service models; no game or natural asset proof.'}
 (ROOT/'.local/edit48-receipt.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2));return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();proof=run();path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
