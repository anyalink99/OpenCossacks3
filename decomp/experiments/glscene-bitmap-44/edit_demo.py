"""Actual RGBA intensity-alpha source edit -> complete EXE -> 33582040 owned CPU assertions."""
import argparse,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Bitmap44 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_save_closure as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p44-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-bitmap-cpu/C3BitmapCpu.pas';text=source.read_text();needle='a:=(Integer(r)+Integer(g)+Integer(b)) div 3;'
 assert text.count(needle)==1;source.write_text(text.replace(needle,'a:=(Integer(r)+Integer(g)+Integer(b)) div 5;'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0])
 assert va==0x4c2790 and(a[changes[0]],b[changes[0]])==(3,5)
 fixture=project/'pascal-bitmap-cpu/BitmapChecks.dpr';text=fixture.read_text();assert text.count('const ExpectedDivisor=3;')==1
 fixture.write_text(text.replace('const ExpectedDivisor=3;','const ExpectedDivisor=5;'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='glscene-bitmap-44')
 cfg=dict(layer,entry_point='BitmapChecks.dpr',output_image='BitmapChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-bitmap-cpu/build/BitmapChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks 33582040',result.stdout+result.stderr
 proof={'schema':1,'module':'glscene-bitmap-44-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':3,'after':5,'edited_CPU_checks':33582040,'game_executed':False,'scope':'Actual RGBA intensity-alpha divisor3 to5 reaches a complete EXE with exactly one changed MOV immediate byte. The edited owned fixture exhausts all16777216 RGB values and observes the new alpha formula, while all33582040 checks execute. RGB, sqrt-alpha, brightness/gamma, dimensions and color tables remain checked. No game/render or native asset decoder is run.'}
 (ROOT/'.local/edit44-receipt.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2));return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();proof=run();path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
