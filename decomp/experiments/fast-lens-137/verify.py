"""Fresh original Lens Pascal with a bounded borrowed descendant view."""
from pathlib import Path
import argparse,copy,importlib.util,json,re,shutil,struct,sys,tempfile
if sys.flags.optimize:raise RuntimeError('Lens137 requires assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
UNIT='pascal-fast-lens-137';DEPS='pascal-glscene-scene/svn-2004-06-30-GLScene';MODULE='fast-lens-137'
def load(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
j=load('_lens137_jpeg',D/'experiments/fast-script-98aa/verify.py');base=j.base
ctor=load('_lens137_ctor',D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py')
rtti=load('_lens137_rtti',D/'experiments/model-formats-53/rtti.py')
from address_link import image_bytes,prove_body,decode,replay_link,sha,relocation_types
from graph_link import code_symbols
ENC=lambda q:(json.dumps(q,indent=2,sort_keys=True)+'\n').encode()
def sources():
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for folder in[UNIT,DEPS]for p in sorted((D/'recovered'/folder).iterdir())if p.suffix.lower()in['.pas','.dpr','.inc','.res']}
def inputs():
 paths={D/p for p in j.input_hashes()};paths.update(D/'recovered'/p for p in sources())
 paths.update([EXP/'verify.py',EXP/'README.md',EXP/'original-GLLensFlare.pas',D/'recovered'/UNIT/'README.md',D/'recovered'/UNIT/'upstream.json',D/'recovered'/UNIT/'.gitattributes',D/'experiments/glscene-scene-batch-20261025/history-archives.json',D/'reference/delphi_metadata.json',D/'experiments/glscene-scene-batch-20261025/pass08/report.json',D/'experiments/glscene-lifecycle-20261025/constructor_bounds.py',D/'experiments/model-formats-53/rtti.py'])
 for m in list(sys.modules.values()):
  name=getattr(m,'__file__',None)
  if name:
   p=Path(name).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}
ptr=j.prior.ptr
def short(pe,at):
 size=image_bytes(pe,at,1)[0];return image_bytes(pe,at+1,size).decode('ascii'),at+1+size
def properties(pe,vmt):
 ti=ptr(pe,vmt-60);assert image_bytes(pe,ti,1)==b'\x07';name,q=short(pe,ti+1);assert ptr(pe,q)==vmt
 unit,p=short(pe,q+10);count=int.from_bytes(image_bytes(pe,p,2),'little');p+=2;result={}
 for _ in range(count):
  prop,end=short(pe,p+26);typ=ptr(pe,ptr(pe,p));kind=image_bytes(pe,typ,1)[0];tn,_=short(pe,typ+1);get=ptr(pe,p+4)
  result[prop]=dict(get=get,kind=kind,type=tn);p=end
 return result
def type_shape(value):
 return {k:type_shape(v)if isinstance(v,dict)else v for k,v in value.items()if k!='name'}
def layouts(c,n):
 result=[]
 for cn,nn,fields in [('TGLFlareGradient','TOSWFlareGradient',{'FromColor':24,'ToColor':28}),('TGLLensFlare','TOSWLensFlare',{'Size':160,'Seed':172,'Squeeze':176,'Resolution':196,'GlowGradient':232,'RingGradient':236})]:
  cv,=base.meta.vmts(c,cn);nv,=base.meta.vmts(n,nn);cp,np=properties(c,cv),properties(n,nv)
  assert (ptr(c,cv-40),ptr(n,nv-40))==((32,32)if cn=='TGLFlareGradient'else(260,296))
  for name,offset in fields.items():
   a,b=cp[name],np[name];assert a['get']==b['get']==0xff000000|offset
   assert a['kind']==b['kind']and a['type'].replace('TGL','TOSW')==b['type']
  item=dict(compiled_class=cn,native_class=nn,compiled_size=ptr(c,cv-40),native_size=ptr(n,nv-40),field_offsets=fields,allocation_allowed=cn=='TGLFlareGradient')
  if cn=='TGLLensFlare':
   arrays=[]
   for pe,vmt in[(c,cv),(n,nv)]:
    table=ptr(pe,vmt-64);assert image_bytes(pe,table,2)==b'\x0e\0'and ptr(pe,table+6)==4
    rows=[]
    for i in range(4):
     at=table+10+i*8;assert relocation_types(pe).get(at)==3;slot=ptr(pe,at);schema=rtti.schema(pe,slot);assert schema['kind']==17 and schema['width']==4
     rows.append(dict(offset=ptr(pe,at+4),schema=type_shape(schema)))
    assert [q['offset']for q in rows]==[204,208,212,216];arrays.append(rows)
   assert arrays[0]==arrays[1];item['managed_array_fields']=arrays[0]
  result.append(item)
 return result
def link(q):return dict(schema=1,native_va=q['va'],**{k:q[k]for k in['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})
def method(text,name):
 clean=re.sub(r'\{.*?\}|\(\*.*?\*\)|//[^\n]*','',text,flags=re.S);clean=clean[clean.lower().index('implementation'):]
 heads=list(re.finditer(r'(?im)^\s*(?:constructor|destructor|procedure|function)\s+([\w.]+)',clean));found=[]
 for i,h in enumerate(heads):
  if h[1].lower()==name.lower():found.append(clean[h.start():heads[i+1].start()if i+1<len(heads)else len(clean)])
 body,=found;assert not re.search(r'\b(asm|assembler|external)\b',body,re.I);return body.strip()
def produce():
 n,index,m,pins=base.p.inputs();cfg=j.stock.settings(m);cfg.update(source_directory=UNIT,entry_point='LensProbe137.dpr',output_image='LensProbe137.dll',unit_directories=[DEPS])
 folder=ROOT/'.local/fast-lens-137';folder.mkdir(exist_ok=True);out=Path(tempfile.mkdtemp(prefix='proof-',dir=folder))
 for u in[UNIT,DEPS]:shutil.copytree(D/'recovered'/u,out/u,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
 c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/LensProbe137.map').read_text();entries=base.b.b.b.map_entries(text,c);names={q['symbol']:q['address']for q in entries}
 sr=j.stock.read;j.stock.read=lambda k:[r for r in sr(k)if r.get('symbol')in names]if k in['imports.json','frozen-boundaries.json']else[]if k in['classes.json','class-cells.json']else sr(k)
 bindings,evidence=j.stock.terminals(c,n,names);layout=layouts(c,n)
 def imports(pe):return {q.address:(dll.dll.decode().lower(),q.name.decode())for dll in pe.DIRECTORY_ENTRY_IMPORT for q in dll.imports if q.name}
 ci,ni=imports(c),imports(n)
 for name,va in [('glBegin',0x4afc6c),('glColor4fv',0x4afca4),('glVertex2f',0x4afe7c),('glEnd',0x4afcd4)]:
  at=names['OpenGL1x.'+name];a=image_bytes(c,at,6);b=image_bytes(n,va,6);assert a[:2]==b[:2]==b'\xff\x25';ca=int.from_bytes(a[2:],'little');na=int.from_bytes(b[2:],'little');assert ci[ca]==ni[na]==('opengl32.dll',name);bindings[at]=va;evidence.append(dict(kind='complete_named_DLL_thunk',symbol=name,compiled_va=at,va=va,dll='opengl32.dll',bytes=6,source_credit=0))
 for symbol,va in [('GLTexture.TGLColor.AsAddress',0x4e9bec),('GLTexture.TGLColor.Initialize',0x4e9a58)]:
  accepted=[q for l in[m['pascal']]+m['pascal_layers']for q in l['functions']if q['va']==va];assert len(accepted)==1
  q=accepted[0];assert sha(image_bytes(n,va,q['size']))==q['baseline_sha256'];bindings[names[symbol]]=va;evidence.append(dict(kind='accepted_Pascal_original_method_ABI',symbol=symbol,compiled_va=names[symbol],va=va,size=q['size'],native_sha256=q['baseline_sha256'],source_credit=0))
 rows=[];shapes=code_symbols(text,c,'GLLensFlare',allow_methods=True);original=(EXP/'original-GLLensFlare.pas').read_text(encoding='latin1');adapted=(D/'recovered'/UNIT/'GLLensFlare.pas').read_text(encoding='latin1')
 for symbol,va,size,profile in [('GLLensFlare.TGLFlareGradient.CreateInitialized',0x580164,86,'constructor'),('GLLensFlare.TGLLensFlare.RenderRing',0x580e18,591,'ordinary')]:
  name=symbol.split('.',1)[1];assert method(original,name)==method(adapted,name);at,={q['address']for q in entries if q['symbol']==symbol and q['segment']==1};upper=shapes[at]['upper_bound'];chunks=index['ranges'][str(va)]['chunks'];assert chunks==[dict(start=va,end=va+size)];nu=va+size
  if profile=='constructor':code,cg=ctor.constructor_body(c,at,upper,(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=ctor.constructor_body(n,va,nu,(0x4048ec,0x404944))
  else:code,cg=j.prior.managed.bounded(c,at,upper,names['System.@HandleFinally']);raw,ng=j.prior.managed.bounded(n,va,nu,0x404d1c)
  assert len(code)==len(raw)==size;patches=prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,))
  row=dict(symbol=symbol,map_symbol=symbol,name=name,va=va,compiled_va=at,size=size,indexed_bytes=size,outside_index_bytes=0,code=code.hex(),native=raw.hex(),compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']],patches=patches,graph=cg,native_graph=ng,native_chunks=chunks,profile=profile,status='full_pascal_exact',original_method_sha256=sha(method(original,name).encode()))
  assert replay_link(code,at,c,va,link(row))==raw;rows.append(row)
 report=dict(schema=1,module=MODULE,functions=rows,native_boundaries=evidence,borrowed_layout=layout,sources=sources(),pins={k:v for k,v in pins.items()if k!='manifest_sha256'},matched_count=2,indexed_bytes=677,full_native_bytes=677,outside_index_bytes=0,source_edit_completed=False,runtime_tested=False)
 (out/'proof.json').write_bytes(ENC(report));return json.loads(ENC(report)),n,index,m
def install(report,n,index,m,update):
 rows=report['functions'];spans=[(q['va'],q['va']+q['size'])for q in rows];vas={q['va']for q in rows};assert len(rows)==2
 def overlap(a,b):return any(a<hi and lo<b for lo,hi in spans)
 for va,q in index['ranges'].items():
  if int(va)not in vas:assert not any(overlap(r['start'],r['end'])for r in q['chunks'])
 for l in[m['pascal']]+m['pascal_layers']:
  if l.get('module')!=MODULE:assert not any(overlap(q['va'],q['va']+q['size'])for q in l['functions'])
 for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if q['va']in vas:assert 'decomp/experiments/fast-lens-137/proof.json'in q['proof_sources']
  else:assert not any(overlap(a,b)for a,b in q['ranges'])
 layer=copy.deepcopy(m['pascal']);layer.pop('skipped',None);layer.update(module=MODULE,origin='recovered_pascal',compiler_profile=base.carrier_compile.PROFILE,source_directory=UNIT,entry_point='LensProbe137.dpr',output_image='LensProbe137.dll',unit_directories=[DEPS],claim='Original Pascal methods; native RTTI proves a borrowed descendant view, native owning allocations remain explicit',sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())],functions=[dict(name=q['name'],map_symbol=q['map_symbol'],unit='GLLensFlare',va=q['va'],size=q['size'],indexed_bytes=q['size'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link(q))for q in rows])
 old=[q for q in m['pascal_layers']if q.get('module')==MODULE]
 if update:assert not old;m['pascal_layers'].append(layer);(D/'recovered/project.json').write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[layer]
def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();before=inputs()
 if not a.freeze:assert before==json.loads((EXP/'inputs-sha256.json').read_bytes())
 upstream=json.loads((D/'recovered'/UNIT/'upstream.json').read_bytes())
 for name,q in upstream['files'].items():assert sha((D/'recovered'/UNIT/name).read_bytes())==q['carrier_sha256']
 assert sha((EXP/'original-GLLensFlare.pas').read_bytes())==upstream['files']['GLLensFlare.pas']['original_sha256']
 report,n,index,m=produce();assert inputs()==before;install(report,n,index,m,a.freeze)
 if a.freeze:assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(before))
 else:assert report==json.loads((EXP/'proof.json').read_bytes())
 print(json.dumps(dict(passed=True,matched_count=2,indexed_bytes=677,runtime_tested=False)),flush=True)
if __name__=='__main__':main()
