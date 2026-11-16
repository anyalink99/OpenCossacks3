from pathlib import Path
import json,importlib.util,shutil,tempfile,sys,re
if sys.flags.optimize: raise RuntimeError('Assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sp=importlib.util.spec_from_file_location('_rtl128',D/'experiments/fast-rtl-128/build.py');old=importlib.util.module_from_spec(sp);sp.loader.exec_module(old);base=old.base
from address_link import image_bytes,sha,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-terra-rtl-20261116';MODULE='terra-rtl-20261116';ENC=old.ENC
proof=old.proof
ROWS=[('Utf8Encode',0x407940,171),('Utf8Decode',0x4079ec,163),('AnsiToUtf8',0x407a90,79)]
EXTRA={'System.@WStrToPWChar':0x405d74,'System.@LStrToPChar':0x4058c0,'System.@WStrSetLength':0x4060ec,'System.@WStrAsg':0x405b84,'System.@WStrFromLStr':0x405cf8}
def run():
 n,index,m,pins=base.p.inputs();cfg=old.old.settings(m);cfg.update(source_directory=UNIT,entry_point='probe.dpr',output_image='probe.dll');out=Path(tempfile.mkdtemp(prefix='terra-rtl-proof-'));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','*.dcu','*.drc'))
 c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/probe.map').read_text();names={q['symbol']:q['address'] for q in base.b.b.b.map_entries(text,c)};symbols=code_symbols(text,c,'NativeUtf',allow_methods=True)
 catalog=json.loads((D/'reference/library_matches.json').read_bytes());bindings={}; boundaries=[]
 for q in catalog['matches']+catalog['identities']:
  if q['symbol'] in names:
   bindings[names[q['symbol']]]=int(q['address'],16);boundaries.append(dict(symbol=q['symbol'],native_va=int(q['address'],16),kind='pinned_RTL_catalog'))
 idr_path=ROOT/'derived/cossacks_idr.map'; idr=idr_path.read_text(encoding='latin1').lower()
 source=(D/'reference/delphi7/Source/Rtl/Sys/System.pas').read_text(encoding='latin1'); start=source.index('function Utf8Encode(const WS: WideString): UTF8String;',source.index('implementation')); end=source.index('{$IFDEF LINUX}',start); assert source[start:end] in (D/'recovered'/UNIT/'NativeUtf.pas').read_text(encoding='latin1')
 for sym,va in EXTRA.items():
  assert re.search(re.escape(sym.lower())+'_'+format(va,'08x')+r'\b',idr)
  bindings[names[sym]]=va;boundaries.append(dict(symbol=sym,native_va=va,kind='independent_IDR_name'))
 for name,va,size in ROWS:bindings[names['NativeUtf.'+name]]=va
 rows=[]
 for name,va,size in ROWS:
  sym='NativeUtf.'+name;at=names[sym];assert re.search('system\\.'+name.lower()+'_'+format(va,'08x')+r'\b',idr)
  code,cg=old.old.prior.managed.bounded(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally']);raw,ng=old.old.prior.managed.bounded(n,va,max(x['end'] for x in index['ranges'][str(va)]['chunks']),0x404d1c);assert len(code)==len(raw)==size
  chunks=index['ranges'][str(va)]['chunks'];indexed=sum(max(0,min(va+size,x['end'])-max(va,x['start'])) for x in chunks)
  patches=base.p.prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,))
  row=dict(name=name,symbol=sym,map_symbol=sym,va=va,compiled_va=at,size=size,indexed_bytes=indexed,outside_index_bytes=size-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']],native_chunks=[dict(start=va,end=va+size)])
  assert replay_link(code,at,c,va,proof(row))==raw;rows.append(row)
 return json.loads(ENC(dict(schema=1,module=MODULE,functions=rows,pins={k:v for k,v in pins.items() if k!='manifest_sha256'},native_boundaries=boundaries,idr_sha256=sha(idr_path.read_bytes()),original_source_sha256=sha((D/'reference/delphi7/Source/Rtl/Sys/System.pas').read_bytes())))),n
