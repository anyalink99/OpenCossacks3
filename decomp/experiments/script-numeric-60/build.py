"""Fresh production Pascal/MAP/native ownership/CFG/relocation proof."""
import sys,json,copy,shutil,tempfile,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Numeric60 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sp=importlib.util.spec_from_file_location('_numeric60_services',D/'experiments/script-gameplay-59/build.py');base=importlib.util.module_from_spec(sp);sp.loader.exec_module(base)
p=base.p;carrier_compile=base.carrier_compile;bounds=base.bounds;meta=base.meta
from address_link import image_bytes,sha,decode
from rtl_catalog import canonical
UNIT='pascal-script-numeric'
read=lambda name:json.loads((EXP/name).read_bytes())
API=read('api.json');SPEC=read('bindings.json');KERNELS=read('kernels.json')
for q in API:
 text=(D/'recovered'/UNIT/(q['unit']+'.pas')).read_text();start=text.index('function '+q['name']+'(',text.index('implementation'));stop=text.index('\nend;',start)+len('\nend;');q['source']=text[start:stop]+'\n'
MATH={'Normalize':0x4a3308,'RotateY':0x4a3c30,'Scale':0x4a368c,'Add':0x4a2338,'Subtract':0x4a2504,'Lerp':0x4a2c00}
def helper_symbol(h):return 'NumericNative.'+('T'+h['name']+'.Invoke'if h.get('method')else h['name'])
def settings(m):
 cfg=base.settings(m);cfg.update(source_directory=UNIT,entry_point='NumericProbe.dpr',output_image='NumericProbe.dll');return cfg
def run():
 n,index,m,pins=p.inputs();cfg=settings(m);out=Path(tempfile.mkdtemp(prefix='c3-numeric60-'));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);mp=(out/UNIT/'build/NumericProbe.map').read_text();entries=base.base.b.b.b.map_entries(mp,c);names={}
 for e in entries:names.setdefault(e['symbol'],e['address'])
 bindings={names[helper_symbol(h)]:h['va']for h in SPEC['helpers']if helper_symbol(h)in names}
 bindings.update({names['GroupGeometry.'+name]:va for name,va in MATH.items()if 'GroupGeometry.'+name in names})
 catalog=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in catalog['matches']+catalog['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 symbols={}
 for unit in ['NumericAPI','GroupGeometry']:symbols.update(base.base.b.b.b.code_symbols(mp,c,unit))
 rows=[]
 for h in API+KERNELS:
  va=h['va'];sym=h['map_symbol'];at=names[sym];chunks=index['ranges'][str(va)]['chunks'];assert chunks==[dict(start=va,end=va+h['size'])]
  cleanup=0 if h in KERNELS else 4*(len(h['params'])+(h['result']=='AnsiString'))
  code,g=bounds.bounded(c,at,symbols[at]['upper_bound'],cleanup);raw,ng=bounds.bounded(n,va,va+h['size'],cleanup);assert len(raw)==h['size']
  patches=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
  rows.append(dict(symbol=sym,va=va,compiled_va=at,size=len(code),indexed_bytes=h['size'],outside_index_bytes=0,code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,patches=patches,status='MATCH',kind='kernel'if h in KERNELS else'API'))
 boundary=[]
 for symbol,va in sorted([(helper_symbol(h),h['va'])for h in SPEC['helpers']]+[('GroupGeometry.'+name,va)for name,va in MATH.items()]):
  if symbol not in names:continue
  sec=n.get_section_by_rva(va-n.OPTIONAL_HEADER.ImageBase);assert sec and sec.Characteristics&0x20000000
  boundary.append(dict(symbol=symbol,compiled_va=names[symbol],native_va=va,native_prefix_sha256=sha(image_bytes(n,va,16)),carrier_body_installed=False,carrier_body_source_credit=0,production_target='recovered group kernel'if va in{q['va']for q in KERNELS}else'retained native service'))
 print('numeric60',len(rows),'indexed/full',sum(q['size']for q in rows),flush=True)
 return dict(functions=rows,native_boundaries=boundary,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},MAP_publics=entries),c,n,index,names,bindings,out,cfg
if __name__=='__main__':
 r,*_=run();(ROOT/'.local/numeric60-draft.json').write_text(json.dumps(r,indent=2,default=vars)+'\n')
