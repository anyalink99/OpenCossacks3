"""Compile the claimed game-object wrapper candidates and show the exact delta."""
from pathlib import Path
import importlib.util, shutil, sys, tempfile

D=Path(__file__).resolve().parents[2]
spec=importlib.util.spec_from_file_location('stage65',D/'experiments/script-object-api-65/build.py')
b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
from graph_link import code_symbols

UNIT='pascal-game-object-handles-20261116'
SPECS=[('GameObjectHandles.GetGameObjectUseCameraCollisionByHandle',0x652534),
       ('GameObjectHandles.SetGameObjectUseCameraCollisionByHandle',0x652574)]

n,index,m,pins=b.base.p.inputs()
cfg=b.settings(m)
cfg.update(source_directory=UNIT,entry_point='HandleProbe.dpr',output_image='HandleProbe.dll',unit_directories=['pascal-script-object-api-65'])
archive=D.parent/'.local/game-object-handles';archive.mkdir(exist_ok=True)
out=Path(tempfile.mkdtemp(prefix='probe-',dir=archive))
shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build'))
shutil.copytree(D/'recovered/pascal-script-object-api-65',out/'pascal-script-object-api-65',ignore=shutil.ignore_patterns('build'))
c=b.base.carrier_compile.compile_carrier(out,cfg)
text=(out/UNIT/'build/HandleProbe.map').read_text()
names={q['symbol']:q['address'] for q in b.base.b.b.b.map_entries(text,c)}
symbols=code_symbols(text,c,'GameObjectHandles',allow_methods=True)
for label,va in SPECS:
 at=names[label];chunk=index['ranges'][str(va)]['chunks'][0]
 native=b.image_bytes(n,va,chunk['end']-chunk['start'])
 compiled,graph=b.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
 print('\n',label,hex(va),'native',len(native),'compiled',len(compiled),flush=True)
 for i in b.decode(compiled,at):print(f'{i.address:08x} {i.mnemonic} {i.op_str}',flush=True)
print('archive',out)
