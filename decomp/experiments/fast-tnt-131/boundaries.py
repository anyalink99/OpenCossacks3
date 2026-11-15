"""Exact named ABI, source GUID, VMT, resource and import identities; zero source credit."""
from pathlib import Path
import json,collections,bisect,re,uuid
from address_link import image_bytes,resource_string_identity,relocation_types,readonly_literal
def bind(c,n,index,names,entries,s,D,EXP,UNIT,historical_pair):
 bindings={};terms=[];ROOT=D.parent;catalog=json.loads((D/'reference/library_matches.json').read_bytes())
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
 for k,q in json.loads((EXP/'historical-boundaries.json').read_text()).items():
  if k not in names:continue
  assert historical_pair(q['file'],k,q['va'])
  bindings.setdefault(names[k],q['va']);terms.append(dict(symbol=k,va=q['va'],kind='historical_explicit_ABI',file=q['file']))
 # Existing independent native class/slot identities and frozen exact source APIs.
 for q in json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']:
  if not q.get('unit') or not (q['unit'].startswith('Tnt') or q['unit'] in ('Classes','Controls','Graphics','Forms','StdCtrls','ExtCtrls','Menus','ActnList','ComCtrls','Buttons')):continue
  try:cv,nv=s.class_identity(c,n,q['name'])
  except (AssertionError,ValueError):continue
  assert nv==q['vmt'];bindings[cv-76]=nv-76;bindings[cv]=nv
  for r in q['virtual_methods']:
   ca,na=s.ptr(c,cv+r['offset']),s.ptr(n,nv+r['offset']);assert na==r['address']
   if ca and na and(ca not in bindings or bindings[ca]==na):bindings[ca]=na;terms.append(dict(kind='named_class_virtual_slot',class_name=q['name'],slot=r['offset'],compiled_va=ca,va=na))
 for module in ['fast-classes-103','fast-sysutils-106','official-vcl-107','fast-vcl-109','fast-rtl-108','official-vcl-110','fast-vcl-111','fast-vcl-113','official-vcl-114','fast-classes-115','official-vcl-116','fast-vcl-117','fast-tnt-112','fast-tnt-118','official-vcl-121','fast-rtl-123','fast-tnt-122','fast-tnt-125','official-vcl-124','official-vcl-127','official-vcl-130','fast-classes-135','fast-sysutils-138','fast-vcl-129']:
  path=D/'experiments'/module/'proof.json'
  for q in json.loads(path.read_bytes())['functions']:
   symbol=q.get('symbol',q.get('map_symbol'));addresses={e['address']for e in entries if e['symbol']==symbol and e['segment']==1}
   if len(addresses)!=1:continue
   ca=next(iter(addresses));va=q['va']
   if ca in bindings and bindings[ca]!=va:continue
   assert image_bytes(n,va,q['size']).hex()==q['native']
   bindings[ca]=va;terms.append(dict(kind='frozen_proven_source_boundary',symbol=symbol,va=va,file=str(path.relative_to(ROOT))))
 
 # Resource import cells retain native storage; verify complete multilingual text and module identity.
 rows=json.loads((EXP/'candidates.json').read_text())
 for q in rows:assert any(e['symbol']==q['symbol']and e['address']==q['compiled_va']for e in entries)
 crel,nrel=relocation_types(c),relocation_types(n)
 for q in rows:
  if len(q['hits'])!=1:continue
  for l,r in zip(q['refs'],q['hits'][0]['refs']):
   ca,na=l['target'],r['target']
   if l['kind']!='image_memory' or crel.get(ca)!=3 or nrel.get(na)!=3:continue
   cp,np=s.ptr(c,ca),s.ptr(n,na);a,z=resource_string_identity(c,cp),resource_string_identity(n,np)
   if a and z and a[0]==names['SysInit.HInstance'] and z[0]==0x8fd668 and a[1]==z[1]:
    bindings[ca]=na;bindings[a[0]]=z[0];terms.append(dict(kind='retained_resource_import_cell',compiled_cell=ca,native_cell=na,compiled_descriptor=cp,native_descriptor=np,texts=a[1],module=z[0]))
 guids={}
 for path in (D/'recovered'/UNIT).glob('*.pas'):
  for match in re.finditer(r"(?im)^\s*(\w+)\s*=\s*interface(?:\([^)]*\))?\s*\[\s*'\{([0-9A-F-]{36})\}'\s*\]",path.read_text(encoding='latin1')):
   guids[uuid.UUID(match[2]).bytes_le]=dict(source=path.name,interface=match[1],uuid=match[2])
 for q in rows:
  if len(q['hits'])!=1:continue
  for left,right in zip(q['refs'],q['hits'][0]['refs']):
   if left['kind']!='image_immediate':continue
   ca,na=left['target'],right['target'];value=readonly_literal(c,ca,16)
   if value not in guids or readonly_literal(n,na,16)!=value:continue
   assert ca not in bindings or bindings[ca]==na
   bindings[ca]=na;terms.append(dict(kind='source_declared_readonly_interface_GUID',compiled_va=ca,va=na,bytes=value.hex(),**guids[value]))
 scene=s.load('_tnt112_classcells',D/'experiments/glscene-scene-batch-20261025/build.py')
 for q in rows:
  if len(q['hits'])!=1:continue
  for left,right in zip(q['refs'],q['hits'][0]['refs']):
   ca,na=left['target'],right['target']
   if left['kind']=='direct_call':continue
   ev=scene.class_cell(c,ca,n,na)
   if not ev or ev['compiled_class']['name']!=ev['native_class']['name']or ev['compiled_class']['instance_size']!=ev['native_class']['instance_size']:continue
   if ca in bindings and bindings[ca]!=na:continue
   bindings[ca]=na;terms.append(ev)
 
 rows=json.loads((EXP/'candidates.json').read_text());pending=[q for q in rows if len(q['hits'])==1]
 # Propose transitive callees from exact caller operand pairs; no proposal is a binding.
 rev=collections.defaultdict(list)
 for e in entries:
  if e['segment']==1:rev[e['address']].append(e['symbol'])
 starts=sorted(rev);native_starts=sorted(map(int,index['ranges']));known={(q['compiled_va'],q['hits'][0]['va'])for q in pending}
 for q in list(pending):
  for left,right in zip(q['refs'],q['hits'][0]['refs']):
   ca,na=left['target'],right['target']
   if left['kind']not in ('direct_call','image_immediate')or ca not in rev or str(na)not in index['ranges']or(ca,na)in known:continue
   known.add((ca,na));nu=max(x['end']for x in index['ranges'][str(na)]['chunks'])
   pending.append(dict(symbol=rev[ca][0],compiled_va=ca,size=nu-na,refs=[],hits=[dict(va=na,accepted=True)],dependency=True))
 ctor=s.load('_rtl103_constructor',D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py')
 for q in pending:
  if not q.get('dependency') or not q['symbol'].startswith('Windows.'):continue
  ca,na=q['compiled_va'],q['hits'][0]['va'];a,z=image_bytes(c,ca,6),image_bytes(n,na,6)
  if a[:2]!=b'\xff\x25' or z[:2]!=b'\xff\x25':continue
  ac,nc=int.from_bytes(a[2:],'little'),int.from_bytes(z[2:],'little')
  if crel.get(ca+2)!=3 or nrel.get(na+2)!=3 or ac not in ci or nc not in ni or ci[ac]!=ni[nc]:continue
  if ca in bindings and bindings[ca]!=na:continue
  bindings[ca]=na;terms.append(dict(symbol=q['symbol'],va=na,kind='complete6byte_import_thunk_identity',dll=ci[ac][0],entry=ci[ac][1]))
 g=s.load('_tnt122_globals',EXP/'globals.py');bd,r=g.pin(c,n,names,index,s,D);bindings.update(bd);terms.extend(r)
 runtime=s.load('_tnt122_runtime',EXP/'runtime.py');bd,r=runtime.pin(c,n,names,index);bindings.update(bd);terms.extend(r)
 u=s.load('_tnt125_data',EXP/'utf7_data.py');bd,r=u.pin(c,n,names,index,s,D,bindings);bindings.update(bd);terms.extend(r)
 ib=s.load('_tnt131_interface',EXP/'interface_boundary.py');bd,r=ib.pin(c,n,names,entries,D);bindings.update(bd);terms.extend(r)
 return bindings,terms
