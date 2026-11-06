"""Versioned cached builder. Legacy function code/checkers remain unchanged."""
import copy,hashlib,inspect,json,os,sys,threading,time,types
from pathlib import Path
from . import inputs
from .store import Store,SHA,ENC
if sys.flags.optimize:raise RuntimeError('Validation54 requires enabled assertions')
ROOT=Path(__file__).resolve().parents[3];EXP=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
import fixed_image_3ds_material as legacy
_local=threading.local();_store=None
def configure(path):
 global _store
 _store=Store(path);return _store
def store():
 global _store
 if _store is None:_store=Store(ROOT/'.local/cache54')
 return _store
def clone(fn,namespace):
 result=types.FunctionType(fn.__code__,namespace,fn.__name__,fn.__defaults__,fn.__closure__)
 result.__kwdefaults__=fn.__kwdefaults__;return result
def audit():
 legacy.legacy_pin();pins=json.loads((EXP/'legacy-pins.json').read_bytes())
 for name in ['apply_pascal','build_project','compile_pascal','assemble']:
  audit_function(getattr(legacy,name),pins[name])
 return pins
def audit_function(fn,digest):
 source=inspect.getsource(fn)
 if SHA(source.encode())!=digest:raise ValueError('Unreviewed legacy function '+fn.__name__)
 module=compile('\n'*(fn.__code__.co_firstlineno-1)+source,fn.__code__.co_filename,'exec',dont_inherit=True,optimize=0)
 expected=next(q for q in module.co_consts if isinstance(q,types.CodeType)and q.co_name==fn.__name__)
 if expected!=fn.__code__:raise ValueError('Runtime checker code changed: '+fn.__name__)
def context():
 native=ROOT/'decomp/game/cossacks.exe'
 return dict(environment=inputs.environment(),python_runtime=inputs.python_runtime(),implementation=inputs.implementation(ROOT),reference_inputs=inputs.files(ROOT/'decomp/reference'),native_sha256=SHA(native.read_bytes())if native.exists()else None,legacy=audit())
def compile_pascal(project,settings):
 begin=time.perf_counter();s=store();ctx=getattr(_local,'context',None)or context()
 tool_scan=getattr(_local,'tool_scan',None)
 try:before=inputs.compiler(project,settings,tool_scan)
 except inputs.Unsupported as error:
  s.event('compile','fresh',0,'unsupported',str(error));return legacy.compile_pascal(project,settings)
 directory=Path(project)/settings.get('source_directory','pascal');image=settings.get('output_image','Cossacks.exe');entry=Path(settings.get('entry_point','Cossacks.dpr')).stem
 def produce():
  legacy.compile_pascal(project,settings)
  if inputs.compiler(project,settings,tool_scan)!=before:raise ValueError('Compiler inputs changed during compilation')
  out=directory/'build';files={'image.bin':(out/image).read_bytes(),'symbols.map':(out/(entry+'.map')).read_bytes()}
  if(out/'compiler.log').exists():files['compiler.log']=(out/'compiler.log').read_bytes()
  return dict(exit_code=0),files
 result,files,hit=s.get('compile',dict(context=ctx,compiler=before),produce)
 if inputs.compiler(project,settings,tool_scan)!=before:raise ValueError('Compiler inputs changed during cache lookup')
 if getattr(_local,'context',None)is None and context()!=ctx:raise ValueError('Compiler context changed')
 out=directory/'build';out.mkdir(exist_ok=True)
 (out/image).write_bytes(files['image.bin']);(out/(entry+'.map')).write_bytes(files['symbols.map'])
 if 'compiler.log'in files:(out/'compiler.log').write_bytes(files['compiler.log'])
 return legacy.load_pe(files['image.bin'])
def assemble(nasm,source,target,ctx=None):
 s=store();ctx=ctx or getattr(_local,'context',None)or context()
 try:before=inputs.assembly(nasm,source)
 except inputs.Unsupported:return legacy.assemble(nasm,source,target)
 def produce():
  code,error=legacy.assemble(nasm,source,target)
  if code:raise RuntimeError(error)
  if inputs.assembly(nasm,source)!=before:raise ValueError('Assembler inputs changed')
  return dict(exit_code=0),{'chunk.bin':Path(target).read_bytes()}
 _,files,_=s.get('assembly',dict(context=ctx,assembly=before),produce)
 if inputs.assembly(nasm,source)!=before:raise ValueError('Assembler input changed during lookup')
 Path(target).write_bytes(files['chunk.bin']);return 0,''
def functions(ctx=None):
 namespace=dict(vars(legacy));namespace['compile_pascal']=compile_pascal;namespace['assemble']=lambda n,s,t:assemble(n,s,t,ctx)
 apply=clone(legacy.apply_pascal,namespace);namespace['apply_pascal']=apply
 build=clone(legacy.build_project,namespace)
 # Exact code objects; the only replaced global services are declared above.
 assert apply.__code__ is legacy.apply_pascal.__code__ and build.__code__ is legacy.build_project.__code__
 return build,apply
def project_inputs(project,nasm,ctx):
 project=Path(project).resolve();m=json.loads((project/'project.json').read_bytes())
 # Full project inventory also protects all metadata, proofs, inputs and tools.
 declared=[q['path']for layer in [m.get('pascal',{})]+m.get('pascal_layers',[])for q in layer.get('sources',[])]
 if any('build'in Path(x).parts for x in declared):raise ValueError('Declared input intersects generated output')
 inventory=inputs.files(project);generated=set();compilers=[];assemblies=[];cacheable=True;tool_scan={}
 for chunk in m.get('chunks',[]):
  try:assemblies.append(inputs.assembly(nasm,project/chunk['source']))
  except inputs.Unsupported as error:cacheable=False;assemblies.append(dict(unsupported=str(error)))
 for cfg in [m.get('pascal',{})]+m.get('pascal_layers',[]):
  if not cfg:continue
  try:
   entry=inputs.compiler(project,cfg,tool_scan);compilers.append(entry);generated.update(project/p for p in entry['generated_outputs'])
  except inputs.Unsupported as error:
   cacheable=False;compilers.append(dict(unsupported=str(error)))
   try:generated.update(inputs.compiler_outputs(project,cfg))
   except inputs.Unsupported:pass
 for p in generated:inventory.pop(p.relative_to(project).as_posix(),None)
 return dict(context=ctx,project=str(project),files=inventory,compilers=compilers,assemblies=assemblies,cacheable=cacheable,nasm=str(Path(nasm).resolve()),nasm_sha256=SHA(Path(nasm).read_bytes()))
def protected_output(project,m,output):
 out=Path(output or Path(project)/'build/cossacks.exe').resolve()
 forbidden=[(legacy.ROOT/'game/cossacks.exe').resolve(),Path(m.get('reference_path',legacy.ROOT/'game/cossacks.exe')).resolve()]
 if out in forbidden:raise ValueError('Refusing to overwrite reference EXE')
 return out
def build_project(project,nasm,output=None,allow_changes=False,workers=4):
 if not 1<=workers<=4:raise ValueError('Bounded assembler parallelism requires1..4 workers')
 s=store();ctx=context();project=Path(project).resolve();before=project_inputs(project,nasm,ctx);m=json.loads((project/'project.json').read_bytes());out=protected_output(project,m,output)
 build,_=functions(ctx);_local.context=ctx;_local.tool_scan={}
 try:
  if allow_changes or not before['cacheable']:
   result=build(project,nasm,out,allow_changes,workers)
  else:
   def produce():
    report=build(project,nasm,out,False,workers)
    if not report['whole_file_byte_exact']or report['sha256']!=m['original_sha256']:raise ValueError('Unproved baseline')
    if project_inputs(project,nasm,ctx)!=before:raise ValueError('Build inputs changed')
    return report,{'image.bin':out.read_bytes()}
   result,files,hit=s.get('baseline',before,produce)
   data=files['image.bin']
   if len(data)!=m['original_size']or SHA(data)!=m['original_sha256']or not result['whole_file_byte_exact']:raise ValueError('Corrupt baseline result')
   result=copy.deepcopy(result);result['output']=str(out);out.parent.mkdir(parents=True,exist_ok=True);out.write_bytes(data)
   (project/'build').mkdir(exist_ok=True);legacy.write_json(project/'build/report.json',result)
  if project_inputs(project,nasm,ctx)!=before:raise ValueError('Project inputs changed during build')
  if context()!=ctx:raise ValueError('Builder/checker context changed during build')
  return result
 finally:_local.context=None;_local.tool_scan=None
