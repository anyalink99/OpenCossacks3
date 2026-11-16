import json,re,sys,shutil,collections,bisect,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];R=D.parent;W=EXP
MODULE='rtl-core-20261116';UNIT='pascal-rtl-core-20261116'
encode=lambda value:(json.dumps(value,indent=2,sort_keys=True)+'\n').encode()
if sys.flags.optimize:raise RuntimeError('Assertions required')
import importlib.util
def load(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
b=load('_rtl_probe141',D/'experiments/fast-classes-141/build.py');net=load('_rtl_owner',D/'experiments/network-sockets-20261115/verify.py')
from address_link import *
from graph_link import code_symbols
from geometry_catalog import linked_body
import d7_case_link as cases
nested=load('_rtl_nested',D/'experiments/save-replay-10/scalar_result_bounds.py');mixed=load('_rtl_mixed',D/'experiments/3ds-import-49/import_bounds.py')
def run():
 n,index,m,pins=b.base.p.inputs();cfg=b.settings(m);cfg.update(source_directory=UNIT,unit_directories=[b.UNIT])
 archive=R/'.local'/MODULE;archive.mkdir(parents=True,exist_ok=True);out=Path(tempfile.mkdtemp(prefix='proof-',dir=archive))
 for unit in [UNIT,b.UNIT]:shutil.copytree(D/'recovered'/unit,out/unit,ignore=shutil.ignore_patterns('build','*.dcu','*.drc','__pycache__'))
 c=b.base.carrier_compile.compile_carrier(out,cfg)
 txt=(out/UNIT/'build/RTLProbe123.map').read_text();entries=b.base.b.b.b.map_entries(txt,c);names={q['symbol']:q['address'] for q in entries};mapped=collections.defaultdict(set)
 for q in entries:
  if q['segment']==1:mapped[q['symbol'].lower()].add(q['address'])
 bindings,terms=b.terminals(c,n,names)
 gl=b.load('_rtl_probe_globals',D/'experiments/fast-rtl-123/typed_locale.py');spans,rr=gl.pin(c,n,names,index,b.prior,(out/b.UNIT/'SysUtils.pas').read_text(encoding='latin1'),(b.EXP/'native-identities.map').read_text(),D/'experiments/fast-vcl-117/proof.json');terms.extend(rr)
 st=b.load('_rtl_probe_state',D/'experiments/fast-classes-135/typed_state.py');bb,rr,init=st.pin(c,n,names,index,b.prior,(out/b.UNIT/'Classes.pas').read_text(encoding='latin1'),(b.EXP/'native-identities.map').read_text());bindings.update(bb);terms.extend(rr)
 abi=b.load('_rtl_probe_classtype',b.EXP/'classtype.py');bb,rr=abi.pin(c,n,names,b.prior,(b.EXP/'native-identities.map').read_text());bindings.update(bb);terms.append(rr)
 terms.extend(b.resources(c,n,names,bindings,(out/b.UNIT/'Classes.pas').read_text(encoding='latin1'),(out/UNIT/'RTLProbe123.drc').read_text(),(b.EXP/'native-identities.map').read_text()))
 locale=load('_rtl_date_state',D/'experiments/fast-sysutils-138/typed_state.py')
 bb,rr,ini=locale.pin(c,n,names,index,b.prior,(out/b.UNIT/'SysUtils.pas').read_text(encoding='latin1'),(D/'experiments/fast-sysutils-138/native-identities.map').read_text());bindings.update(bb);terms.extend(rr)
 idr=collections.defaultdict(set)
 for file in [D/'experiments/fast-rtl-123/native-identities.map',b.EXP/'native-identities.map',D/'experiments/ui-unicode-20261116c/native-identities.map']:
  for sym,va in re.findall(r'^ 0001:[0-9A-Fa-f]+ (\S+)_([0-9A-Fa-f]{8})$',file.read_text(),re.M):idr[sym.lower()].add(int(va,16))
 for sym,ats in mapped.items():
  if sym not in ('system.@addrefrecord','system.@addrefarray','system.@initializerecord','system.@finalizearray') and len(ats)==len(idr[sym])==1:
   ca,=ats;na,=idr[sym]
   if ca not in bindings:bindings[ca]=na;terms.append(dict(kind='independent_IDR_named_ABI',symbol=sym,compiled_va=ca,native_va=na))
 # Bind Windows import cells and their uniquely identified six-byte thunks.
 ci,ni=b.prior.imports(c),b.prior.imports(n);native_imports=collections.defaultdict(list)
 for cell,identity in ni.items():native_imports[identity].append(cell)
 for sym,at in names.items():
  if not sym.startswith('Windows.'):continue
  try:code=image_bytes(c,at,6)
  except ValueError:continue
  if code[:2]!=b'\xff\x25':continue
  ca=int.from_bytes(code[2:],'little');identity=ci.get(ca)
  if identity is None:continue
  hits=[q['ea'] for q in index['snapshot']['functions'] if q['size']==6 and any(image_bytes(n,q['ea'],6)==b'\xff\x25'+cell.to_bytes(4,'little') for cell in native_imports[identity])]
  named=idr['windows.'+identity[0].removesuffix('.dll').lower()+'.'+identity[1].lower()]
  if len(hits)>1:hits=[v for v in hits if v in named]
  if len(hits)==1:
   bindings[at]=hits[0];terms.append(dict(kind='unique_complete_import_thunk',symbol=sym,compiled_va=at,native_va=hits[0],dll=identity[0],entry=identity[1]))
 native_starts=sorted(map(int,index['ranges']))
 bounds={at:q for unit in b.SOURCE_UNITS for at,q in code_symbols(txt,c,unit,allow_methods=True).items()};success=[];failed={}
 # Reuse independently proved overloads by unchanged source and MAP line ownership.
 prior_report=json.loads((D/'experiments/rtl-streaming-20261116/proof.json').read_bytes())
 for old in prior_report['functions']:
  sym=old['symbol'];lo,hi=old['source_lines'];lines=b.scene.line_table(txt,c,sym.split('.')[0]);ats=mapped[sym.lower()]
  choices=[at for at in ats if any(at<=addr<bounds[at]['upper_bound'] and lo<=line<hi for addr,line in lines)]
  if len(choices)!=1:continue
  at,=choices
  assert sha(image_bytes(n,old['va'],old['size']))==old['native_sha256']
  assert bindings.get(at,old['va'])==old['va']
  bindings[at]=old['va'];terms.append(dict(kind='accepted_source_MAP_line_ABI',symbol=sym,compiled_va=at,native_va=old['va'],source_lines=[lo,hi],proof='decomp/experiments/rtl-streaming-20261116/proof.json'))
 # Independently named overloads must pass a unique full-body dependency proof.
 for turn in range(3):
  for sym,ats in mapped.items():
   if not sym.startswith(('typinfo.','classes.','sysutils.')) or len(ats)<2 or len(idr[sym])!=1:continue
   va,=idr[sym]
   if str(va) not in index['ranges']:continue
   nu=native_starts[bisect.bisect_right(native_starts,va)];found=[]
   for at in ats:
    if at not in bounds:continue
    try:
     code,cg=b.prior.managed.bounded(c,at,bounds[at]['upper_bound'],names['System.@HandleFinally']);raw,ng=b.prior.managed.bounded(n,va,nu,0x404d1c)
     patches=prove_body(code,at,c,raw,va,n,bindings,spans=spans,finally_handlers=(0x404d1c,));found.append((at,code,raw,patches))
    except (ValueError,AssertionError):pass
   if len(found)==1:
    at,code,raw,patches=found[0]
    if at not in bindings:
     bindings[at]=va;terms.append(dict(kind='unique_exact_named_overload_dependency',symbol=sym,compiled_va=at,native_va=va,code=code.hex(),native=raw.hex(),patches=patches,source_credit=0))
 for spec in json.loads((W/'candidates.json').read_bytes()):
  sym0=spec['symbol'];va=spec['va']
  try:
   ats={spec['compiled_override']} if 'compiled_override' in spec else mapped[sym0];ats=ats if len(ats)==1 else {at for at in ats if bindings.get(at)==va};assert len(ats)==1,'ambiguous_compiler_symbol';at,=ats;assert at in mapped[sym0];sym=next(q['symbol'] for q in entries if q['symbol'].lower()==sym0 and q['address']==at)
   assert bindings.get(at,va)==va,'independent_owner_mismatch';cu=bounds[at]['upper_bound']
   try:nu=b.prior.native_bounds.upper(n,va,index,0x404d1c)
   except ValueError:nu=native_starts[bisect.bisect_right(native_starts,va)]
   profile='ordinary'
   try:code,cg=b.prior.managed.bounded(c,at,cu,names['System.@HandleFinally']);raw,ng=b.prior.managed.bounded(n,va,nu,0x404d1c)
   except ValueError:
    if '.Create' in sym:
     profile='constructor';code,cg=b.ctor.constructor_body(c,at,cu,(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=b.ctor.constructor_body(n,va,nu,(0x4048ec,0x404944))
    else:
     sig=[0 if hit[0][1]==0xc0 else 2 for hit in re.finditer(rb'(?:\x33\xc0|\x33\xd2)\x55\x68',image_bytes(c,at,cu-at))]
     if len(sig)>=2 and (all(x==0 for x in sig) or sig==[0,2]):
      profile='scalar'+str(len(sig)) if all(x==0 for x in sig) else 'mixed2';helper=nested if profile.startswith('scalar') else mixed
      code,cg=helper.bounded(c,at,cu,names['System.@HandleFinally'],len(sig));raw,ng=helper.bounded(n,va,nu,0x404d1c,len(sig))
     else:
      try:
       profile='dense_case';code,cg,_,_=cases.bounded(c,at,cu,(names['System.@HandleFinally'],));raw,ng,_,_=cases.bounded(n,va,nu,(0x404d1c,))
      except ValueError:
       profile='linked';code=linked_body(c,at,cu);raw=linked_body(n,va,nu);assert code is not None and raw is not None,'unsupported complete CFG';cg=ng=dict(profile='full_linked_body',frames=[])
   assert len(code)==len(raw),('length',len(code),len(raw))
   assert all(va<=q['start']<q['end']<=va+len(raw) for q in index['ranges'][str(va)]['chunks'])
   try:owner=net.source_owner(out/b.UNIT,sym,txt,c,at,len(code))
   except AssertionError:owner=None
   for left,right in zip(address_fields(decode(code,at),at,c),address_fields(decode(raw,va),va,n)):
    ca,na=left.target,right.target
    if ca in bindings or left.kind not in ('image_memory','image_immediate') or left.kind!=right.kind:continue
    if relocation_types(c).get(ca)==relocation_types(n).get(na)==3:
     cp,np=b.prior.ptr(c,ca),b.prior.ptr(n,na);aa,zz=resource_string_identity(c,cp),resource_string_identity(n,np)
     if aa and zz and aa[0]==names['SysInit.HInstance'] and zz[0]==0x8fd668 and aa[1]==zz[1]:
      bindings[ca]=na;terms.append(dict(kind='retained_resource_cell',compiled_va=ca,native_va=na,texts=aa[1]));continue
    if relocation_types(c).get(ca)==relocation_types(n).get(na)==3:
     np=b.prior.ptr(n,na)
     for cls in json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']:
      if not cls['name'].startswith('E') or cls['vmt']!=np:continue
      try:cv,nv=b.prior.class_identity(c,n,cls['name'])
      except (ValueError,AssertionError):continue
      if b.prior.ptr(c,ca)==cv and np==nv:
       bindings[ca]=na;terms.append(dict(kind='named_exception_class_cell',name=cls['name'],compiled_va=ca,native_va=na,compiled_vmt=cv,native_vmt=nv));break
    ev=b.scene.class_cell(c,ca,n,na)
    if ev and ev['compiled_class']['name']==ev['native_class']['name'] and ev['compiled_class']['instance_size']==ev['native_class']['instance_size']:
     bindings[ca]=na;terms.append(ev)
   # Explicit immutable literals from the two exact source expressions.
   literals=[]
   if sym=='Classes.TStrings.GetDelimitedText':
    assert "P^ in [#0..' ', QuoteChar, Delimiter]" in (out/b.UNIT/'Classes.pas').read_text(encoding='latin1')
    literals=[('set of Char [#0..#32]',bytes([255])*4+bytes([1])+bytes(27))]
   if sym=='SysUtils.TranslateDateFormat':
    src=(out/b.UNIT/'SysUtils.pas').read_text(encoding='latin1')
    for literal in ('gg','yyyy','yy'):
     assert "StrLIComp(@FormatStr[I], '"+literal+"', "+str(len(literal))+")" in src
     literals.append(('PChar '+repr(literal),literal.encode()+b'\0'))
   for left,right in zip(address_fields(decode(code,at),at,c),address_fields(decode(raw,va),va,n)):
    if left.kind!='image_immediate' or right.kind!=left.kind or left.target in bindings:continue
    for label,value in literals:
     if image_bytes(c,left.target,len(value))!=value or image_bytes(n,right.target,len(value))!=value:continue
     assert all(not pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000 for pe,address in [(c,left.target),(n,right.target)])
     span=dict(symbol=sym+':'+label,rebuilt=left.target,native=right.target,size=len(value))
     if span not in spans:spans.append(span);terms.append(dict(kind='source_typed_immutable_literal',value=value.hex(),**span))
   if profile=='dense_case':patches,cg,ng=cases.prove(code,at,c,raw,va,n,bindings,spans=spans,finally_handlers=(0x404d1c,))
   else:patches=prove_body(code,at,c,raw,va,n,bindings,spans=spans,finally_handlers=(0x404d1c,))
   bindings[at]=va
   if owner is None or not spec['selected']:
    terms.append(dict(kind='zero_credit_exact_dependency',symbol=sym,compiled_va=at,native_va=va,code=code.hex(),native=raw.hex(),patches=patches,source_credit=0));print('DEPENDENCY',sym,flush=True);continue
   q=dict(spec,symbol=sym,compiled_va=at,size=len(raw),profile=profile,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,source_owner=owner,patches=patches);success.append(q);print('MATCH',hex(va),q['indexed_bytes'],sym,flush=True)
  except (ValueError,AssertionError,KeyError,StopIteration) as e:failed[sym0]=str(e)
 expected=json.loads((EXP/'selection.json').read_bytes())
 for spec in json.loads((EXP/'candidates.json').read_bytes()):
  if spec.get('calibrated'):
   matches=[q for q in json.loads((EXP/'calibration.json').read_bytes()) if q['symbol'].lower()==spec['symbol'] and q['probe_address']==spec['compiled_override']]
   assert len(matches)==1 and len(matches[0]['matches'])==1 and matches[0]['matches'][0]['address']==spec['va']
 for q in success:assert any(q['va'] in vals and name.startswith(('classes.','sysutils.','typinfo.')) for name,vals in idr.items()),q['symbol']
 assert {q['va'] for q in success}=={q['va'] for q in expected},failed
 assert len(success)==117 and sum(q['indexed_bytes'] for q in success)==10151
 for q in success:
  spec=next(p for p in expected if p['va']==q['va']);assert all(q[k]==spec[k] for k in spec)
  q['unique_map_symbol']=len(mapped[q['symbol'].lower()])==1
  q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',outside_index_bytes=q['size']-q['indexed_bytes'],native_chunks=index['ranges'][str(q['va'])]['chunks'],compiled_sha256=sha(bytes.fromhex(q['code'])),native_sha256=sha(bytes.fromhex(q['native'])),instruction_sizes=[i.size for i in decode(bytes.fromhex(q['code']),q['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  assert replay_link(bytes.fromhex(q['code']),q['compiled_va'],c,q['va'],b.proof(q))==bytes.fromhex(q['native'])
 report=dict(schema=1,module=MODULE,functions=success,native_boundaries=terms,typed_spans=spans,pins={k:v for k,v in pins.items() if k!='manifest_sha256'},accepted_count=117,indexed_bytes=10151,full_native_bytes=10623,outside_index_bytes=472,source_edit_completed=False,runtime_tested=False,full_image_tested=False)
 report=json.loads(encode(report));(out/'proof.json').write_bytes(encode(report))
 return report,n,index,m,out
