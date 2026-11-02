"""Additional whole-body grid proofs; batch20 verification is preserved in full."""
import argparse,copy,importlib.util,json,struct,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'experiments/save-replay-20'))
spec_previous=importlib.util.spec_from_file_location('_preserved_verify20',D/'experiments/save-replay-20/verify.py')
previous=importlib.util.module_from_spec(spec_previous);spec_previous.loader.exec_module(previous)
spec=importlib.util.spec_from_file_location('_grid_build21',EXP/'build.py')
build=importlib.util.module_from_spec(spec);spec.loader.exec_module(build)
from address_link import image_bytes,load_pe,relocation_types,sha
from fixed_image import compile_pascal
from metadata_contract import u32
COUNT=11;LIMIT=10000;UNIT='pascal-topology-grid'
encoded=previous.encoded

def sources():
 return {UNIT+'/'+p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/UNIT).iterdir())if p.suffix in ['.pas','.dpr','.inc']}

def inputs():
 paths=[p.name for p in EXP.iterdir()if p.suffix=='.py']+['targets.json','native-bindings.json','retained-native.json']
 paths+=['../save-replay-20/'+x for x in ['verify.py','build.py','metadata_contract.py','runtime_contract.py','proof.json','inputs-sha256.json']]
 paths+=['../../toolchain/c3/'+x for x in previous.ORIGINAL_CHECKERS]
 paths+=['../../toolchain/c3/'+x for x in ['fixed_image.py','ghidra_rpc_pilot.py']]
 paths+=['../../reference/'+x for x in ['native_ranges.json','library_matches.json','delphi_metadata.json']]
 return {p:sha((EXP/p).read_bytes())for p in sorted(paths)}

def preserved_stage():
 # All previous metadata/allocator negatives and fixture expectations remain active.
 assert json.loads((previous.EXP/'inputs-sha256.json').read_bytes())==previous.input_hashes()
 r=previous.produce();n,*_=previous.build.p.inputs();r['production_installation']=previous.installed(r,n)
 assert json.loads((previous.EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 return {'stage':'save-replay-20','proof_sha256':sha(encoded(r)),
 'functions':r['accepted_count'],'fixture_checks':r['carriers'][0]['fixture']['checks'],
 'link_negatives':len(r['carriers'][0]['negative_checks']),
 'metadata_allocator_negatives':len(r['carriers'][0]['metadata_negative_checks']),
 'contract':'Entire original stage regenerated unchanged, with its complete frozen proof, inputs and production whitelist.'}

def view_layout(c,n):
 # This validates borrowed header/field positions, not owning metadata equivalence.
 # No new RTTI slots are bound or installed; allocation and native lifetime stay native.
 import importlib.util
 path=D/'experiments/save-replay-18/metadata_contract.py'
 spec=importlib.util.spec_from_file_location('_grid_view_vmts',path);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 rows=[]
 for name,nv,width,expected in [('TWorld',0x7d7108,108,[12,16,32,104]),('TCell',0x7d6f48,32,[])]:
  values=module.vmts(c,name);assert len(values)==1;cv=values[0]
  assert u32(c,cv-40)==u32(n,nv-40)==width
  own=[]
  for pe,vmt in [(c,cv),(n,nv)]:
   init=u32(pe,vmt-64)
   if not expected:
    # The cell stand-in borrows Count/Height. Its native list ancestor is retained.
    own.append([]);continue
   assert relocation_types(pe).get(vmt-64)==3
   assert image_bytes(pe,init,2)==b'\x0e\0' and u32(pe,init+2)==0 and u32(pe,init+6)==len(expected)
   offsets=[]
   for i in range(len(expected)):
    at=init+10+i*8;assert relocation_types(pe).get(at)==3
    slot=u32(pe,at);assert relocation_types(pe).get(slot)==3
    assert image_bytes(pe,u32(pe,slot),1)==b'\x11'
    offsets.append(u32(pe,at+4))
   assert offsets==expected;own.append(offsets)
  rows.append({'source_view':name,'compiled_vmt':cv,'native_vmt':nv,'instance_size':width,'own_array_offsets':expected,'source_credit':False,
   'contract':'Borrowed offsets and native width only. Native inheritance, RTTI, construction/destruction and allocation/copy/finalization remain native. CPU stand-ins own only their fixture allocations.'})
 return rows

def layout_negatives(c,n):
 checks=[]
 def corrupt(at,value):
  raw=bytearray(n.__data__);off=n.get_offset_from_rva(at-n.OPTIONAL_HEADER.ImageBase);raw[off:off+4]=struct.pack('<I',value);return load_pe(bytes(raw))
 init=u32(n,0x7d7108-64)
 for label,at,value in [('world_width',0x7d7108-40,104),('cell_width',0x7d6f48-40,28),('missing_world_array',init+6,3),('profile_array_offset',init+14+3*8,100)]:
  try:view_layout(c,corrupt(at,value))
  except(AssertionError,ValueError):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Invalid borrowed layout accepted: '+label)
 return checks

def fixture(out,cfg):
 cfg=copy.deepcopy(cfg);cfg.update(entry_point='TopologyGridChecks.dpr',output_image='TopologyGridChecks.exe');compile_pascal(out,cfg)
 r=subprocess.run([str(out/'src/build/TopologyGridChecks.exe')],capture_output=True,text=True,timeout=45);assert r.returncode==0,r.stdout+r.stderr
 words=next(x for x in r.stdout.splitlines()if x.startswith('checks ')).split()
 assert tuple(map(int,[words[1],words[3],words[5]]))==(570,597,506),r.stdout
 return {'program':'TopologyGridChecks','checks':570,'model_calls':597,'hook_calls':506,
 'scope':'Independent whole-grid count oracle, dirty/rectangle resets, temporary height/object changes and restoration, coordinate/truncation/layout fixtures. Explicit native passability/list models only. No natural game/save/replay execution.'}

def installed(r,n):
 m=json.loads((D/'recovered/project.json').read_bytes());layers=[x for x in m['pascal_layers']if x.get('module')=='save-replay-21-grid'];assert len(layers)==1
 layer=layers[0];assert layer['origin']=='recovered_pascal'and layer['source_directory']==UNIT
 assert layer['entry_point']=='TopologyGridProbe.dpr'and layer['output_image']=='TopologyGridProbe.dll'
 assert layer['sources']==[{'path':p,'sha256':h}for p,h in sorted(r['sources'].items())]
 assert layer['functions']==previous.layer_functions(r,'grid',n)
 return {'layers':1,'functions':COUNT,'status':'Exact full-body whitelist. No fixture VMT, native facade, allocator or new metadata installed.'}

def produce():
 gate=preserved_stage();targets=json.loads((EXP/'targets.json').read_bytes());assert len(targets)==len(set(targets.values()))==COUNT
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=r['functions'];assert len(rows)==COUNT and all(x['status']=='proved'for x in rows)
 for row in rows:
  code=bytes.fromhex(row['code']);native=bytes.fromhex(row['native']);assert len(code)==len(native)==row['size']
  row.update(name=row['map_symbol'].split('.',1)[1],carrier='grid',status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(native),instruction_sizes=[i.size for i in build.p.decode(code,row['compiled_va'])],compiled_finally_handlers=[names['System.@HandleFinally']])
  chunks=index['ranges'][str(row['va'])]['chunks'];row['native_chunks']=[{'start':x['start'],'end':x['end']}for x in chunks]
  row['indexed_bytes']=sum(x['end']-x['start']for x in chunks);row['outside_index_bytes']=row['size']-row['indexed_bytes'];assert row['outside_index_bytes']==0
  assert min(x['start']for x in chunks)==row['va']and max(x['end']for x in chunks)==row['va']+row['size']
  for key,other in index['ranges'].items():
   if int(key)!=row['va']:assert not any(x['start']<row['va']+row['size']and row['va']<x['end']for x in other['chunks'])
  assert previous.replay(code,row,c,previous.link_proof(row))==native
  # Installed grid bodies must not bind any new RTTI/typeinfo slots.
  assert all(p['kind']=='relative_branch'or(p['kind']=='image_memory'and p['native_target']in [0x7d93c8,0x7d9438,0x7d943c,0x7d9498,0x7d949c])for p in row['patches'])
 carrier={'group':'grid','entry_point':cfg['entry_point'],'output_image':cfg['output_image'],'functions':COUNT,
 'dependencies':previous.dependencies(rows,c,n,names,bindings,entries,targets),
 'negative_checks':previous.mutation_checks(rows,c),'borrowed_layouts':view_layout(c,n),'layout_negative_checks':layout_negatives(c,n),'fixture':fixture(out,cfg)}
 result={'schema':1,'module':'save-replay-21','functions':rows,'carriers':[carrier],'binding_names':r['binding_names'],'sources':sources(),'pins':r['pins'],'accepted_count':COUNT,'hard_full_native_byte_limit':LIMIT,
 'preserved_previous_verification':gate,'full_native_bytes':sum(x['size']for x in rows),'indexed_bytes':sum(x['indexed_bytes']for x in rows),'outside_index_bytes':0,'deferred':json.loads((EXP/'retained-native.json').read_bytes())}
 assert result['full_native_bytes']==result['indexed_bytes']==1806<=LIMIT
 return result,n

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
 if not args.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 r,n=produce();r['production_installation']=installed(r,n)
 if args.freeze:(EXP/'proof.json').write_bytes(encoded(r));(EXP/'inputs-sha256.json').write_bytes(encoded(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==json.loads(encoded(r))
 print(json.dumps({k:r[k]for k in ['accepted_count','full_native_bytes','indexed_bytes','outside_index_bytes']},indent=2))
if __name__=='__main__':main()
