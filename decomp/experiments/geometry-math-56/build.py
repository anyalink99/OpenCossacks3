"""Complete Pascal/MAP/CFG proof; native boundary models earn no credit."""
import sys,json,copy,shutil,tempfile,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Vectors56 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sp=importlib.util.spec_from_file_location('_vectors56_base55',D/'experiments/model-assets-55/build.py');b=importlib.util.module_from_spec(sp);sp.loader.exec_module(b)
p=b.p;carrier_compile=b.carrier_compile;meta=b.meta;bound=b.bound
from address_link import image_bytes,sha,relocation_types
from rtl_catalog import canonical
UNIT='pascal-vector-lists';DIRS=['pascal-mesh-geometry',UNIT]
TARGETS=json.loads((EXP/'targets.json').read_bytes())
def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory=UNIT,entry_point='VectorProbe.dpr',output_image='VectorProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-vectors56-'))
 for directory in DIRS:shutil.copytree(D/'recovered'/directory,out/directory,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/VectorProbe.map').read_text();entries=b.b.b.map_entries(text,c);names={}
 for q in entries:names.setdefault(q['symbol'],q['address'])
 bs=json.loads((EXP/'bindings.json').read_bytes());bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 bindings.update({names[k]:v for k,v in bs.items()if k in names})
 md=json.loads((D/'reference/delphi_metadata.json').read_bytes());boundary=[]
 for source,native in json.loads((EXP/'classes.json').read_bytes()).items():
  cv,=meta.vmts(c,source);nv,=meta.vmts(n,native);bindings[cv-76]=nv-76;names[source+'.ClassRef']=cv-76
  cl=next(q for q in md['classes']if q['name']==native)
  assert int.from_bytes(image_bytes(c,cv-40,4),'little')==cl['size']==int.from_bytes(image_bytes(n,nv-40,4),'little')
  for q in cl['virtual_methods']:
   at=int.from_bytes(image_bytes(c,cv+q['offset'],4),'little');na=q['address']
   if at==names['System.@AbstractError']:continue
   if not any(e['address']==at and e['symbol'].startswith('C3VectorLists.'+source+'.')for e in entries):continue
   assert at not in bindings or bindings[at]==na,(source,q,hex(at),hex(bindings[at]))
   bindings[at]=na;boundary.append(dict(source=source,slot=q['offset'],compiled_va=at,native_va=na))
 cv,=meta.vmts(c,'TPersistentObject');nv,=meta.vmts(n,'TPersistentObject')
 for off in [-4]+list(range(0,64,4)):
  bindings[int.from_bytes(image_bytes(c,cv+off,4),'little')]=int.from_bytes(image_bytes(n,nv+off,4),'little')
 constants=[]
 for label,slot,width in json.loads((EXP/'constants.json').read_bytes()):
  ptr=names[label];pointee=int.from_bytes(image_bytes(n,slot,4),'little')
  assert image_bytes(c,ptr,width)==image_bytes(n,pointee,width)==bytes(width)
  hits=[a for a,k in relocation_types(c).items()if k==3 and int.from_bytes(image_bytes(c,a,4),'little')==ptr and not c.get_section_by_rva(a-c.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000]
  a,=hits;assert relocation_types(n).get(slot)==3
  bindings[a]=slot;constants.append(dict(name=label,compiled_va=a,native_va=slot,compiled_pointee=ptr,native_pointee=pointee,width=width,initial_hex=bytes(width).hex()))
 bindings.update({names[k]:v for k,v in TARGETS.items()})
 syms=b.b.b.code_symbols(text,c,'C3VectorLists',allow_methods=True);starts=sorted(set(int(x)for x in index['ranges'])|set(TARGETS.values()));rows=[]
 for sym,va in TARGETS.items():
  at=names[sym];code,g=bound(c,at,syms[at]['upper_bound'],names,sym);raw,ng=bound(n,va,min(x for x in starts if x>va),names,sym,True)
  row=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
  try:row['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='MATCH'
  except ValueError as error:row['status']=str(error)
  rows.append(row)
  if row['status']!='MATCH':print(sym,len(code),len(raw),row['status'],flush=True)
 print('vectors56',sum(q['status']=='MATCH'for q in rows),'full',sum(q['size']for q in rows if q['status']=='MATCH'),flush=True)
 return dict(functions=rows,binding_names=bs,constant_evidence=constants,virtual_boundaries=boundary,pins={k:v for k,v in pins.items()if k!='manifest_sha256'}),c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
