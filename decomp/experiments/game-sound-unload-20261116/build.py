"""Exact Pascal/MAP/CFG/ABI/link proof for game sound unloading."""
import importlib.util,json,shutil,sys,tempfile
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Enabled assertions required')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_sound_properties_base65',D/'experiments/script-object-api-65/build.py')
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
from address_link import image_bytes,sha,decode,replay_link
from graph_link import code_symbols
UNIT='pascal-game-sound-unload-20261116';MODULE='game-sound-unload-20261116'
ENC=lambda v:(json.dumps(v,indent=2,sort_keys=True)+'\n').encode()
read=lambda name:json.loads((EXP/name).read_bytes())

def link_proof(q):
 return dict(schema=1,native_va=q['va'],**{k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})

def run():
 n,index,m,pins=base.base.p.inputs();cfg=base.settings(m)
 cfg.update(source_directory=UNIT,entry_point='SoundProbe.dpr',output_image='SoundProbe.dll')
 archive=ROOT/'.local/game-sound-unload';archive.mkdir(exist_ok=True)
 out=Path(tempfile.mkdtemp(prefix='proof-',dir=archive))
 for folder in [UNIT]:
  shutil.copytree(D/'recovered'/folder,out/folder,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=base.base.carrier_compile.compile_carrier(out,cfg)
 text=(out/UNIT/'build/SoundProbe.map').read_text()
 names={q['symbol']:q['address']for q in base.base.b.b.b.map_entries(text,c)}
 symbols=code_symbols(text,c,'SoundUnload',allow_methods=True)
 bindings={names[k]:v for k,v in read('targets.json').items()if k in names}
 layouts=[]
 for name,size in [('TSoundSourceView',0x48),('TSoundEngineView',4),('TSoundManagerView',4),('TSoundNameMapView',4),('TSoundSampleListView',0x34),('TSoundLibraryView',0x10),('TSoundLibraryListView',4),('TSoundAssetView',0x7c),('TAmbientEntryView',0x14),('TAmbientEntryListView',4),('TAmbientGroupView',0xc),('TAmbientGroupsView',0x14),('TSubManagerView',0x8c),('TScriptRootView',0x50)]:
  vmts=base.base.meta.vmts(c,name)
  if vmts:
   cv,=vmts
   assert int.from_bytes(image_bytes(c,cv-40,4),'little')==size
   layouts.append(dict(class_name=name,source_borrowed_extent=size,compiled_vmt=cv,source_vmt_installed=False,native_owning_lifetime_verified=False))
 rows=[]
 for spec in read('api.json'):
  label,va=spec['symbol'],spec['va'];at=names[label]
  chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
  raw,ng=base.bound(n,va,chunks[0]['end'],0x404d1c)
  code,cg=base.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
  assert not ng['frames'] and not cg['frames'] and len(raw)==chunks[0]['end']-va
  patches=base.base.p.prove_body(code,at,c,raw,va,n,bindings,finally_handlers=[0x404d1c])
  q=dict(name=label.split('.',1)[1],symbol=label,map_symbol=label,va=va,compiled_va=at,size=len(code),indexed_bytes=len(raw),outside_index_bytes=0,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,patches=patches,status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],compiled_finally_handlers=[],native_chunks=chunks)
  assert replay_link(code,at,c,va,link_proof(q))==raw
  rows.append(q);print('MATCH',hex(va),len(raw),flush=True)
 report=dict(schema=1,module=MODULE,functions=rows,layouts=layouts,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},native_boundaries=[dict(symbol=k,native_va=v,prefix_sha256=sha(image_bytes(n,v,16)),source_credit=0,body_installed=False)for k,v in sorted(read('targets.json').items())if k in names])
 (archive/'last.json').write_bytes(ENC(dict(archive=str(out),report=report)))
 return report,n

if __name__=='__main__':
 report,_=run();print(json.dumps(dict(matched=len(report['functions']),indexed_bytes=sum(q['indexed_bytes']for q in report['functions']))))
