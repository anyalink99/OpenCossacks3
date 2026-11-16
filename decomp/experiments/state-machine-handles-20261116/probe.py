"""Bounded source probe for claimed game state-machine handlers."""
from pathlib import Path
import importlib.util,shutil,sys,tempfile
D=Path(__file__).resolve().parents[2]
spec=importlib.util.spec_from_file_location('stage65',D/'experiments/script-object-api-65/build.py')
b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
from graph_link import code_symbols
UNIT='pascal-state-machine-handles-20261116'
SPECS=[('StateMachineHandles.StateMachineClear',0x6c3a18),
       ('StateMachineHandles.StateMachineClearStates',0x6c3a34),
       ('StateMachineHandles.StateMachineClearVariables',0x6c39fc),
       ('StateMachineHandles.StateMachineGetArgsCount',0x6c4e44),
       ('StateMachineHandles.StateMachineGetArgDataByInd',0x6c4f8c),
       ('StateMachineHandles.StateMachineGetArgIndByKey',0x6c4e70),
       ('StateMachineHandles.StateMachineGetStateIndByName',0x6c4cbc),
       ('StateMachineHandles.StateMachineExecuteState',0x6c3c08)]
n,index,m,pins=b.base.p.inputs();cfg=b.settings(m)
cfg.update(source_directory=UNIT,entry_point='StateProbe.dpr',output_image='StateProbe.dll')
archive=D.parent/'.local/state-machine-handles';archive.mkdir(exist_ok=True)
out=Path(tempfile.mkdtemp(prefix='probe-',dir=archive))
shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build'))
c=b.base.carrier_compile.compile_carrier(out,cfg)
text=(out/UNIT/'build/StateProbe.map').read_text()
names={q['symbol']:q['address']for q in b.base.b.b.b.map_entries(text,c)}
symbols=code_symbols(text,c,'StateMachineHandles',allow_methods=True)
for label,va in SPECS:
 at=names[label];chunk=index['ranges'][str(va)]['chunks'][0]
 native=b.image_bytes(n,va,chunk['end']-chunk['start'])
 compiled,graph=b.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
 print('\n',label,hex(va),'native',len(native),'compiled',len(compiled),flush=True)
 for i in b.decode(compiled,at):print(f'{i.address:08x} {i.mnemonic} {i.op_str}',flush=True)
print('archive',out)
