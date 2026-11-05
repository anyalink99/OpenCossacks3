"""Actual importer orientation edit -> full EXE ->133945 owned CPU assertions."""
import argparse,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('3DS49 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_3ds_payload as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p49-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-3ds-import/C3Import3DS.pas';text=source.read_text();needle='standardNormalsOrientation:=not (NormalsOrientation=mnoDefault);'
 assert text.count(needle)==1;source.write_text(text.replace(needle,'standardNormalsOrientation:=not (NormalsOrientation=mnoInvert);'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0])
 assert va==0x54f36a and(a[changes[0]],b[changes[0]])==(0,1)
 fixture=project/'pascal-3ds-import/ImportChecks.dpr';text=fixture.read_text();assert text.count('ExpectedDefaultZ=1;')==1
 fixture.write_text(text.replace('ExpectedDefaultZ=1;','ExpectedDefaultZ=-1;'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='3ds-import-49')
 cfg=dict(layer,entry_point='ImportChecks.dpr',output_image='ImportChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-3ds-import/build/ImportChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks 133945',result.stdout+result.stderr
 proof={'schema':1,'module':'3ds-import-49-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':0,'after':1,'edited_CPU_checks':133945,'game_executed':False,'scope':'Actual native importer normal-orientation comparator changed from mnoDefault to mnoInvert. One immediate byte in the complete EXE changes from0 to1.133945 revised owned CPU assertions check reversed normals and unchanged vertex/UV/smoothing/material/index/frame contracts through explicit native-service models. No game, texture or natural asset proof.'}
 (ROOT/'.local/edit49-receipt.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2));return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();proof=run();path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
