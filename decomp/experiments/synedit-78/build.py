"""Fresh SynEdit source bodies and a minimal, independently checked ABI closure.

No previous build/verify entry point is run. DCU bodies, imports and class
identities are retained native boundaries and receive zero source credit.
"""
from pathlib import Path
import copy,importlib.util,json,shutil,sys,tempfile,collections
if sys.flags.optimize:raise RuntimeError('SynEdit78 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(label,path):
 s=importlib.util.spec_from_file_location(label,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
base=load('_syn78_base58',D/'experiments/script-api-58/build.py')
managed=load('_syn78_bounds62',D/'experiments/regex-62/bitset_finally.py')
native_bounds=load('_syn78_native62',D/'experiments/render-settings-62/native_bounds.py')
from address_link import image_bytes,decode,sha,relocation_types
from rtl_catalog import canonical,cfg as reference_cfg
from geometry_catalog import linked_body
import d7_case_link
UNIT='pascal-synedit78';MODULE='synedit-78'
RESOURCES='pascal-glscene-scene/svn-2004-06-30-GLScene'
read=lambda name:json.loads((EXP/name).read_bytes())
def settings(manifest):
 cfg=copy.deepcopy(manifest['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=base.carrier_compile.PROFILE,source_directory=UNIT,unit_directories=[UNIT+'/upstream',RESOURCES],entry_point='SynProbe.dpr',output_image='SynProbe.dll')
 return cfg
def ptr(pe,at):return int.from_bytes(image_bytes(pe,at,4),'little')
def imports(pe):
 return {q.address:(d.dll.decode('ascii').lower(),q.name.decode('ascii')if q.name else q.ordinal)for d in pe.DIRECTORY_ENTRY_IMPORT for q in d.imports}
def class_identity(c,n,name):
 cv,=base.meta.vmts(c,name);nv,=base.meta.vmts(n,name)
 assert ptr(c,cv-40)==ptr(n,nv-40),(name,'instance extent differs')
 return cv,nv
def terminals(c,n,names,abi):
 bindings={};report=[];ci,ni=imports(c),imports(n)
 catalog=json.loads((D/'reference/library_matches.json').read_bytes())
 stock={(canonical(q['symbol']),int(q['address'],16))for q in catalog['matches']+catalog['identities']}
 for q in abi['terminals']:
  va=q['va'];at=None;verified=[]
  for e in q['evidence']:
   kind=e['kind']
   if kind=='existing_pinned_RTL_catalog':
    assert(canonical(e['symbol']),va)in stock;at=names[q['symbol']];verified.append(kind)
   elif kind=='certified_historical_explicit_ABI_boundary':
    # Only the explicit compiler-intrinsic declarations used by this scope.
    # Other historical aliases never become authority by matching a name.
    assert q['symbol'].startswith('System.@')
    found=False
    for path in e['files']:
     path=path.split(':')[0];p=D/path
     if p.suffix=='.json':
      values=json.loads(p.read_bytes());found|=any(canonical(k)==canonical(q['symbol'])and v==va for k,v in values.items())
     else:
      import ast
      for node in ast.walk(ast.parse(p.read_bytes())):
       if not isinstance(node,ast.Dict):continue
       found|=any(isinstance(k,ast.Constant)and isinstance(k.value,str)and canonical(k.value)==canonical(q['symbol'])and isinstance(v,ast.Constant)and v.value==va for k,v in zip(node.keys,node.values))
    assert found;at=names[q['symbol']];verified.append(kind)
   elif kind in ('unique_complete6byte_import_thunk_identity','unit_named_complete6byte_import_thunk_identity','complete6byte_import_thunk_identity'):
    at=names[q['symbol']];a=image_bytes(c,at,6);z=image_bytes(n,va,6)
    assert a[:2]==z[:2]==b'\xff\x25'and relocation_types(c).get(at+2)==relocation_types(n).get(va+2)==3
    assert ci[int.from_bytes(a[2:],'little')]==ni[int.from_bytes(z[2:],'little')]==(e['dll'],e['entry']);verified.append(kind)
   elif kind in ('same_named_class_cell','same_named_class_and_extent'):
    cv,nv=class_identity(c,n,e['name']);at=cv-76 if kind.endswith('_cell')else cv;assert va==(nv-76 if kind.endswith('_cell')else nv);verified.append(kind)
   elif kind in ('named_native_VMT_slot','named_native_VMT_destructor'):
    cv,nv=class_identity(c,n,e['name']);offset=e['slot']*4 if kind.endswith('_slot')else -4
    entry=ptr(c,cv+offset);assert ptr(n,nv+offset)==va
    assert at is None or at==entry;at=entry;verified.append(kind)
   else:raise ValueError('Unreviewed terminal ABI identity: '+kind)
  assert at is not None and verified
  assert at not in bindings or bindings[at]==va;bindings[at]=va
  report.append(dict(symbol=q.get('symbol'),compiled_va=at,native_va=va,identities=verified,source_credit=0))
 return bindings,report
def static_arrays(c,n,names,map_text):
 import re
 owners=[]
 data=next(s for s in c.sections if s.Name.rstrip(b'\0').lower()in(b'data',b'.data'))
 for line in map_text.splitlines():
  m=re.match(r'\s*0002:([0-9a-fA-F]+)\s+([0-9a-fA-F]+)\s+C=BSS\s+.*M=SynHighlighterPas\s',line)
  if m:owners.append((c.OPTIONAL_HEADER.ImageBase+data.VirtualAddress+int(m[1],16),int(m[2],16)))
 assert owners==[(names['SynHighlighterPas.Identifiers']-4,1284)],'Compiler BSS owner/array extents changed'
 spans=[]
 for label,va,size in [('Identifiers',0x90549c,256),('mHashTable',0x90559c,1024)]:
  at=names['SynHighlighterPas.'+label]
  for pe,start in [(c,at),(n,va)]:
   sec=pe.get_section_by_rva(start-pe.OPTIONAL_HEADER.ImageBase);off=start-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
   assert sec.Characteristics&0x80000000 and 0<=off and off+size<=sec.Misc_VirtualSize
   mapped=pe.get_memory_mapped_image();rva=start-pe.OPTIONAL_HEADER.ImageBase
   assert mapped[rva:rva+size]==bytes(size)
  spans.append(dict(symbol='SynHighlighterPas.'+label,rebuilt=at,native=va,size=size))
 assert spans[0]['rebuilt']+256==spans[1]['rebuilt']
 # Independent native initialization root calls the writer then registers the
 # actual Pascal highlighter class. Neither source initialization nor globals
 # are installed; native initialization owns these two static arrays.
 root=read('tables.json');raw=image_bytes(n,root['root_va'],root['root_size']);assert sha(raw)==root['root_sha256']
 ins={q.address:q for q in decode(raw,root['root_va'])}
 assert ins[root['writer_call']].mnemonic=='call'and ins[root['writer_call']].operands[0].imm==0x8bd5b8
 assert ins[root['registration_call']].mnemonic=='call'and ins[root['registration_call']].operands[0].imm==0x8a1728
 _,nv=class_identity(c,n,'TSynPasSyn');assert nv==root['class_vmt']
 return spans
def bounded(pe,at,upper,handler,profile):
 if profile=='dense_case':
  code,graph,_,_=d7_case_link.bounded(pe,at,upper,(handler,));return code,graph
 return managed.bounded(pe,at,upper,handler)
def run():
 n,index,m,pins=base.p.inputs();cfg=settings(m);out=Path(tempfile.mkdtemp(prefix='c3-syn78-'))
 try:
  shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
  resource=out/RESOURCES;resource.mkdir(parents=True)
  for name in ['BUTTONS.RES','CONTROLS.RES','EXTDLGS.RES']:shutil.copyfile(D/'recovered'/RESOURCES/name,resource/name)
  c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/SynProbe.map').read_text()
  entries=base.b.b.b.map_entries(text,c);names={q['symbol']:q['address']for q in entries};starts=sorted({q['address']for q in entries if q['segment']==1})
  abi=read('abi.json');bindings,boundaries=terminals(c,n,names,abi);spans=static_arrays(c,n,names,text)
  pending=list(abi['bodies']);rows=[]
  while pending:
   next_pending=[];progress=False
   for spec in pending:
    candidates=sorted({q['address']for q in entries if q['symbol']==spec['symbol']})
    at=candidates[spec['map_ordinal']];va=spec['va'];upper=min(x for x in starts if x>at);profile=spec['profile']
    if spec['selected']:assert len(candidates)==1,'Installed overload needs an explicit unique source entry'
    try:
     if profile=='stock_reference_free':
      code=linked_body(c,at,upper);raw=linked_body(n,va,spec['native_upper']);assert code==raw and code
      ranges=lambda pe:[(pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress,pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+s.Misc_VirtualSize)for s in pe.sections]
      for pe,data,start in [(c,code,at),(n,raw,va)]:
       ok,refs=reference_cfg(data,start,ranges(pe));assert ok and not refs
       assert not any(op.type==3 and op.mem.segment for ins in decode(data,start)for op in ins.operands)
      cg=ng={};patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=spans)
     else:
      code,cg=bounded(c,at,upper,names['System.@HandleFinally'],profile)
      raw,ng=bounded(n,va,spec['native_upper'],0x404d1c,profile)
      if profile=='dense_case':patches,_,_=d7_case_link.prove(code,at,c,raw,va,n,bindings,spans=spans,finally_handlers=(0x404d1c,))
      else:patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=spans,finally_handlers=(0x404d1c,))
     assert len(code)==len(raw)==spec['size'];assert at not in bindings or bindings[at]==va;bindings[at]=va;progress=True
     rows.append(dict(symbol=spec['symbol'],va=va,compiled_va=at,size=len(code),code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,profile=profile,patches=patches,selected=spec['selected'],status='MATCH'))
    except ValueError as error:
     if not str(error).startswith('unresolved_address_identity:'):raise ValueError(spec['symbol']+': '+str(error))from error
     next_pending.append(spec)
   if not progress:raise ValueError('Unresolved ABI closure: '+repr([(x['symbol'],hex(x['va']))for x in next_pending]))
   pending=next_pending
  selected=[q for q in rows if q['selected']];writer,=[q for q in selected if q['va']==0x8bd5b8]
  assert writer['size']==115 and writer['profile']=='ordinary'
  report=dict(module=MODULE,functions=selected,zero_credit_dependencies=[q for q in rows if not q['selected']],native_boundaries=boundaries,retained_static_arrays=spans,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
  print('SynEdit78',len(selected),'full source bytes',sum(q['size']for q in selected),'fresh zero-credit dependencies',len(rows)-len(selected),flush=True)
  return report,c,n,index,names,bindings,out,cfg
 except BaseException:shutil.rmtree(out);raise
