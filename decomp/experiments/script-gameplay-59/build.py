"""Fresh actual-source compilation and unchanged complete byte/CFG link proof."""
import sys,json,copy,shutil,tempfile,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Script59 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sp=importlib.util.spec_from_file_location('_script59_services',D/'experiments/script-api-58/build.py');base=importlib.util.module_from_spec(sp);sp.loader.exec_module(base)
p=base.p;carrier_compile=base.carrier_compile;meta=base.meta;scalar=base.b.scalar
sys.path.insert(0,str(EXP));import bounds
from address_link import image_bytes,sha,relocation_types,decode
from rtl_catalog import canonical
UNIT='pascal-script-gameplay'
read=lambda name:json.loads((EXP/name).read_bytes())
HANDLERS=read('handlers.json');REGISTRATIONS=read('registrations.json');SPEC=read('bindings.json');IDENTITIES=read('registration-identities.json');TARGETS=read('targets.json')
RUNTIME={'SysUtils.IntToStr':0x40c758,'System.@LStrCat3':0x40570c,'System.@LStrArrayClr':0x405424}

def helper_symbol(h):return'NativeABI.'+('T'+h['name']+'.Invoke'if h.get('method')else h['name'])
def settings(m):
 cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory=UNIT,entry_point='ScriptGameplayProbe.dpr',output_image='ScriptGameplayProbe.dll');return cfg

def run():
 n,index,m,pins=p.inputs();cfg=settings(m);out=Path(tempfile.mkdtemp(prefix='c3-script59-'));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);mp=(out/UNIT/'build/ScriptGameplayProbe.map').read_text();entries=base.b.b.b.map_entries(mp,c);names={}
 for e in entries:names.setdefault(e['symbol'],e['address'])
 bindings={names[helper_symbol(h)]:h['va']for h in SPEC['helpers']if helper_symbol(h)in names}
 catalog=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in catalog['matches']+catalog['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 bindings.update({names[k]:v for k,v in RUNTIME.items()if k in names})
 for factory in IDENTITIES['factories']:bindings[names['ScriptBridge.NativeFactory%X'%factory]]=factory
 for symbol,va in TARGETS.items():bindings[names[symbol]]=va
 cells=[]
 for i,slot in enumerate(SPEC['slots']):
  for unit in sorted({q['unit']for q in HANDLERS}):
   label=unit+'.'+slot['name']
   if label not in names:continue
   at=names[label];marker=(0x53590000+i).to_bytes(4,'little');assert image_bytes(c,at,4)==marker;bindings[at]=slot['va'];cells.append(dict(symbol=label,compiled_va=at,native_va=slot['va'],hex=marker.hex(),role='opaque retained native class-reference slot; source identity only'))
 for reg in REGISTRATIONS:
  for op in reg['operations']:
   if op['kind']not in['function','variable']:continue
   if op['kind']=='function'and op['mode']=='recovered_entry':continue
   target=op['target'];letter='C'if op['kind']=='function'else'V';pool=IDENTITIES['callbacks'if letter=='C'else'variables'];tag=0x535b0000 if letter=='C'else 0x535c0000;label=reg['unit']+'.%s%08X'%(letter,target);at=names[label];marker=(tag+pool[str(target)]).to_bytes(4,'little')
   assert image_bytes(c,at,4)==marker;bindings[at]=target
   if not any(z['compiled_va']==at for z in cells):cells.append(dict(symbol=label,compiled_va=at,native_va=target,hex=marker.hex(),role='retained callback entry'if letter=='C'else'opaque original variable address; native factory/owner retained'))
 cell_by={q['compiled_va']:q for q in cells};symbols={}
 for unit in sorted({q['unit']for q in HANDLERS+REGISTRATIONS}):symbols.update(base.b.b.b.code_symbols(mp,c,unit))
 rows=[]
 for h in HANDLERS:
  va=h['va'];sym=h['map_symbol'];at=names[sym];chunks=index['ranges'][str(va)]['chunks'];assert chunks==[dict(start=va,end=va+h['size'])]
  cleanup=4*(len(h['params'])+(h['result']=='AnsiString'));code,g=bounds.bounded(c,at,symbols[at]['upper_bound'],cleanup);raw,ng=bounds.bounded(n,va,va+h['size'],cleanup);assert len(raw)==h['size']
  patches=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));rows.append(dict(symbol=sym,va=va,compiled_va=at,size=len(code),indexed_bytes=h['size'],outside_index_bytes=0,code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,patches=patches,status='MATCH',kind='handler'))
 for reg in REGISTRATIONS:
  va=reg['va'];sym=reg['unit']+'.'+reg['name'];at=names[sym]
  if va==0x67e420:
   code,g=scalar.bounded(c,at,min(at+8192,symbols[at]['upper_bound']),names['System.@HandleFinally'],1);raw,ng=scalar.bounded(n,va,va+8192,0x404d1c,1)
  else:code,g=bounds.bounded(c,at,symbols[at]['upper_bound'],0,registration=True);raw,ng=bounds.bounded(n,va,va+reg['size'],0,registration=True)
  assert len(raw)==reg['full_size'];patches=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));rows.append(dict(symbol=sym,va=va,compiled_va=at,size=len(code),indexed_bytes=reg['size'],outside_index_bytes=len(raw)-reg['size'],code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,patches=patches,status='MATCH',kind='registration'))
 for row in rows:
  for patch in row['patches']:
   key=patch.get('compiled_target')
   # Only absolute source identity operands can name a source data dependency.
   if key in cell_by and not patch.get('relative'):
    cell=cell_by[key];patch['dependency']=dict(va=key,size=4,sha256=sha(bytes.fromhex(cell['hex'])))
 boundary=[]
 for h in SPEC['helpers']:
  label=helper_symbol(h)
  if label not in names:continue
  sec=n.get_section_by_rva(h['va']-n.OPTIONAL_HEADER.ImageBase);assert sec and sec.Characteristics&0x20000000
  boundary.append(dict(symbol=label,compiled_va=names[label],native_va=h['va'],return_shape=h['result'],arguments=h['args'],calling_convention=h.get('cc','register'),borrowed_method=bool(h.get('method')),native_prefix_sha256=sha(image_bytes(n,h['va'],16)),installed=False,source_credit=0))
 print('script59',len(rows),'full',sum(q['size']for q in rows),'indexed',sum(q['indexed_bytes']for q in rows),flush=True)
 return dict(functions=rows,native_boundaries=boundary,identity_cells=cells,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},MAP_publics=entries),c,n,index,names,bindings,out,cfg

if __name__=='__main__':
 result,*_=run();(ROOT/'.local/proof59-draft.json').write_bytes((json.dumps(result,indent=2,default=vars)+'\n').encode())
