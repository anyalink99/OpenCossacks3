"""Verify Delphi class ownership through actual VMT and DMT slots."""
from collections import defaultdict
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
META = v.D/'reference/delphi_metadata.json'
DMT = v.D/'experiments/vcl-control-message-dispatch-20261118/verify.py'
TABLE_INPUTS = (HERE/'dispatch_tables.py', META, DMT)


def verify_dispatch(compiled,native,mapped,rows):
    dispatch = v.load('_paired_virtual_method_table', DMT).dmt
    pe = compiled,native
    reloc = tuple(relocation_types(image) for image in pe)
    types = defaultdict(list)
    for record in read(META)['classes']:
        types[record['name'].casefold()].append(record)
    vmts = {}
    tables = {}
    for item in rows:
        cls = item['cls']
        symbol = item['symbol']
        pair = item['compiled_va'],item['va']
        width = item['width']
        expected = item['compiled_vmt'],item['vmt']
        require(mapped[1,symbol.casefold()]=={pair[0]} and symbol.split('.')[1].casefold()==cls.casefold(),
                'Different named Delphi method and owning class')
        if cls not in vmts:
            current = v.s.class_identity(compiled,native,cls)
            info, = types[cls.casefold()]
            require(current==expected and (info['vmt'],info['size'])==(expected[1],width),
                    'Different inherited class layout or native identity')
            for image,rel,at in zip(pe,reloc,current):
                require(rel.get(at-76)==3 and v.s.ptr(image,at-76)==at and v.s.ptr(image,at-40)==width,
                        'Different paired Delphi class reference or instance extent')
            vmts[cls] = current
        else:
            require(vmts[cls]==expected,'Conflicting class VMT owner')
        selector = item['slot']
        if item['style']=='vmt':
            addresses = tuple(at+selector for at in expected)
            require(all(rel.get(cell)==3 and v.s.ptr(image,cell)==entry
                        for image,rel,cell,entry in zip(pe,reloc,addresses,pair)),
                    'Different live Delphi virtual dispatch slot')
        else:
            require(item['style']=='dmt','Unknown Delphi dispatch table')
            if cls not in tables:
                tables[cls] = tuple(dispatch(image,at,rel) for image,at,rel in zip(pe,expected,reloc))
            objects = tuple(table[selector] for table in tables[cls])
            require(tuple(row['va'] for row in objects)==pair,'Different live Delphi dynamic dispatch slot')
            addresses = tuple(row['cell'] for row in objects)
        yield *pair,dict(kind='Paired Delphi dispatch slot and source class',symbol=symbol,
                         class_name=cls,instance_size=width,table=item['style'],slot=selector,
                         cells=list(addresses),compiled_vmt=expected[0],native_vmt=expected[1])
