"""Adversarial cache/dependency/scheduler tests using owned generated inputs."""
import concurrent.futures,copy,json,os,shutil,tempfile,threading,time,inspect
from pathlib import Path
from . import backend,engine,inputs
from .store import Store,SHA,ENC
if __import__('sys').flags.optimize:raise RuntimeError('Validation54 requires enabled assertions')
def run():
 cases=[];root=Path(tempfile.mkdtemp(prefix='c3test54-'));s=Store(root/'cache');calls=[]
 def produce():calls.append(1);return {'exit_code':0,'value':7},{'data.bin':b'complete artifact'}
 def require(value,label):
  if not value:raise AssertionError(label)
  cases.append(label)
 def reject(label,fn):
  try:fn()
  except(ValueError,KeyError,AssertionError,RuntimeError,FileNotFoundError):cases.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 key={'source':'a','checker':'strict','environment':'fixed'}
 trace=os.environ.get('CODEX_TOOL_CALL_ID');real=os.environ.get('C3_VALIDATION54_REAL_INPUT')
 try:
  os.environ['CODEX_TOOL_CALL_ID']='owned trace A';a=inputs.environment();os.environ['CODEX_TOOL_CALL_ID']='owned trace B'
  require(inputs.environment()==a and os.environ['CODEX_TOOL_CALL_ID']=='owned trace B','transport correlation ID stays intact without invalidating semantic key')
  os.environ['C3_VALIDATION54_REAL_INPUT']='A';a=inputs.environment();os.environ['C3_VALIDATION54_REAL_INPUT']='B'
  require(inputs.environment()!=a,'all non-transport environment variables remain inputs')
 finally:
  for name,value in [('CODEX_TOOL_CALL_ID',trace),('C3_VALIDATION54_REAL_INPUT',real)]:
   if value is None:os.environ.pop(name,None)
   else:os.environ[name]=value
 a,f,hit=s.get('proof',key,produce);require(not hit and a['value']==7,'cold executes producer')
 a,f,hit=s.get('proof',key,produce);require(hit and len(calls)==1,'warm reuses only complete authenticated result')
 for field in key:
  changed=dict(key);changed[field]+='changed';_,_,hit=s.get('proof',changed,produce);require(not hit,'changed '+field+' invalidates')
 folder=s.root/'entries/proof'/s.key('proof',key)
 (folder/'data.bin').write_bytes(b'broken')
 _,_,hit=s.get('proof',key,produce);require(not hit,'corrupt artifact is a miss')
 receipt=json.loads((folder/'receipt.json').read_bytes());receipt['payload']['result']['value']=999;(folder/'receipt.json').write_bytes(ENC(receipt))
 _,_,hit=s.get('proof',key,produce);require(not hit,'forged successful receipt is a miss')
 receipt=json.loads((folder/'receipt.json').read_bytes());receipt['payload']['artifacts']['../escape']={'size':0,'sha256':SHA(b'')};(folder/'receipt.json').write_bytes(ENC(receipt))
 _,_,hit=s.get('proof',key,produce);require(not hit,'receipt path traversal is a miss')
 (folder/'receipt.json').unlink();_,_,hit=s.get('proof',key,produce);require(not hit,'missing receipt is a miss')
 def failure():return {'exit_code':1},{'data.bin':b'not accepted'}
 reject('failed computation never cached',lambda:s.get('failure',key,failure))
 reject('cache namespace traversal rejected',lambda:s.get('../escape',key,produce))
 reject('foreign cache directory rejected',lambda:Store(folder))
 reject('missing source directory refuses cache',lambda:inputs.files(root/'missing'))
 # Concurrent requests for exactly one input execute the producer exactly once.
 count=[]
 def slow():count.append(1);time.sleep(.1);return {'exit_code':0},{'x':b'x'}
 with concurrent.futures.ThreadPoolExecutor(max_workers=2)as pool:rows=list(pool.map(lambda _:s.get('parallel',key,slow),range(2)))
 require(len(count)==1 and sorted(q[2]for q in rows)==[False,True],'parallel identical requests have one producer')
 # Include/flag/DCU/config inventories are actual contents, never mtime/size alone.
 project=root/'project';src=project/'pas';lib=project/'lib';bin=project/'bin'
 for p in [src,lib,bin]:p.mkdir(parents=True)
 (src/'Probe.dpr').write_text("program Probe;{$I rules.inc}begin end.")
 (src/'rules.inc').write_text('{$C-}');(lib/'System.dcu').write_bytes(b'fake pinned DCU');(bin/'dcc.exe').write_bytes(b'fake pinned compiler')
 settings=dict(compiler='bin/dcc.exe',compiler_sha256=SHA((bin/'dcc.exe').read_bytes()),library_directory='lib',source_directory='pas',entry_point='Probe.dpr',output_image='Probe.exe',sources=[{'path':'pas/Probe.dpr','sha256':'inventory'}],libraries=[{'path':'lib/System.dcu','sha256':SHA((lib/'System.dcu').read_bytes())}])
 before=inputs.compiler(project,settings);timestamp=(src/'rules.inc').stat().st_mtime
 (src/'rules.inc').write_text('{$C+}');os.utime(src/'rules.inc',(timestamp,timestamp));require(inputs.compiler(project,settings)!=before,'same-size same-mtime include mutation invalidates')
 (src/'rules.inc').write_text('{$C-}');changed=copy.deepcopy(settings);changed['compiler_profile']='changed';require(inputs.compiler(project,changed)!=before,'compiler flag/profile mutation invalidates')
 (src/'Owned.pas').write_text('unit Owned;interface implementation end.')
 paired=inputs.compiler(project,settings);(src/'Owned.dcu').write_bytes(b'generated output');(src/'Probe.drc').write_bytes(b'generated resource strings')
 require(inputs.compiler(project,settings)==paired,'paired DCU and entry DRC are compiler outputs')
 (src/'Other.dpr').write_text('library Other;begin end.')
 paired=inputs.compiler(project,settings);(src/'Other.drc').write_bytes(b'another layer resource strings')
 require(inputs.compiler(project,settings)==paired,'shared-directory paired DPR/DRC remains an output')
 (src/'Unpaired.dcu').write_bytes(b'input DCU');require(inputs.compiler(project,settings)!=paired,'unpaired DCU remains a real input');(src/'Unpaired.dcu').unlink()
 overlap=copy.deepcopy(settings);overlap['libraries'].append(dict(path='pas/Owned.dcu',sha256=SHA(b'generated output')))
 reject('declared DCU cannot be hidden as paired output',lambda:inputs.compiler(project,overlap))
 (src/'Probe.cfg').write_text('@unknown-response.rsp');reject('unknown response/config dependencies refuse cache',lambda:inputs.compiler(project,settings));(src/'Probe.cfg').unlink()
 (lib/'System.dcu').write_bytes(b'bad');reject('changed pinned DCU rejected',lambda:inputs.compiler(project,settings));(lib/'System.dcu').write_bytes(b'fake pinned DCU')
 (bin/'dcc.exe').write_bytes(b'bad');reject('changed pinned compiler rejected',lambda:inputs.compiler(project,settings));(bin/'dcc.exe').write_bytes(b'fake pinned compiler')
 (src/'Probe.dpr').write_text('program Probe;{$I ../../outside.inc}begin end.');reject('unmodelled include refuses cache',lambda:inputs.compiler(project,settings))
 asm=root/'a.asm';data=root/'part.bin';nasm=root/'nasm.exe';nasm.write_bytes(b'tool');data.write_bytes(b'aaa');asm.write_text('bits32\nincbin "part.bin"\n')
 a=inputs.assembly(nasm,asm);data.write_bytes(b'bbb');require(a!=inputs.assembly(nasm,asm),'incbin mutation invalidates');asm.write_text('incbin %1');reject('dynamic assembly input refuses cache',lambda:inputs.assembly(nasm,asm))
 nested=root/'nested';nested.mkdir();(nested/'child.inc').write_text('incbin "part.bin"');(nested/'part.bin').write_bytes(b'wrong directory');asm.write_text('%include "nested/child.inc"')
 a=inputs.assembly(nasm,asm);require(str(data.resolve())in a['inputs']and str((nested/'part.bin').resolve())not in a['inputs'],'nested NASM dependencies retain original working directory')
 asm.write_text('db %!CODEX_TOOL_CALL_ID');reject('NASM environment preprocessing refuses artifact reuse',lambda:inputs.assembly(nasm,asm))
 pins=backend.audit();build,apply=backend.functions();require(build.__code__ is backend.legacy.build_project.__code__ and apply.__code__ is backend.legacy.apply_pascal.__code__,'old builder/checker code objects unchanged')
 require(backend.legacy.compile_pascal is not backend.compile_pascal,'old compile function not patched')
 for source in ['source','metadata','proof','manifest','checker','index','toolchain','runtime']:
  x=copy.deepcopy(key);x[source]='mutated';require(s.key('proof',x)!=s.key('proof',key),'dependency key rejects '+source)
 reject('unbounded parallelism rejected',lambda:engine.run(3))
 # Exact required-list validation is tested independently of external tools.
 selected=dict(required=['old','new'],historical=['old'],additional_fresh=['new'])
 good=[dict(kind='history'),dict(kind='fresh',script='new')];engine.validate_results(selected,good)
 reject('missing obligation rejected',lambda:engine.validate_results(selected,good[:1]))
 reject('duplicate obligation rejected',lambda:engine.validate_results(selected,good+good[1:]))
 reject('unknown result mode rejected',lambda:engine.validate_results(selected,[dict(kind='fabricated')]))
 reject('missing historical certificate rejected',lambda:engine.validate_results(selected,good[1:]))
 reject('fabricated obligation rejected',lambda:engine.validate_results(selected,[good[0],dict(kind='fresh',script='other')]))
 reject('duplicate historical certificate rejected',lambda:engine.validate_results(selected,good+[good[0]]))
 # Mutate only a separately compiled owned checker copy, never the legacy module.
 path=root/'checker_copy.py';source=inspect.getsource(backend.legacy.build_project);path.write_text(source)
 namespace=dict(vars(backend.legacy));exec(compile(source,str(path),'exec'),namespace);fn=namespace['build_project'];backend.audit_function(fn,pins['build_project'])
 changed={};exec(compile('def build_project(project,nasm,output=None,allow_changes=False,workers=4):\n return True\n',str(path),'exec'),changed)
 fn.__code__=changed['build_project'].__code__;reject('runtime checker mutation rejected',lambda:backend.audit_function(fn,pins['build_project']))
 return dict(schema=1,passed=True,checks=len(cases),cases=cases,legacy=pins,source_coverage_delta=0)
