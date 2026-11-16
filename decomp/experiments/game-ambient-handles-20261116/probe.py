"""Bounded source probe for game sound manager factor callbacks."""
from pathlib import Path
import importlib.util,shutil,sys,tempfile,json
D=Path(__file__).resolve().parents[2]
spec=importlib.util.spec_from_file_location('stage65',D/'experiments/script-object-api-65/build.py')
b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
from graph_link import code_symbols
UNIT='pascal-game-ambient-handles-20261116'
API=json.loads((D/'experiments/game-ambient-handles-20261116/api.json').read_bytes())
n,index,m,pins=b.base.p.inputs();cfg=b.settings(m)
cfg.update(source_directory=UNIT,entry_point='AmbientProbe.dpr',output_image='AmbientProbe.dll')
archive=D.parent/'.local/game-ambient-handles';archive.mkdir(exist_ok=True)
out=Path(tempfile.mkdtemp(prefix='probe-',dir=archive))
shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build'))
c=b.base.carrier_compile.compile_carrier(out,cfg)
text=(out/UNIT/'build/AmbientProbe.map').read_text()
names={q['symbol']:q['address']for q in b.base.b.b.b.map_entries(text,c)}
symbols=code_symbols(text,c,'AmbientHandles',allow_methods=True)
for spec in API:
 va=spec['va'];label=spec['symbol']
 if len(sys.argv)>1 and sys.argv[1] not in label:continue
 at=names[label];chunk=index['ranges'][str(va)]['chunks'][0]
 native=b.image_bytes(n,va,chunk['end']-chunk['start'])
 compiled,graph=b.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
 print('\n',label,hex(va),'native',len(native),'compiled',len(compiled),flush=True)
 if len(sys.argv)>1:
  for i in b.decode(compiled,at):print(f'{i.address:08x} {i.mnemonic} {i.op_str}',flush=True)
print('archive',out)
