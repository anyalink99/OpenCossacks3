"""Original controls and common-controls Pascal using unchanged strict VCL proof helpers."""
import json,sys,importlib.util,collections,bisect,re,shutil,tempfile
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent;R=ROOT
MODULE='vcl-controls-20261116'
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
b=load('_local_vcl142',D/'experiments/official-vcl-142/build.py');PARENT=b.EXP
s,base,ctor,scene=b.s,b.base,b.ctor,b.scene
objects,graphics,syslocale,constants=b.objects,b.graphics,b.syslocale,b.constants
hash_identity,extra,extra2=b.hash_identity,b.extra,b.extra2
theme_state,wide_runtime,multimon_state=b.theme_state,b.wide_runtime,b.multimon_state
nested,mixed_bounds,cases=b.nested,b.mixed_bounds,b.cases
verify_historical=b.verify_historical;UNIT=b.UNIT;ENTRY=b.ENTRY
net=load('_local_owner',D/'experiments/network-sockets-20261115/verify.py')
from address_link import *
from graph_link import code_symbols
read=lambda name:json.loads((EXP/name).read_bytes())
encode=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()

def run():
 n,index,m,pins=b.s.base.p.inputs();cfg=b.settings(m)
 archive=ROOT/'.local'/MODULE;archive.mkdir(exist_ok=True,parents=True)
 out=Path(tempfile.mkdtemp(prefix='proof-',dir=archive));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
 c=base.carrier_compile.compile_carrier(out,cfg)
 txt=(out/UNIT/('build/'+ENTRY+'.map')).read_text()
 entries=s.base.b.b.b.map_entries(txt,c);names={q['symbol']:q['address']for q in entries};symbols={}
 for unit in ['Graphics', 'Controls', 'Forms', 'StdCtrls', 'ComCtrls', 'Dialogs', 'ExtCtrls', 'Grids', 'Mask', 'Buttons', 'AppEvnts', 'WinHelpViewer', 'OleServer', 'ExtDlgs', 'Themes', 'UxTheme', 'SyncObjs', 'MultiMon']:symbols.update(code_symbols(txt,c,unit,allow_methods=True))
 catalog=json.loads((D/'reference/library_matches.json').read_text());bindings={};terms=[]
 for q in catalog['matches']+catalog['identities']:
  if q['symbol']in names:bindings[names[q['symbol']]]=int(q['address'],16);terms.append(dict(symbol=q['symbol'],va=int(q['address'],16),kind='existing_pinned_RTL_catalog'))
 ci,ni=s.imports(c),s.imports(n)
 native_imports=collections.defaultdict(list)
 for at,identity in ni.items():native_imports[identity].append(at)
 for symbol,at in names.items():
  if not symbol.startswith('Windows.'):continue
  try:raw=image_bytes(c,at,6)
  except ValueError:continue
  if raw[:2]!=b'\xff\x25':continue
  cell=int.from_bytes(raw[2:],'little');identity=ci.get(cell)
  if identity is None or len(native_imports[identity])!=1:continue
  native_cell=native_imports[identity][0]
  bindings[cell]=native_cell
  matches=[]
  for f in index['snapshot']['functions']:
   if f['size']==6:
    data=image_bytes(n,f['ea'],6)
    if data==b'\xff\x25'+native_cell.to_bytes(4,'little'):matches.append(f['ea'])
  if len(matches)==1:
   bindings[at]=matches[0];terms.append(dict(symbol=symbol,va=matches[0],kind='unique_complete6byte_import_thunk_identity',dll=identity[0],entry=identity[1]))
 for q in json.loads((D/'reference/delphi_metadata.json').read_text())['classes']:
  if q.get('unit')not in ['Graphics', 'Controls', 'Forms', 'StdCtrls', 'ComCtrls', 'Dialogs', 'ExtCtrls', 'Grids', 'Mask', 'Buttons', 'AppEvnts', 'WinHelpViewer', 'OleServer', 'ExtDlgs', 'Themes', 'UxTheme', 'SyncObjs', 'MultiMon']:continue
  try:cv,nv=s.class_identity(c,n,q['name'])
  except (AssertionError,ValueError):continue
  assert nv==q['vmt']
  bindings[cv-76]=nv-76;bindings[cv]=nv
  terms.append(dict(kind='named_class_extent',name=q['name'],compiled_va=cv,native_va=nv))
  for r in q['virtual_methods']:
   ca=s.ptr(c,cv+r['offset']);na=s.ptr(n,nv+r['offset']);assert na==r['address']
   if ca and na and(ca not in bindings or bindings[ca]==na):bindings[ca]=na;terms.append(dict(kind='named_class_virtual_slot',class_name=q['name'],slot=r['offset'],compiled_va=ca,va=na))
 for q in catalog['type_evidence']:
  name=q['name'].split('.')[-1]
  try:cv,nv=s.class_identity(c,n,name)
  except (AssertionError,ValueError):continue
  if nv!=q['native_vmt']:continue
  for offset in [-76,0]:bindings[cv+offset]=nv+offset
  for offset in [-4]+list(range(0,q['virtual_slots']*4,4)):
   ca=s.ptr(c,cv+offset);na=s.ptr(n,nv+offset)
   if ca and na:bindings[ca]=na;terms.append(dict(symbol=next((k for k,v in names.items()if v==ca),None),va=na,kind='named_class_virtual_slot',class_name=name,slot=offset))
 abi=json.loads((D/'experiments/synedit-78/abi.json').read_text());terminalspec=[q for q in abi['terminals']if q.get('symbol')in names]
 for q in terminalspec:
  try:bd,rr=s.terminals(c,n,names,dict(terminals=[q]));bindings.update(bd);terms.extend(rr)
  except (AssertionError,ValueError,KeyError):pass
 for k,q in json.loads((PARENT/'historical-boundaries.json').read_text()).items():
  verify_historical(k,q)
  if k not in names:continue
  bindings.setdefault(names[k],q['va']);terms.append(dict(symbol=k,va=q['va'],kind='historical_explicit_ABI',file=q['file']))
 for file in ['fast-classes-103','official-vcl-107','fast-vcl-109','fast-sysutils-106','official-vcl-110','official-vcl-114','official-vcl-116','fast-vcl-117','official-vcl-121','fast-rtl-123','official-vcl-124','fast-vcl-120','official-vcl-127','fast-vcl-129','fast-typinfo-132','official-vcl-130','fast-classes-135','fast-sysutils-138','official-vcl-133','official-vcl-136','official-vcl-139','fast-classes-141']:
  path=D/'experiments'/file/'proof.json'
  if not path.exists():continue
  frozen=json.loads(path.read_bytes())
  for row in frozen['functions']:
   symbol=row.get('symbol');va=row['va'];size=row.get('size',row.get('full_size'))
   if symbol not in names:continue
   digest=row.get('native_sha256',row.get('baseline_sha256'))
   if not size or not digest:continue
   assert sha(image_bytes(n,va,size))==digest
   ca=names[symbol]
   assert ca not in bindings or bindings[ca]==va,(symbol,hex(bindings[ca]),hex(va))
   bindings[ca]=va;terms.append(dict(symbol=symbol,va=va,kind='frozen_proven_source_boundary',file=str(path.relative_to(ROOT))))
 bb,rr=objects.pin(c,n,names,index,s);bindings.update(bb);terms.extend(rr)
 bb,rr=graphics.pin(c,n,names,index,s,txt,(out/UNIT/'Graphics.pas').read_text(encoding='latin1'),(PARENT/'native-idr-evidence.map').read_text());bindings.update(bb);terms.extend(rr)
 bb,rr=syslocale.pin(c,n,names,index,s,(D/'recovered/pascal-fast-sysutils-106/SysUtils.pas').read_text(encoding='latin1'),(PARENT/'native-idr-evidence.map').read_text());bindings.update(bb);terms.extend(rr)
 typed_spans,rr=constants.pin(c,n,names,(out/UNIT/'Graphics.pas').read_text(encoding='latin1'),terms);terms.extend(rr)
 bb,rr=hash_identity.pin(c,n,names,entries,index,(out/UNIT/'Graphics.pas').read_text(encoding='latin1'),(PARENT/'native-idr-evidence.map').read_text());bindings.update(bb);terms.extend(rr)
 bb,rr,ss=extra.pin(c,n,names,index,s,entries,txt);bindings.update(bb);terms.extend(rr);typed_spans.extend(ss)
 bb,rr,ss=extra2.pin(c,n,names,index,s,entries,txt);bindings.update(bb);terms.extend(rr);typed_spans.extend(ss)
 bb,rr,ss=theme_state.pin(c,n,names,index,s,entries,(out/UNIT/'UxTheme.pas').read_text(encoding='latin1'),(out/UNIT/'Themes.pas').read_text(encoding='latin1'),(PARENT/'native-idr-evidence.map').read_text());bindings.update(bb);terms.extend(rr);typed_spans.extend(ss)
 bb,rr=wide_runtime.pin(c,n,names,index);bindings.update(bb);terms.extend(rr)
 bb,rr=multimon_state.pin(c,n,names,index,s,entries,(out/UNIT/'MultiMon.pas').read_text(encoding='latin1'),(PARENT/'native-idr-evidence.map').read_text());bindings.update(bb);terms.extend(rr)

 source=out/UNIT
 mapped=collections.defaultdict(set);idr=collections.defaultdict(set)
 for e in entries:
  if e['segment']==1:mapped[e['symbol'].lower()].add(e['address'])
 for symbol,va in re.findall(r'^ 0001:[0-9A-Fa-f]+ (\S+)_([0-9A-Fa-f]{8})$',(D/'experiments/ui-unicode-20261116c/native-identities.map').read_text(),re.M):idr[symbol.lower()].add(int(va,16))
 for symbol,ats in mapped.items():
  if symbol in ('system.@addrefrecord','system.@addrefarray','system.@initializerecord','system.@finalizearray'):continue
  if len(ats)==len(idr[symbol])==1:
   ca,=ats;na,=idr[symbol]
   if ca not in bindings:bindings[ca]=na;terms.append(dict(kind='independent_IDR_named_ABI',symbol=symbol,compiled_va=ca,native_va=na))
 installed={q['va']:q for layer in [m['pascal']]+m['pascal_layers'] if layer.get('module')!=MODULE for q in layer['functions']}
 for q in read('reused.json'):
  sym=q['symbol'];ats=mapped[sym.lower()];assert len(ats)==1;ca,=ats;old=installed[q['native_va']]
  assert old['map_symbol']==sym and old['size']==q['size'] and old['baseline_sha256']==q['sha256']==sha(image_bytes(n,q['native_va'],q['size']))
  if ca not in bindings:bindings[ca]=q['native_va'];terms.append(dict(q,compiled_va=ca))
 selection=read('selection.json')
 b.source_entries()
 calibrated={(q['symbol'],q['hits'][0]['va']):q for q in b.calibration() if len(q['hits'])==1}
 assert all((q['symbol'],q['va']) in calibrated for q in selection)
 rows=[dict(q,compiled_va=names[q['symbol']],hits=[dict(va=q['va'])]) for q in selection];allowed={q['va'] for q in selection}
 starts=sorted({e['address'] for e in entries if e['segment']==1});ns=sorted(map(int,index['ranges']));pending=[];failed={}
 for spec in rows:
  sym=spec['symbol'];va=spec['hits'][0]['va']
  if va not in allowed:continue
  try:
   ats=mapped[sym.lower()];assert len(ats)==1,'ambiguous_compiler_symbol';at,=ats
   assert at==spec['compiled_va']
   assert at not in bindings or bindings[at]==va,'independent_owner_mismatch'
   cu=symbols[at]['upper_bound'];profile='ordinary'
   try:nu=s.native_bounds.upper(n,va,index,0x404d1c)
   except ValueError:nu=max(x['end'] for x in index['ranges'][str(va)]['chunks'])
   try:
    code,cg=s.managed.bounded(c,at,cu,names['System.@HandleFinally']);raw,ng=s.managed.bounded(n,va,nu,0x404d1c)
   except ValueError:
    signatures=[0 if hit[0][1]==0xc0 else 2 for hit in re.finditer(rb'(?:\x33\xc0|\x33\xd2)\x55\x68',image_bytes(c,at,cu-at))]
    if len(signatures)>=2 and (all(x==0 for x in signatures) or signatures==[0,2]):
     profile='scalar'+str(len(signatures)) if all(x==0 for x in signatures) else 'mixed2';helper=nested if profile.startswith('scalar') else mixed_bounds
     nu=ns[bisect.bisect_right(ns,va)];code,cg=helper.bounded(c,at,cu,names['System.@HandleFinally'],len(signatures));raw,ng=helper.bounded(n,va,nu,0x404d1c,len(signatures))
    elif '.Create' in sym:
     profile='constructor';code,cg=ctor.constructor_body(c,at,cu,(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=ctor.constructor_body(n,va,nu,(0x4048ec,0x404944))
    else:
     profile='dense_case';nu=ns[bisect.bisect_right(ns,va)];code,cg,_,_=cases.bounded(c,at,cu,(names['System.@HandleFinally'],));raw,ng,_,_=cases.bounded(n,va,nu,(0x404d1c,))
   assert len(code)==len(raw)
   chunks=index['ranges'][str(va)]['chunks'];assert all(va<=q['start']<q['end']<=va+len(raw) for q in chunks)
   owner=net.source_owner(source,sym,txt,c,at,len(code))
   pending.append(dict(symbol=sym,va=va,compiled_va=at,size=len(raw),indexed_bytes=sum(q['end']-q['start'] for q in chunks),profile=profile,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,source_owner=owner))
  except (AssertionError,ValueError,KeyError,StopIteration) as error:failed[sym]=str(error)
 # Retained resources and same-named class cells are independent of operand shape.
 crel,nrel=relocation_types(c),relocation_types(n)
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());exceptions={q['vmt']:q for q in metadata['classes'] if q['name'].startswith('E')}
 for q in pending:
  cf=address_fields(decode(bytes.fromhex(q['code']),q['compiled_va']),q['compiled_va'],c);nf=address_fields(decode(bytes.fromhex(q['native']),q['va']),q['va'],n)
  for left,right in zip(cf,nf):
   ca,na=left.target,right.target
   if left.kind not in ('image_memory','image_immediate') or right.kind!=left.kind or ca in bindings:continue
   if crel.get(ca)==nrel.get(na)==3:
    cp,np=s.ptr(c,ca),s.ptr(n,na);aa,zz=resource_string_identity(c,cp),resource_string_identity(n,np)
    if aa and zz and aa[0]==names['SysInit.HInstance'] and zz[0]==0x8fd668 and aa[1]==zz[1]:
     bindings[ca]=na;terms.append(dict(kind='retained_resource_cell',compiled_va=ca,native_va=na,texts=aa[1],module=zz[0]));continue
    info=exceptions.get(np)
    if info:
     try:cv,nv=s.class_identity(c,n,info['name'])
     except (AssertionError,ValueError):continue
     if cp==cv and np==nv:bindings[ca]=na;terms.append(dict(kind='named_exception_class_cell',name=info['name'],compiled_va=ca,native_va=na,compiled_vmt=cv,native_vmt=nv));continue
   ev=scene.class_cell(c,ca,n,na)
   if ev and ev['compiled_class']['name']==ev['native_class']['name'] and ev['compiled_class']['instance_size']==ev['native_class']['instance_size']:
    bindings[ca]=na;terms.append(ev)
 # Reject both directions of ambiguous source/native ownership before closure.
 cs={};vs={}
 for q in pending:
  cs.setdefault(q['compiled_va'],set()).add(q['va']);vs.setdefault(q['va'],set()).add(q['compiled_va'])
 pending=[q for q in pending if len(cs[q['compiled_va']])==len(vs[q['va']])==1]
 initial_bindings=dict(bindings)
 success=[]
 for turn in range(len(pending)+1):
  progress=False
  for q in list(pending):
   at,va=q['compiled_va'],q['va'];code,raw=bytes.fromhex(q['code']),bytes.fromhex(q['native'])
   try:
    if q['profile']=='dense_case':patches,cg,ng=cases.prove(code,at,c,raw,va,n,bindings,spans=typed_spans,finally_handlers=(0x404d1c,))
    else:patches=prove_body(code,at,c,raw,va,n,bindings,spans=typed_spans,finally_handlers=(0x404d1c,))
    assert at not in bindings or bindings[at]==va
    bindings[at]=va;q['patches']=patches;success.append(q);pending.remove(q);failed.pop(q['symbol'],None);progress=True;print('MATCH',hex(va),q['indexed_bytes'],q['symbol'],flush=True)
   except (AssertionError,ValueError,KeyError) as error:failed[q['symbol']]=str(error)
  if not progress:break
 assert not pending and len(success)==len(selection),[(q['symbol'],failed.get(q['symbol'])) for q in pending]
 rows=[]
 for q in success:
  spec=next(x for x in selection if x['va']==q['va']);assert all(q[k]==spec[k] for k in ('symbol','size','indexed_bytes','profile'))
  q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],status='full_pascal_exact',selected=True,native_chunks=index['ranges'][str(q['va'])]['chunks'],compiled_sha256=sha(bytes.fromhex(q['code'])),native_sha256=sha(bytes.fromhex(q['native'])),outside_index_bytes=q['size']-q['indexed_bytes'],instruction_sizes=[i.size for i in decode(bytes.fromhex(q['code']),q['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  assert replay_link(bytes.fromhex(q['code']),q['compiled_va'],c,q['va'],b.proof(q))==bytes.fromhex(q['native'])
  rows.append(q)
 report=dict(schema=1,module=MODULE,functions=rows,native_boundaries=terms,typed_spans=typed_spans,pins={k:v for k,v in pins.items() if k!='manifest_sha256'},accepted_count=len(rows),indexed_bytes=sum(q['indexed_bytes'] for q in rows),full_native_bytes=sum(q['size'] for q in rows),outside_index_bytes=sum(q['outside_index_bytes'] for q in rows),source_edit_completed=False,runtime_tested=False,full_image_tested=False,validation_scope='Fresh original Pascal/MAP/full CFG/ABI/relocation/replay and ownership; local-only source increment, aggregate EXE integration pending')
 report=json.loads(encode(report));(out/'proof.json').write_bytes(encode(report));return report,n,index,m,out
