import copy,json,shutil,sys,tempfile,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

import capstone
from address_link import image_bytes
sys.path.insert(0,str(EXP))

def run(group="life"):
 assert group in ('life','descriptors','callbacks')
 n,index,m,pins=p.inputs();settings=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in settings.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 settings.update(source_directory='src',entry_point='LifecycleProbe.dpr',output_image='LifecycleProbe.dll')
 if group=='callbacks':settings.update(entry_point='CallbackProbe.dpr',output_image='CallbackProbe.dll')
 if group=='descriptors':settings.update(entry_point='DescriptorProbe.dpr',output_image='DescriptorProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3scene-'));(out/'src').mkdir()
 for folder in ['pascal-typed-lifecycle','pascal-typed-state','pascal-save-extensions','pascal-scene-state']:
  for src in (D/'recovered'/folder).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build'/Path(settings['entry_point']).with_suffix('.map').name).read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 all_targets=json.loads((EXP/'targets.json').read_bytes());targets={k:v for k,v in all_targets.items()if ('callbacks'if k.startswith('C3TypedCallbacks.')else 'descriptors'if k.startswith('C3TypeDescriptors.')else 'life')==group};bs={}
 for stage in ['04','05','06','07','08','09','10','11','12','13','14','15','16']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update(all_targets);bs.update(json.loads((EXP/'native-bindings.json').read_bytes()))
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={names[k]:v for k,v in bs.items()if k in names}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 metadata=[]
 for symbol,native_slot in [('C3TypedLifecycle.TContext.InitializeValue',0x70d6e0),('C3TypedLifecycle.TContext.FinalizeValue',0x70d8b0)]:
  if group!='life':continue
  # D7 anonymous unmanaged pointer-array typeinfo is referenced through a
  # relocated slot. Decode its complete runtime schema before binding it.
  at=names[symbol];ins=list(capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(image_bytes(c,at,150),at));loads=[x for x in ins if x.mnemonic=='mov' and x.op_str.startswith('edx, dword ptr [0x')]
  assert len(loads)==1
  slot=int(loads[0].op_str.split('[0x')[1].split(']')[0],16)
  evidence=[]
  for pe,address,unit in [(c,slot,b'C3TypedLifecycle'),(n,native_slot,b'XDMScript')]:
   pointer=struct.unpack('<I',image_bytes(pe,address,4))[0]
   assert pointer==address+4
   raw=image_bytes(pe,pointer,128);assert raw[0]==17
   length=raw[1];name=raw[2:2+length];assert name.startswith(b'.') and name[1:].isdigit()
   offset=2+length;fields=struct.unpack('<IIII',raw[offset:offset+16]);assert fields==(4,0,0xffffffff,0)
   offset+=16;assert raw[offset]==len(unit) and raw[offset+1:offset+1+len(unit)]==unit
   width=offset+1+len(unit)
   reloc={pe.OPTIONAL_HEADER.ImageBase+x.rva for block in pe.DIRECTORY_ENTRY_BASERELOC for x in block.entries if x.type==3}
   assert address in reloc
   evidence.append({'slot':address,'typeinfo':pointer,'anonymous_name':name.decode(),'unit':unit.decode(),'size':width,'sha256':p.sha(image_bytes(pe,pointer,width)),'element_width':4,'managed_element_type':0,'variant_type':-1,'element_type2':0})
  bindings[slot]=native_slot
  metadata.append({'owner':symbol,'kind':'D7 unmanaged pointer dynamic array','compiled':evidence[0],'native':evidence[1],'source_credit':False})
 syms={}
 for unit in ['C3TypedLifecycle','C3TypeDescriptors','C3TypedCallbacks']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 classes=[]
 rows=[]
 for sym,va in targets.items():
  if sym not in names:
   rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});print('%08X'%va,sym,'missing_MAP_symbol',flush=True);continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   row['patches']=p.prove_body(code,at,c,native,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
   row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=30000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'classes':classes,'typeinfo_bindings':metadata,'hard_full_native_byte_limit':30000},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run(sys.argv[1]if len(sys.argv)>1 else 'life');(ROOT/('.local/typed-preview17-'+(sys.argv[1]if len(sys.argv)>1 else 'life')+'.json')).write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
