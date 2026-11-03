"""Owned source edit -> complete EXE -> CPU behavior; never launches the game."""
import argparse,json,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import fixed_image_save_closure as backend
from address_link import sha

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p38-'))/'recovered'
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 manifest=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe'
 baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe')
 assert baseline['whole_file_byte_exact']and baseline['sha256']==manifest['original_sha256']
 source=project/'pascal-save-closure/C3ClosureTerrain.pas';text=source.read_text();needle='Water.Value:=100';assert text.count(needle)==1
 source.write_text(text.replace(needle,'Water.Value:=101'),newline='\n')
 edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y]
 assert len(a)==len(b)==manifest['original_size']and len(changes)==1
 import pefile
 pe=pefile.PE(data=a,fast_load=True);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(changes[0]);assert 0x80fc44<=va<0x80fcb4 and(a[changes[0]],b[changes[0]])==(100,101)
 fixture=project/'pascal-save-closure/ClosureChecks.dpr';text=fixture.read_text();assert text.count('Water.Value=100')==1
 fixture.write_text(text.replace('Water.Value=100','Water.Value=101'),newline='\n')
 layer=next(q for q in manifest['pascal_layers']if q.get('module')=='save-replay-38-closure')
 cfg=dict(layer,entry_point='ClosureChecks.dpr',output_image='ClosureChecks.exe');backend.compile_pascal(project,cfg)
 test=subprocess.run([str(project/'pascal-save-closure/build/ClosureChecks.exe')],capture_output=True,text=True,timeout=45);assert test.returncode==0 and test.stdout.strip()=='checks 397',test.stdout+test.stderr
 result={'schema':1,'module':'save-replay-38-source-edit','functions':[],'baseline_sha256':baseline['sha256'],'edited_sha256':edited['sha256'],'size':len(b),'changed_bytes':1,'changed_va':va,'before':100,'after':101,'edited_CPU_checks':397,'game_executed':False,'scope':'Actual recovered water source default100->101; complete EXEs built; exact one native immediate byte differs; owned water fixture observes101. Rendering, installed assets and natural game/save/replay execution are not tested.'}
 (ROOT/'.local/edit38-receipt.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2));return result
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
 result=run();path=EXP/'edit-demo.json'
 encoded=(json.dumps(result,indent=2,sort_keys=True)+'\n').encode()
 if args.freeze:path.write_bytes(encoded)
 else:assert json.loads(path.read_bytes())==result
if __name__=='__main__':main()
