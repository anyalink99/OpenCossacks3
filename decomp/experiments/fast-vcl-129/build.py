"""Unmodified official menu and editor support source, strict full bodies and checked ABI closure."""
from pathlib import Path
import ast,bisect,copy,importlib.util,json,shutil,sys,tempfile
if sys.flags.optimize:raise RuntimeError('VCL129 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
prior=load('_vcl129_syn78',D/'experiments/synedit-78/build.py');base=prior.base
ctor=load('_vcl129_ctor',D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py')
from address_link import image_bytes,sha,decode,replay_link,relocation_types,resource_string_identity
from graph_link import code_symbols
scene=load('_vcl129_scene',D/'experiments/glscene-scene-batch-20261025/build.py')
UNIT='pascal-fast-vcl-129';MODULE='fast-vcl-129';SOURCE_UNITS=['Menus', 'MaskUtils', 'Registry', 'ListActns', 'HelpIntfs', 'Clipbrd', 'ToolWin']
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
read=lambda f:json.loads((EXP/f).read_bytes())
def settings(m):
 cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=base.carrier_compile.PROFILE,source_directory=UNIT,entry_point='RTLProbe129.dpr',output_image='RTLProbe129.dll')
 return cfg
def cleanup(out):
 p=out.resolve();assert p.parent==Path(tempfile.gettempdir()).resolve()and p.name.startswith('c3-vcl129-');shutil.rmtree(p)
def proof(q):
 return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def historical_pair(path,symbol,va):
 p=ROOT/path
 if p.suffix=='.json':return json.loads(p.read_bytes()).get(symbol)==va
 for node in ast.walk(ast.parse(p.read_bytes())):
  if isinstance(node,ast.Dict)and any(isinstance(k,ast.Constant)and k.value==symbol and isinstance(v,ast.Constant)and v.value==va for k,v in zip(node.keys,node.values)):return True
 return False
def terminals(c,n,names):
 bindings={};report=[];catalog=json.loads((D/'reference/library_matches.json').read_bytes())
 for q in catalog['matches']+catalog['identities']:
  if q['symbol']in names:
   at=names[q['symbol']];va=int(q['address'],16);bindings[at]=va;report.append(dict(kind='pinned_RTL_catalog',symbol=q['symbol'],compiled_va=at,native_va=va,source_credit=0))
 for q in catalog['type_evidence']:
  name=q['name'].split('.')[-1]
  try:cv,nv=prior.class_identity(c,n,name)
  except(AssertionError,ValueError):continue
  assert nv==q['native_vmt'];bindings[cv-76]=nv-76;bindings[cv]=nv
  for offset in [-4]+list(range(0,q['virtual_slots']*4,4)):
   ca,na=prior.ptr(c,cv+offset),prior.ptr(n,nv+offset)
   if ca and na:bindings[ca]=na;report.append(dict(kind='named_class_slot',class_name=name,offset=offset,compiled_va=ca,native_va=na,source_credit=0))
 for q in json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']:
  if q.get('unit')not in SOURCE_UNITS+['Classes','Controls','Graphics','Forms','StdCtrls','ExtCtrls','Dialogs','ComCtrls','Menus','ImgList','ActnList','Buttons','ExtDlgs']:continue
  try:cv,nv=prior.class_identity(c,n,q['name'])
  except(AssertionError,ValueError):continue
  assert nv==q['vmt'];bindings[cv-76]=nv-76;bindings[cv]=nv
  for r in q['virtual_methods']:
   ca,na=prior.ptr(c,cv+r['offset']),prior.ptr(n,nv+r['offset']);assert na==r['address']
   if ca and na and(ca not in bindings or bindings[ca]==na):
    bindings[ca]=na;report.append(dict(kind='named_class_slot',class_name=q['name'],offset=r['offset'],compiled_va=ca,native_va=na,source_credit=0))
 abi=json.loads((D/'experiments/synedit-78/abi.json').read_bytes())
 for q in abi['terminals']:
  if q.get('symbol')not in names:continue
  try:bd,rr=prior.terminals(c,n,names,dict(terminals=[q]));bindings.update(bd);report.extend(rr)
  except(AssertionError,ValueError,KeyError):continue
 for symbol,q in read('historical-boundaries.json').items():
  if symbol not in names:continue
  assert historical_pair(q['file'],symbol,q['va']);at=names[symbol]
  if at not in bindings:bindings[at]=q['va'];report.append(dict(kind='historical_explicit_ABI',symbol=symbol,compiled_va=at,native_va=q['va'],file=q['file'],source_credit=0))
 bd,rr=prior.terminals(c,n,names,dict(terminals=read('imports.json')));bindings.update(bd);report.extend(rr)
 for name in read('classes.json'):
  cv,nv=prior.class_identity(c,n,name);bindings[cv-76]=nv-76;bindings[cv]=nv
  report.append(dict(kind='same_named_class_and_extent',name=name,compiled_va=cv,native_va=nv,source_credit=0))
 frozen_reports={}
 for q in read('frozen-boundaries.json'):
  if q['file']not in frozen_reports:frozen_reports[q['file']]=json.loads((ROOT/q['file']).read_bytes())
  frozen=frozen_reports[q['file']];matches=[r for r in frozen['functions']if r['symbol']==q['symbol']and r['va']==q['va']]
  assert len(matches)==1;row=matches[0]
  assert row['size']==q['size']and row['native_sha256']==q['native_sha256']==sha(image_bytes(n,q['va'],q['size']))
  at=names[q['symbol']]
  if at not in bindings:bindings[at]=q['va']
  else:assert bindings[at]==q['va']
  report.append(dict(q,compiled_va=at,native_va=q['va'],source_credit=0))
 for q in read('class-cells.json'):
  if q['name']=='TObjectList':
   cv,=prior.base.meta.vmts(c,'TObjectList')
   assert prior.ptr(c,cv-40)==20
   nv,=[v for v in prior.base.meta.vmts(n,'TObjectList') if prior.ptr(n,v-40)==20]
  else:cv,nv=prior.class_identity(c,n,q['name'])
  ca=names[q['symbol']]if q.get('symbol')else cv-76;na=q['native_cell']
  assert relocation_types(c).get(ca)==relocation_types(n).get(na)==3
  assert prior.ptr(c,ca)==cv and prior.ptr(n,na)==nv
  if q['kind']=='class':
   ev=scene.class_cell(c,ca,n,na);assert ev and ev['compiled_class']['name']==ev['native_class']['name']==q['name']and ev['compiled_class']['instance_size']==ev['native_class']['instance_size']
  else:assert q['kind']=='exception';ev=dict(kind='named_exception_class_cell',name=q['name'],compiled_cell=ca,native_cell=na)
  assert ca not in bindings or bindings[ca]==na;bindings[ca]=na;report.append(ev)
 return bindings,report
def resources(c,n,names,bindings):
 cr,nr=relocation_types(c),relocation_types(n);report=[]
 for q in read('resources.json'):
  nc=q['native_cell'];nd=q['native_descriptor'];assert nr.get(nc)==3 and prior.ptr(n,nc)==nd
  identity=resource_string_identity(n,nd);texts={int(k):v for k,v in q['texts'].items()}
  assert identity==(0x8fd668,texts)and q['module']==0x8fd668
  hits=[]
  for at,kind in cr.items():
   if kind!=3:continue
   sec=c.get_section_by_rva(at-c.OPTIONAL_HEADER.ImageBase)
   if sec.Characteristics&0x20000000:continue
   desc=prior.ptr(c,at)
   if resource_string_identity(c,desc)==(names['SysInit.HInstance'],texts):hits.append((at,desc))
  assert len(hits)==1,(q,hits);at,desc=hits[0];bindings[at]=nc;bindings[names['SysInit.HInstance']]=0x8fd668
  report.append(dict(q,compiled_cell=at,compiled_descriptor=desc,compiled_module=names['SysInit.HInstance'],native_cell_sha256=sha(image_bytes(n,nc,4)),native_descriptor_sha256=sha(image_bytes(n,nd,8)),source_data_installed=False))
 return report
def run():
 n,index,m,pins=base.p.inputs();cfg=settings(m);out=Path(tempfile.mkdtemp(prefix='c3-vcl129-'))
 try:
  shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
  assert not list((out/UNIT).rglob('*.dcu'))
  c=base.carrier_compile.compile_carrier(out,cfg);
  for unit in SOURCE_UNITS:assert (out/UNIT/(unit+'.dcu')).stat().st_size>1000
  text=(out/UNIT/'build/RTLProbe129.map').read_text()
  entries=base.b.b.b.map_entries(text,c);names={q['symbol']:q['address']for q in entries};starts=sorted({q['address']for q in entries if q['segment']==1})
  symbols={at:q for unit in SOURCE_UNITS for at,q in code_symbols(text,c,unit,allow_methods=True).items()};bindings,boundaries=terminals(c,n,names);global_helper=load('_vcl129_globals',(D/'experiments/fast-vcl-117/global_contracts.py'));gb,gr=global_helper.pin(c,n,names,index,prior);bindings.update(gb);boundaries.extend(gr);mm=load('_vcl129_multimon',(D/'experiments/fast-vcl-117/multimon_globals.py'));mb,mr=mm.pin(c,n,names,index,prior,(D/'recovered/pascal-fast-vcl-113/MultiMon.pas').read_text(),((D/'experiments/fast-vcl-117/native-idr-evidence.map')).read_text());bindings.update(mb);boundaries.extend(mr);graphics=load('_vcl129_graphics',(D/'experiments/fast-vcl-117/graphics_globals.py'));bb,rr=graphics.pin(c,n,names,index,prior,text,(D/'recovered/pascal-vcl-107/Graphics.pas').read_text(encoding='latin1'),((D/'experiments/fast-vcl-117/native-idr-evidence.map')).read_text());bindings.update(bb);boundaries.extend(rr);locale=load('_vcl129_locale',(D/'experiments/fast-vcl-117/syslocale.py'));bb,rr=locale.pin(c,n,names,index,prior,(D/'recovered/pascal-fast-sysutils-106/SysUtils.pas').read_text(encoding='latin1'),((D/'experiments/fast-vcl-117/native-idr-evidence.map')).read_text());bindings.update(bb);boundaries.extend(rr)
  extra=load('_typed129',EXP/'typed_defaults.py')
  texts={name:(out/UNIT/(name+'.pas')).read_text(encoding='latin1') for name in ('MaskUtils','ToolWin','Menus')}
  typed,spans,retained=extra.pin(c,n,names,index,prior,texts,(EXP/'native-identities.map').read_text())
  for at,va in typed.items():
   if at in bindings:assert bindings[at]==va
   bindings[at]=va
  boundaries.extend(retained)
  cells=resources(c,n,names,bindings);rows=[]
  for spec in read('bodies.json'):
   candidates=sorted({q['address']for q in entries if q['symbol']==spec['symbol']});at=candidates[spec['map_ordinal']];va=spec['va'];cu=symbols[at]['upper_bound']if at in symbols else starts[bisect.bisect_right(starts,at)]
   if spec['selected']:assert len(candidates)==1
   try:nu=prior.native_bounds.upper(n,va,index,0x404d1c)
   except ValueError:nu=max(q['end']for q in index['ranges'][str(va)]['chunks'])
   if spec['profile']=='constructor':
    code,cg=ctor.constructor_body(c,at,cu,(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=ctor.constructor_body(n,va,nu,(0x4048ec,0x404944))
   else:
    assert spec['profile']=='ordinary';code,cg=prior.managed.bounded(c,at,cu,names['System.@HandleFinally']);raw,ng=prior.managed.bounded(n,va,nu,0x404d1c)
   assert len(code)==len(raw)==spec['size'],spec['symbol']
   try:patches=base.p.prove_body(code,at,c,raw,va,n,bindings,spans=spans,finally_handlers=(0x404d1c,))
   except ValueError as e:raise ValueError(f"{spec['symbol']} {va:08x}: {e}") from e
   assert at not in bindings or bindings[at]==va,(spec['symbol'],at,va,bindings.get(at))
   bindings[at]=va
   indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start']))for q in index['ranges'][str(va)]['chunks'])
   row=dict(spec,name=spec['symbol'].split('.',1)[1],map_symbol=spec['symbol'],compiled_va=at,indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact'if spec['selected']else'zero_credit_dependency',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[q.size for q in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']],native_chunks=[dict(start=va,end=va+len(raw))])
   assert replay_link(code,at,c,va,proof(row))==raw;rows.append(row)
  selected=[q for q in rows if q['selected']];assert(len(selected),sum(q['indexed_bytes']for q in selected),sum(q['size']for q in selected))==(53, 4590, 4667)
  report=dict(functions=selected,zero_credit_dependencies=[q for q in rows if not q['selected']],native_boundaries=boundaries,retained_typed_spans=spans,retained_resource_cells=cells,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
  return report,c,n,index,names,bindings,out,cfg
 except BaseException:cleanup(out);raise
