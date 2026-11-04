import sys,json,copy,shutil,tempfile,struct
if sys.flags.optimize:raise RuntimeError('Child41 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];sys.path[:0]=[str(D/'toolchain/c3'),str(D/'experiments/save-replay-38'),str(D/'experiments/save-replay-13')]
import ghidra_rpc_pilot as p,carrier_compile,scalar_result_bounds,capstone
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
import importlib.util
spec=importlib.util.spec_from_file_location('_vmt41',D/'experiments/save-replay-18/metadata_contract.py');meta=importlib.util.module_from_spec(spec);spec.loader.exec_module(meta)
def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
 for key in ['libraries','compiler_support']:
  for q in cfg.get(key,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='src',entry_point='ArchiveProbe.dpr',output_image='ArchiveProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-child41-'));shutil.copytree(D/'recovered/pascal-state-children',out/'src',ignore=shutil.ignore_patterns('build'))
 for f in [D/'recovered/pascal-child-streams/C3ChildValues.pas',D/'recovered/pascal-scene-state/C3StateWire.pas']:shutil.copy2(f,out/'src'/f.name)
 c=carrier_compile.compile_carrier(out,cfg);text=(out/'src/build/ArchiveProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3ArchiveChildren',allow_methods=True)
 syms.update(code_symbols(text,c,'C3PointState',allow_methods=True))
 syms.update(code_symbols(text,c,'C3ProfileChildren',allow_methods=True))
 syms.update(code_symbols(text,c,'C3NamedChildren',allow_methods=True))
 targets={'TAttachmentOwner.LoadAttachmentA':0x4c9bd8,'TAttachmentOwner.LoadAttachmentB':0x4c9c90,'TCollectionState.Load':0x599588,'TCollectionState.Save':0x5996e8,'TTerrainLayer.Load':0x59c17c,'TTerrainLayer.Save':0x59c32c,'TWaterState.Load':0x73b734,'TDecalState.Save':0x80b5c0,'TRenderState.Load':0x81fbd8,'TArchivePart.Load':0x86fd34}
 helpers={'TFilerValue.ReadFromFiler':0x4c48a4,'TAttachmentOwner.AttachmentA':0x4cc3e4,'TAttachmentOwner.AttachmentB':0x4cc430,'TCollectionState.Count':0x597fbc,'TCollectionState.Add':0x599494,'TCollectionState.Item':0x5994b8,'TCollectionState.SetEnabled':0x597f8c,'TCollectionEntry.Load':0x597ac0,'TCollectionEntry.Save':0x597c0c,'TTerrainLayer.Clear':0x59ca0c,'TWaterState.Reset':0x73b57c,'TWaterState.SetHeight':0x73ab50,'TWaterCoordinates.SetComponent':0x890d34,'TRenderState.ModeA':0x81ff94,'TRenderState.ModeB':0x81ffcc,'TRenderState.ModeC':0x81ffe8,'TRenderState.ModeD':0x820030,'TRenderState.SetEnabled':0x81fdcc,'TArchivePart.SetName':0x86fb08,'TArchivePart.SetStart':0x86f3f8,'TArchivePart.SetEnd':0x86f420,'TArchivePart.SetAction':0x86f770,'TArchivePart.SetLabel':0x86f448,'DefaultCell':0x8fc33c}
 bs={'C3ArchiveChildren.'+s:v for s,v in(targets|helpers).items()};bs.update({'C3StateWire.ReadString':0x846a44,'C3StateWire.WriteString':0x846a88,'System.@DynArraySetLength':0x406d50,'System.@HandleFinally':0x404d1c,'System.Move':0x403104})
 point={'TTrackPointState.Load':0x7d4dd4,'TTrackPointState.Clear':0x7d5ac0,'TTrackPointState.Add':0x7d5a40,'TTrackPointState.Finish':0x7d223c,'TPointList.Item':0x89df30,'TPointLibrary.Find':0x872708,'TPointPreset.Item':0x872130,'TPointCycle.SetHandler':0x86ede0,'TTrackPointState.NativeHandler':0x7d4730,'Clock':0x8fc414,'PointMake':0x4a2144}
 bs.update({'C3PointState.'+s:v for s,v in point.items()})
 bs.update({'C3PointState.TTrackPointState.Save':0x7d5494,'C3PointState.TPointPreset.IndexOf':0x872164,'C3ChildValues.WriteZeros':0x4c31d4})
 profile={'TGlobalsState.ReadParser':0x866878,'TGlobalsState.WriteParser':0x8669bc,'TGUIState.Save':0x868e68,'TCycleState.Load':0x86e284,'TNode.Count':0x8959b0,'TNode.Section':0x895d5c,'TNode.Add':0x895430,'TNode.GetString':0x896bac,'TNode.GetInteger':0x896a8c,'TNode.GetFloat':0x896b1c,'TNode.PutString':0x8971c4,'TNode.PutInteger':0x8970b0,'TNode.PutFloat':0x89713c,'TNode.PutBoolean':0x896e90,'TGlobalsState.Clear':0x866ac4,'TGlobalsState.Count':0x866cf0,'TGlobalsState.ValueAt':0x866d3c,'TGlobalsState.Add':0x866e34,'TCycleState.SetAction':0x86e190,'TCycleState.SetAnimation':0x86e174,'TCycleState.SetNumber':0x86e160,'TCycleState.SetPreset':0x86e1b4,'NameIndex':0x895358,'HAlignNames':0x8facd4,'VAlignNames':0x8facf4,'ActionNames':0x8fad60,'ModeNames':0x8fc560}
 bs.update({'C3ProfileChildren.'+s:v for s,v in profile.items()})
 core={'TGlobalsState.ReadCore':0x866334,'TGlobalsState.LibraryKey':0x866c7c,'TGlobalsState.Resolve':0x866c44,'TScriptContext.ReadValue':0x70b54c,'TScriptContext.Libraries':0x705e7c,'TScriptContext.TypeCount':0x70afd8,'TScriptContext.TypeAt':0x70afa0,'TScriptContext.SameType':0x70d3c4,'TGlobalLibraries.IndexOf':0x56a984,'TGlobalLibraries.StateAt':0x56aab8,'TTypeRegistry.Find':0x51fcb0,'FindBuiltin':0x51f588,'LogText':0x8cecb0,'TGlobalsState.WriteCore':0x8661c8,'TGlobalsState.RawCount':0x866b88,'TGlobalsState.SerialCount':0x866d04,'TGlobalsState.DataAt':0x866b98,'Context':0x705944,'TScriptContext.FindType':0x7071f0,'TScriptContext.ValueSize':0x70b220,'TScriptContext.WriteValue':0x70b3b4}
 bs.update({'C3ProfileChildren.'+s:v for s,v in core.items()})
 named={'TNamedState.Load':0x8365b0,'TNamedState.Save':0x8369ec,'TNamedParts.Load':0x835078,'TNamedParts.Save':0x834fd4,'TNamedParts.Count':0x425ddc,'TNamedParts.Item':0x834e0c,'TDefinitions.Find':0x514d0c,'TNamedState.Index':0x835ed0,'TNamedState.SetIndex':0x835f28,'TNamedState.SetFlag11':0x835d10,'TNamedState.SetFlag12':0x835d9c,'TNamedState.SetValue14':0x835db4,'TNamedState.SetFlag13':0x835d28,'TNamedState.SetVisible':0x8364d0}
 bs.update({'C3NamedChildren.'+s:v for s,v in named.items()})
 catalog=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={}
 for q in catalog['matches']+catalog['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 constructors=[name for name in['Classes.TReader.Create','Classes.TFiler.Create']if name in names];print('constructors',constructors,flush=True)
 assert len(constructors)==1,constructors;bs[constructors[0]]=0x4288f4
 reader,=meta.vmts(c,'TReader');names['C3ArchiveChildren.NativeReaderClassRef']=reader-76;bs['C3ArchiveChildren.NativeReaderClassRef']=0x4230d4
 for k,v in bs.items():
  if k in names:bindings[names[k]]=v
 at=names['C3ArchiveChildren.TTerrainLayer.Load'];code,g=bounded_body(c,at,syms[at]['upper_bound'],profile='recovery');instructions=p.decode(code,at)
 calls=[i for i,x in enumerate(instructions)if x.mnemonic=='call'and x.op_str==hex(names['System.@DynArraySetLength'])];assert len(calls)==2
 for i,va,label in zip(calls,[0x59b5ec,0x59b644],['CellRowsTypeSlot','VertexRowsTypeSlot']):
  load=instructions[i-1];assert load.bytes[:2]==b'\x8b\x15';slot=struct.unpack('<I',load.bytes[2:])[0];key='C3ArchiveChildren.'+label;names[key]=slot;bs[key]=va;bindings[slot]=va
 rows=[]
 for sym,va in {**{'C3ArchiveChildren.'+s:v for s,v in targets.items()},'C3PointState.TTrackPointState.Load':0x7d4dd4,'C3PointState.TTrackPointState.Save':0x7d5494,**{'C3ProfileChildren.'+s:v for s,v in profile.items()if s in ['TGlobalsState.ReadParser','TGlobalsState.WriteParser','TGUIState.Save','TCycleState.Load']},'C3NamedChildren.TNamedState.Load':0x8365b0,'C3NamedChildren.TNamedState.Save':0x8369ec,'C3ProfileChildren.TGlobalsState.WriteCore':0x8661c8,'C3ProfileChildren.TGlobalsState.ReadCore':0x866334}.items():
  s=sym.split('.',1)[1];at=names[sym];upper=min(int(k)for k in index['ranges']if int(k)>va)
  def bound(pe,start,end,rt):
   raw=p.image_bytes(pe,start,min(80,end-start))
   if raw.startswith(bytes.fromhex('558bec'))and bytes.fromhex('64ff30')in raw:return scalar_result_bounds.bounded(pe,start,end,rt,1)
   return bounded_body(pe,start,end,profile='recovery')
  try:
   code,g=bound(c,at,syms[at]['upper_bound'],names['System.@HandleFinally']);raw,ng=bound(n,va,upper,0x404d1c)
   q=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
   try:q['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));q['status']='MATCH'
   except ValueError as e:q['status']=str(e)
   (out/(s+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(code,at)))
   print(s,len(code),len(raw),q['status'],flush=True)
  except ValueError as e:q=dict(symbol=sym,va=va,status=str(e));print(s,q['status'],flush=True)
  rows.append(q)
 return {'functions':rows,'binding_names':bs,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'}},c,n,index,names,bindings,out,cfg,entries

if __name__=='__main__':
 r,*_=run();assert len(r['functions'])==20 and all(q['status']=='MATCH'for q in r['functions'])
