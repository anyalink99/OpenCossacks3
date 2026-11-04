"""Actual mesh default primary-UV edit -> complete EXE -> 7951 owned CPU assertions."""
import argparse,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Mesh46 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_save_closure as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p46-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-mesh-geometry/C3MeshGeometry.pas';text=source.read_text();needle='FPrimaryUV:=2;'
 assert text.count(needle)==1;source.write_text(text.replace(needle,'FPrimaryUV:=3;'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0])
 assert va==0x4f8f49 and(a[changes[0]],b[changes[0]])==(2,3)
 fixture=project/'pascal-mesh-geometry/MeshChecks.dpr';text=fixture.read_text();assert text.count('ExpectedPrimaryUV=2;')==1
 fixture.write_text(text.replace('ExpectedPrimaryUV=2;','ExpectedPrimaryUV=3;'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='mesh-geometry-46')
 cfg=dict(layer,entry_point='MeshChecks.dpr',output_image='MeshChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-mesh-geometry/build/MeshChecks.exe')],capture_output=True,text=True,timeout=45)
 assert result.returncode==0 and result.stdout.strip()=='checks 7951',result.stdout+result.stderr
 proof={'schema':1,'module':'mesh-geometry-46-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':2,'after':3,'edited_CPU_checks':7951,'game_executed':False,'scope':'Actual mesh default primary-UV index2 to3 reaches a complete EXE as exactly one immediate byte at004F8F49.7951 real-source owned CPU/GL-call-model assertions check the revised default and unchanged geometry/state contracts. No game or rendered frame claim.'}
 (ROOT/'.local/edit46-receipt.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2));return proof

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();proof=run();path=EXP/'edit-demo.json'
 if args.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
