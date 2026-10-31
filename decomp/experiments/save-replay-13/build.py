import copy,json,shutil,sys,tempfile,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

from scalar_result_bounds import bounded as result_body
from copy_bounds import bounded_body as copy_body
from conditional_finally_bounds import bounded as conditional_body
from pak_constructor_bounds import bounded as pak_constructor
sys.path.insert(0,str(D/'experiments/glscene-lifecycle-20261025'))
from constructor_bounds import constructor_body
sys.path.insert(0,str(EXP))

def run():
 n,index,m,pins=p.inputs();settings=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in settings.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 settings.update(source_directory='src',entry_point='SaveStateProbe.dpr',output_image='SaveStateProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3scene-'));(out/'src').mkdir()
 for dirname in ['pascal-save-state','pascal-player-graph','pascal-osw-values','pascal-osw-document','pascal-osw-properties','pascal-camera-presets','pascal-save-extensions','pascal-scene-state','pascal-environment-state','pascal-map-state','pascal-replay-codecs','pascal-save-replay']:
  for src in (D/'recovered'/dirname).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/SaveStateProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 targets=json.loads((EXP/'targets.json').read_bytes());bs=dict(targets)
 for stage in ['04','05','06','07','08','09','10','11','12']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update(json.loads((EXP/'native-bindings.json').read_bytes()));bs.update({'System.@LStrAddRef':0x4058b0,'System.@LStrCmp':0x40580c,'System.@LStrCat3':0x40570c,'System.@LStrCat':0x4056c8})
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={names[k]:v for k,v in bs.items()if k in names}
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
 getter=names['C3PakFiles.EntryArrayInfo'];raw=p.image_bytes(c,getter,6);assert raw[0]==0xa1 and raw[5]==0xc3
 slot=struct.unpack_from('<I',raw,1)[0];assert relocation_types(c)[getter+1]==relocation_types(c)[slot]==3
 names['C3PakFiles.Import_EntryArrayInfo']=slot;bs['C3PakFiles.Import_EntryArrayInfo']=0x89c16c;bindings[slot]=0x89c16c
 copy_at=names['C3PakFiles.CopyEntry'];copy_upper=min(x['address']for x in entries if x['segment']==1 and x['address']>copy_at);copy_code,_=bounded_body(c,copy_at,copy_upper,profile='recovery');copy_ins=p.decode(copy_code,copy_at)
 record_slots=[i.operands[1].mem.disp for i in copy_ins if i.mnemonic=='mov' and i.reg_name(i.operands[0].reg)=='ecx' and i.operands[1].type==3]
 assert len(record_slots)==1;slot=record_slots[0];assert relocation_types(c)[slot]==3
 names['C3PakFiles.Import_EntryRecordInfo']=slot;bs['C3PakFiles.Import_EntryRecordInfo']=0x89c024;bindings[slot]=0x89c024
 # The exception class is stock; its imported pointer is independently identified
 # by the complete raising constructor call in this method (verified as stock ABI).
 exception_slots=[]
 load_at=names['C3PakFiles.TPak.Load'];load_upper=min(x['address']for x in entries if x['segment']==1 and x['address']>load_at)
 load_code,_=bounded_body(c,load_at,load_upper,profile='recovery',finally_handlers=(names['System.@HandleFinally'],));load_ins=p.decode(load_code,load_at)
 for prev,call in zip(load_ins,load_ins[1:]):
  if call.mnemonic=='call' and call.operands[0].type==2 and call.operands[0].imm==names['SysUtils.Exception.Create']:
   assert prev.mnemonic=='mov' and prev.reg_name(prev.operands[0].reg)=='eax' and prev.operands[1].type==3 and prev.operands[1].mem.base==0
   exception_slots.append(prev.operands[1].mem.disp)
 assert len(exception_slots)==1;slot=exception_slots[0];assert relocation_types(c)[slot]==3
 names['C3PakFiles.Import_ExceptionClass']=slot;bs['C3PakFiles.Import_ExceptionClass']=0x40af14;bindings[slot]=0x40af14
 getter=names['C3MachineIO.BreakpointsInfo'];raw=p.image_bytes(c,getter,6);assert raw[0]==0xa1 and raw[5]==0xc3
 slot=struct.unpack_from('<I',raw,1)[0];assert relocation_types(c)[getter+1]==relocation_types(c)[slot]==3
 names['C3MachineIO.Import_BreakpointsInfo']=slot;bs['C3MachineIO.Import_BreakpointsInfo']=0x8625b0;bindings[slot]=0x8625b0
 for key,target in [('Tiles',0x82d814),('Cells',0x82d904),('Heights',0x82d864),('Blocks',0x82d8b4),('ExtraA',0x82d954),('ExtraB',0x82d9a4)]:
  getter=names['C3TerrainState.'+key+'Info'];raw=p.image_bytes(c,getter,6);assert raw[0]==0xa1 and raw[5]==0xc3
  slot=struct.unpack_from('<I',raw,1)[0];assert relocation_types(c)[getter+1]==relocation_types(c)[slot]==3
  name='C3TerrainState.Import_'+key+'Info';names[name]=slot;bs[name]=target;bindings[slot]=target
 syms={}
 for unit in ['C3PlayerGraph','C3PakFiles','C3OSWUtilities','C3MachineIO','C3DecalIO','C3TerrainState']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 classes=[]
 rows=[]
 for sym,va in targets.items():
  if sym not in names:
   rows.append({'va':va,'map_symbol':sym,'status':'missing_MAP_symbol'});print('%08X'%va,sym,'missing_MAP_symbol',flush=True);continue
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   try:
    code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   except ValueError:
    if sym=='C3OSWUtilities.ReadTextFile':
     code,g=conditional_body(c,at,row['map_upper_bound'],names['System.@HandleFinally'],names['System.@LStrClr']);native,ng=conditional_body(n,va,row['native_upper_bound'],0x404d1c,0x405400)
    elif sym in ['C3TerrainState.TTerrainData.Cell','C3TerrainState.TTerrainData.SetCell']:
     code,g=copy_body(c,at,row['map_upper_bound'],profile='recovery');native,ng=copy_body(n,va,row['native_upper_bound'],profile='recovery')
    elif sym=='C3PakFiles.TPak.Create':
     code,g=pak_constructor(c,at,row['map_upper_bound'],names['System.@ClassCreate'],names['System.@AfterConstruction'],names['System.@HandleFinally']);native,ng=pak_constructor(n,va,row['native_upper_bound'],0x4048ec,0x404944,0x404d1c)
    elif sym.endswith('.Create'):
     code,g=constructor_body(c,at,row['map_upper_bound'],(names['System.@ClassCreate'],names['System.@AfterConstruction']));native,ng=constructor_body(n,va,row['native_upper_bound'],(0x4048ec,0x404944))
    else:
     code,g=result_body(c,at,row['map_upper_bound'],names['System.@HandleFinally'],1);native,ng=result_body(n,va,row['native_upper_bound'],0x404d1c,1)
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   row['patches']=p.prove_body(code,at,c,native,va,n,bindings,spans=[{'rebuilt':names['C3OSWUtilities.Table'],'native':0x905328,'size':256}],finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym,row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=30000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'classes':classes,'hard_full_native_byte_limit':30000},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run();(ROOT/'.local/state-preview13.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
