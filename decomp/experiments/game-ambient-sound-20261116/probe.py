"""Bounded source probe for game ambient sound script properties."""
from pathlib import Path
import importlib.util,shutil,sys,tempfile,json
D=Path(__file__).resolve().parents[2]
spec=importlib.util.spec_from_file_location('stage65',D/'experiments/script-object-api-65/build.py')
b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
from graph_link import code_symbols
UNIT='pascal-game-ambient-sound-20261116'
VAS=[0x6bb774,0x6bb650,0x6bb620,0x6bb5f0,0x6bb5c0,0x6bb754,0x6bb4d0,
     0x6bb6e8,0x6bb6b8,0x6bb680,0x6bb720,0x6bb790,0x6bb638,0x6bb608,
     0x6bb5d8,0x6bb5a8,0x6bb738,0x6bb7bc,0x6bb3c0,0x6bb6d0,0x6bb6a0,
     0x6bb668,0x6bb708]
CAT={int(q['addr'],16):q['name']for q in json.loads((D.parent/'derived/function_categories.json').read_bytes())['functions']}
n,index,m,pins=b.base.p.inputs();cfg=b.settings(m)
cfg.update(source_directory=UNIT,entry_point='AmbientProbe.dpr',output_image='AmbientProbe.dll')
archive=D.parent/'.local/game-ambient-sound';archive.mkdir(exist_ok=True)
out=Path(tempfile.mkdtemp(prefix='probe-',dir=archive))
shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build'))
c=b.base.carrier_compile.compile_carrier(out,cfg)
text=(out/UNIT/'build/AmbientProbe.map').read_text()
names={q['symbol']:q['address']for q in b.base.b.b.b.map_entries(text,c)}
symbols=code_symbols(text,c,'AmbientSoundCallbacks',allow_methods=True)
for va in VAS:
 label='AmbientSoundCallbacks.'+CAT[va]
 if len(sys.argv)>1 and sys.argv[1] not in label:continue
 at=names[label];chunk=index['ranges'][str(va)]['chunks'][0]
 native=b.image_bytes(n,va,chunk['end']-chunk['start'])
 compiled,graph=b.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
 print('\n',label,hex(va),'native',len(native),'compiled',len(compiled),flush=True)
 if len(sys.argv)>1:
  for i in b.decode(compiled,at):print(f'{i.address:08x} {i.mnemonic} {i.op_str}',flush=True)
print('archive',out)
