"""Actual bitmap export alpha-source edit -> complete EXE -> 16218 owned CPU assertions."""
import argparse,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Bitmap45 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_save_closure as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p45-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-bitmap-exchange/C3BitmapExchange.pas';text=source.read_text();needle='Dest^[K+3]:=Src^[K+3];'
 assert text.count(needle)==1;source.write_text(text.replace(needle,'Dest^[K+3]:=Src^[K+1];'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0])
 assert va==0x4c26ba and(a[changes[0]],b[changes[0]])==(3,1)
 fixture=project/'pascal-bitmap-exchange/ExchangeChecks.dpr';text=fixture.read_text();assert text.count('const ExpectedAlphaOffset=3;')==1
 fixture.write_text(text.replace('const ExpectedAlphaOffset=3;','const ExpectedAlphaOffset=1;'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='bitmap-exchange-45')
 cfg=dict(layer,entry_point='ExchangeChecks.dpr',output_image='ExchangeChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-bitmap-exchange/build/ExchangeChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks 16218',result.stdout+result.stderr
 proof={'schema':1,'module':'bitmap-exchange-45-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':3,'after':1,'edited_CPU_checks':16218,'game_executed':False,'scope':'Actual Export32 alpha-source byte offset3 to1 reaches a complete EXE with exactly one changed memory displacement at004C26BA, preserving all instructions/references. Owned actual VCL fixtures observe green as exported alpha for all tested dimensions and new/provided destinations, while source RGBA and RGB BMP roundtrip stay checked.16218 assertions execute. No game or renderer runs.'}
 (ROOT/'.local/edit45-receipt.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2));return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();proof=run();path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
