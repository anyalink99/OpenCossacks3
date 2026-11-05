"""Fresh complete MD2/morph D7 source/native proofs; existing checkers unchanged."""
import sys,json,copy,shutil,tempfile,importlib.util,struct
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('MD252 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_parent52',D/'experiments/3ds-mesh-51/build.py');parent=importlib.util.module_from_spec(spec);spec.loader.exec_module(parent)
p=parent.p;carrier_compile=parent.carrier_compile;meta=parent.meta;scalar=parent.scalar
sys.path.insert(0,str(D/'experiments/glscene-lifecycle-20261025'));from constructor_bounds import constructor_body
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
from address_link import address_fields,image_bytes,relocation_types
import capstone
TARGETS={'C3MD2Reader.TFileMD2.Create': 5569388, 'C3MD2Reader.TFileMD2.Destroy': 5569448, 'C3MD2Reader.TFileMD2.FreeLists': 5569492, 'C3MD2Reader.TFileMD2.LoadFromStream': 5569516, 'C3MD2Import.TMD2VectorFile.Capabilities': 5570648, 'C3MD2Import.TMD2VectorFile.LoadFromStream': 5570660, 'C3MorphFrames.TMeshMorphTarget.CreateOwned': 5223816, 'C3MorphFrames.TMeshMorphTarget.Destroy': 5223896, 'C3MorphFrames.TMeshMorphTarget.WriteToFiler': 5223948, 'C3MorphFrames.TMeshMorphTarget.ReadFromFiler': 5223972, 'C3MorphFrames.TMeshMorphTargetList.CreateOwned': 5224012, 'C3MorphFrames.TMeshMorphTargetList.Destroy': 5224068, 'C3MorphFrames.TMeshMorphTargetList.ReadFromFiler': 5224112, 'C3MorphFrames.TMeshMorphTargetList.Translate': 5224156, 'C3MorphFrames.TMeshMorphTargetList.Clear': 5224200, 'C3MorphFrames.TMeshMorphTargetList.GetMeshMorphTarget': 5224252, 'C3MorphFrames.TMorphableMeshObject.Create': 5224260, 'C3MorphFrames.TMorphableMeshObject.Destroy': 5224332, 'C3MorphFrames.TMorphableMeshObject.WriteToFiler': 5224380, 'C3MorphFrames.TMorphableMeshObject.ReadFromFiler': 5224420, 'C3MorphFrames.TMorphableMeshObject.Clear': 5224472, 'C3MorphFrames.TMorphableMeshObject.Translate': 5224492, 'C3MorphFrames.TMorphableMeshObject.MorphTo': 5224520}
DIRS=['pascal-md2-model','pascal-mesh-geometry','pascal-3ds-import','pascal-3ds-support']
BOUNDARIES={'C3MD2MeshABI.TMD2BaseMesh.Create':0x4f7318,'C3MD2MeshABI.TMD2BaseMesh.Destroy':0x4f739c,'C3MD2MeshABI.TMD2BaseMesh.WriteToFiler':0x4f73d4,'C3MD2MeshABI.TMD2BaseMesh.ReadFromFiler':0x4f741c,'C3MD2MeshABI.TMD2BaseMesh.Clear':0x4f74bc,'C3MD2MeshABI.TMD2BaseMesh.Translate':0x4f7544,'C3MD2MeshABI.TMD2BaseMesh.BuildNormals':0x4f75bc,'C3MD2MeshABI.TMD2Mesh.CreateOwned':0x4f8e8c,'C3MD2MeshABI.TMD2Mesh.Create':0x4f8edc,'C3MD2MeshABI.TMD2Mesh.Destroy':0x4f8f74,'C3MD2MeshABI.TMD2Mesh.WriteToFiler':0x4f8ff4,'C3MD2MeshABI.TMD2Mesh.ReadFromFiler':0x4f90a8,'C3MD2MeshABI.TMD2Mesh.Clear':0x4f9180,'C3MD2MeshABI.TMD2Mesh.Translate':0x4f7544,'C3MD2MeshABI.TMD2VectorList.Add':0x4a9c10,'C3MD2MeshABI.TMD2FaceGroup.CreateOwned':0x5060a0,'C3MD2MeshABI.TMD2FaceGroup.Add':0x508954}
CLASSES={'TFileMD2':0x54fb60,'TMD2VectorFile':0x54ffe4,'TMeshMorphTarget':0x4f61c8,'TMeshMorphTargetList':0x4f62c4,'TMorphableMeshObject':0x4f63b4,'TMD2FaceGroup':0x4f6938}

def bound(pe,start,upper,names,short,native=False):
 helpers=(0x4048ec,0x404944)if native else(names['System.@ClassCreate'],names['System.@AfterConstruction'])
 if short.endswith(('.Create','.CreateOwned')):return constructor_body(pe,start,upper,helpers)
 if short.endswith('LoadFromStream'):return scalar.bounded(pe,start,upper,0x404d1c if native else names['System.@HandleFinally'],2 if 'TMD2VectorFile' in short else 1)
 return bounded_body(pe,start,upper,profile='recovery')

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='pascal-md2-model',entry_point='MD2Probe.dpr',output_image='MD2Probe.dll');out=Path(tempfile.mkdtemp(prefix='c3-md252-'))
 for directory in DIRS:shutil.copytree(D/'recovered'/directory,out/directory,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/'pascal-md2-model/build/MD2Probe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries};syms={}
 for unit in ['C3MD2Reader','C3MD2Import','C3MorphFrames']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 bs={}
 for module in ['mesh-geometry-46','3ds-import-49','3ds-mesh-51']:bs.update(json.loads((D/'experiments'/module/'proof.json').read_bytes())['binding_names'])
 bs.update(TARGETS);bs.update(BOUNDARIES);bindings={names[k]:v for k,v in bs.items()if k in names}
 for k,v in {'C3MeshNative.TPersistentObjectList.Destroy':0x89dd4c,'C3MeshNative.TPersistentObjectList.Clear':0x89de2c}.items():
  bs[k]=v
  if k in names:bindings[names[k]]=v
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 # Resolve the32-bit RTL overload by complete fresh stock CFG/link proof.
 # Stock compiler output is an ABI boundary and earns no Pascal source credit.
 abi=[];at=names['SysUtils.CvtInt'];native_at=0x40c6ac
 code,g=bounded_body(c,at,min(q['address']for q in entries if q['address']>at),profile='recovery');raw,ng=bounded_body(n,native_at,0x40c758,profile='recovery')
 assert len(code)==len(raw)==76
 patches=p.prove_body(code,at,c,raw,native_at,n,bindings,spans=[]);bindings[at]=native_at;bs['SysUtils.CvtInt']=native_at
 abi.append(dict(name='SysUtils.CvtInt',compiled_va=at,native_va=native_at,size=len(code),code=code.hex(),native=raw.hex(),patches=patches,graph=g,native_graph=ng,source_credit=False))
 candidates=[]
 for entry in [q for q in entries if q['symbol']=='SysUtils.IntToStr']:
  at=entry['address'];upper=min(q['address']for q in entries if q['address']>at);code,g=bounded_body(c,at,upper,profile='recovery')
  if len(code)!=29:continue
  raw,ng=bounded_body(n,0x40c758,min(int(k)for k in index['ranges']if int(k)>0x40c758),profile='recovery')
  patches=p.prove_body(code,at,c,raw,0x40c758,n,bindings,spans=[]);candidates.append(dict(name='SysUtils.IntToStr(Integer)',compiled_va=at,native_va=0x40c758,size=29,code=code.hex(),native=raw.hex(),patches=patches,graph=g,native_graph=ng,source_credit=False))
 q,=candidates;abi.append(q);names[q['name']]=q['compiled_va'];bs.pop('SysUtils.IntToStr',None);bs[q['name']]=q['native_va'];bindings[q['compiled_va']]=q['native_va']
 for key,nv in CLASSES.items():
  cv,=meta.vmts(c,key);label=key+'.ClassRef';names[label]=cv-76;bs[label]=nv-76;bindings[cv-76]=nv-76
 rows=[];native_bounds={q['va']:q['size']for q in json.loads((EXP/'native-frontier.json').read_bytes())};consts=[]
 for sym,va in TARGETS.items():
  at=names[sym];upper=va+native_bounds[va]
  try:
   code,g=bound(c,at,syms[at]['upper_bound'],names,sym);raw,ng=bound(n,va,upper,names,sym,True)
   q=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
   if sym.endswith('Capabilities'):
    a,=address_fields(p.decode(code,at),at,c);b,=address_fields(p.decode(raw,va),va,n);assert image_bytes(c,a.target,1)==image_bytes(n,b.target,1)==b'\x01';label='C3MD2Import.ReadCapabilities';names[label]=a.target;bs[label]=b.target;bindings[a.target]=b.target;consts.append(dict(name=label,compiled_va=a.target,native_va=b.target,hex='01'))
   try:q['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));q['status']='MATCH'
   except ValueError as e:q['status']=str(e)
   for side,blob,addr in [('source',code,at),('native',raw,va)]:
    (out/(sym+'.'+side+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(blob,addr))+'\n',newline='\n')
  except ValueError as e:q=dict(symbol=sym,va=va,status=str(e))
  rows.append(q);print(sym,q.get('size'),q.get('native_size'),q['status'],flush=True)
 r=dict(functions=rows,binding_names=bs,constant_evidence=consts,stock_ABI_spans=abi,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
 (ROOT/'.local/probe52.json').write_text(json.dumps(dict(r,out=str(out),names=names),indent=2,default=vars)+'\n',newline='\n');print(out,flush=True);return r,c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
