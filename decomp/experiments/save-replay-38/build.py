import struct,copy,json,shutil,sys,tempfile,capstone
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from carrier_compile import compile_pascal,PROFILE as COMPILER_PROFILE
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
sys.path.insert(0,str(EXP))
UNIT='pascal-save-closure'
def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in cfg.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 cfg.update(compiler_profile=COMPILER_PROFILE,source_directory='src',entry_point='SaveClosureProbe.dpr',output_image='SaveClosureProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-save-tail-'));(out/'src').mkdir()
 import re
 available={}
 for f in (D/'recovered').glob('*/'+'*.pas'):available.setdefault(f.stem.lower(),[]).append(f)
 chosen={};pending=list((D/'recovered'/UNIT).glob('*.pas'))
 while pending:
  f=pending.pop();key=f.stem.lower()
  if key in chosen:continue
  chosen[key]=f
  for use in re.findall(r'\buses\s+([^;]+);',f.read_text(encoding='utf-8'),re.I):
   for unit in use.replace('\n',' ').split(','):
    key=unit.strip().lower()
    if key in available:
     choices=available[key];assert len(choices)==1 or len({x.read_bytes()for x in choices})==1,choices
     pending.append(choices[0])
 for f in list(chosen.values())+list((D/'recovered'/UNIT).glob('*.dpr')):shutil.copy2(f,out/'src'/f.name)
 (ROOT/'.local/dependencies38.json').write_text(json.dumps([str(f.relative_to(D/'recovered'))for f in chosen.values()],indent=2))
 try:c=compile_pascal(out,cfg)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/SaveClosureProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs={}
 for stage in ['37']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update(json.loads((EXP/'native-bindings.json').read_bytes()));bs.update(targets);bindings={names[k]:v for k,v in bs.items()if k in names};cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 # Reuse complete MAP span ABI matching to identify the Integer overload.
 sys.path.insert(0,str(D/'experiments/save-replay-01'));from runtime_identity import normalized
 integer_overloads=[]
 for e in entries:
  if e['segment']!=1 or e['symbol']!='SysUtils.IntToStr':continue
  at=e['address'];upper=min(x['address']for x in entries if x['segment']==1 and x['address']>at)
  try:
   code,_=bounded_body(c,at,upper,profile='recovery');original,_=bounded_body(n,0x40c758,0x40c778,profile='recovery')
   if len(code)==len(original)==29 and normalized(c,code,at)==normalized(n,original,0x40c758):integer_overloads.append(at)
  except ValueError:continue
 assert len(set(integer_overloads))==1
 at=integer_overloads[0];names['SysUtils.IntToStr.Integer']=at;bs['SysUtils.IntToStr.Integer']=0x40c758;bindings[at]=0x40c758
 getter=names['C3PlayerGraph.PlayerSideAddress'];raw=p.image_bytes(c,getter,6);assert raw[0]==0xa1 and raw[5]==0xc3
 slot=struct.unpack_from('<I',raw,1)[0];assert struct.unpack('<I',p.image_bytes(c,slot,4))[0]==names['C3PlayerGraphGlobals.PlayerSide']
 from address_link import relocation_types
 assert relocation_types(c)[getter+1]==relocation_types(c)[slot]==3
 names['C3PlayerGraph.Import_PlayerSide']=slot;bs['C3PlayerGraph.Import_PlayerSide']=0x8fcc08;bindings[slot]=0x8fcc08

 from address_link import relocation_types
 glob=names['C3ClosureGlobals.EmptyPattern'];rel=relocation_types(c)
 slots=[at for at,kind in rel.items()if kind==3 and struct.unpack('<I',p.image_bytes(c,at,4))[0]==glob and not(c.get_section_by_rva(at-c.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000)]
 assert len(slots)==1
 names['C3ClosureGlobals.Import_EmptyPattern']=slots[0];bs['C3ClosureGlobals.Import_EmptyPattern']=0x8fbd00;bindings[slots[0]]=0x8fbd00
 metadata=[]
 sec=c.sections[0];data=sec.get_data();base=c.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
 marker=b'\x0a\x06String';off=data.find(marker);assert off>=4 and data.find(marker,off+1)==-1
 slot=base+off-4;assert struct.unpack('<I',p.image_bytes(c,slot,4))[0]==slot+4
 bindings[slot]=0x401118;names['System.Import_AnsiString_Closure']=slot;bs['System.Import_AnsiString_Closure']=0x401118
 import d7_case_link
 sys.path.insert(0,str(D/'experiments/save-replay-13'))
 import scalar_result_bounds
 sys.path.insert(0,str(D/'experiments/save-replay-19'))
 import importlib.util
 spec=importlib.util.spec_from_file_location('_save_tail_except37',EXP/'empty_except.py');empty=importlib.util.module_from_spec(spec);spec.loader.exec_module(empty)
 sys.path.insert(0,str(D/'experiments/save-replay-01'))
 from runtime_identity import verify as verify_runtime
 cr_all,nr_all,runtime_evidence=verify_runtime(c,n,entries)
 cr={k:cr_all[k]for k in ['any_except','done_except']};nr={k:nr_all[k]for k in cr}
 for k in cr:bindings[cr[k]]=nr[k]
 syms={}
 for unit in {name.split('.')[0]for name in targets}:syms.update(code_symbols(text,c,unit,allow_methods=True))
 rows=[]
 for sym,va in targets.items():
  if sym not in names:rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   if va==0x78e4c0:
    import managed_constructor_bounds as ctor38
    code,g=ctor38.bounded(c,at,row['map_upper_bound'],names['System.@HandleFinally'],1,(names['System.@ClassCreate'],names['System.@AfterConstruction']));raw,ng=ctor38.bounded(n,va,row['native_upper_bound'],0x404d1c,1,(0x4048ec,0x404944))
   elif va==0x790d10:
    code,g,_,_=d7_case_link.bounded(c,at,row['map_upper_bound']);raw,ng,_,_=d7_case_link.bounded(n,va,row['native_upper_bound']);patches,g,ng=d7_case_link.prove(code,at,c,raw,va,n,bindings);row.update(size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,patches=patches,status='proved',cfg_profile=d7_case_link.PROFILE);rows.append(row);print('%08X'%va,sym,len(code),len(raw),row['status'],flush=True);continue
   if va in [0x5b4368,0x7b03fc]:
    code,g=empty.discover(c,at,row['map_upper_bound'],cr);raw,ng=empty.discover(n,va,row['native_upper_bound'],nr);patches,g,ng=empty.prove(code,at,c,raw,va,n,bindings,cr,nr);row.update(size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,patches=patches,status='proved',cfg_profile=empty.PROFILE,compiled_runtimes=cr,native_runtimes=nr)
    rows.append(row);print('%08X'%va,sym,len(code),len(raw),row['status'],flush=True);continue
   if va==0x78e4c0:pass
   elif va in [0x78f2f0,0x8658dc,0x895d70,0x898178]:
    code,g=scalar_result_bounds.bounded(c,at,row['map_upper_bound'],names['System.@HandleFinally'],1);raw,ng=scalar_result_bounds.bounded(n,va,row['native_upper_bound'],0x404d1c,1)
   else:
    code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));raw,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng);row['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as e:
   dump=out/(sym.replace('.','_')+'.asm');dump.write_text('\n'.join('%08X %s %s'%(i.address,i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(bytes(c.get_data(at-c.OPTIONAL_HEADER.ImageBase,syms[at]['upper_bound']-at)),at)))
   row['status']=str(e)

  rows.append(row);print('%08X'%va,sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert len(rows)==13 and all(x['status']=='proved'for x in rows),[(x['map_symbol'],x['status'])for x in rows]
 assert sum(x['native_size']for x in rows)==3491
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'typeinfo_bindings':metadata,'hard_full_native_byte_limit':10000},c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,cfg,entries=run();(ROOT/'.local/preview38-production.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars),newline='\n')
