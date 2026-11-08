"""Fresh full Pascal/MAP/CFG/relocation proof for the script API declarations."""
import sys,json,copy,shutil,tempfile,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Registry71 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sp=importlib.util.spec_from_file_location('_script58_base55',D/'experiments/model-assets-55/build.py');b=importlib.util.module_from_spec(sp);sp.loader.exec_module(b)
p=b.p;carrier_compile=b.carrier_compile;meta=b.meta
sys.path.insert(0,str(D/'experiments/script-api-58'));import registry_bounds
from address_link import image_bytes,sha,relocation_types
UNIT='pascal-script-registry-71';TARGETS=json.loads((EXP/'targets.json').read_bytes());REGISTRY=json.loads((EXP/'registry.json').read_bytes());HANDLERS=json.loads((EXP/'handlers.json').read_bytes())

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory=UNIT,entry_point='ScriptProbe.dpr',output_image='ScriptProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-registry71-'));shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/ScriptProbe.map').read_text();entries=b.b.b.map_entries(text,c);names={}
 for e in entries:names.setdefault(e['symbol'],e['address'])
 native_relocations=relocation_types(n)
 source_callbacks={}
 for spec in REGISTRY:
  unit=spec['symbol'].split('.')[0]
  for record in spec['records']:source_callbacks[(unit,record['handler'])]=names[unit+'.'+record['handler']]
 assert len(set(source_callbacks.values()))==len(source_callbacks)
 native_callbacks={h['symbol']:h['native_va']for h in HANDLERS};bindings={};boundary=[]
 for h in HANDLERS:
  va=h['native_va'];section=n.get_section_by_rva(va-n.OPTIONAL_HEADER.ImageBase);assert section and section.Characteristics&0x20000000
  ats=sorted({at for (unit,label),at in source_callbacks.items()if label==h['symbol']});assert ats
  for at in ats:assert image_bytes(c,at,4)==(0x53580000|h['ordinal']).to_bytes(4,'little');bindings[at]=va
  assert h['owned_pointer_sites']and all(native_relocations.get(site)==3 and int.from_bytes(image_bytes(n,site,4),'little')==va for site in h['owned_pointer_sites'])
  boundary.append(dict(symbol=h['symbol'],compiled_identity_vas=ats,native_va=va,original_indexed_entry=str(va)in index['ranges'],owned_pointer_sites=h['owned_pointer_sites'],prefix_sha256=sha(image_bytes(n,va,16)),ABI='Opaque retained VM callback entry; script signature is not its native calling convention',source_identity='sealed source-only4-byte per-unit linkage cells; never installed or credited',source_model_installed=False,source_credit=0))
 for label,va in TARGETS.items():bindings[names[label]]=va
 symbols={}
 for unit in ['C3ScriptAdditional']:symbols.update(b.b.b.code_symbols(text,c,unit))
 starts=sorted(int(k)for k in index['ranges']);rows=[]
 for spec in REGISTRY:
  symbol=spec['symbol'];va=spec['va'];at=names[symbol];chain=spec['chain'];source_chain=names[next(k for k,v in TARGETS.items()if v==chain)]if chain else None
  unit=symbol.split('.')[0];callback_map={label:ptr for (owner,label),ptr in source_callbacks.items()if owner==unit}
  code,g=registry_bounds.bounded(c,at,symbols[at]['upper_bound'],spec['records'],callback_map,source_chain,source_identities=True)
  raw,ng=registry_bounds.bounded(n,va,min(x for x in starts if x>va),spec['records'],native_callbacks,chain)
  for record,source_pointer in zip(spec['records'],g['callback_refs']):
   target=record['native_callback'];assert source_pointer not in bindings or bindings[source_pointer]==target;bindings[source_pointer]=target
  patches=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))
  for i,record in enumerate(spec['records']):
   patch,=[z for z in patches if z['offset']==4+17*i+1];ptr=g['callback_refs'][i];identity=(0x53580000|record['ordinal']).to_bytes(4,'little')
   assert image_bytes(c,ptr,len(identity))==identity
   patch['dependency']=dict(va=ptr,size=len(identity),sha256=sha(identity))
  rows.append(dict(symbol=symbol,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng,patches=patches,status='MATCH'))
 print('registry71',len(rows),'full',sum(x['size']for x in rows),'registrations',sum(len(x['records'])for x in REGISTRY),'retained native handlers',len(HANDLERS),flush=True)
 return dict(functions=rows,callback_boundaries=boundary,pins={k:v for k,v in pins.items()if k!='manifest_sha256'}),c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':
 r,*_=run();(ROOT/'.local/script-proof58-draft.json').write_bytes((json.dumps(r,indent=2,default=vars)+'\n').encode())
