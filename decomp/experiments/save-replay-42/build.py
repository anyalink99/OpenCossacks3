import sys,json,copy,shutil,tempfile,struct,importlib.util
if sys.flags.optimize:raise RuntimeError('Child42 requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];sys.path[:0]=[str(D/'toolchain/c3'),str(D/'experiments/save-replay-38'),str(D/'experiments/save-replay-13')]
import ghidra_rpc_pilot as p,carrier_compile,scalar_result_bounds,capstone
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
spec=importlib.util.spec_from_file_location('meta42',D/'experiments/save-replay-18/metadata_contract.py');meta=importlib.util.module_from_spec(spec);spec.loader.exec_module(meta)
def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='src',entry_point='WriterProbe.dpr',output_image='WriterProbe.dll');out=Path(tempfile.mkdtemp(prefix='c3-child42-'));shutil.copytree(D/'recovered/pascal-object-writer',out/'src');shutil.copy2(D/'recovered/pascal-scene-state/C3StateWire.pas',out/'src/C3StateWire.pas');shutil.copy2(D/'recovered/pascal-player-graph/C3GraphNames.pas',out/'src/C3GraphNames.pas');c=carrier_compile.compile_carrier(out,cfg)
 text=(out/'src/build/WriterProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3ObjectWriter',allow_methods=True)
 bs={'C3ObjectWriter.'+k:v for k,v in json.loads((EXP/'bindings.json').read_bytes()).items()}
 bs.update({'C3ObjectWriter.TCameraCollection.Item':0x768d30,'C3ObjectWriter.TCameraCollection.Add':0x768dec,'C3ObjectWriter.TCameraItem.Save':0x767164,'C3ObjectWriter.TCameraItem.Load':0x7672f0,'C3StateWire.WriteString':0x846a88,'System.@HandleFinally':0x404d1c,'System.@IsClass':0x40470c})
 for cls,va in [('TObjectWriter',0x7c3160),('TGroupView',0x7af5e8),('TPlayerView',0x789980),('TRenderView',0x81ec58)]:
  vmt,=meta.vmts(c,cls);key='C3ObjectWriter.Native'+cls+'ClassRef';names[key]=vmt-76;bs[key]=va
 getter=names['C3ObjectWriter.ReferenceTagsAddress'];raw=p.image_bytes(c,getter,6);assert raw[0]==0xa1 and raw[5]==0xc3;slot=struct.unpack('<I',raw[1:5])[0];names['C3ObjectWriter.ImportReferenceTags']=slot;bs['C3ObjectWriter.ImportReferenceTags']=0x8fc4f0
 bs.update({'Classes.TCollection.Clear':0x425d38,'Classes.TCollection.GetCount':0x425ddc})
 bs.update({'C3ObjectWriter.TObjectWriter.Save':0x7c965c,'C3ObjectWriter.TCameraCollection.Save':0x768e94,'C3ObjectWriter.TCameraCollection.Load':0x768ef4});bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 rows=[]
 for sym,va in [('TCameraCollection.Save',0x768e94),('TCameraCollection.Load',0x768ef4),('TObjectWriter.Save',0x7c965c)]:
  at=names['C3ObjectWriter.'+sym];upper=min(int(k)for k in index['ranges']if int(k)>va)
  def bound(pe,start,end,handler):
   raw=p.image_bytes(pe,start,min(80,end-start))
   if raw.startswith(bytes.fromhex('558bec'))and bytes.fromhex('64ff30')in raw:return scalar_result_bounds.bounded(pe,start,end,handler,1)
   return bounded_body(pe,start,end,profile='recovery')
  code,g=bound(c,at,syms[at]['upper_bound'],names['System.@HandleFinally']);raw,ng=bound(n,va,upper,0x404d1c)
  q=dict(symbol='C3ObjectWriter.'+sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
  try:q['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));q['status']='MATCH'
  except ValueError as e:q['status']=str(e)
  (out/(sym+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(code,at)))
  print(sym,len(code),len(raw),q['status'],flush=True);rows.append(q)
 return {'functions':rows,'binding_names':bs,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'}},c,n,index,names,bindings,out,cfg,entries

if __name__=='__main__':
 r,*_=run();assert len(r['functions'])==3 and all(q['status']=='MATCH'for q in r['functions'])
