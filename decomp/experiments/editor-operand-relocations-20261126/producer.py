"""Generate PE32 HIGHLOW records from typed fields of the paired, symbolized procedures."""
import importlib.util
import json
from pathlib import Path
import struct

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
REC='decomp/recovered/'
EXP=HERE.relative_to(ROOT).as_posix()+'/'
PREFIX='editor_witness_relocations/chunk_'
# Reuse the published composer's exact opaque-range, hash and predecessor checks.
spec=importlib.util.spec_from_file_location('editor_relocation_composer',HERE.parent/'reachable-operand-relocations-20261126/producer.py')
common=importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.PREFIX=PREFIX
common.EXP=EXP
require,read,digest=common.require,common.read,common.digest
compose,prior_manifest,pins=common.compose,common.prior_manifest,common.pins


def fields(reader):
    declarations=json.loads(reader(EXP+'declarations.json'))
    refs={}
    for proc in declarations['procedures']:
        base=proc['game']
        for instruction,offset,kind,section in proc['fields']:
            site=base+instruction+offset
            require(0<=instruction<proc['size'] and 0<offset<15 and site+4<=base+proc['size'] and
                    kind in ('address','memory') and site not in refs,'Invalid or overlapping typed field')
            refs[site]=(proc['name'],section,kind)
    rows=[]
    for location,base,instruction,offset in json.loads(reader(EXP+'placement.json')):
        site=base+instruction+offset
        name,section,kind=refs.pop(site)
        value=(3<<12)|(site&4095)
        expression=f'dw (3 << 12) | (({base:#x} + {instruction:#x} + {offset}) & 0xfff)'
        rows.append((location,f'{name} + {instruction:#x}, {kind} in {section}',kind,struct.pack('<H',value),expression))
    require(not refs,'Unplaced linker fields')
    return rows
