from pathlib import Path
import sys,copy,json,shutil,tempfile,importlib.util,struct
if sys.flags.optimize:raise RuntimeError('3DS49 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_parent49',D/'experiments/3ds-payload-48/build.py');parent=importlib.util.module_from_spec(spec);spec.loader.exec_module(parent)
p=parent.p;carrier_compile=parent.carrier_compile;meta=parent.parent.meta
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
from address_link import address_fields,relocation_types
import capstone
sys.path.insert(0,str(EXP));import import_bounds
TARGETS={'C3Import3DS.TOSW3DSVectorFile.Capabilities':0x54efd8,'C3Import3DS.DuplicateVertex':0x54f230,'C3Import3DS.TOSW3DSVectorFile.LoadFromStream':0x54f314}

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
 for key in ['libraries','compiler_support']:
  for row in cfg.get(key,[]):row['path']=str((D/'recovered'/row['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='pascal-3ds-import',entry_point='ImportProbe.dpr',output_image='ImportProbe.dll');out=Path(tempfile.mkdtemp(prefix='c3-3ds49-'))
 for name in ['pascal-3ds-import','pascal-3ds-support','pascal-mesh-geometry']:shutil.copytree(D/'recovered'/name,out/name,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/'pascal-3ds-import/build/ImportProbe.map').read_text();(ROOT/'.local/map49.txt').write_text(text);print(out)
 entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms=code_symbols(text,c,'C3Import3DS',allow_methods=True)
 bs={}
 for module in ['3ds-support-47','3ds-payload-48','mesh-geometry-46']:bs.update(json.loads((D/'experiments'/module/'proof.json').read_bytes())['binding_names'])
 bs.update(TARGETS);bs.update({'System.@GetMem':0x402e7c,'C3MeshNative.TAffineVectorList.SetItem':0x4a9e64})
 bs.update({'C3Import3DS.GetOrAllocateMaterial':0x54efe4,'C3ImportNative.IsVertexMarked':0x54f1f4,'C3ImportNative.MarkVertex':0x54f1fc,'C3ImportNative.StoreSmoothIndex':0x54f204,'C3ImportNative.GetSmoothIndex':0x54f220,'C3ImportNative.TImportMesh.CreateOwned':0x4f8e8c,'C3ImportNative.TImportGroup.CreateOwned':0x5060a0,'C3ImportNative.TImportGroup.Add':0x506798,'C3ImportNative.TImportVectorFile.OwnerMesh':0x5091fc,'C3ImportNative.TImportList.AddNulls':0x4a962c,'C3ImportNative.TImportList.AddTex':0x4a9cdc,'C3ImportNative.VectorSubtract':0x4a2520,'C3ImportNative.VectorCrossProduct':0x4a2a60,'C3ImportNative.VectorAdd':0x4a2338})
 bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 for cls,va in [('TImportMesh',0x4f5fd4),('TImportGroup',0x4f6708),('TFile3DS',0x54aa2c)]:
  v,=meta.vmts(c,cls);key='C3Import3DS.ClassRef_'+cls;names[key]=v-76;bs[key]=va-76;bindings[v-76]=va-76
 rows=[]
 for sym,va in TARGETS.items():
  if sym not in names:print('NOT RETAINED',sym);continue
  at=names[sym];upper=min(int(k)for k in index['ranges']if int(k)>va)
  try:
   if sym.endswith('LoadFromStream'):
    code,g=import_bounds.bounded(c,at,syms[at]['upper_bound'],names['System.@HandleFinally']);raw,ng=import_bounds.bounded(n,va,upper,0x404d1c)
   else:code,g=bounded_body(c,at,syms[at]['upper_bound'],profile='recovery');raw,ng=bounded_body(n,va,upper,profile='recovery')
   q=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
   for label,key,destination in [('NullVector','C3MeshSlots.NullVector',0x8fc308),('MaterialPolicy','C3ImportSlots.vGLVectorFileObjectsAllocateMaterials',0x8fbee8)]:
    slots={f.target for f in address_fields(p.decode(code,at),at,c)if f.kind=='image_memory'and f.width==4 and p.image_bytes(c,f.target,4)==struct.pack('<I',names[key])}
    assert len(slots)<=1,(label,slots)
    for slot in slots:
     name='C3Import3DS.Import_'+label;names[name]=slot;bs[name]=destination;bindings[slot]=destination
   try:q['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));q['status']='MATCH'
   except ValueError as e:q['status']=str(e)
   for label,start,blob in [('compiled',at,code),('native',va,raw)]:
    (out/(sym+'.'+label+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(blob,start))+'\n')
  except ValueError as e:q=dict(symbol=sym,va=va,status=str(e))
  rows.append(q);print(sym,q.get('size'),q.get('native_size'),q['status'],flush=True)
 r=dict(functions=rows,binding_names=bs,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
 (ROOT/'.local/probe49.json').write_text(json.dumps(dict(r,out=str(out),names=names),indent=2,default=vars)+'\n',encoding='utf-8',newline='\n')
 return r,c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
