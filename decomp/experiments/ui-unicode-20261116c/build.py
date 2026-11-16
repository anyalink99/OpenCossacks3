import tempfile,sys,json,re,shutil,importlib.util,bisect
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];R=D.parent
MODULE='ui-unicode-20261116c';UNIT='pascal-fast-tnt-112'
read=lambda p:json.loads(p.read_bytes())
encode=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def load(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
b=load('_unicode_build',D/'experiments/fast-tnt-125/build.py');net=load('_unicode_net',D/'experiments/network-sockets-20261115/verify.py')
from address_link import *
from graph_link import code_symbols

if sys.flags.optimize:raise RuntimeError('Proofs require enabled assertions')

def run(prepare_carrier=None):
 n,index,manifest,pins=b.base.p.inputs();m=manifest;cfg=b.settings(manifest)
 archive=R/'.local'/MODULE;archive.mkdir(exist_ok=True,parents=True)
 W=Path(prepare_carrier) if prepare_carrier else Path(tempfile.mkdtemp(prefix='proof-',dir=archive));source=W/UNIT
 if not source.exists():shutil.copytree(D/'recovered'/UNIT,source,ignore=shutil.ignore_patterns('build','*.dcu','*.drc','__pycache__'))
 for path in (D/'recovered'/UNIT).rglob('*'):
  if path.is_file() and path.suffix.lower() in ('.pas','.dpr','.inc','.res'):assert (source/path.relative_to(D/'recovered'/UNIT)).read_bytes()==path.read_bytes()
 c=load_pe((source/'build/TntProbe112.dll').read_bytes()) if prepare_carrier else b.base.carrier_compile.compile_carrier(W,cfg)
 text=(source/'build/TntProbe112.map').read_text();entries=b.base.b.b.b.map_entries(text,c);names={q['symbol']:q['address'] for q in entries};starts=sorted({q['address'] for q in entries if q['segment']==1})
 bindings,terms=b.helper.bind(c,n,index,names,entries,b.prior,D,b.EXP,b.UNIT,b.historical_pair)
 installed={q['va']:q for layer in [manifest['pascal']]+manifest['pascal_layers'] if layer.get('module')!=MODULE for q in layer['functions']}
 for q in read(EXP/'reused.json'):
  sym=q['symbol'];ats={e['address'] for e in entries if e['symbol']==sym and e['segment']==1};assert len(ats)==1
  ca,=ats;old=installed[q['native_va']]
  assert old['map_symbol']==sym and old['size']==q['size'] and old['baseline_sha256']==q['sha256']==sha(image_bytes(n,q['native_va'],q['size']))
  if ca not in bindings:bindings[ca]=q['native_va'];terms.append(dict(q,compiled_va=ca))
 # Independently named native routine ABI boundaries. Ambiguous overloads stay unresolved.
 from collections import defaultdict
 idr=defaultdict(set);mapped=defaultdict(set)
 for symbol,va in re.findall(r'^ 0001:[0-9A-Fa-f]+ (\S+)_([0-9A-Fa-f]{8})$',(EXP/'native-identities.map').read_text(),re.M):idr[symbol.lower()].add(int(va,16))
 for e in entries:
  if e['segment']==1:mapped[e['symbol'].lower()].add(e['address'])
 for symbol,ats in mapped.items():
  targets=idr[symbol]
  if len(ats)==len(targets)==1:
   at=next(iter(ats));va=next(iter(targets))
   if at not in bindings:bindings[at]=va;terms.append(dict(kind='independent_IDR_named_ABI',symbol=symbol,compiled_va=at,native_va=va))
 # Preserved zero-credit dependencies have original symbols and frozen complete bodies.
 for module in ('fast-tnt-118','fast-tnt-122','fast-tnt-125','fast-rtl-123','fast-vcl-129','fast-tnt-131'):
  path=D/'experiments'/module/'proof.json'
  for q in json.loads(path.read_bytes()).get('zero_credit_dependencies',[]):
   ats=mapped[q['symbol'].lower()]
   if len(ats)!=1:continue
   at,=ats
   if at in bindings:continue
   assert image_bytes(n,q['va'],q['size']).hex()==q['native']
   bindings[at]=q['va'];terms.append(dict(kind='frozen_zero_credit_ABI',symbol=q['symbol'],compiled_va=at,native_va=q['va'],proof=str(path.relative_to(R)),sha256=sha(path.read_bytes()),size=q['size']))
 # The original Supports(TObject, IID, out) embeds standard IID_IUnknown.
 import uuid
 unknown=uuid.UUID('00000000-0000-0000-C000-000000000046').bytes_le
 ca=0x40defc;na=0x412bd4
 assert readonly_literal(c,ca,16)==readonly_literal(n,na,16)==unknown
 bindings[ca]=na;terms.append(dict(kind='standard_readonly_IID_IUnknown',compiled_va=ca,native_va=na,value=unknown.hex(),source_contract='SysUtils.Supports uses Instance.GetInterface(IUnknown, LUnknown)'))
 # Disambiguate original RTL overloads by complete CFG and strict replay, not ordinal.
 for turn in range(3):
  for symbol in ('sysutils.supports','typinfo.getpropinfo'):
   for at in sorted(mapped[symbol]):
    if at in bindings:continue
    upper=starts[bisect.bisect_right(starts,at)];matches=[]
    for va in sorted(idr[symbol]):
     try:
      try:nu=b.prior.native_bounds.upper(n,va,index,0x404d1c) if str(va) in index['ranges'] else min(int(k) for k in index['ranges'] if int(k)>va)
      except (ValueError,KeyError):nu=max(q['end'] for q in index['ranges'][str(va)]['chunks']) if str(va) in index['ranges'] else native_starts[bisect.bisect_right(native_starts,va)]
      code,g=b.prior.managed.bounded(c,at,upper,names['System.@HandleFinally'])
      raw,ng=b.prior.managed.bounded(n,va,nu,0x404d1c)
      patches=prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,))
      matches.append(dict(kind='complete_independently_named_overload',symbol=symbol,compiled_va=at,native_va=va,code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,patches=patches))
     except (ValueError,AssertionError,KeyError):pass
    if len(matches)==1:bindings[at]=matches[0]['native_va'];terms+=matches
 # Initialized storage must be identified by complete independent unit owners.
 from graph_link import bounded_body
 at=names['TntClasses.TntClasses'];va=0x8d6ae8
 code,cg=bounded_body(c,at,min(x for x in starts if x>at),profile='recovery');raw,ng=bounded_body(n,va,0x8d6afc,profile='recovery')
 assert len(code)==len(raw)==17
 assert code[:2]==raw[:2]==bytes.fromhex('832d') and code[6:11]==raw[6:11]==bytes.fromhex('017307c605') and code[15:]==raw[15:]==bytes.fromhex('00c3')
 ca=int.from_bytes(code[11:15],'little');na=int.from_bytes(raw[11:15],'little')
 assert ca==names['TntClasses.RuntimeUTFStreaming']
 assert 'RuntimeUTFStreaming := False;' in (source/'TntClasses.pas').read_text(encoding='latin1')
 for pe,value in ((c,ca),(n,na)):
  sec=pe.get_section_by_rva(value-pe.OPTIONAL_HEADER.ImageBase);assert sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
 bindings[ca]=na;terms.append(dict(kind='named_complete_boolean_initializer',symbol='TntClasses.RuntimeUTFStreaming',compiled_va=ca,native_va=na,code=code.hex(),native=raw.hex(),compiled_owner=at,native_owner=va))
 # Named Controls initializer allocates the owning helper list and a separate non-owning trap list.
 ci=names['TntControls.TntControls'];ni=0x8e4488
 cu=min(x for x in starts if x>ci);nu=min(int(k) for k in index['ranges'] if int(k)>ni)
 code,cg=b.prior.managed.bounded(c,ci,cu,names['System.@HandleFinally']);raw,ng=b.prior.managed.bounded(n,ni,nu,0x404d1c)
 cv,nv=b.prior.class_identity(c,n,'TComponentList')
 def list_store(pe,data,at,vmt,ctor):
  seq=decode(data,at);hits=[]
  for i in range(len(seq)-4):
   x,y,z,call,store=seq[i:i+5]
   if bytes(x.bytes)!=b'\xb1\x01' or bytes(y.bytes)!=b'\xb2\x01' or bytes(z.bytes)!=b'\xa1'+(vmt-76).to_bytes(4,'little'):continue
   assert call.mnemonic=='call' and call.operands[0].imm==ctor and bytes(store.bytes[:1])==b'\xa3'
   assert relocation_types(pe).get(store.address+1)==3
   hits.append(int.from_bytes(store.bytes[1:],'little'))
  value,=hits;return value
 ctor_matches=[]
 for ctor in mapped['contnrs.tobjectlist.create']:
  try:
   cc,cg2=b.ctor.constructor_body(c,ctor,min(x for x in starts if x>ctor),(names['System.@ClassCreate'],names['System.@AfterConstruction']))
   nr,ng2=b.ctor.constructor_body(n,0x43a634,min(int(k) for k in index['ranges'] if int(k)>0x43a634),(0x4048ec,0x404944))
   patches=prove_body(cc,ctor,c,nr,0x43a634,n,bindings)
   ctor_matches.append(ctor);terms.append(dict(kind='named_boolean_list_constructor',compiled_va=ctor,native_va=0x43a634,code=cc.hex(),native=nr.hex(),graph=cg2,native_graph=ng2,patches=patches))
  except (ValueError,AssertionError):pass
 ctor,=ctor_matches
 ca=list_store(c,code,ci,cv,ctor);na=list_store(n,raw,ni,nv,0x43a634)
 assert ca==names['TntControls.WideControlHelpers']
 assert 'WideControlHelpers := TComponentList.Create(True);' in (source/'TntControls.pas').read_text(encoding='latin1')
 bindings[ca]=na;terms.append(dict(kind='named_initializer_owned_component_list',symbol='TntControls.WideControlHelpers',compiled_va=ca,native_va=na,compiled_owner=ci,native_owner=ni,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng))
 # Reuse unchanged independently established typed VCL storage contracts.
 global_helper=load('_next_globals',D/'experiments/fast-vcl-117/global_contracts.py')
 gb,gr=global_helper.pin(c,n,names,index,b.prior);bindings.update(gb);terms.extend(gr)
 locale=load('_next_locale',D/'experiments/fast-vcl-117/syslocale.py')
 gb,gr=locale.pin(c,n,names,index,b.prior,(D/'recovered/pascal-fast-sysutils-106/SysUtils.pas').read_text(encoding='latin1'),(D/'experiments/fast-vcl-117/native-idr-evidence.map').read_text());bindings.update(gb);terms.extend(gr)
 # Independently bounded out-of-index comparator. No contribution to indexed coverage.
 ca=names['TntClasses.CompareComponentHelperToTarget'];na=0x8d692c
 cc,cgraph=b.prior.managed.bounded(c,ca,min(x for x in starts if x>ca),names['System.@HandleFinally'])
 nr,ngraph=b.prior.managed.bounded(n,na,0x8d694c,0x404d1c)
 assert len(cc)==len(nr)<=32
 pp=prove_body(cc,ca,c,nr,na,n,{})
 callback=dict(va=na,symbol='TntClasses.CompareComponentHelperToTarget',profile='ordinary',indexed_bytes=0,size=len(nr),compiled_va=ca,code=cc.hex(),native=nr.hex(),graph=cgraph,native_graph=ngraph,patches=pp,source_owner=net.source_owner(source,'TntClasses.CompareComponentHelperToTarget',text,c,ca,len(cc)))
 bindings[ca]=na
 bounds={at:q for u in sorted({s.split('.')[0] for s in names if s.startswith('Tnt')}) for at,q in code_symbols(text,c,u,allow_methods=True).items()}
 # The complete runtime tail-jump preserves the already proven WStrAsg ABI; zero source credit.
 ca=names['System.@WStrLAsg'];na=0x405ba8
 cc=image_bytes(c,ca,5);nr=image_bytes(n,na,5)
 assert cc[0]==nr[0]==0xe9
 assert ca+5+int.from_bytes(cc[1:],'little',signed=True)==names['System.@WStrAsg']
 assert na+5+int.from_bytes(nr[1:],'little',signed=True)==bindings[names['System.@WStrAsg']]
 pp=prove_body(cc,ca,c,nr,na,n,bindings)
 bindings[ca]=na;terms.append(dict(kind='complete_retained_runtime_tailjump',symbol='System.@WStrLAsg',compiled_va=ca,native_va=na,code=cc.hex(),native=nr.hex(),patches=pp,source_credit=0))

 # Frozen independently named runtime API; original body retained and not counted.
 targets_path=D/'experiments/script-state-80/targets.json'
 va=json.loads(targets_path.read_bytes())['System.@WStrCat3'];assert va==0x405df0
 bindings[names['System.@WStrCat3']]=va
 terms.append(dict(kind='historical_explicit_ABI',symbol='System.@WStrCat3',va=va,file=str(targets_path.relative_to(R)),sha256=sha(targets_path.read_bytes()),source_credit=0))
 runtime_cat=load('_next_cat',D/'experiments/unicode-ui-20261116b/wstrcat_contract.py')
 gb,gr=runtime_cat.pin(c,n,names,index,b.prior,bindings);bindings.update(gb);terms.extend(gr)
 # Original source text constants are complete UTF-16 sequences in read-only storage.
 for ca,na,value,unit,expression in [(0x4804ac,0x8e21f0,' ','TntMenus.pas',"Text := Text + ' '"),(0x47d33c,0x8df84c,' ','TntStdCtrls.pas',"' '"),(0x48112c,0x8e2e70,'|','TntControls.pas',"Pos('|', Hint)"),(0x48116c,0x8e2eb0,'|','TntControls.pas',"Pos('|', Hint)")]:
  raw=(value+'\0').encode('utf-16le')
  assert expression in (source/unit).read_text(encoding='latin1')
  assert readonly_literal(c,ca,len(raw))==readonly_literal(n,na,len(raw))==raw
  bindings[ca]=na;terms.append(dict(kind='original_source_utf16_constant',compiled_va=ca,native_va=na,value=value,bytes=raw.hex(),source=unit,expression=expression,source_credit=0))
 for ca,na,value,unit,expression in [(0x47a508,0x8dca18,'EDIT','TntStdCtrls.pas',"'EDIT'"),(0x48173c,0x8e3480,'EDIT','TntControls.pas',"'EDIT'"),(0x4837b8,0x8e54fc,'system','TntSysUtils.pas',"WideLibraryErrorMessage('system', 0, ErrorCode)"),(0x47fcdc,0x8e1a20,'\t','TntMenus.pas',"MenuCaption := MenuCaption + #9"),(0x4820f4,0x8e3e38,'%s (%s)','TntControls.pas',"'%s (%s)'")]:
  raw=(value+'\0').encode('utf-16le')
  assert expression.lower() in (source/unit).read_text(encoding='latin1').lower()
  for pe,at in ((c,ca),(n,na)):
   sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);assert not sec.Characteristics&0x80000000
   assert not has_relocation(pe,at,len(raw)) and image_bytes(pe,at,len(raw))==raw
  bindings[ca]=na;terms.append(dict(kind='original_source_utf16_constant',compiled_va=ca,native_va=na,value=value,bytes=raw.hex(),source=unit,expression=expression,source_credit=0))
 iid=uuid.UUID('C1801F41-51E9-4DB5-8DB8-58AC86698C2E').bytes_le
 assert readonly_literal(c,0x482588,16)==readonly_literal(n,0x8e42cc,16)==iid
 assert "['{C1801F41-51E9-4DB5-8DB8-58AC86698C2E}']" in (source/'TntControls.pas').read_text(encoding='latin1')
 bindings[0x482588]=0x8e42cc;terms.append(dict(kind='source_declared_interface_GUID',symbol='IWideCustomListControl',compiled_va=0x482588,native_va=0x8e42cc,bytes=iid.hex()))
 rows=[dict(q,hits=[dict(va=q['va'])]) for q in read(EXP/'selection.json')]
 mixed4=load('_tnt_mixed4',EXP/'mixed_four.py')
 pending=[];failed={};success=[];native_starts=sorted(map(int,index['ranges']))
 for spec in rows:
  sym=spec['symbol'];va=spec['hits'][0]['va'];ats={e['address'] for e in entries if e['symbol']==sym}
  try:
   at=spec['compiled_va'] if 'compiled_va' in spec else next(iter(ats)) if len(ats)==1 else None
   assert at in ats,'ambiguous_compiler_symbol'
   upper=bounds[at]['upper_bound'] if at in bounds else starts[bisect.bisect_right(starts,at)]
   try:nu=b.prior.native_bounds.upper(n,va,index,0x404d1c) if str(va) in index['ranges'] else min(int(k) for k in index['ranges'] if int(k)>va)
   except (ValueError,KeyError):nu=max(q['end'] for q in index['ranges'][str(va)]['chunks']) if str(va) in index['ranges'] else native_starts[bisect.bisect_right(native_starts,va)]
   profile='constructor' if sym.endswith(('.Create','.CreateHelper')) else 'ordinary'
   if sym=='TntClasses.TntPersistent_AfterInherited_DefineProperties':
    profile='mixed4';nu=min(x for x in native_starts if x>va);code,g=mixed4.bounded(c,at,upper,names['System.@HandleFinally'],4);raw,ng=mixed4.bounded(n,va,nu,0x404d1c,4)
   elif profile=='constructor':code,g=b.ctor.constructor_body(c,at,upper,(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=b.ctor.constructor_body(n,va,nu,(0x4048ec,0x404944))
   else:code,g=b.prior.managed.bounded(c,at,upper,names['System.@HandleFinally']);raw,ng=b.prior.managed.bounded(n,va,nu,0x404d1c)
   assert len(code)==len(raw),('length',len(code),len(raw))
   owner=net.source_owner(source,sym,text,c,at,len(code))
   assert all(va<=q['start']<q['end']<=va+len(raw) for q in index['ranges'].get(str(va),{'chunks':[]})['chunks'])
   pending.append(dict(va=va,symbol=sym,profile=profile,installable=len(ats)==1,indexed_bytes=sum(q['end']-q['start'] for q in index['ranges'].get(str(va),{'chunks':[]})['chunks']),size=len(raw),compiled_va=at,code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,source_owner=owner))
  except (ValueError,AssertionError,KeyError,StopIteration) as e:failed[sym]=str(e)
 # Exception VMTs use E-prefixed names, outside the historical T-class helper.
 for symbol,ca,na in [('EReadError',0x416738,0x421fc4),('EOutOfResources',0x416a0c,0x422298)]:
  cv,nv=b.prior.class_identity(c,n,symbol)
  assert b.prior.ptr(c,ca)==cv and b.prior.ptr(n,na)==nv
  assert relocation_types(c).get(ca)==relocation_types(n).get(na)==3
  bindings[ca]=na;terms.append(dict(kind='named_exception_class_cell',name=symbol,compiled_cell=ca,native_cell=na,compiled_vmt=cv,native_vmt=nv,size=b.prior.ptr(n,nv-40),source_credit=0))
 # Static published-property method ownership resolves otherwise identical wrappers.
 def short(pe,at):
  length=image_bytes(pe,at,1)[0];assert length<128
  return image_bytes(pe,at+1,length).decode('ascii'),at+1+length
 def properties(pe,vmt):
  ti=b.prior.ptr(pe,vmt-60);assert image_bytes(pe,ti,1)==b'\x07';name,q=short(pe,ti+1);assert b.prior.ptr(pe,q)==vmt
  unit,p=short(pe,q+10);count=int.from_bytes(image_bytes(pe,p,2),'little');p+=2;assert count<512;result={}
  for _ in range(count):
   prop,end=short(pe,p+26);typ=b.prior.ptr(pe,b.prior.ptr(pe,p));kind=image_bytes(pe,typ,1)[0];tn,_=short(pe,typ+1)
   result[prop]=dict(kind=kind,type=tn,entry=p,get=b.prior.ptr(pe,p+4),set=b.prior.ptr(pe,p+8),stored=b.prior.ptr(pe,p+12));p=end
  return result
 property_bindings={}
 for cls in json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']:
  if not (cls.get('unit') or '').startswith('Tnt'):continue
  try:cv,nv=b.prior.class_identity(c,n,cls['name']);cp,np=properties(c,cv),properties(n,nv)
  except (ValueError,AssertionError):continue
  assert nv==cls['vmt']
  for name in sorted(cp.keys()&np.keys()):
   cc,nn=cp[name],np[name]
   if (cc['kind'],cc['type'])!=(nn['kind'],nn['type']):continue
   for role,offset in [('get',4),('set',8),('stored',12)]:
    ca,na=cc[role],nn[role]
    if relocation_types(c).get(cc['entry']+offset)!=3 or relocation_types(n).get(nn['entry']+offset)!=3:continue
    if not (ca in starts and str(na) in index['ranges']):continue
    assert ca not in property_bindings or property_bindings[ca]==na
    property_bindings[ca]=na;terms.append(dict(kind='named_published_property_method',class_name=cls['name'],property=name,role=role,type=cc['type'],compiled_va=ca,native_va=na,compiled_property=cc['entry'],native_property=nn['entry']))
 # Named class hierarchy and relocated VMT slots identify virtual source methods.
 for cls in json.loads((D/'reference/delphi_metadata.json').read_bytes())['classes']:
  if not (cls.get('unit') or '').startswith('Tnt'):continue
  try:cv,nv=b.prior.class_identity(c,n,cls['name'])
  except (ValueError,AssertionError):continue
  def parent_name(pe,vmt):
   slot=b.prior.ptr(pe,vmt-36)
   return short(pe,b.prior.ptr(pe,b.prior.ptr(pe,slot)-44))[0] if slot else None
  if parent_name(c,cv)!=parent_name(n,nv):continue
  for method in cls['virtual_methods']:
   off=method['offset'];ca=b.prior.ptr(c,cv+off);na=b.prior.ptr(n,nv+off)
   if na!=method['address'] or not ca in starts or not str(na) in index['ranges']:continue
   syms={e['symbol'] for e in entries if e['address']==ca and e['segment']==1}
   if len(syms)!=1 or not next(iter(syms)).startswith(cls['unit']+'.'+cls['name']+'.'):continue
   if relocation_types(c).get(cv+off)!=3 or relocation_types(n).get(nv+off)!=3:continue
   assert ca not in property_bindings or property_bindings[ca]==na
   property_bindings[ca]=na;terms.append(dict(kind='named_class_virtual_method',class_name=cls['name'],symbol=next(iter(syms)),slot=off,compiled_va=ca,native_va=na,compiled_vmt=cv,native_vmt=nv,parent=parent_name(n,nv)))
 bindings.update(property_bindings)
 # Extra source consumers use the same independently named class-cell contract.
 scene=load('_tnt_extra_classes',D/'experiments/glscene-scene-batch-20261025/build.py')
 for q in pending:
  cf=address_fields(decode(bytes.fromhex(q['code']),q['compiled_va']),q['compiled_va'],c);nf=address_fields(decode(bytes.fromhex(q['native']),q['va']),q['va'],n)
  for left,right in zip(cf,nf):
   if left.kind not in ('image_immediate','image_memory') or right.kind!=left.kind:continue
   ca,na=left.target,right.target
   if ca in bindings:continue
   ev=scene.class_cell(c,ca,n,na)
   if not ev or ev['compiled_class']['name']!=ev['native_class']['name'] or ev['compiled_class']['instance_size']!=ev['native_class']['instance_size']:continue
   bindings[ca]=na;terms.append(ev)
 # Resolve additional resource cells from their independent resource text and module identities.
 crel,nrel=relocation_types(c),relocation_types(n)
 for q in pending:
  cf=address_fields(decode(bytes.fromhex(q['code']),q['compiled_va']),q['compiled_va'],c);nf=address_fields(decode(bytes.fromhex(q['native']),q['va']),q['va'],n)
  for left,right in zip(cf,nf):
   ca,na=left.target,right.target
   if left.kind!='image_memory' or right.kind!=left.kind or crel.get(ca)!=3 or nrel.get(na)!=3:continue
   cp,np=b.prior.ptr(c,ca),b.prior.ptr(n,na);aa,zz=resource_string_identity(c,cp),resource_string_identity(n,np)
   if aa and zz and aa[0]==names['SysInit.HInstance'] and zz[0]==0x8fd668 and aa[1]==zz[1]:
    assert ca not in bindings or bindings[ca]==na
    bindings[ca]=na;bindings[aa[0]]=zz[0];terms.append(dict(kind='retained_resource_import_cell',compiled_cell=ca,native_cell=na,compiled_descriptor=cp,native_descriptor=np,texts=aa[1],module=zz[0]))
 # Reject shape aliases before any candidate can supply a binding to another body.
 canonical=dict(property_bindings)
 for symbol,ats in mapped.items():
  if len(ats)==len(idr[symbol])==1:
   ca=next(iter(ats));na=next(iter(idr[symbol]));canonical.setdefault(ca,na)
 pending=list({(q['compiled_va'],q['va']):q for q in pending}.values())
 reverse_canonical={}
 for ca,na in canonical.items():reverse_canonical.setdefault(na,set()).add(ca)
 pending=[q for q in pending if (q['compiled_va'] not in canonical or canonical[q['compiled_va']]==q['va']) and (q['va'] not in reverse_canonical or q['compiled_va'] in reverse_canonical[q['va']])]
 cs={};ns={}
 for q in pending:
  cs.setdefault(q['compiled_va'],set()).add(q['va']);ns.setdefault(q['va'],set()).add(q['compiled_va'])
 pending=[q for q in pending if len(cs[q['compiled_va']])==len(ns[q['va']])==1]
 for turn in range(len(pending)+1):
  progress=False
  for q in list(pending):
   at,va=q['compiled_va'],q['va'];code,raw=bytes.fromhex(q['code']),bytes.fromhex(q['native'])
   try:
    assert at not in property_bindings or property_bindings[at]==va,'published_property_owner_mismatch'
    patches=prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,))
    bindings[at]=va;q['patches']=patches;success.append(q);pending.remove(q);failed.pop(q['symbol'],None);progress=True;print('MATCH',hex(va),q['indexed_bytes'],q['symbol'],flush=True)
   except (ValueError,AssertionError,KeyError) as e:failed[q['symbol']]=str(e)
  if not progress:break

 assert not pending,[(q['symbol'],failed.get(q['symbol'])) for q in pending]
 selection=read(EXP/'selection.json');assert {(q['symbol'],q['va']) for q in success}=={(q['symbol'],q['va']) for q in selection}
 rows=[]
 for q in success:
  spec=next(x for x in selection if x['va']==q['va']);assert (q['size'],q['indexed_bytes'],q['profile'])==(spec['size'],spec['indexed_bytes'],spec['profile'])
  q.update(name=q['symbol'].split('.',1)[1],map_symbol=q['symbol'],native_chunks=index['ranges'].get(str(q['va']),{}).get('chunks',[]),status='full_pascal_exact',compiled_sha256=sha(bytes.fromhex(q['code'])),native_sha256=sha(bytes.fromhex(q['native'])),outside_index_bytes=q['size']-q['indexed_bytes'],instruction_sizes=[i.size for i in decode(bytes.fromhex(q['code']),q['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']],selected=True)
  proof=dict(schema=1,native_va=q['va'],**{k:q[k] for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
  assert replay_link(bytes.fromhex(q['code']),q['compiled_va'],c,q['va'],proof)==bytes.fromhex(q['native'])
  rows.append(q)
 report=dict(schema=1,module=MODULE,functions=rows,native_boundaries=terms,pins={k:v for k,v in pins.items() if k!='manifest_sha256'},accepted_count=len(rows),indexed_bytes=sum(q['indexed_bytes'] for q in rows),full_native_bytes=sum(q['size'] for q in rows),outside_index_bytes=sum(q['outside_index_bytes'] for q in rows),source_edit_completed=False,runtime_tested=False,full_image_tested=False,validation_scope='Fresh Pascal/MAP/full CFG/strict ABI/relocation/replay; aggregate full image is a separate checkpoint')
 report=json.loads(encode(report));(W/'proof.json').write_bytes(encode(report))
 return report,n,index,manifest,W
