"""Fresh official VCL source with unchanged strict native/MAP/CFG/replay closure."""
from pathlib import Path
import json,importlib.util,bisect,re,collections,copy,shutil,tempfile,sys,ast
if sys.flags.optimize:raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent

def load(name,path):
 sp=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
s=load('_vcl107_syn78',D/'experiments/synedit-78/build.py')
old=load('_vcl107_cursor',D/'experiments/gui-cursor-scalars/build.py');base=s.base
ctor=s.load('_vcl107_constructor',D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py')
from address_link import load_pe,prove_body,image_bytes,resource_string_identity,relocation_types,sha,decode,replay_link
from geometry_catalog import linked_body
from graph_link import code_symbols
import d7_case_link as cases
scene=load('_vcl110_classcells',D/'experiments/glscene-scene-batch-20261025/build.py')
objects=load('_objects110',EXP/'object_globals.py')
graphics=load('_graphics110',EXP/'graphics_globals.py')
syslocale=load('_syslocale114',EXP/'syslocale.py')
constants=load('_constants116',EXP/'typed_constants.py')
hash_identity=load('_hash116',EXP/'hash_identity.py')
nested=load('_vcl116_nested',D/'experiments/save-replay-10/scalar_result_bounds.py')
mixed_bounds=load('_vcl124_mixed',D/'experiments/3ds-import-49/import_bounds.py')
extra=load('_vcl124_anchors',EXP/'extra_anchors.py')
extra2=load('_vcl124_anchors2',EXP/'extra_anchors2.py')
theme_state=load('_vcl136_theme_state',EXP/'theme_state.py')
wide_runtime=load('_vcl139_wide_runtime',D/'experiments/fast-tnt-122/runtime.py')
multimon_state=load('_vcl142_monitors',EXP/'multimon_state.py')
NESTED116={'Graphics.CopyBitmapAsMask':2,'Graphics.TFont.GetHandle':2,'Graphics.DupBits':2,'Graphics.FreeMemoryContexts':2}
UNIT='pascal-terra-libraries-20261116';MODULE='terra-graphics-20261116';ENTRY='VCLProbe142'
ENC=lambda v:(json.dumps(v,indent=2,sort_keys=True)+'\n').encode()
read=lambda name:json.loads((EXP/name).read_bytes())
def proof(q):
 value=old.proof(q)
 if q['profile']=='dense_case':value.update(cfg_profile=cases.PROFILE,compiled_case_shape=q['graph'],native_case_shape=q['native_graph'])
 return value

def settings(manifest):
 cfg=old.settings(manifest);cfg.update(source_directory=UNIT,unit_directories=[UNIT],entry_point=ENTRY+'.dpr',output_image=ENTRY+'.dll');return cfg

HISTORICAL={}
def verify_historical(symbol,row):
 p=ROOT/row['file']
 if row['file']not in HISTORICAL:
  values=collections.defaultdict(set)
  if p.suffix=='.json':
   for k,v in json.loads(p.read_bytes()).items():
    if isinstance(v,int):values[k].add(v)
  else:
   for node in ast.walk(ast.parse(p.read_bytes())):
    if isinstance(node,ast.Dict):
     for k,v in zip(node.keys,node.values):
      if isinstance(k,ast.Constant)and isinstance(k.value,str)and isinstance(v,ast.Constant)and isinstance(v.value,int):values[k.value].add(v.value)
  HISTORICAL[row['file']]=values
 assert row['va']in HISTORICAL[row['file']].get(symbol,set()),('Historical boundary declaration missing',symbol)

def source_entries():
 segments=collections.defaultdict(list);upstream=json.loads((D/'recovered'/UNIT/'upstream.json').read_bytes())
 for name,digest in upstream['source_files'].items():assert sha((D/'recovered'/UNIT/name).read_bytes())==digest,'Original source digest changed'
 for unit in ['Graphics', 'Controls', 'Forms', 'StdCtrls', 'ComCtrls', 'Dialogs', 'ExtCtrls', 'Grids', 'Mask', 'Buttons', 'AppEvnts', 'WinHelpViewer', 'OleServer', 'ExtDlgs', 'Themes', 'UxTheme', 'SyncObjs', 'MultiMon']:
  t=(D/'recovered'/UNIT/(unit+'.pas')).read_text(encoding='latin1');t=re.split(r'(?im)^implementation\s*$',t)[1]
  heads=list(re.finditer(r'(?im)^[ \t]*(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)',t))
  for i,h in enumerate(heads):segments[(unit+'.'+h[1]).lower()].append(t[h.start():heads[i+1].start()if i+1<len(heads)else len(t)])
 return segments

def calibration():
 idr=collections.defaultdict(set)
 for line in (EXP/'native-idr-evidence.map').read_text().splitlines():
  m=re.match(r'\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})$',line)
  if m:idr[m[1].lower()].add(int(m[2],16))
 rows=json.loads((EXP/'calibration.json').read_bytes())
 for q in rows:
  if len(q['hits'])<=1 or q['symbol'].split('.')[0]not in ['Graphics', 'Controls', 'Forms', 'StdCtrls', 'ComCtrls', 'Dialogs', 'ExtCtrls', 'Grids', 'Mask', 'Buttons', 'AppEvnts', 'WinHelpViewer', 'OleServer', 'ExtDlgs', 'Themes', 'UxTheme', 'SyncObjs', 'MultiMon']:continue
  choices=[h for h in q['hits']if h['va']in idr[q['symbol'].lower()]]
  if len(choices)==1:q['hits']=choices;q['independent_idr_name']=q['symbol'];q['candidate_identity']='Original IDR symbol selected one structural candidate; still requires full strict proof'
 return [q for q in rows if len(q["hits"])==1 and q["hits"][0]["va"] in {4410240, 4420992, 4421120, 4397576, 4399496, 4416904, 4396664, 4393740, 4399116, 4404620, 4398736, 4405900, 4408332, 4420236, 4416404, 4422284, 4429200, 4393624, 4407836, 5322524, 4413980, 4428316, 4425120, 4427296, 4428192, 4397988, 4403108, 4421288, 4421672, 4395948, 4408748, 4411772, 4422188, 4412592, 4419632, 4404532, 4405300, 4409652, 4412468, 4427956, 4405052, 4420284, 5321152, 4426688, 4415172, 4422468, 4403276, 4425036, 4407248, 4410712, 4421336, 4421592, 4401244, 4425820, 4427356, 4405216, 4413664, 4424416, 4428644, 4395896, 4398584, 4410876}]

def run():
 n,index,m,pins=s.base.p.inputs();cfg=settings(m);archive=ROOT/'.local/vcl142';archive.mkdir(exist_ok=True)
 out=Path(tempfile.mkdtemp(prefix='p-',dir=archive));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
 for unit in ['Graphics', 'Controls', 'Forms', 'StdCtrls', 'ComCtrls', 'Dialogs', 'ExtCtrls', 'Grids', 'Mask', 'Buttons', 'AppEvnts', 'WinHelpViewer', 'OleServer', 'ExtDlgs', 'Themes', 'UxTheme', 'SyncObjs', 'MultiMon']:assert not(out/UNIT/(unit+'.dcu')).exists()
 c=base.carrier_compile.compile_carrier(out,cfg)
 for unit in ['Graphics', 'Controls', 'Forms', 'StdCtrls', 'ComCtrls', 'Dialogs', 'ExtCtrls', 'Grids', 'Mask', 'Buttons', 'AppEvnts', 'WinHelpViewer', 'OleServer', 'ExtDlgs', 'Themes', 'UxTheme', 'SyncObjs', 'MultiMon']:assert(out/UNIT/(unit+'.dcu')).is_file()and(out/UNIT/(unit+'.dcu')).stat().st_size>1024,'Fresh source DCU absent'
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
 for k,q in json.loads((EXP/'historical-boundaries.json').read_text()).items():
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
 bb,rr=graphics.pin(c,n,names,index,s,txt,(out/UNIT/'Graphics.pas').read_text(encoding='latin1'),(EXP/'native-idr-evidence.map').read_text());bindings.update(bb);terms.extend(rr)
 bb,rr=syslocale.pin(c,n,names,index,s,(D/'recovered/pascal-fast-sysutils-106/SysUtils.pas').read_text(encoding='latin1'),(EXP/'native-idr-evidence.map').read_text());bindings.update(bb);terms.extend(rr)
 typed_spans,rr=constants.pin(c,n,names,(out/UNIT/'Graphics.pas').read_text(encoding='latin1'),terms);terms.extend(rr)
 bb,rr=hash_identity.pin(c,n,names,entries,index,(out/UNIT/'Graphics.pas').read_text(encoding='latin1'),(EXP/'native-idr-evidence.map').read_text());bindings.update(bb);terms.extend(rr)
 bb,rr,ss=extra.pin(c,n,names,index,s,entries,txt);bindings.update(bb);terms.extend(rr);typed_spans.extend(ss)
 bb,rr,ss=extra2.pin(c,n,names,index,s,entries,txt);bindings.update(bb);terms.extend(rr);typed_spans.extend(ss)
 bb,rr,ss=theme_state.pin(c,n,names,index,s,entries,(out/UNIT/'UxTheme.pas').read_text(encoding='latin1'),(out/UNIT/'Themes.pas').read_text(encoding='latin1'),(EXP/'native-idr-evidence.map').read_text());bindings.update(bb);terms.extend(rr);typed_spans.extend(ss)
 bb,rr=wide_runtime.pin(c,n,names,index);bindings.update(bb);terms.extend(rr)
 bb,rr=multimon_state.pin(c,n,names,index,s,entries,(out/UNIT/'MultiMon.pas').read_text(encoding='latin1'),(EXP/'native-idr-evidence.map').read_text());bindings.update(bb);terms.extend(rr)
 # Resource import cells retain native storage; verify complete multilingual text and module identity.
 rows=calibration()
 crel,nrel=relocation_types(c),relocation_types(n)
 for q in rows:
  if len(q['hits'])!=1:continue
  for l,r in zip(q['refs'],q['hits'][0]['refs']):
   ca,na=l['target'],r['target']
   if l['kind']!='image_memory' or crel.get(ca)!=3 or nrel.get(na)!=3:continue
   cp,np=s.ptr(c,ca),s.ptr(n,na);a,z=resource_string_identity(c,cp),resource_string_identity(n,np)
   if a and z and a[0]==names['SysInit.HInstance'] and z[0]==0x8fd668 and a[1]==z[1]:
    bindings[ca]=na;bindings[a[0]]=z[0];terms.append(dict(kind='retained_resource_import_cell',compiled_cell=ca,native_cell=na,compiled_descriptor=cp,native_descriptor=np,texts=a[1],module=z[0]))
 for q in rows:
  if len(q['hits'])!=1:continue
  for l,r in zip(q['refs'],q['hits'][0]['refs']):
   ca,na=l['target'],r['target']
   if l['kind']=='direct_call':continue
   ev=scene.class_cell(c,ca,n,na)
   if not ev or ev['compiled_class']['name']!=ev['native_class']['name']or ev['compiled_class']['instance_size']!=ev['native_class']['instance_size']:continue
   if ca in bindings:assert bindings[ca]==na
   bindings[ca]=na;terms.append(ev)
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes())
 exception_by_vmt={q['vmt']:q for q in metadata['classes']if q['name'].startswith('E')}
 for q in rows:
  if len(q['hits'])!=1:continue
  for l,r in zip(q['refs'],q['hits'][0]['refs']):
   ca,na=l['target'],r['target']
   if l['kind']=='direct_call'or crel.get(ca)!=3 or nrel.get(na)!=3:continue
   nv=s.ptr(n,na);info=exception_by_vmt.get(nv)
   if not info:continue
   cv,nv=s.class_identity(c,n,info['name'])
   if s.ptr(c,ca)!=cv or s.ptr(n,na)!=nv:continue
   if ca in bindings:assert bindings[ca]==na
   bindings[ca]=na;terms.append(dict(kind='named_exception_class_cell',name=info['name'],compiled_cell=ca,native_cell=na,compiled_vmt=cv,native_vmt=nv,instance_size=info['size']))
 rows=calibration();pending=[q for q in rows if len(q['hits'])==1]
 case_profiles={}
 for symbol,spec in case_profiles.items():
  assert symbol in names and spec['va']in {int(k)for k in index['ranges']}
  assert re.search(re.escape(symbol)+'_'+format(spec['va'],'08X')+r'\b',(EXP/'native-idr-evidence.map').read_text())
  pending=[q for q in pending if q['symbol']!=symbol]
  pending.append(dict(symbol=symbol,compiled_va=names[symbol],size=spec['size'],refs=[],hits=[dict(va=spec['va'],accepted=False,refs=[])],independent_idr_name=symbol))
 source_fragments=source_entries()
 for spec in []:
  symbol=spec['symbol'];va=spec['va'];parts=source_fragments.get(symbol.lower(),[])
  assert len(parts)==1 and sha(parts[0].encode('latin1'))==spec['source_fragment_sha256']
  assert read('profiles.json')[symbol]==dict(profile=spec['profile'],frames=spec['source_finally_count'])
  assert re.search(re.escape(symbol)+'_'+format(va,'08X')+r'\b',(EXP/'native-idr-evidence.map').read_text())
  if not any(q['symbol']==symbol and q['hits'][0]['va']==va for q in pending):
   pending.append(dict(symbol=symbol,compiled_va=names[symbol],size=spec['size'],refs=[],hits=[dict(va=va,accepted=False,refs=[])],independent_idr_name=symbol))
 # Propose transitive callees from exact caller operand pairs; no proposal is a binding.
 rev=collections.defaultdict(list)
 for e in entries:
  if e['segment']==1:rev[e['address']].append(e['symbol'])
 starts=sorted(rev);native_starts=sorted(map(int,index['ranges']));known={(q['compiled_va'],q['hits'][0]['va'])for q in pending}
 for q in list(pending):
  for left,right in zip(q['refs'],q['hits'][0]['refs']):
   ca,na=left['target'],right['target']
   if left['kind']!='direct_call'or ca not in rev or str(na)not in index['ranges']or(ca,na)in known:continue
   known.add((ca,na));nu=max(x['end']for x in index['ranges'][str(na)]['chunks'])
   pending.append(dict(symbol=rev[ca][0],compiled_va=ca,size=nu-na,refs=[],hits=[dict(va=na,accepted=True)],dependency=True))
 
 for q in pending:
  if not q.get('dependency') or not q['symbol'].startswith('Windows.'):continue
  ca,na=q['compiled_va'],q['hits'][0]['va'];a,z=image_bytes(c,ca,6),image_bytes(n,na,6)
  if a[:2]!=b'\xff\x25' or z[:2]!=b'\xff\x25':continue
  ac,nc=int.from_bytes(a[2:],'little'),int.from_bytes(z[2:],'little')
  if crel.get(ca+2)!=3 or nrel.get(na+2)!=3 or ac not in ci or nc not in ni or ci[ac]!=ni[nc]:continue
  if ca in bindings and bindings[ca]!=na:continue
  bindings[ca]=na;terms.append(dict(symbol=q['symbol'],va=na,kind='complete6byte_import_thunk_identity',dll=ci[ac][0],entry=ci[ac][1]))
 idr=collections.defaultdict(set)
 for line in (EXP/'native-idr-evidence.map').read_text().splitlines():
  match=re.match(r'\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})$',line)
  if match:idr[match[1].lower()].add(int(match[2],16))
 # IDR named retained boundaries, only unique exact compiled/native names.
 provenance=read('native-idr-provenance.json');idr_full=(ROOT/provenance['source']).read_bytes()
 assert sha(idr_full.replace(b'\r\n',b'\n'))==provenance['sha256']
 idr_pairs=collections.defaultdict(set)
 for sym,hexva in re.findall(r'(?im)^ 0001:[0-9a-f]+ (\S+)_([0-9a-f]{8})\r?$',(ROOT/'derived/cossacks_idr.map').read_text()):
  idr_pairs[sym.lower()].add(int(hexva,16))
 mapped=collections.defaultdict(set)
 for e in entries:
  if e['segment']==1:mapped[e['symbol'].lower()].add(e['address'])
 for symbol,ats in mapped.items():
  targets=idr_pairs[symbol]
  if len(ats)==len(targets)==1 and symbol.startswith(('graphics.','sysutils.','system.','classes.','windows.')):
   at=next(iter(ats));va=next(iter(targets))
   if at not in bindings:
    bindings[at]=va;terms.append(dict(kind='unique_IDR_named_retained_boundary',symbol=symbol,compiled_va=at,va=va,source_credit=0))
 deferred_claims=read('deferred-claims.json')
 installed=set(read('reused-installed.json'))
 pending=[q for q in pending if not(q['hits'][0]['va']in installed and bindings.get(q['compiled_va'])==q['hits'][0]['va'])]
 done=[];errors=[]
 while pending:
  rest=[];progress=False;discovered=[]
  for q in pending:
   if q.get('permanent_error'):rest.append(q);continue
   at=q['compiled_va'];va=q['hits'][0]['va'];size=q['size'];cu=symbols[at]['upper_bound']if at in symbols else starts[bisect.bisect_right(starts,at)];raw=n.get_data(va-0x400000,size)
   if str(va)in deferred_claims:
    rest.append(dict(q,error='deferred_active_shared_claim:'+deferred_claims[str(va)],permanent_error=True));continue
   if at in bindings and bindings[at]!=va:
    errors.append(dict(q,error='Candidate conflicts independently established native identity'));continue
   try:
    if q['symbol'] in case_profiles:
     assert case_profiles[q['symbol']]['va']==va
     code,cg,_,_=cases.bounded(c,at,cu,(names['System.@HandleFinally'],))
     nu=min(int(k)for k in index['ranges']if int(k)>va);assert nu==case_profiles[q['symbol']]['native_upper']
     raw,ng,_,_=cases.bounded(n,va,nu,(0x404d1c,))
     patches,cg,ng=cases.prove(code,at,c,raw,va,n,bindings,spans=typed_spans,finally_handlers=(0x404d1c,));profile='dense_case'
    else:
     try:code,cg=s.managed.bounded(c,at,cu,names['System.@HandleFinally']);profile='ordinary'
     except ValueError:
      extra_profile=read('profiles.json').get(q['symbol'])
      if extra_profile:
       helper=mixed_bounds if extra_profile['profile']=='mixed'else nested
       code,cg=helper.bounded(c,at,cu,names['System.@HandleFinally'],extra_profile['frames']);profile='explicit-'+extra_profile['profile']
      elif q['symbol']in NESTED116:
       code,cg=nested.bounded(c,at,cu,names['System.@HandleFinally'],NESTED116[q['symbol']]);profile='nested-scalar2'
      else:code,cg=ctor.constructor_body(c,at,cu,(names['System.@ClassCreate'],names['System.@AfterConstruction']));profile='constructor'
     try:nu=s.native_bounds.upper(n,va,index,0x404d1c)
     except ValueError:nu=max(x['end']for x in index['ranges'][str(va)]['chunks'])
     if profile.startswith('explicit-'):
      nu=min(int(k)for k in index['ranges']if int(k)>va);raw,ng=helper.bounded(n,va,nu,0x404d1c,extra_profile['frames'])
     elif profile=='nested-scalar2':
      nu=min(int(k)for k in index['ranges']if int(k)>va);raw,ng=nested.bounded(n,va,nu,0x404d1c,NESTED116[q['symbol']])
     elif profile=='constructor':raw,ng=ctor.constructor_body(n,va,nu,(0x4048ec,0x404944))
     else:raw,ng=s.managed.bounded(n,va,nu,0x404d1c)
     patches=prove_body(code,at,c,raw,va,n,bindings,spans=typed_spans,finally_handlers=(0x404d1c,))
    assert at not in bindings or bindings[at]==va;bindings[at]=va;done.append(dict(q,patches=patches,profile=profile,full_size=len(code),code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng));progress=True
   except ValueError as e:
    rest.append(dict(q,error=str(e)))
    if not str(e).startswith('unresolved_address_identity:'):rest[-1]['permanent_error']=True
    problem=re.fullmatch(r'unresolved_address_identity: ([0-9a-f]{8}) -> ([0-9a-f]{8}) \(relative_branch\)',str(e))
    if problem:
     ca,na=map(lambda x:int(x,16),problem.groups())
     identities=[symbol for symbol in rev.get(ca,[])if idr[symbol.lower()]=={na}]
     if len(identities)==1 and str(na)in index['ranges']and(ca,na)not in known:
      known.add((ca,na));nu=max(x['end']for x in index['ranges'][str(na)]['chunks'])
      discovered.append(dict(symbol=identities[0],compiled_va=ca,size=nu-na,refs=[],hits=[dict(va=na,accepted=True)],dependency=True,independent_idr_name=identities[0],discovered_from=q['symbol']));progress=True
  if not progress:errors=rest;break
  pending=rest+discovered
 (ROOT/'.local/closure142.json').write_bytes(ENC(dict(matched=done,pending=errors,terms=terms)))
 selected=[];source=source_entries();by={(q['symbol'],q['hits'][0]['va']):q for q in done}
 for spec in read('api.json'):
  symbol,va=spec['symbol'],spec['va'];q=by[(symbol,va)];at=q['compiled_va'];code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native'])
  assert len({e['address']for e in entries if e['symbol']==symbol})==1
  parts=source[symbol.lower()];assert len(parts)==1 and not re.search(r'\basm\b|\bassembler\b',parts[0],re.I)
  assert len(code)==spec['size']>=5 and q['profile']==spec['profile']
  indexed=sum(max(0,min(va+len(code),x['end'])-max(va,x['start']))for x in index['ranges'][str(va)]['chunks']);assert indexed==spec['indexed_bytes']
  frames=q['graph'].get('frames',[])
  row=dict(name=symbol.split('.',1)[1],symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=len(code),indexed_bytes=indexed,outside_index_bytes=len(code)-indexed,code=q['code'],native=q['native'],graph=q['graph'],native_graph=q['native_graph'],profile=q['profile'],patches=q['patches'],status='full_pascal_exact',independent_idr_name=q.get('independent_idr_name'),compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[z for _,z in q['graph']['instructions']]if q['profile']=='dense_case'else[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']]if frames or q['profile']=='dense_case'else[],native_chunks=[dict(start=va,end=va+len(code))])
  replay=cases.replay if q['profile']=='dense_case'else replay_link
  assert replay(code,at,c,va,proof(row))==raw;selected.append(row)
 report=dict(schema=1,module=MODULE,functions=selected,zero_credit_dependencies=[q for q in done if(q['symbol'],q['hits'][0]['va'])not in{(x['symbol'],x['va'])for x in selected}],native_boundaries=terms,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},full_build_executed=False,behavior_tested=False)
 (out/'report.json').write_bytes(ENC(report));print('VCL142 exact',len(selected),'indexed',sum(q['indexed_bytes']for q in selected),'full',sum(q['size']for q in selected),'archive',out,flush=True)
 return report,n,index,names,bindings,c,out,cfg
if __name__=='__main__':run()

