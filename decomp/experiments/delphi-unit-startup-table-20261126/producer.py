"""Resolve the ordered Delphi unit startup/finalization table from its source-level names."""
import importlib.util
import json
from pathlib import Path
import re
import struct

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXP=HERE.relative_to(ROOT).as_posix()+'/'
REC='decomp/recovered/'
PREFIX='delphi_startup_units/chunk_'
TABLE=0x8F0B48
TABLE_OFFSET=0x4EFF48
spec=importlib.util.spec_from_file_location('startup_composer',HERE.parent/'reachable-operand-relocations-20261126/producer.py')
common=importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.PREFIX=PREFIX
common.EXP=EXP
require,read,digest=common.require,common.read,common.digest
compose,prior_manifest,pins=common.compose,common.prior_manifest,common.pins


def fields(reader):
    units=json.loads(reader(EXP+'units.json'))
    package=json.loads(reader(REC+'source-resource-section/PACKAGEINFO.json'))
    require(len(units)==len(package['units']) and len(set(name.lower() for name in units))==len(units),
            'Invalid unit order or package member count')
    require(units[-1]=='cossacks','Unexpected program unit')
    idr=reader('derived/cossacks_idr.map').decode('latin1')
    symbols={}
    for name,va in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+\.(?:Initialization|Finalization))_([0-9A-Fa-f]{8})\s*$',idr,re.M|re.I):
        key=name.lower()
        require(key not in symbols or symbols[key]==int(va,16),'Ambiguous lifecycle routine '+name)
        symbols[key]=int(va,16)
    catalog=json.loads(reader('decomp/reference/native_index_v2.json'))['rows']
    known={r['va']:{n.lower() for n in r['names']} for r in catalog}
    entries=[]; pointers=set()
    def dword(at,name,value,pointer=False):
        entries.append((TABLE_OFFSET+at,name,'unit table',struct.pack('<I',value),f'dd {value:#x}'))
        if pointer:pointers.add(at)
    dword(0,'PackageInfoTable.UnitCount',len(units))
    dword(4,'PackageInfoTable.UnitInfo',TABLE+8,True)
    for i,unit in enumerate(units):
        for k,member in enumerate(('Initialization','Finalization')):
            name=unit+'.'+member
            at=8+i*8+k*4
            if i==len(units)-1 and k==0:
                require(name.lower() not in symbols,'Program unexpectedly has unit initialization')
                dword(at,name,0)
            else:
                va=symbols[name.lower()]
                require(name.lower() in known[va],'Lifecycle address differs between IDR and the native catalog')
                dword(at,name,va,True)
    words=json.loads(reader(EXP+'linker-placement.json'))
    require(len({delta for _,delta in words})==len(words) and set(delta for _,delta in words)==pointers,
            'Incomplete linker coverage of unit table pointers')
    for offset,delta in words:
        value=(3<<12)|((TABLE+delta)&4095)
        entries.append((offset,f'PackageInfoTable pointer at +{delta:#x}','HIGHLOW',struct.pack('<H',value),
                        f'dw (3 << 12) | (({TABLE:#x} + {delta:#x}) & 0xfff)'))
    return sorted(entries)


def check_consumer(native):
    # Delphi emits mov eax,@PackageInfoTable; call SysInit.@InitExe when it enters the program.
    site=0x4f0e18
    require(native[site:site+6]==b'\xb8'+struct.pack('<I',TABLE)+b'\xe8','Different entry table binding')
    dest=site+0x400c00+10+struct.unpack_from('<i',native,site+6)[0]
    require(re.search(rb'\s_Unit1\.@InitExe_'+f'{dest:08X}'.encode()+rb'\s',read('derived/cossacks_idr.map')),
            'Unexpected runtime unit initialization consumer')
