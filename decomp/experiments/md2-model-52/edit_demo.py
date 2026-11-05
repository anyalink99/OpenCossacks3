"""Actual MD2 UV source edit -> complete EXE -> revised owned CPU fixtures."""
import argparse,json,shutil,subprocess,sys,tempfile
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('MD252 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'));import fixed_image_3ds_material as backend

def run():
 project=Path(tempfile.mkdtemp(prefix='c3p52-'))/'recovered';shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 m=json.loads((project/'project.json').read_bytes());nasm=project/'tools/nasm.exe';baseline=backend.build_project(project,nasm,output=project/'build/baseline.exe');assert baseline['whole_file_byte_exact']and baseline['sha256']==m['original_sha256']
 source=project/'pascal-md2-model/C3MD2Import.pas';s=source.read_text()
 for channel in ['a','b','c']:
  needle='-'+channel+'_t';assert s.count(needle)==1;s=s.replace(needle,'Abs('+channel+'_t)')
 source.write_text(s,newline='\n');edited=backend.build_project(project,nasm,output=project/'build/edited.exe',allow_changes=True)
 a=(project/'build/baseline.exe').read_bytes();b=(project/'build/edited.exe').read_bytes();changes=[i for i,(x,y)in enumerate(zip(a,b))if x!=y];assert len(a)==len(b)==m['original_size']and len(changes)==3
 import pefile,capstone
 pe=pefile.PE(data=a,fast_load=True);start=0x550064;raw=a[pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase):][:536]
 expected=[i.address+1 for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(raw,start)if i.mnemonic=='fchs'];assert len(expected)==3
 addresses=[pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(i)for i in changes];assert addresses==expected and all((a[i],b[i])==(0xe0,0xe1)for i in changes)
 fixture=project/'pascal-md2-model/MD2Checks.dpr';s=fixture.read_text();needle='EditedUVPolicy=False;';assert s.count(needle)==1;fixture.write_text(s.replace(needle,'EditedUVPolicy=True;'),newline='\n')
 layer=next(q for q in m['pascal_layers']if q.get('module')=='md2-model-52');cfg=dict(layer,entry_point='MD2Checks.dpr',output_image='MD2Checks.exe');backend.compile_pascal(project,cfg)
 result=subprocess.run([str(project/'pascal-md2-model/build/MD2Checks.exe')],capture_output=True,text=True,timeout=60);assert result.returncode==0 and result.stdout.strip()=='checks 5771',result.stdout+result.stderr
 proof=dict(schema=1,module='md2-model-52-source-edit',functions=[],baseline_sha256=baseline['sha256'],edited_sha256=edited['sha256'],size=len(b),changed_bytes=3,changed_vas=addresses,before=224,after=225,edited_CPU_checks=5771,game_executed=False,scope='Actual installed MD2 importer changes V=-T to V=Abs(T) in all three triangle corners. Three FCHS->FABS opcode bytes change in the complete EXE;5771 revised owned CPU assertions pass. Native services/child codecs are explicit models; no natural asset, engine lifetime, malformed-input safety or renderer proof.')
 (ROOT/'.local/edit52-receipt.json').write_text(json.dumps(proof,indent=2)+'\n',newline='\n');print(json.dumps(proof,indent=2));return proof
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();proof=run();p=EXP/'edit-demo.json'
 if a.freeze:p.write_bytes((json.dumps(proof,indent=2,sort_keys=True)+'\n').encode())
 else:assert json.loads(p.read_bytes())==proof
if __name__=='__main__':main()
