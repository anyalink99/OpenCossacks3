"""Actual 3DS database dirty flag edit -> complete EXE -> 67294 owned CPU assertions."""
import argparse,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('3DS47 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_save_closure as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p47-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-3ds-support/C3File3DS.pas';text=source.read_text();needle='MatListDirty := True;'
 assert text.count(needle)==1;source.write_text(text.replace(needle,'MatListDirty := False;'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0])
 assert va==0x54b716 and(a[changes[0]],b[changes[0]])==(1,0)
 fixture=project/'pascal-3ds-support/ThreeDSChecks.dpr';text=fixture.read_text();assert text.count('ExpectedMaterialDirty=True;')==1
 fixture.write_text(text.replace('ExpectedMaterialDirty=True;','ExpectedMaterialDirty=False;'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='3ds-support-47')
 cfg=dict(layer,entry_point='ThreeDSChecks.dpr',output_image='ThreeDSChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-3ds-support/build/ThreeDSChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks 67294',result.stdout+result.stderr
 proof={'schema':1,'module':'3ds-support-47-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':1,'after':0,'edited_CPU_checks':67294,'game_executed':False,'scope':'Actual TFile3DS database material-dirty default True to False reaches a complete EXE as exactly one immediate byte at0054B716.67294 revised real-source owned CPU assertions check the changed default and unchanged stream/cache/chunk-tree contracts. Explicit native service models; no game or natural asset proof.'}
 (ROOT/'.local/edit47-receipt.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2));return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();proof=run();path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
