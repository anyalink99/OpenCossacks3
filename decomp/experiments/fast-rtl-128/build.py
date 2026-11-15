"""Fresh exact Pascal implementation of native TObject.GetInterface; no stub credit."""
from pathlib import Path
import json,importlib.util,shutil,tempfile,sys
if sys.flags.optimize:raise RuntimeError('Enabled assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sp=importlib.util.spec_from_file_location('_rtl128_tnt',D/'experiments/fast-tnt-118/build.py');old=importlib.util.module_from_spec(sp);sp.loader.exec_module(old);base=old.base
from address_link import image_bytes,sha,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-fast-rtl-128';MODULE='fast-rtl-128';ENC=old.ENC
def proof(q):return old.proof(q)
def run():
 n,index,m,pins=base.p.inputs();cfg=old.settings(m);cfg.update(source_directory=UNIT,entry_point='RuntimeProbe128.dpr',output_image='RuntimeProbe128.dll');out=Path(tempfile.mkdtemp(prefix='c3-rtl128-'));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','*.dcu','*.drc'))
 c=base.carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/RuntimeProbe128.map').read_text();entries=base.b.b.b.map_entries(text,c);names={q['symbol']:q['address']for q in entries};symbols=code_symbols(text,c,'NativeInterfaces128',allow_methods=True)
 native={'System.TObject.GetInterfaceEntry':0x4046c8,'System.@IntfCopy':0x407634,'System.@IntfClear':0x40761c,'System.@HandleFinally':0x404d1c};catalog=json.loads((D/'reference/library_matches.json').read_bytes());stock={(q['symbol'],int(q['address'],16))for q in catalog['matches']+catalog['identities']};boundaries=[];bindings={}
 for symbol,va in native.items():
  assert(symbol,va)in stock;bindings[names[symbol]]=va;boundaries.append(dict(symbol=symbol,native_va=va,kind='existing_pinned_RTL_catalog',source_credit=0))
 # Source ABI covers the complete field/virtual/static getter dispatch. Dynamic
 # JMP destinations are runtime-owned; no helper code is installed or credited.
 at=names['System.InvokeImplGetter'];va=0x4045f8;code=image_bytes(c,at,44);raw=image_bytes(n,va,44)
 assert index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+44)]
 assert code[:40]==raw[:40]==bytes.fromhex('87d181f9000000ff731181f9000000fe72070fbfc90308ff21ffe181e1ffffff0001c189d08b11e9')
 assert at+44+int.from_bytes(code[40:44],'little',signed=True)==names['System.@IntfCopy']
 assert va+44+int.from_bytes(raw[40:44],'little',signed=True)==0x407634
 source=(EXP/'original-runtime-source.txt').read_text(encoding='latin1');assert 'function InvokeImplGetter(Self: TObject; ImplGetter: Cardinal): IInterface;'in source
 for line in ['XCHG    EDX,ECX','JMP     dword ptr [ECX]','JMP     ECX','JMP     _IntfCopy']:assert line in source
 bindings[names['NativeInterfaces128.InvokeImplGetter']]=va
 boundaries.append(dict(symbol='NativeInterfaces128.InvokeImplGetter',native_symbol='System.InvokeImplGetter',compiled_runtime_va=at,native_va=va,size=44,compiled_hex=code.hex(),native_hex=raw.hex(),native_sha256=sha(raw),kind='complete_runtime_bytes_and_original_three_path_ABI',dynamic_dispatch='Source getter field/virtual/static cases; EAX Self, EDX ImplGetter, ECX hidden managed output',carrier_installed=False,source_credit=0))
 symbol='NativeInterfaces128.RecoveredGetInterface';at=names[symbol];va=0x404628
 code,cg=old.prior.managed.bounded(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally']);raw,ng=old.prior.managed.bounded(n,va,0x4046c8,0x404d1c)
 assert len(code)==len(raw)==158
 patches=base.p.prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,));chunks=index['ranges'][str(va)]['chunks'];indexed=sum(max(0,min(va+len(raw),x['end'])-max(va,x['start']))for x in chunks);assert indexed==142
 row=dict(name='RecoveredGetInterface',symbol=symbol,map_symbol=symbol,va=va,compiled_va=at,size=158,indexed_bytes=indexed,outside_index_bytes=16,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[names['System.@HandleFinally']],native_chunks=[dict(start=va,end=va+158)])
 assert replay_link(code,at,c,va,proof(row))==raw
 actual=(D/'recovered'/UNIT/'NativeInterfaces128.pas').read_text();assert 'InterfaceSlot: PInterfaceEntry absolute InterfaceEntry;'in actual and 'InterfaceSlot := AObject.GetInterfaceEntry(IID);'in actual
 report=json.loads(ENC(dict(schema=1,module=MODULE,functions=[row],pins={k:v for k,v in pins.items()if k!='manifest_sha256'},native_boundaries=boundaries)))
 archive=ROOT/'.local/fast-rtl-128';archive.mkdir(exist_ok=True);(archive/'last.json').write_bytes(ENC(dict(archive=str(out),report=report)));return report,n
