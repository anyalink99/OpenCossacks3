import tempfile,json,re,sys,shutil,bisect,importlib.util,collections
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];R=D.parent
MODULE='ui-synedit-20261116c';UNIT='pascal-ui-synedit-20261116c'
read=lambda p:json.loads(p.read_bytes())
encode=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def load(name,path):
 sp=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
b=load('_syn_next',D/'experiments/fast-synedit-126/build.py');net=load('_syn_owner',D/'experiments/network-sockets-20261115/verify.py')
from address_link import *
from graph_link import code_symbols
scalar=load('_syn_scalar',D/'experiments/save-replay-10/scalar_result_bounds.py');mixed=load('_syn_mixed',D/'experiments/3ds-import-49/import_bounds.py')

def ordinary(pe,at,upper,handler):
 raw=image_bytes(pe,at,upper-at)
 registers=[0 if m[0][1]==0xc0 else 2 for m in re.finditer(rb'(?:\x33\xc0|\x33\xd2)\x55\x68',raw)]
 if len(registers)>1:
  if all(x==0 for x in registers):return scalar.bounded(pe,at,upper,handler,len(registers))
  if registers==[0,2]:return mixed.bounded(pe,at,upper,handler,2)

 return b.prior.managed.bounded(pe,at,upper,handler)

if sys.flags.optimize:raise RuntimeError('Proofs require enabled assertions')

def run(prepare_carrier=None):
 n,index,manifest,pins=b.base.p.inputs();cfg=b.settings(manifest)
 cfg.update(source_directory=UNIT,unit_directories=[UNIT+'/upstream',b.prior.RESOURCES])
 archive=R/'.local'/MODULE;archive.mkdir(exist_ok=True,parents=True)
 W=Path(prepare_carrier) if prepare_carrier else Path(tempfile.mkdtemp(prefix='proof-',dir=archive));source=W/UNIT
 if not source.exists():shutil.copytree(D/'recovered'/UNIT,source,ignore=shutil.ignore_patterns('build','*.dcu','*.drc','__pycache__'))
 for path in (D/'recovered'/UNIT).rglob('*'):
  if path.is_file() and path.suffix.lower() in ('.pas','.dpr','.inc','.res'):assert (source/path.relative_to(D/'recovered'/UNIT)).read_bytes()==path.read_bytes()
 resource=W/b.prior.RESOURCES;resource.mkdir(exist_ok=True,parents=True)
 for fn in ('BUTTONS.RES','CONTROLS.RES','EXTDLGS.RES'):shutil.copyfile(D/'recovered'/b.prior.RESOURCES/fn,resource/fn)
 c=load_pe((source/'build/SynProbe.dll').read_bytes()) if prepare_carrier else b.base.carrier_compile.compile_carrier(W,cfg)
 text=(source/'build/SynProbe.map').read_text();entries=b.base.b.b.b.map_entries(text,c);names={q['symbol']:q['address'] for q in entries};starts=sorted({q['address'] for q in entries if q['segment']==1});symbols={at:q for unit in b.SOURCE_UNITS for at,q in code_symbols(text,c,unit,allow_methods=True).items()}
 bindings,terms=b.terminals(c,n,names);bb,rr=b.inherited(c,n,entries)
 for ca,na in bb.items():assert ca not in bindings or bindings[ca]==na;bindings[ca]=na
 terms.extend(rr);spans=b.prior.static_arrays(c,n,names,text);cells=b.resources(c,n,names,bindings)
 mapped=collections.defaultdict(set);idr=collections.defaultdict(set)
 for q in entries:
  if q['segment']==1:mapped[q['symbol'].lower()].add(q['address'])
 for sym,va in re.findall(r'^ 0001:[0-9A-Fa-f]+ (\S+)_([0-9A-Fa-f]{8})$',(EXP/'native-identities.map').read_text(),re.M):idr[sym.lower()].add(int(va,16))
 for sym,ats in mapped.items():
  if sym in ('system.@addrefrecord','system.@addrefarray','system.@initializerecord','system.@finalizearray'):continue
  if len(ats)==len(idr[sym])==1:
   ca,=ats;na,=idr[sym]
   if ca not in bindings:bindings[ca]=na;terms.append(dict(kind='independent_IDR_named_ABI',symbol=sym,compiled_va=ca,native_va=na))
 installed={q['va']:q for layer in [manifest['pascal']]+manifest['pascal_layers'] if layer.get('module')!=MODULE for q in layer['functions']}
 for q in read(EXP/'reused.json'):
  sym=q['symbol'];ats={e['address'] for e in entries if e['symbol']==sym and e['segment']==1};assert len(ats)==1
  ca,=ats;old=installed[q['native_va']]
  assert old['map_symbol']==sym and old['size']==q['size'] and old['baseline_sha256']==q['sha256']==sha(image_bytes(n,q['native_va'],q['size']))
  if ca not in bindings:bindings[ca]=q['native_va'];terms.append(dict(q,compiled_va=ca))
 for module in ('synedit-78','fast-synedit-126','fast-rtl-123','fast-vcl-129'):
  path=D/'experiments'/module/'proof.json'
  for q in json.loads(path.read_bytes()).get('zero_credit_dependencies',[]):
   ats=mapped[q['symbol'].lower()]
   if len(ats)!=1:continue
   ca,=ats
   if ca in bindings:continue
   assert image_bytes(n,q['va'],q['size']).hex()==q['native'];bindings[ca]=q['va'];terms.append(dict(kind='frozen_zero_credit_dependency',symbol=q['symbol'],compiled_va=ca,native_va=q['va'],proof=str(path.relative_to(R)),sha256=sha(path.read_bytes())))
 # Reuse explicit frozen runtime bindings; IDR mislabeled these record intrinsics.
 for symbol,relative in [('System.@InitializeRecord','experiments/object-graph-04/bindings.json'),('System.@FinalizeArray','experiments/save-replay-10/native-bindings.json')]:
  path=D/relative;va=json.loads(path.read_bytes())[symbol];ca=names[symbol]
  assert ca not in bindings or bindings[ca]==va
  bindings[ca]=va;terms.append(dict(kind='historical_explicit_runtime_ABI',symbol=symbol,compiled_va=ca,native_va=va,path=relative,sha256=sha(path.read_bytes()),source_credit=0))
 path=D/'experiments/official-vcl-130/historical-boundaries.json'
 e=json.loads(path.read_bytes())['System.@CopyRecord'];assert e['va']==0x406488
 assert '0x406488' in (R/e['file']).read_text()
 bindings[names['System.@CopyRecord']]=e['va'];terms.append(dict(kind='frozen_explicit_runtime_ABI',symbol='System.@CopyRecord',compiled_va=names['System.@CopyRecord'],native_va=e['va'],file=e['file'],sha256=sha((R/e['file']).read_bytes()),source_credit=0))
 exc=load('_syn_addchange',EXP/'addchange_contract.py')
 bb,rr=exc.pin(c,n,names,entries,index,b.prior,bindings,load,D,source/'upstream');bindings.update(bb);terms.extend(rr)
 cat=load('_syn_strcat',EXP/'strcat_contract.py')
 bb,rr=cat.pin(c,n,names,mapped,starts,index,b.prior,bindings);bindings.update(bb);terms.extend(rr)
 # Original compiler RTTI proves the 20-byte string record and its sole managed field.
 record=load('_syn_record',D/'toolchain/c3/camera_edit.py')
 ca,na=0x45bed0,0x8a530c
 expected=dict(size=20,managed_fields=[dict(offset=0,kind='AnsiString')])
 assert record.record_layout(c,ca)==record.record_layout(n,na)==expected
 for pe,slot in ((c,ca),(n,na)):
  at=b.prior.ptr(pe,slot);kind,length=image_bytes(pe,at,2)
  assert image_bytes(pe,at+2,length)==b'TSynEditStringRec'
 original=(source/'upstream/SynEditTextBuffer.pas').read_text(encoding='latin1')
 assert re.search(r'TSynEditStringRec\s*=\s*record\s+fString: string;\s+fObject: TObject;\s+fRange: TSynEditRange;\s+fExpandedLength: integer;\s+fFlags: TSynEditStringFlags;',original)
 bindings[ca]=na;terms.append(dict(kind='named_managed_record_RTTI',compiled_va=ca,native_va=na,name='TSynEditStringRec',layout=expected,source_credit=0))
 # Exact four-entry constant; native storage stays retained with original lifetime.
 ca=names['SynEdit.iFontStyles'];na=0x8fb7ec
 assert ca==0x478178 and image_bytes(c,ca,4)==image_bytes(n,na,4)==bytes([0,2,1,3])
 assert re.search(r'iFontStyles: array\[0\.\.3\] of TFontStyles = \( \[\], \[fsItalic\], \[fsBold\],\s*\[fsItalic,fsBold\] \);',(source/'upstream/SynEdit.pas').read_text(encoding='latin1'))
 assert not has_relocation(c,ca,4) and not has_relocation(n,na,4)
 bindings[ca]=na;terms.append(dict(kind='source_declared_retained_constant_array',symbol='SynEdit.iFontStyles',compiled_va=ca,native_va=na,values=[0,2,1,3],element_width=1,source_credit=0))
 # Complete Classes.Bounds forwarding body independently checks Types.Bounds ABI.
 ca=names['Classes.Bounds'];na=0x4236d0
 cc,cg=b.prior.managed.bounded(c,ca,min(x for x in starts if x>ca),names['System.@HandleFinally']);nr,ng=b.prior.managed.bounded(n,na,min(int(k) for k in index['ranges'] if int(k)>na),0x404d1c)
 pp=prove_body(cc,ca,c,nr,na,n,bindings);bindings[ca]=na;terms.append(dict(kind='complete_original_RTL_wrapper',symbol='Classes.Bounds',compiled_va=ca,native_va=na,code=cc.hex(),native=nr.hex(),graph=cg,native_graph=ng,patches=pp,source_credit=0))
 # Complete PE import-thunk identities, including APIs outside the old selection.
 ci,ni=b.prior.imports(c),b.prior.imports(n);native_imports=collections.defaultdict(list)
 for at,identity in ni.items():native_imports[identity].append(at)
 native_thunks=collections.defaultdict(list)
 for f in index['snapshot']['functions']:
  if f['size']==6:
   raw=image_bytes(n,f['ea'],6)
   if raw[:2]==b'\xff\x25':native_thunks[int.from_bytes(raw[2:],'little')].append(f['ea'])
 for e in entries:
  if e['segment']!=1:continue
  ca=e['address'];raw=image_bytes(c,ca,6)
  if raw[:2]!=b'\xff\x25':continue
  cell=int.from_bytes(raw[2:],'little');identity=ci.get(cell)
  if identity is None or len(native_imports[identity])!=1:continue
  nc,=native_imports[identity];targets=native_thunks[nc]
  if len(targets)!=1:continue
  na,=targets;assert relocation_types(c).get(ca+2)==relocation_types(n).get(na+2)==3
  bindings[cell]=nc;bindings[ca]=na;terms.append(dict(kind='complete_PE_import_thunk',symbol=e['symbol'],compiled_va=ca,native_va=na,identity=identity))
 # Complete source-named clipboard registration initializer, retained native storage.
 from graph_link import bounded_body
 ca=names['SynEdit.SynEdit'];na=0x8bd1b8
 cc,cg=bounded_body(c,ca,min(x for x in starts if x>ca),profile='recovery')
 nr,ng=bounded_body(n,na,min(int(x) for x in index['ranges'] if int(x)>na),profile='recovery')
 assert len(cc)==len(nr)==25
 assert cc[:2]==nr[:2]==bytes.fromhex('832d') and cc[6:10]==nr[6:10]==bytes.fromhex('01730f68') and cc[19]==nr[19]==0xa3 and cc[-1:]==nr[-1:]==b'\xc3'
 cs=int.from_bytes(cc[20:24],'little');ns=int.from_bytes(nr[20:24],'little')
 assert cs==names['SynEdit.SynEditClipboardFormat'] and ns==0x90548c
 literal=b'SynEdit Control Block Type\0';cp=int.from_bytes(cc[10:14],'little');np=int.from_bytes(nr[10:14],'little')
 assert image_bytes(c,cp,len(literal))==image_bytes(n,np,len(literal))==literal
 for pe,at in ((c,cp),(n,np)):
  assert not pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000 and not has_relocation(pe,at,len(literal))
 state_c=int.from_bytes(cc[2:6],'little');state_n=int.from_bytes(nr[2:6],'little')
 assert 'SynEditClipboardFormat := RegisterClipboardFormat(SYNEDIT_CLIPBOARD_FORMAT);' in (source/'upstream/SynEdit.pas').read_text(encoding='latin1')
 bindings.update({cs:ns,cp:np,state_c:state_n})
 pp=prove_body(cc,ca,c,nr,na,n,bindings)
 import dataclasses
 cg=json.loads(json.dumps(cg,default=dataclasses.asdict));ng=json.loads(json.dumps(ng,default=dataclasses.asdict))
 terms.append(dict(kind='complete_retained_clipboard_registration_initializer',compiled_va=ca,native_va=na,compiled_cell=cs,native_cell=ns,literal=literal.hex(),code=cc.hex(),native=nr.hex(),graph=cg,native_graph=ng,patches=pp,source_credit=0))
 # Exception and registry VMT cells are independently named and extent-checked.
 for name,ca,na in [('EListError',0x4160a4,0x42212c),('TRegistry',0x42ed7c,0x449df8),('ESynEditError',0x4604c0,0x8a98c4)]:
  cv,nv=b.prior.class_identity(c,n,name)
  assert b.prior.ptr(c,ca)==cv and b.prior.ptr(n,na)==nv
  assert relocation_types(c).get(ca)==relocation_types(n).get(na)==3
  bindings[ca]=na;terms.append(dict(kind='named_class_reference_cell',name=name,compiled_va=ca,native_va=na,compiled_vmt=cv,native_vmt=nv,size=b.prior.ptr(n,nv-40),source_credit=0))
 # Full independently named overload proof, no ordinal assignment.
 for sym in ('sysutils.inttostr','classes.tfilestream.create','registry.tregistry.create'):
  for ca in mapped[sym]:
   if ca in bindings:continue
   matches=[]
   for va in idr[sym]:
    try:
     cu=starts[bisect.bisect_right(starts,ca)];nu=max(q['end'] for q in index['ranges'][str(va)]['chunks'])
     if sym.endswith('.create'):cc,cg=b.ctor.constructor_body(c,ca,cu,(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=b.ctor.constructor_body(n,va,nu,(0x4048ec,0x404944))
     else:cc,cg=b.prior.managed.bounded(c,ca,cu,names['System.@HandleFinally']);raw,ng=ordinary(n,va,nu,0x404d1c)
     pp=prove_body(cc,ca,c,raw,va,n,bindings,spans=spans,finally_handlers=(0x404d1c,));matches.append(dict(kind='complete_named_RTL_overload',symbol=sym,compiled_va=ca,native_va=va,code=cc.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=pp))
    except (ValueError,AssertionError,KeyError):pass
   if len(matches)==1:bindings[ca]=matches[0]['native_va'];terms.extend(matches)
 rows=[dict(q,compiled_va=names[q['symbol']]) for q in read(EXP/'selection.json')];failed={};pending=[]
 for spec in rows:
  ca,va,sym=spec['compiled_va'],spec['va'],spec['symbol']
  try:
   assert len(mapped[sym.lower()])==1,'ambiguous_compiler_symbol'
   upper=symbols[ca]['upper_bound']
   try:nu=b.prior.native_bounds.upper(n,va,index,0x404d1c) if str(va) in index['ranges'] else min(int(k) for k in index['ranges'] if int(k)>va)
   except ValueError:nu=max(q['end'] for q in index['ranges'][str(va)]['chunks'])
   profile='constructor' if sym.endswith('.Create') else 'ordinary'
   if profile=='constructor':code,g=b.ctor.constructor_body(c,ca,upper,(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=b.ctor.constructor_body(n,va,nu,(0x4048ec,0x404944))
   else:code,g=ordinary(c,ca,upper,names['System.@HandleFinally']);raw,ng=ordinary(n,va,nu,0x404d1c)
   assert len(code)==len(raw),('length',len(code),len(raw))
   if g.get('profile')==scalar.PROFILE:profile='scalar'+str(len(g['frames']))
   elif g.get('profile')==mixed.PROFILE:profile='mixed2'

   owner=net.source_owner(source/'upstream',sym,text,c,ca,len(code));chunks=index['ranges'].get(str(va),{}).get('chunks',[]);assert all(va<=q['start']<q['end']<=va+len(raw) for q in chunks)
   pending.append(dict(spec,profile=profile,size=len(raw),indexed_bytes=sum(q['end']-q['start'] for q in chunks),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,source_owner=owner))
  except (ValueError,AssertionError,KeyError,StopIteration) as e:failed[sym]=str(e)
 # Source-declared character sets and CR/LF constant, retained read-only data.
 types_source=(source/'upstream/SynEditTypes.pas').read_text(encoding='latin1')
 special=re.search(r'TSynSpecialChars = \[(.*?)\];',types_source,re.S)[1]
 chars=set()
 for lo,hi in re.findall(r"'(.)'\.\.'(.)'",special):chars.update(range(ord(lo),ord(hi)+1))
 assert len(re.findall(r"'(.)'\.\.'(.)'",special))==3
 chars.update(map(ord,'_0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz'))
 def bitset(values):return bytes(sum(1<<(x%8) for x in values if x//8==i) for i in range(32))
 wordbreak=re.search(r'TSynWordBreakChars = \[(.*?)\];',types_source,re.S)[1]
 literals=re.findall(r"'(?:[^']|'')*'",wordbreak);wordchars={ord(x[1:-1].replace("''","'")) for x in literals}
 constants=[('TSynValidStringChars',bitset(chars)),('TSynWordBreakChars',bitset(wordchars)),('[#33..#255]',bitset(set(range(33,256)))),('[#1..#255]',bitset(set(range(1,256))))]
 for q in pending:
  cf=address_fields(decode(bytes.fromhex(q['code']),q['compiled_va']),q['compiled_va'],c);nf=address_fields(decode(bytes.fromhex(q['native']),q['va']),q['va'],n)
  for left,right in zip(cf,nf):
   ca,na=left.target,right.target
   if left.kind!='image_immediate' or right.kind!=left.kind:continue
   for label,value in constants+([('CRLF',b'\r\n\0\0')] if q['symbol']=='SynEdit.TCustomSynEdit.DoBlockUnindent' else []):
    if any(pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000 or has_relocation(pe,at,len(value)) or image_bytes(pe,at,len(value))!=value for pe,at in ((c,ca),(n,na))):continue
    assert ca not in bindings or bindings[ca]==na
    bindings[ca]=na;terms.append(dict(kind='source_declared_readonly_constant',label=label,compiled_va=ca,native_va=na,bytes=value.hex(),consumer=q['symbol'],source_credit=0))
 # Resource cells identified by complete multilingual resource text and module.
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
 success=[]
 for turn in range(len(pending)+1):
  changed=False
  for q in list(pending):
   ca,va=q['compiled_va'],q['va']
   try:
    pp=prove_body(bytes.fromhex(q['code']),ca,c,bytes.fromhex(q['native']),va,n,bindings,spans=spans,finally_handlers=(0x404d1c,))
    assert ca not in bindings or bindings[ca]==va
    bindings[ca]=va;q['patches']=pp;success.append(q);pending.remove(q);failed.pop(q['symbol'],None);changed=True;print('MATCH',hex(va),q['indexed_bytes'],q['symbol'],flush=True)
   except (ValueError,AssertionError,KeyError) as e:failed[q['symbol']]=str(e)
  if not changed:break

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
