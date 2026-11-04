import sys,json,copy,shutil,tempfile,struct
if sys.flags.optimize:raise RuntimeError('Child40 requires enabled assertions')

from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];sys.path[:0]=[str(D/'toolchain/c3'),str(D/'experiments/save-replay-38'),str(D/'experiments/save-replay-13')]
import ghidra_rpc_pilot as p,carrier_compile,capstone,scalar_result_bounds
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
 for key in ['libraries','compiler_support']:
  for q in cfg.get(key,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='src',entry_point='ChildProbe.dpr',output_image='ChildProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-child40-'));shutil.copytree(D/'recovered/pascal-child-streams',out/'src',ignore=shutil.ignore_patterns('build'));shutil.copy2(D/'recovered/pascal-scene-state/C3StateWire.pas',out/'src/C3StateWire.pas');c=carrier_compile.compile_carrier(out,cfg)
 text=(out/'src/build/ChildProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3ChildStreams',allow_methods=True);syms.update(code_symbols(text,c,'C3ChildValues',allow_methods=True))
 bs={'C3ChildStreams.TMovement.Clear':0x7c04f0,'C3ChildStreams.TMovementOwner.FindMember':0x7b1d58,'C3ChildStreams.TMovementOwner.MemberIndex':0x7bfd2c,'C3ChildStreams.TBinaryFormation.Resize':0x84a1c8,'C3ChildStreams.TBinaryFormation.Cell':0x84a130,'C3ChildStreams.TBinaryFormation.SetCell':0x84a150}
 targets={'TMovement.Load':0x7c258c,'TMovement.Save':0x7c2708,'TBinaryFormation.Load':0x84a298,'TBinaryFormation.Save':0x84a348,'TFormation.Load':0x84dc1c,'TFormation.Save':0x84de08}
 bs.update({'C3ChildStreams.'+s:va for s,va in targets.items()});bindings={names[k]:v for k,v in bs.items()if k in names};catalog=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 extra={'TSkyItem.Load':0x58b17c,'TSkyItem.Save':0x58b234,'TBinaryItem.Load':0x85ffec,'TBinaryItem.Save':0x85ff94,'TCache.Load':0x859004,'TTrackNode.Load':0x7e4794,'TTrackNode.Save':0x7e487c,'TWaterItem.Save':0x73b6bc,'TExtraItem.Load':0x789e44,'TExtraItem.Save':0x789db4}
 extra_bs={'TBinaryPart.Save':0x8603e4,'TBinaryPart.Load':0x860534,'TMachinePart.Save':0x863620,'TMachinePart.Load':0x863780,'TCache.Clear':0x8590d4,'TCache.Add':0x8590ec,'TCacheEntry.Load':0x858b74,'WriteZeros':0x4c31d4,'TExtraMembers.Item':0x89df30,'TExtraMembers.Add':0x89dd90,'TExtraNames.Find':0x7c0104,'TExtraList.IndexOf':0x89df38,'TExtraCommands.Save':0x8658dc,'TExtraCommands.Load':0x865a2c}
 bs.update({'C3ChildValues.'+s:v for s,v in (extra|extra_bs).items()});bs.update({'C3StateWire.ReadString':0x846a44,'C3StateWire.WriteString':0x846a88,'System.@HandleFinally':0x404d1c})
 bs.update({'Classes.TStream.ReadBuffer':0x427e90,'Classes.TStream.WriteBuffer':0x427ec8})
 bindings.update({names[k]:v for k,v in bs.items()if k in names})
 for row in catalog['matches']+catalog['identities']:
  if canonical(row['symbol'])in cn:bindings[cn[canonical(row['symbol'])]]=int(row['address'],16)
 bindings[names['System.@DynArraySetLength']]=0x406d50;bs['System.@DynArraySetLength']=0x406d50
 rows=[]
 # The SetLength argument is a relocatable pointer-to-RTTI slot, not code.
 at=names['C3ChildStreams.TMovement.Load'];code,_=bounded_body(c,at,syms[at]['upper_bound'],profile='recovery')
 ins=p.decode(code,at);calls=[i for i,x in enumerate(ins)if x.mnemonic=='call'and x.op_str==hex(names['System.@DynArraySetLength'])]
 assert len(calls)==1
 load=ins[calls[0]-1];assert load.bytes[:2]==b'\x8b\x15'
 slot=struct.unpack('<I',load.bytes[2:])[0];bindings[slot]=0x7c0358;names['C3ChildStreams.MemberRowsTypeSlot']=slot;bs['C3ChildStreams.MemberRowsTypeSlot']=0x7c0358
 for sym,va in {**{'C3ChildStreams.'+s:v for s,v in targets.items()},**{'C3ChildValues.'+s:v for s,v in extra.items()}}.items():
  s=sym.split('.',1)[1];at=names[sym];upper=min(int(k)for k in index['ranges']if int(k)>va)
  def bound(pe,start,end,runtime):
   if p.image_bytes(pe,start,3)==bytes.fromhex('558bec'):return scalar_result_bounds.bounded(pe,start,end,runtime,1)
   return bounded_body(pe,start,end,profile='recovery')
  code,g=bound(c,at,syms[at]['upper_bound'],names.get('System.@HandleFinally',0));raw,ng=bound(n,va,upper,0x404d1c)
  row=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
  try:row['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='MATCH'
  except ValueError as e:row['status']=str(e)
  (out/(s+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(code,at)))
  print(s,len(code),len(raw),row['status'],flush=True);rows.append(row)
 return {'functions':rows,'binding_names':bs,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'}},c,n,index,names,bindings,out,cfg,entries

if __name__=='__main__':
 r,*_=run();assert all(q['status']=='MATCH'for q in r['functions'])
