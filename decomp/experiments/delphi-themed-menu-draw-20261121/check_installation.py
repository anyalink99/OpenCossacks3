"""Compile the installed menu carrier and restore only its two fixed slots."""
from pathlib import Path
from shutil import copyfile
import sys
from tempfile import TemporaryDirectory

from verify import exp, home, read, root, v

sys.path.insert(0,str(exp/'fixed-map-bindings-127'))
from install import build_function


def main():
    project=v.D/'recovered'
    manifest=read(project/'project.json')
    layer,=(q for q in manifest['pascal_layers'] if q.get('module')==home.name+'-01')
    fixture={**manifest,'pascal':None,'pascal_layers':[layer]}
    baseline=(v.D/'game/cossacks.exe').read_bytes()
    slots=bytearray(baseline)
    for row in layer['functions']:
        base,size=row['file_offset'],row['size']
        slots[base:base+size]=b'\xcc'*size
    with TemporaryDirectory(prefix='menu-proof-',dir=root/'.local') as folder:
        stage=Path(folder)
        for row in layer['sources']:
            path=Path(row['path'])
            (stage/path).parent.mkdir(parents=True,exist_ok=True)
            copyfile(project/path,stage/path)
        for key in ('compiler','library_directory'):
            layer[key]=str((project/layer[key]).resolve())
        for key in ('libraries','compiler_support'):
            layer[key]=[{**row,'path':str((project/row['path']).resolve())} for row in layer.get(key,[])]
        install=build_function().keywords['apply_pascal']
        counters,data=install(stage,fixture,slots,False)
    assert len(layer['functions'])==2 and counters['pascal_recompiled_bodies']==2
    assert data is None and slots==baseline
    print('Fixed-slot production callback restored both exact Pascal menu bodies')


if __name__=='__main__':
    main()
