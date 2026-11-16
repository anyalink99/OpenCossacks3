"""Bounded source probe for game state-machine file and variable services."""
from pathlib import Path
import importlib.util,shutil,sys,tempfile
D=Path(__file__).resolve().parents[2]
spec=importlib.util.spec_from_file_location('stage65',D/'experiments/script-object-api-65/build.py')
b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
from graph_link import code_symbols
UNIT='pascal-state-machine-services-20261116'
SPECS=[('StateMachineServices.GetStateMachineFileName',0x6c3af4),
       ('StateMachineServices.StateMachineCurrentState',0x6c3ba8),
       ('StateMachineServices.StateMachineLoadFromFile',0x6c3ad0),
       ('StateMachineServices.StateMachineGlobalVariablesLoadFromStack',0x6c434c),
       ('StateMachineServices.StateMachineGlobalVariablesSaveToStack',0x6c437c),
       ('StateMachineServices.StateMachineLibraryCodeMD5Checksum',0x6c3ff8),
       ('StateMachineServices.StateMachineLibraryInstrMD5Checksum',0x6c3fe0),
       ('StateMachineServices.StateMachineGlobalVariablesLoadFromParser',0x6c4318),
       ('StateMachineServices.StateMachineGlobalVariablesSaveToParser',0x6c42e0),
       ('StateMachineServices.StateMachineGetArgKeyByInd',0x6c4ea4),
       ('StateMachineServices.StateMachineGetArgInfoByInd',0x6c4ef8),
       ('StateMachineServices.StateMachineSetArgDataByInd',0x6c4fbc)]
n,index,m,pins=b.base.p.inputs();cfg=b.settings(m)
cfg.update(source_directory=UNIT,entry_point='ServiceProbe.dpr',output_image='ServiceProbe.dll')
archive=D.parent/'.local/state-machine-services';archive.mkdir(exist_ok=True)
out=Path(tempfile.mkdtemp(prefix='probe-',dir=archive))
shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build'))
c=b.base.carrier_compile.compile_carrier(out,cfg)
text=(out/UNIT/'build/ServiceProbe.map').read_text()
names={q['symbol']:q['address']for q in b.base.b.b.b.map_entries(text,c)}
symbols=code_symbols(text,c,'StateMachineServices',allow_methods=True)
for label,va in SPECS:
 if len(sys.argv)>1 and sys.argv[1] not in label:continue
 at=names[label];chunk=index['ranges'][str(va)]['chunks'][0]
 native=b.image_bytes(n,va,chunk['end']-chunk['start'])
 compiled,graph=b.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
 print('\n',label,hex(va),'native',len(native),'compiled',len(compiled),flush=True)
 for i in b.decode(compiled,at):print(f'{i.address:08x} {i.mnemonic} {i.op_str}',flush=True)
print('archive',out)
