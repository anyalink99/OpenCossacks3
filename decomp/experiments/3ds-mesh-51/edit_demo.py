"""Actual mesh map-scale edit -> full EXE -> owned source CPU assertions."""
import argparse,json,shutil,subprocess,sys,tempfile
if sys.flags.optimize:raise RuntimeError('3DS51 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_3ds_material as backend
def run():
 project=Path(tempfile.mkdtemp(prefix='c3p51-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 m=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe');assert baseline['whole_file_byte_exact']and baseline['sha256']==m['original_sha256']
 source=project/'pascal-3ds-mesh/C3MeshPacket.pas';text=source.read_text();needle='Map.Scale := 1;';assert text.count(needle)==1
 source.write_text(text.replace(needle,'Map.Scale := 0.5;'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==m['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0]);assert va==0x549ef7 and(a[changes[0]],b[changes[0]])==(128,0)
 fixture=project/'pascal-3ds-mesh/MeshPacketChecks.dpr';text=fixture.read_text();needle='ExpectedMapScale=1;';assert text.count(needle)==1
 fixture.write_text(text.replace(needle,'ExpectedMapScale=0.5;'),newline='\n')
 layer=next(q for q in m['pascal_layers']if q.get('module')=='3ds-mesh-51');cfg=dict(layer,entry_point='MeshPacketChecks.dpr',output_image='MeshPacketChecks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-3ds-mesh/build/MeshPacketChecks.exe')],capture_output=True,text=True,timeout=60)
 assert result.returncode==0 and result.stdout.strip()=='checks 67936',result.stdout+result.stderr
 proof={'schema':1,'module':'3ds-mesh-51-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':128,'after':0,'edited_CPU_checks':67936,'game_executed':False,'scope':'Actual installed InitMeshObj mapping-scale default changes from1 to0.5 in the complete EXE, with a single immediate byte at00549EF7. All67936 revised owned CPU assertions pass, including synthetic3DS extraction and memory-manager observations. No natural assets, hostile-input, allocation-failure or GPU proof.'}
 (ROOT/'.local/edit51-receipt.json').write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2));return proof
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();proof=run();path=EXP/'edit-demo.json'
 if a.freeze:path.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(path.read_bytes())==proof
if __name__=='__main__':main()
