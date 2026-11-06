"""Conservative real-byte input inventories; no mtime-based acceptance."""
import hashlib,json,locale,os,platform,re,sys
from pathlib import Path
SHA=lambda x:hashlib.sha256(x).hexdigest()
ENC=lambda x:json.dumps(x,sort_keys=True,separators=(',',':')).encode()
class Unsupported(ValueError):pass
def files(root,ignore=('build','__pycache__','.git','.local')):
 root=Path(root).resolve();result={}
 if not root.is_dir():raise Unsupported('Missing input directory: '+str(root))
 for base,dirs,names in os.walk(root,followlinks=False):
  if any((Path(base)/d).is_symlink()or (Path(base)/d).resolve()!=(Path(base)/d).absolute()for d in dirs if d not in ignore):raise Unsupported('Linked input directory')
  dirs[:]=sorted(d for d in dirs if d not in ignore)
  for name in sorted(names):
   path=Path(base)/name
   if path.is_symlink():raise Unsupported('Symlink input: '+str(path))
   result[path.relative_to(root).as_posix()]=SHA(path.read_bytes())
 return result
def environment():
 # Absolute paths are intentional. No unproved cross-machine/path cache reuse.
 # Transport tracing remains intact in this process and all children. Its per-call
 # correlation ID is not a semantic build input. All other variables stay keyed.
 transport=['CODEX_TOOL_CALL_ID'];semantic={k:v for k,v in sorted(os.environ.items())if k not in transport}
 return dict(python=sys.version,executable=str(Path(sys.executable).resolve()),python_sha256=SHA(Path(sys.executable).read_bytes()),platform=platform.platform(),locale=list(locale.getlocale()),environment=SHA(ENC(semantic)),excluded_transport_metadata=transport)
def python_runtime():
 roots=[(Path(sys.base_prefix)/'Lib',('__pycache__','site-packages')),(Path(sys.prefix)/'Lib/site-packages',('__pycache__',)),(Path(sys.base_prefix)/'DLLs',('__pycache__',))]
 result={}
 for path,ignore in roots:
  if path.exists():
   inventory=files(path,ignore=ignore);result[str(path.resolve())]=dict(files=len(inventory),digest=SHA(ENC(inventory)))
 windir=Path(os.environ.get('WINDIR','C:/Windows'))
 for directory in ['System32','SysWOW64']:
  for name in ['ntdll.dll','kernel32.dll','kernelbase.dll','advapi32.dll','user32.dll','gdi32.dll','ole32.dll','oleaut32.dll','msvcrt.dll','ucrtbase.dll']:
   path=windir/directory/name
   if path.exists():result[str(path.resolve())]=SHA(path.read_bytes())
 return result
def implementation(root):
 paths=list((root/'decomp/toolchain/c3').glob('*.py'))+list((root/'decomp/experiments/validation-cache-54').glob('*.py'))
 # All current optimizer and unchanged transitive builder/checker implementations.
 paths+=list((root/'decomp/experiments').glob('*/carrier_compile.py'))
 for directory in ['save-replay-19','save-replay-38']:paths+=list((root/'decomp/experiments'/directory).glob('*.py'))
 paths+=[root/'decomp/experiments/validation-cache-54/legacy-pins.json']
 return {p.relative_to(root).as_posix():SHA(p.read_bytes())for p in sorted(paths)}
def resolve(project,name):
 path=Path(name);return path.resolve()if path.is_absolute()else(project/path).resolve()

def source_inventory(project,settings):
 # D7 also writes paired DCUs and the entry DRC beside sources with -Nbuild.
 # Only outputs with an actual corresponding source are classified here.
 project=Path(project).resolve();roots={resolve(project,settings.get('source_directory','pascal'))}
 roots.update(resolve(project,x)for x in settings.get('unit_directories',[]))
 roots.update(resolve(project,x['path']).parent for x in settings.get('sources',[]))
 source={};visited=set();generated=set();referenced=set()
 src=resolve(project,settings.get('source_directory','pascal'))
 generated.add((src/settings.get('entry_point','Cossacks.dpr')).with_suffix('.drc'))
 while roots-visited:
  folder=sorted(roots-visited)[0];visited.add(folder)
  if not folder.is_relative_to(project):raise Unsupported('External compiler source root')
  for rel,digest in files(folder).items():
   path=folder/rel;source[path.relative_to(project).as_posix()]=digest
   if path.suffix.lower()=='.pas':generated.add(path.with_suffix('.dcu'))
   if path.suffix.lower()=='.dpr':generated.add(path.with_suffix('.drc'))
   if path.suffix.lower()not in ['.pas','.dpr','.inc']:continue
   text=path.read_text(encoding='utf8',errors='replace')
   refs=re.findall(r"\bin\s+'([^']+)'",text,re.I)+re.findall(r'\{\$\s*(?:I|INCLUDE|R|RESOURCE|L|LINK)\s+([^}]+)\}',text,re.I)+re.findall(r'\(\*\$\s*(?:I|INCLUDE|R|RESOURCE|L|LINK)\s+(.*?)\*\)',text,re.I)
   for value in refs:
    value=value.strip().strip("'\"").replace('\\','/')
    if value in ['+','-']:continue
    if '*'in value:value=value.replace('*',path.stem)
    candidates=[(path.parent/value).resolve(),*((f/value).resolve()for f in roots)]
    existing=[p for p in candidates if p.is_relative_to(project)and p.is_file()]
    if not existing:raise Unsupported('Uninventoried include/resource '+value)
    for p in existing:roots.add(p.parent);referenced.add(p)
 # Explicitly declared inputs cannot be hidden by generated-file classification.
 names={p.name.lower()for p in generated}
 pinned=[resolve(project,q['path'])for q in settings.get('sources',[])]+[resolve(project,q['path'])for q in settings.get('libraries',[])+settings.get('compiler_support',[])if Path(q['path']).name.lower()in names]
 if any(p in generated for p in pinned)or referenced&generated:raise Unsupported('Declared input overlaps a compiler output')
 for path in list(source):
  if project/path in generated:del source[path]
 return source,generated

def compiler_outputs(project,settings):return source_inventory(project,settings)[1]
def compiler(project,settings,tool_scan=None):
 project=Path(project).resolve();src=resolve(project,settings.get('source_directory','pascal'))
 if tool_scan is None:tool_scan={}
 resolved=tool_scan.setdefault('_resolved',{})
 def dependency(name):
  key=(str(project),name)
  if key not in resolved:resolved[key]=resolve(project,name)
  return resolved[key]
 if not src.is_relative_to(project):raise Unsupported('External Pascal source directory')
 declared=[resolve(project,q['path'])for q in settings.get('sources',[])]
 for path in declared:
  if not path.is_relative_to(project)or 'build'in path.relative_to(project).parts:raise Unsupported('External/generated declared input')
 source,generated=source_inventory(project,settings)
 tool=dependency(settings['compiler']);library=dependency(settings['library_directory'])
 for config in list(tool.parent.glob('*.cfg'))+list(src.glob('*.cfg')):
  if config.read_bytes().strip():raise Unsupported('Unmodelled compiler configuration file: '+str(config))
 def tool_files(path):
  key=str(path)
  if key not in tool_scan:tool_scan[key]=files(path)
  return tool_scan[key]
 tools={'compiler_directory':tool_files(tool.parent),'library_directory':tool_files(library)}
 def tool_digest(path):
  for folder,inventory in [(tool.parent,tools['compiler_directory']),(library,tools['library_directory'])]:
   if path.is_relative_to(folder):
    rel=path.relative_to(folder).as_posix()
    if rel in inventory:return inventory[rel]
  return SHA(path.read_bytes())
 for q in settings.get('libraries',[])+settings.get('compiler_support',[]):
  p=dependency(q['path']);actual=tool_digest(p)
  if actual!=q['sha256']:raise ValueError('Pinned compiler input changed')
  tools[str(p)]=actual
 if tool_digest(tool)!=settings['compiler_sha256']:raise ValueError('Pinned compiler changed')
 effective={k:v for k,v in settings.items()if k not in ['functions','skipped','claim','sources','origin','module']}
 return dict(project=str(project),directory=str(src),settings=effective,sources=source,tools=tools,generated_outputs=sorted(p.relative_to(project).as_posix()for p in generated))
def assembly(nasm,source):
 if os.environ.get('NASMENV','').strip():raise Unsupported('Unmodelled NASM environment options')
 nasm=Path(nasm).resolve();source=Path(source).resolve();inputs={};pending=[source]
 while pending:
  path=pending.pop()
  if str(path)in inputs:continue
  if path.is_symlink():raise Unsupported('Symlink assembler input')
  data=path.read_bytes();inputs[str(path)]=SHA(data)
  if path.suffix.lower()not in ['.asm','.inc']:continue
  text=data.decode('utf8')
  if '%!'in text:raise Unsupported('Environment-dependent NASM preprocessing')
  for line in text.splitlines():
   if re.search(r'\bincbin\b|%include',line,re.I):
    match=re.search(r'(?:\bincbin|%include)\s+[\"\x27]([^\"\x27]+)[\"\x27]',line,re.I)
    if not match:raise Unsupported('Dynamic assembler include')
    # Original assembler always runs in the top-level source directory.
    pending.append((source.parent/match[1]).resolve())
 return dict(nasm_sha256=SHA(nasm.read_bytes()),nasm=str(nasm),source=str(source),inputs=inputs)
