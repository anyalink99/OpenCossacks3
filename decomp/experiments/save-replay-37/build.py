import copy,json,shutil,sys,tempfile,capstone
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
sys.path.insert(0,str(D/'experiments/glscene-lifecycle-20261025'))
from constructor_bounds import constructor_body,runtime_pairs
sys.path.insert(0,str(EXP))
UNIT='pascal-save-tail'
def dependency_sources():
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
 return chosen

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in cfg.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 cfg.update(source_directory='src',entry_point='SaveTailProbe.dpr',output_image='SaveTailProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-save-tail-'));(out/'src').mkdir()
 chosen=dependency_sources()
 for f in list(chosen.values())+list((D/'recovered'/UNIT).glob('*.dpr')):shutil.copy2(f,out/'src'/f.name)
 (ROOT/'.local/dependencies37.json').write_text(json.dumps([str(f.relative_to(D/'recovered'))for f in chosen.values()],indent=2))
 try:c=compile_pascal(out,cfg)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/SaveTailProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs={}
 for stage in ['36']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update(targets);bs.update({'Variants.@VarToInteger':0x41a80c,'Variants.@VarToReal':0x41c15c,'Variants.@VarFromBool':0x41e1a0,'Variants.@VarCmpEQ':0x4209a4,'Variants.@VarClr':0x419b00,'Variants.@VarCopy':0x419f2c,'Variants.@VarToLStr':0x41d16c,'C3SaveTail.ListItem':0x89df30,'C3SaveTail.TrackLoad':0x7e4da8,'C3SaveTail.DecalLoad':0x80b358,'C3SaveTail.DocumentBinary':0x899e8c,'C3SaveTail.DocumentText':0x899adc,'C3SaveTail.TObjectListView.GetItem':0x89df30,'C3SaveTail.TailDefaultTile':0x8fc33c,'C3SaveTail.TailDocumentClass':0x894e68});bindings={names[k]:v for k,v in bs.items()if k in names};cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 metadata=[]
 import importlib.util
 global ctor12
 spec_ctor=importlib.util.spec_from_file_location('_tail_constructor12',EXP/'constructor12.py');ctor12=importlib.util.module_from_spec(spec_ctor);spec_ctor.loader.exec_module(ctor12)
 framed_constructor_body=ctor12.constructor_body
 syms={}
 for unit in {name.split('.')[0]for name in targets}:syms.update(code_symbols(text,c,unit,allow_methods=True))
 rows=[]
 for sym,va in targets.items():
  if sym not in names:rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   if va==0x520980:
    pairs=runtime_pairs(text,c,n,D);code,g=framed_constructor_body(c,at,row['map_upper_bound'],tuple(pairs[x][0]for x in ('System.@ClassCreate','System.@AfterConstruction')));raw,ng=framed_constructor_body(n,va,row['native_upper_bound'],tuple(pairs[x][1]for x in ('System.@ClassCreate','System.@AfterConstruction')));row['constructor_ownership']={'compiled':g,'native':ng,'runtime_bindings':pairs}
   else:
    code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));raw,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng);row['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as e:
   dump=out/(sym.replace('.','_')+'.asm');dump.write_text('\n'.join('%08X %s %s'%(i.address,i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(bytes(c.get_data(at-c.OPTIONAL_HEADER.ImageBase,syms[at]['upper_bound']-at)),at)))
   row['status']=str(e)

  rows.append(row);print('%08X'%va,sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=1320
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'typeinfo_bindings':metadata,'hard_full_native_byte_limit':1320},c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,cfg,entries=run();(ROOT/'.local/preview37-production.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars),newline='\n')
