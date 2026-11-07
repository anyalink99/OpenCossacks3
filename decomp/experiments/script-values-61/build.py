"""Fresh production Pascal, independent native index and complete CFG/SEH proof."""
import sys,json,copy,shutil,tempfile,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Values61 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
def module(name,path):
 sp=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
base=module('_values61_native',D/'experiments/script-api-58/build.py')
bounds=module('_values61_bounds',D/'experiments/script-gameplay-59/bounds.py')
p=base.p;carrier_compile=base.carrier_compile;scalar=base.b.scalar;meta=base.meta
from address_link import image_bytes,sha,decode
from rtl_catalog import canonical
UNIT='pascal-script-values'
read=lambda name:json.loads((EXP/name).read_bytes())
API=read('api.json');SPEC=read('bindings.json')
WIDTHS={'Pointer':4,'Integer':4,'Cardinal':4,'Single':4,'Double':8,'Boolean':1,'Byte':1,'Word':2,'SmallInt':2,'AnsiString':4}
RUNTIME={'System.@LStrAddRef':0x4058b0,'System.@LStrLAsg':0x405498,'System.@LStrArrayClr':0x405424,'System.@HandleFinally':0x404d1c}
def helper_symbol(h):return 'ValueNative.'+('T'+h['name']+'.Invoke'if h.get('method')else h['name'])
def settings(m):
 cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory=UNIT,entry_point='ValuesProbe.dpr',output_image='ValuesProbe.dll');return cfg
def bounded(pe,at,upper,h,handle_finally):
 if h.get('seh_frames'):return scalar.bounded(pe,at,upper,handle_finally,h['seh_frames'])
 return bounds.bounded(pe,at,upper,h.get('stack_cleanup',4*(len(h['params'])+(h['result']=='AnsiString'))))
def run():
 n,index,m,pins=p.inputs();cfg=settings(m);out=Path(tempfile.mkdtemp(prefix='c3-values61-'));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);mp=(out/UNIT/'build/ValuesProbe.map').read_text();entries=base.b.b.b.map_entries(mp,c);names={}
 for e in entries:names.setdefault(e['symbol'],e['address'])
 bindings={names[helper_symbol(h)]:h['va']for h in SPEC['helpers']if helper_symbol(h)in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 bindings.update({names[k]:v for k,v in RUNTIME.items()if k in names})
 for h in API:bindings[names[h['map_symbol']]]=h['va']
 cells=[];units=sorted({h['unit']for h in API})
 for i,z in enumerate(SPEC['slots']):
  typ=z.get('type','Pointer');width=WIDTHS[typ];marker=(0x53590000+i).to_bytes(4,'little')if typ=='Pointer'else bytes(width)if typ in['Single','Double','Boolean']else(0x53).to_bytes(width,'little')
  for unit in units:
   label=unit+'.'+z['name']
   if label not in names:continue
   at=names[label];assert image_bytes(c,at,width)==marker;bindings[at]=z['va'];cells.append(dict(symbol=label,compiled_va=at,native_va=z['va'],size=width,type=typ,hex=marker.hex(),role='Uninstalled source identity for retained native data; no allocation or source credit'))
 symbols={}
 for unit in units:symbols.update(base.b.b.b.code_symbols(mp,c,unit))
 rows=[]
 for h in API:
  va=h['va'];sym=h['map_symbol'];at=names[sym];indexed=h['size'];full=h.get('full_size',indexed);chunks=index['ranges'][str(va)]['chunks'];assert chunks==[dict(start=va,end=va+indexed)]
  raw,ng=bounded(n,va,va+full,h,0x404d1c);code,g=bounded(c,at,symbols[at]['upper_bound'],h,names.get('System.@HandleFinally',0));assert len(raw)==full
  patches=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
  for patch in patches:
   cell=next((z for z in cells if z['compiled_va']==patch.get('compiled_target')),None)
   if cell is not None and not patch.get('relative'):patch['dependency']=dict(va=cell['compiled_va'],size=cell['size'],sha256=sha(bytes.fromhex(cell['hex'])))
  rows.append(dict(symbol=sym,va=va,compiled_va=at,size=len(code),indexed_bytes=indexed,outside_index_bytes=full-indexed,code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,patches=patches,status='MATCH',kind=h.get('kind','script-API')))
 boundary=[];installed={h['va']for h in API};current_main={f['va']for layer in[m['pascal']]+m.get('pascal_layers',[])for f in layer.get('functions',[])};preexisting=set(read('scope.json')['existing_main_targets_at_acceptance']);assert preexisting<=current_main
 # This report is frozen stage evidence. Later unrelated recoveries must not
 # change its historical target classification; current overlap is checked live.
 main_entries=preexisting|installed
 for h in SPEC['helpers']:
  symbol=helper_symbol(h)
  if symbol not in names:continue
  va=h['va'];sec=n.get_section_by_rva(va-n.OPTIONAL_HEADER.ImageBase);assert sec and sec.Characteristics&0x20000000
  boundary.append(dict(symbol=symbol,compiled_va=names[symbol],native_va=va,result=h['result'],arguments=h['args'],calling_convention=h.get('cc','register'),borrowed_method=bool(h.get('method')),native_prefix_sha256=sha(image_bytes(n,va,16)),carrier_body_installed=False,carrier_body_source_credit=0,target_in_this_increment=va in installed,target_main_layer_present=va in main_entries))
 print('values61',len(rows),'indexed',sum(q['indexed_bytes']for q in rows),'full',sum(q['size']for q in rows),flush=True)
 return dict(functions=rows,native_boundaries=boundary,identity_cells=cells,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},MAP_publics=entries),c,n,index,names,bindings,out,cfg
if __name__=='__main__':
 result,*_=run();(ROOT/'.local/values61-draft.json').write_text(json.dumps(result,indent=2,default=vars)+'\n')
