"""Fresh reproduction of immutable historical evidence before a CLI version step.

No checker, frozen report, hash or __file__ is patched. The exact historical
Git tree is materialized, its original verifiers run normally, and current
source/ledger/layers must preserve every prior input. The current full build is
validated separately and must include every historical installed layer.
"""
import hashlib,io,json,os,subprocess,sys,tarfile,tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
HISTORICAL='c5fcac9e9527137a302dcfd1b2a224147b8c7e4c'
EXCEPTIONS={'README.md','decomp/README.md','decomp/decomp.py','decomp/recovered/project.json','recovery/accepted.json'}

def sha(data):return hashlib.sha256(data).hexdigest()
def run(args,cwd):
 print('archival: '+' '.join(str(x)for x in args),flush=True)
 subprocess.run([str(x)for x in args],cwd=cwd,check=True)
def materialize():
 # A short owned TEMP path avoids Delphi7's source path limit. There is no
 # recursive deletion and no installed game directory is touched.
 out=Path(tempfile.mkdtemp(prefix='c3h38-'))
 archive=subprocess.check_output(['git','archive','--format=tar',HISTORICAL],cwd=ROOT)
 with tarfile.open(fileobj=io.BytesIO(archive))as tf:
  for member in tf.getmembers():
   target=(out/member.name).resolve()
   assert target.is_relative_to(out.resolve())and not(member.issym()or member.islnk())
   tf.extract(member,out)
 (out/'.owned-save-closure-archive.json').write_text(json.dumps({'commit':HISTORICAL,'purpose':'fresh immutable evidence replay'}))
 return out

GENERATED_REPORT='decomp/recovered/build/report.json'

def generated_output(root,report=None):
 manifest=json.loads((root/'decomp/recovered/project.json').read_bytes())
 report=json.loads((root/GENERATED_REPORT).read_bytes())if report is None else report
 output=root/'decomp/recovered/build/cossacks.exe'
 assert report['whole_file_byte_exact']is True and report['source_edits_allowed']is False
 assert report['sha256']==manifest['original_sha256']==sha(output.read_bytes())
 assert report['size']==manifest['original_size']==output.stat().st_size
 assert Path(report['output']).resolve()==output.resolve()
 assert report['tool']['sha256']==manifest['nasm_sha256']
 assert report['assembly_chunks_built']==len(manifest['chunks'])
 settings=([manifest['pascal']]if manifest.get('pascal')else[])+manifest['pascal_layers']
 source=[q for layer in settings if layer.get('origin')!='stock_dcu'for q in layer['functions']]
 stock=[q for layer in settings if layer.get('origin')=='stock_dcu'for q in layer['functions']]
 for key,expected in [('pascal_recompiled_bodies',len(source)),('pascal_recompiled_bytes',sum(q['size']for q in source)),('stock_dcu_linked_bodies',len(stock)),('stock_dcu_linked_bytes',sum(q['size']for q in stock))]:
  assert report['coverage'][key]==expected,('Generated build census changed',key)
 return {'role':'generated output, not an immutable historical input','sha256':report['sha256'],'size':report['size'],'source_bodies':len(source),'source_full_bytes':sum(q['size']for q in source),'stock_bodies':len(stock),'whole_file_byte_exact':True}

def output_negatives(root):
 import copy
 good=json.loads((root/GENERATED_REPORT).read_bytes());checks=[]
 for field,value in [('whole_file_byte_exact',False),('source_edits_allowed',True),('sha256','0'*64),('size',1),('assembly_chunks_built',0),('output',str(root/'unowned.exe'))]:
  bad=copy.deepcopy(good);bad[field]=value
  try:generated_output(root,bad)
  except AssertionError:checks.append(field)
  else:raise AssertionError('Invalid generated output accepted: '+field)
 for key in ['pascal_recompiled_bodies','pascal_recompiled_bytes','stock_dcu_linked_bodies','stock_dcu_linked_bytes']:
  bad=copy.deepcopy(good);bad['coverage'][key]+=1
  try:generated_output(root,bad)
  except AssertionError:checks.append(key)
  else:raise AssertionError('Invalid generated census accepted: '+key)
 return checks

def generated_roles(root,manifest=None):
 manifest=json.loads((root/'decomp/recovered/project.json').read_bytes())if manifest is None else manifest
 settings=([manifest['pascal']]if manifest.get('pascal')else[])+manifest['pascal_layers']
 directories={('decomp/recovered/'+q.get('source_directory','pascal')+'/build/').replace('\\','/')for q in settings}
 assembled={'decomp/recovered/build/'+Path(q['source']).stem+'.bin'for q in manifest['chunks']}
 def output(rel):
  return rel in assembled or any(rel.startswith(d)and Path(rel).suffix.lower()in {'.dll','.exe','.dcu','.map','.log'}for d in directories)
 # Exclusions are actual compile/assemble destinations from the pinned builder.
 # None of the compiler, libraries, source/entry files, support files, assembly
 # input files or opaque template may be classified as a generated destination.
 protected=['decomp/recovered/opaque.bin','decomp/recovered/tools/nasm.exe']
 protected+=['decomp/recovered/'+q['source']for q in manifest['chunks']]
 for cfg in settings:
  values=[cfg['compiler'],cfg['library_directory'],*cfg.get('unit_directories',[]),cfg.get('source_directory','pascal')+'/'+cfg.get('entry_point','Cossacks.dpr')]
  values +=[x['path']for x in cfg.get('libraries',[])+cfg.get('compiler_support',[])+cfg['sources']]
  protected +=['decomp/recovered/'+str(x).replace('\\','/')for x in values]
 assert not any(output(x)for x in protected),'A declared immutable build input was misclassified as output'
 return output,{'declared_pascal_output_directories':len(directories),'declared_assembled_outputs':len(assembled),'protected_input_paths':len(set(protected)),'input_output_disjoint':True}

def role_negative(root):
 import copy
 manifest=json.loads((root/'decomp/recovered/project.json').read_bytes());cfg=manifest['pascal_layers'][0]
 cfg['sources'][0]['path']=cfg.get('source_directory','pascal')+'/build/fake-input.pas'
 # .pas is not an excluded compiler output at all. Use a compiler dependency
 # ending .dcu to exercise the safety check for a genuine ambiguous input kind.
 cfg['libraries'][0]['path']=cfg.get('source_directory','pascal')+'/build/fake-input.dcu'
 try:generated_roles(root,manifest)
 except AssertionError:return {'declared_DCU_input_inside_output_directory_rejected':True}
 raise AssertionError('A library input was hidden as a generated DCU')

def preservation(old,root=None):
 root=ROOT if root is None else root
 files=subprocess.check_output(['git','ls-tree','-rz','--name-only',HISTORICAL],cwd=root).decode().split('\0')
 compared={};output_contract=None;generated=[]
 is_output,roles=generated_roles(root);roles.update(role_negative(root))
 for rel in filter(None,files):
  a=old/rel;b=root/rel
  if rel==GENERATED_REPORT:
   if a.read_bytes()==b.read_bytes():output_contract={'role':'unchanged historical build output; current full build is independently mandatory'}
   else:output_contract=generated_output(root);output_contract['negative_checks']=output_negatives(root)
   continue
  if is_output(rel):generated.append(rel);continue
  if rel in EXCEPTIONS:continue
  assert b.is_file()and a.read_bytes()==b.read_bytes(),('Historical input changed',rel)
  compared[rel]=sha(a.read_bytes())
 prior=json.loads((old/'decomp/recovered/project.json').read_bytes());current=json.loads((root/'decomp/recovered/project.json').read_bytes())
 old_layers=prior.pop('pascal_layers');new_layers=current.pop('pascal_layers');assert current==prior
 assert new_layers[:len(old_layers)]==old_layers
 a=json.loads((old/'recovery/accepted.json').read_bytes());b=json.loads((root/'recovery/accepted.json').read_bytes())
 before={q['va']:q for q in a['functions']};now={q['va']:q for q in b['functions']}
 assert all(now.get(va)==row for va,row in before.items())
 assert a['binary_sha256']==b['binary_sha256']
 assert (root/'decomp/decomp.py').read_bytes()==(ROOT/'decomp/decomp.py').read_bytes()
 # Compatibility proves that the only current CLI difference is its backend
 # import and every previous build path is structurally unchanged.
 sys.path.insert(0,str(root/'decomp/toolchain/c3'));sys.path.insert(0,str(Path(__file__).parent))
 from backend_compatibility import verify
 compatibility=verify()
 return {'commit':HISTORICAL,'preserved_files':len(compared),'preserved_files_digest':sha(json.dumps(compared,sort_keys=True).encode()),'preserved_layers':len(old_layers),'preserved_functions':len(before),'backend_compatibility':compatibility,'generated_build_output':output_contract,'generated_role_contract':roles,'regenerated_historical_output_count':len(generated),'regenerated_historical_output_list_sha256':sha(json.dumps(sorted(generated)).encode())},a

def main():
 out=materialize();receipt,ledger=preservation(out)
 run([sys.executable,'tools/recovery.py','setup','--skip-venv'],out)
 scripts=sorted(set(ledger['experiment_verifiers'].values()))
 for script in scripts:run([sys.executable,script],out)
 receipt.update(fresh_verifiers=scripts,all_passed=True)
 target=ROOT/'.local/archive38-fresh-receipt.json';target.parent.mkdir(exist_ok=True)
 target.write_text(json.dumps(receipt,indent=2)+'\n')
 print(json.dumps(receipt,indent=2),flush=True)
if __name__=='__main__':main()
