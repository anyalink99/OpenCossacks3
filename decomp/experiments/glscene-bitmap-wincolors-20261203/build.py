"""Source revision build: InitWinColors 0x8919C4 with the colour vectors declared as GLScene's writable typed constants.

Same compiler route as glscene-bitmap-44 (carrier_compile profile, ghidra_rpc_pilot prove_body, library catalog
bindings, the 25 linker indirection cells bound by the native A1 loads). Only C3ColorSlots changed: the 25 vectors are
`{$J+}` typed constants `(0,0,0,1)` as in GLScene GLTexture.pas instead of uninitialised variables.
"""
import sys,json,copy,shutil,tempfile,struct,re
if sys.flags.optimize:raise RuntimeError('WinColors revision requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];sys.path[:0]=[str(D/'toolchain/c3'),str(D/'experiments/save-replay-38'),str(D/'experiments/save-replay-13')]
import ghidra_rpc_pilot as p,carrier_compile,capstone
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
UNIT='pascal-bitmap-wincolors';ENTRY='WinColorsProbe.dpr';IMAGE='WinColorsProbe.dll';MODULE='glscene-bitmap-wincolors-20261203'
REVISES='glscene-bitmap-44';TARGET=('C3WinColors.InitWinColors',0x8919c4)

def compile_layer():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='src',entry_point=ENTRY,output_image=IMAGE);out=Path(tempfile.mkdtemp(prefix='c3-wincolors-'));shutil.copytree(D/'recovered'/UNIT,out/'src');c=carrier_compile.compile_carrier(out,cfg)
 return n,index,m,pins,cfg,out,c

def run():
 n,index,m,pins,cfg,out,c=compile_layer()
 text=(out/'src/build/WinColorsProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3WinColors',allow_methods=True)
 bs=json.loads((EXP/'bindings.json').read_bytes());sym,va=TARGET;assert bs[sym]==va
 bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 declared=re.findall(r'(clr\w+):=ConvertWinColor',(D/'recovered'/UNIT/'C3WinColors.pas').read_text())
 nat=list(p.decode(p.image_bytes(n,va,811),va));src_at=names[sym];src,_=bounded_body(c,src_at,syms[src_at]['upper_bound'],profile='recovery');ci=list(p.decode(src,src_at))
 loads=lambda seq:[struct.unpack('<I',bytes(i.bytes)[1:])[0]for i in seq if len(i.bytes)==5 and i.bytes[0]==0xa1]
 native_slots=loads(nat);compiled_slots=loads(ci);assert len(declared)==len(native_slots)==len(compiled_slots)==25
 for label,cs,ns in zip(declared,compiled_slots,native_slots):
  key='C3WinColors.Import_'+label;names[key]=cs;assert bs[key]==ns;bindings[cs]=bs[key]
 at=names[sym];upper=min(int(k)for k in index['ranges']if int(k)>va)
 code,g=bounded_body(c,at,syms[at]['upper_bound'],profile='recovery');raw,ng=bounded_body(n,va,upper,profile='recovery')
 q=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,revises=REVISES)
 try:q['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[]);q['status']='MATCH'
 except ValueError as e:q['status']=str(e)
 print(sym,len(code),len(raw),q['status'],flush=True)
 return {'functions':[q],'binding_names':bs,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'}},c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
