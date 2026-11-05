"""Actual LWO path-separator edit -> full EXE -> revised owned CPU fixtures."""
import argparse,json,shutil,subprocess,sys,tempfile
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Models53 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_3ds_material as backend
def run():
 project=Path(tempfile.mkdtemp(prefix='c3p53-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 m=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe');assert baseline['whole_file_byte_exact']and baseline['sha256']==m['original_sha256']
 source=project/'pascal-lwo-model/C3LWObjects.pas';s=source.read_text();needle="result[i] := '\\';";assert s.count(needle)==1;source.write_text(s.replace(needle,"result[i] := '/';"),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==m['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in changes]
 assert all(0x554e28<=at<0x554e28+63 for at in addresses)and all((a[i],b[i])==(92,47)for i in changes)
 fixture=project/'pascal-lwo-model/ModelChecks.dpr';s=fixture.read_text();needle='EditedPath=False;';assert s.count(needle)==1;fixture.write_text(s.replace(needle,'EditedPath=True;'),newline='\n')
 layer=next(q for q in m['pascal_layers']if q.get('module')=='model-formats-53');cfg=dict(layer,entry_point='ModelChecks.dpr',output_image='ModelChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-lwo-model/build/ModelChecks.exe')],capture_output=True,text=True,timeout=60);assert result.returncode==0 and result.stdout.strip()=='checks 4506',result.stdout+result.stderr
 proof=dict(schema=1,module='model-formats-53-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(b),changed_bytes=1,changed_vas=addresses,before=92,after=47,edited_CPU_checks=4506,game_executed=False,scope='Actual installed LWO ToDosPath preserves forward slashes instead of converting them to backslashes. Exactly one immediate byte changes in the complete EXE;4506 revised owned CPU assertions pass. Native services use explicit models; no natural asset, file-system portability, renderer or engine lifetime claim.')
 (ROOT/'.local/edit53-receipt.json').write_text(json.dumps(proof,indent=2)+'\n',newline='\n');print(json.dumps(proof,indent=2));return proof
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();proof=run();p=EXP/'edit-demo.json'
 if a.freeze:p.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(p.read_bytes())==proof
if __name__=='__main__':main()
