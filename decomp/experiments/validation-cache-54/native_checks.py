"""Real D7 cache comparisons and mutations in a disposable owned project."""
import copy,json,shutil,subprocess,tempfile
from pathlib import Path
from . import backend,inputs
from .store import SHA
ROOT=Path(__file__).resolve().parents[3]
def run():
 out=Path(tempfile.mkdtemp(prefix='c3n54-'));project=out/'project';project.mkdir();(project/'pas').mkdir();cases=[];old_store=backend._store
 shutil.copytree(ROOT/'decomp/recovered/tools',project/'tools')
 cfg=copy.deepcopy(json.loads((ROOT/'decomp/recovered/project.json').read_bytes())['pascal']);cfg.update(source_directory='pas',entry_point='Probe.dpr',output_image='Probe.exe');cfg['sources']=[dict(path='pas/Probe.dpr',sha256='actual-source-inventory')]
 p=project/'pas/Probe.dpr';p.write_text("program Probe;{$APPTYPE CONSOLE}begin WriteLn(7);end.\n",newline='\n')
 backend.configure(out/'cache')
 def check(value,label):
  if not value:raise AssertionError(label)
  cases.append(label)
 def code(pe):
  # Only typed PE resource-directory timestamps vary between D7 invocations.
  # This is a compiler-comparison test, never a relaxation of native body/full EXE proofs.
  import pefile
  pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_RESOURCE']])
  raw=bytearray(pe.__data__)
  def resource(node):
   at=node.struct.get_field_absolute_offset('TimeDateStamp');raw[at:at+4]=bytes(4)
   for entry in node.entries:
    if hasattr(entry,'directory'):resource(entry.directory)
  if hasattr(pe,'DIRECTORY_ENTRY_RESOURCE'):resource(pe.DIRECTORY_ENTRY_RESOURCE)
  return bytes(raw)
 def execute(expected):
  q=subprocess.run([str(project/'pas/build/Probe.exe')],capture_output=True,text=True,timeout=15);check(q.returncode==0 and q.stdout.strip()==str(expected),'owned native behavior '+str(expected))
 try:
  reference=backend.legacy.compile_pascal(project,cfg);(out/'legacy.exe').write_bytes(reference.__data__);a=backend.compile_pascal(project,cfg)
  check(code(a)==code(reference),'fresh/cached compiler identical except typed resource timestamps');execute(7)
  before=len(backend.store().events);b=backend.compile_pascal(project,cfg);check(b.__data__==a.__data__ and backend.store().events[-1]['mode']=='hit','real compiler warm hit is byte exact');execute(7)
  text=p.read_text();stamp=p.stat().st_mtime;p.write_text(text.replace('WriteLn(7)','WriteLn(8)'),newline='\n');__import__('os').utime(p,(stamp,stamp));c=backend.compile_pascal(project,cfg);check(backend.store().events[-1]['mode']=='miss'and code(c)!=code(a),'same-size same-mtime real source edit recompiles');execute(8)
  # A corrupt MAP must force an actual recompilation, not a green receipt.
  event=backend.store().events[-1];folder=backend.store().root/'entries/compile'/event['key'];(folder/'symbols.map').write_bytes(b'corrupt MAP')
  c=backend.compile_pascal(project,cfg);check(backend.store().events[-1]['mode']=='miss','corrupt real MAP recompiles');execute(8)
  (folder/'image.bin').write_bytes(b'corrupt executable');backend.compile_pascal(project,cfg);check(backend.store().events[-1]['mode']=='miss','corrupt real image recompiles');execute(8)
  flags=copy.deepcopy(cfg);flags['compiler_profile']='d7-save-closure-no-carrier-assert-literals-v1';backend.compile_pascal(project,flags);check(backend.store().events[-1]['mode']=='miss','real compiler profile invalidates')
  return dict(passed=True,checks=len(cases),cases=cases,cache=backend.store().summary(),game_executed=False)
 finally:backend._store=old_store
