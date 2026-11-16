"""Exact original Tnt Unicode UI: fresh Pascal, MAP, full CFG and named ABI proofs."""
import copy, importlib.util, json, re, shutil, sys, tempfile, bisect
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('Proofs require enabled assertions')
EXP=Path(__file__).resolve().parent
D=EXP.parents[1]; R=D.parent
MODULE='unicode-ui-20261116b'
def load(name,path):
 spec=importlib.util.spec_from_file_location(name,path);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);return module
b=load('_unicode_build',D/'experiments/fast-tnt-125/build.py')
net=load('_unicode_source_owner',D/'experiments/network-sockets-20261115/verify.py')
from address_link import image_bytes, load_pe, sha, decode, prove_body, replay_link, readonly_literal, relocation_types, has_relocation, address_fields, resource_string_identity
from graph_link import code_symbols
read=lambda path:json.loads(path.read_bytes())
encode=lambda value:(json.dumps(value,indent=2,sort_keys=True)+'\n').encode()
def run(prepare_carrier=None):
 archive=R/'.local'/MODULE;archive.mkdir(parents=True,exist_ok=True)
 W=Path(prepare_carrier) if prepare_carrier else Path(tempfile.mkdtemp(prefix='proof-',dir=archive));source=W/b.UNIT
 if prepare_carrier:
  for path in (D/'recovered'/b.UNIT).iterdir():
   if path.suffix.lower() in ('.pas','.dpr','.inc','.res'):assert (source/path.name).read_bytes()==path.read_bytes()
 else:shutil.copytree(D/'recovered'/b.UNIT,source,ignore=shutil.ignore_patterns('build','*.dcu','*.drc','__pycache__'))
 n,index,m,pins=b.base.p.inputs();cfg=b.settings(m)
 c=load_pe((source/'build/TntProbe112.dll').read_bytes()) if prepare_carrier else b.base.carrier_compile.compile_carrier(W,cfg)
 text=(source/'build/TntProbe112.map').read_text();entries=b.base.b.b.b.map_entries(text,c);names={q['symbol']:q['address'] for q in entries};starts=sorted({q['address'] for q in entries if q['segment']==1})
 bindings,terms=b.helper.bind(c,n,index,names,entries,b.prior,D,b.EXP,b.UNIT,b.historical_pair)
 installed={q['va']:q for layer in [m['pascal']]+m['pascal_layers'] if layer.get('module')!=MODULE for q in layer['functions']}
 for q in read(EXP/'reused.json'):
  sym=q['symbol'];ats={e['address'] for e in entries if e['symbol']==sym and e['segment']==1}
  if len(ats)!=1:continue
  at,=ats
  if at in bindings:continue
  old=installed[q['native_va']]
  assert old['map_symbol']==sym and old['size']==q['size'] and old['baseline_sha256']==q['sha256']==sha(image_bytes(n,q['native_va'],q['size']))
  bindings[at]=q['native_va'];terms.append(dict(q,kind='accepted_source_API'))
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
 for module in ('fast-tnt-118','fast-tnt-122','fast-tnt-125','fast-rtl-123','fast-vcl-129'):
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
      except ValueError:nu=max(q['end'] for q in index['ranges'][str(va)]['chunks'])
      code,g=b.prior.managed.bounded(c,at,upper,names['System.@HandleFinally'])
      raw,ng=b.prior.managed.bounded(n,va,nu,0x404d1c)
      patches=prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,))
      matches.append(dict(kind='complete_independently_named_overload',symbol=symbol,compiled_va=at,native_va=va,code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,patches=patches))
     except (ValueError,AssertionError,KeyError):pass
    if len(matches)==1:bindings[at]=matches[0]['native_va'];terms+=matches
 # Initialized storage must be identified by complete independent unit owners.
 from graph_link import bounded_body
 assert 'TntClasses.Initialization_008D6AE8' in (EXP/'native-identities.map').read_text()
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
 assert 'TntControls.Initialization_008E4488' in (EXP/'native-identities.map').read_text()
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
 # Independently bounded out-of-index comparator. No contribution to indexed coverage.
 assert 'TntClasses.sub_008D692C_008D692C' in (EXP/'native-identities.map').read_text() and 'TntClasses.sub_008D694C_008D694C' in (EXP/'native-identities.map').read_text()
 ca=names['TntClasses.CompareComponentHelperToTarget'];na=0x8d692c
 cc,cgraph=b.prior.managed.bounded(c,ca,min(x for x in starts if x>ca),names['System.@HandleFinally'])
 nr,ngraph=b.prior.managed.bounded(n,na,0x8d694c,0x404d1c)
 assert len(cc)==len(nr)==30
 pp=prove_body(cc,ca,c,nr,na,n,{})
 callback=dict(va=na,symbol='TntClasses.CompareComponentHelperToTarget',profile='ordinary',indexed_bytes=0,size=len(nr),compiled_va=ca,code=cc.hex(),native=nr.hex(),graph=cgraph,native_graph=ngraph,patches=pp,source_owner=net.source_owner(source,'TntClasses.CompareComponentHelperToTarget',text,c,ca,len(cc)))
 bindings[ca]=na


 # Reuse unchanged independently established typed VCL storage contracts.
 global_helper=load('_next_globals',D/'experiments/fast-vcl-117/global_contracts.py')
 gb,gr=global_helper.pin(c,n,names,index,b.prior);bindings.update(gb);terms.extend(gr)
 locale=load('_next_locale',D/'experiments/fast-vcl-117/syslocale.py')
 gb,gr=locale.pin(c,n,names,index,b.prior,(D/'recovered/pascal-fast-sysutils-106/SysUtils.pas').read_text(encoding='latin1'),(D/'experiments/fast-vcl-117/native-idr-evidence.map').read_text());bindings.update(gb);terms.extend(gr)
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
 runtime_cat=load('_next_cat',EXP/'wstrcat_contract.py')
 gb,gr=runtime_cat.pin(c,n,names,index,b.prior,bindings);bindings.update(gb);terms.extend(gr)
 # Original source text constants are complete UTF-16 sequences in read-only storage.
 for ca,na,value,unit,expression in [(0x4804ac,0x8e21f0,' ','TntMenus.pas',"Text := Text + ' '"),(0x47d33c,0x8df84c,' ','TntStdCtrls.pas',"' '"),(0x48112c,0x8e2e70,'|','TntControls.pas',"Pos('|', Hint)"),(0x48116c,0x8e2eb0,'|','TntControls.pas',"Pos('|', Hint)")]:
  raw=(value+'\0').encode('utf-16le')
  assert expression in (source/unit).read_text(encoding='latin1')
  assert readonly_literal(c,ca,len(raw))==readonly_literal(n,na,len(raw))==raw
  bindings[ca]=na;terms.append(dict(kind='original_source_utf16_constant',compiled_va=ca,native_va=na,value=value,bytes=raw.hex(),source=unit,expression=expression,source_credit=0))
 for ca,na,value,unit,expression in [(0x47a508,0x8dca18,'EDIT','TntStdCtrls.pas',"'EDIT'"),(0x48173c,0x8e3480,'EDIT','TntControls.pas',"'EDIT'"),(0x4837b8,0x8e54fc,'system','TntSysUtils.pas',"WideLibraryErrorMessage('system', 0, ErrorCode)"),(0x47fcdc,0x8e1a20,'\t','TntMenus.pas',"MenuCaption := MenuCaption + #9")]:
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
 bounds={at:q for unit in sorted({name.split('.')[0] for name in names if name.startswith('Tnt')}) for at,q in code_symbols(text,c,unit,allow_methods=True).items()}
 rows=[]
 for spec in read(EXP/'selection.json'):
  va,symbol=spec['va'],spec['symbol']
  if va==0x8d692c:
   row=dict(callback)
  else:
   at,={e['address'] for e in entries if e['symbol']==symbol and e['segment']==1}
   upper=bounds[at]['upper_bound']
   try:nu=b.prior.native_bounds.upper(n,va,index,0x404d1c) if str(va) in index['ranges'] else min(int(k) for k in index['ranges'] if int(k)>va)
   except ValueError:nu=max(q['end'] for q in index['ranges'][str(va)]['chunks'])
   if spec['profile']=='constructor':
    code,graph=b.ctor.constructor_body(c,at,upper,(names['System.@ClassCreate'],names['System.@AfterConstruction']))
    raw,native_graph=b.ctor.constructor_body(n,va,nu,(0x4048ec,0x404944))
   else:
    assert spec['profile']=='ordinary'
    code,graph=b.prior.managed.bounded(c,at,upper,names['System.@HandleFinally'])
    raw,native_graph=b.prior.managed.bounded(n,va,nu,0x404d1c)
   assert len(code)==len(raw)==spec['size']
   chunks=index['ranges'].get(str(va),{}).get('chunks',[])
   assert all(va<=q['start']<q['end']<=va+len(raw) for q in chunks)
   assert sum(q['end']-q['start'] for q in chunks)==spec['indexed_bytes']
   # Resolve additional resource cells from their independent resource text and module identities.
   crel,nrel=relocation_types(c),relocation_types(n)
   for q in [dict(code=code.hex(),native=raw.hex(),compiled_va=at,va=va)]:
    cf=address_fields(decode(bytes.fromhex(q['code']),q['compiled_va']),q['compiled_va'],c);nf=address_fields(decode(bytes.fromhex(q['native']),q['va']),q['va'],n)
    for left,right in zip(cf,nf):
     ca,na=left.target,right.target
     if left.kind!='image_memory' or right.kind!=left.kind or crel.get(ca)!=3 or nrel.get(na)!=3:continue
     cp,np=b.prior.ptr(c,ca),b.prior.ptr(n,na);aa,zz=resource_string_identity(c,cp),resource_string_identity(n,np)
     if aa and zz and aa[0]==names['SysInit.HInstance'] and zz[0]==0x8fd668 and aa[1]==zz[1]:
      assert ca not in bindings or bindings[ca]==na
      bindings[ca]=na;bindings[aa[0]]=zz[0];terms.append(dict(kind='retained_resource_import_cell',compiled_cell=ca,native_cell=na,compiled_descriptor=cp,native_descriptor=np,texts=aa[1],module=zz[0]))
   patches=prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,))
   assert at not in bindings or bindings[at]==va,(symbol,bindings.get(at),va)
   bindings[at]=va
   row=dict(spec,compiled_va=at,code=code.hex(),native=raw.hex(),graph=graph,native_graph=native_graph,patches=patches,
            source_owner=net.source_owner(source,symbol,text,c,at,len(code)))
  row.update(name=symbol.split('.',1)[1],map_symbol=symbol,native_chunks=index['ranges'].get(str(va),{}).get('chunks',[]),
             status='full_pascal_exact',compiled_sha256=sha(bytes.fromhex(row['code'])),native_sha256=sha(bytes.fromhex(row['native'])),
             outside_index_bytes=spec['size']-spec['indexed_bytes'],instruction_sizes=[q.size for q in decode(bytes.fromhex(row['code']),row['compiled_va'])],
             compiled_finally_handlers=[names['System.@HandleFinally']],selected=True)
  assert replay_link(bytes.fromhex(row['code']),row['compiled_va'],c,va,b.proof(row))==bytes.fromhex(row['native'])
  rows.append(row)
  assert (row['size'],row['indexed_bytes'])==(spec['size'],spec['indexed_bytes'])
 report=dict(schema=1,module=MODULE,functions=rows,native_boundaries=terms,
             pins={k:v for k,v in pins.items() if k!='manifest_sha256'},accepted_count=len(rows),indexed_bytes=sum(q['indexed_bytes'] for q in rows),
             full_native_bytes=sum(q['size'] for q in rows),outside_index_bytes=sum(q['outside_index_bytes'] for q in rows),
             source_edit_completed=False,runtime_tested=False,full_image_tested=False,
             validation_scope='Fresh original Pascal/MAP/full CFG/strict ABI/relocation/replay; aggregate full image is a separate checkpoint')
 report=json.loads(encode(report));(W/'proof.json').write_bytes(encode(report))
 return report,n,index,m,W
