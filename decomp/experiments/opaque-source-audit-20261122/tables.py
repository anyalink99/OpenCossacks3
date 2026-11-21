"""Bind Pascal array declarations to independent native indexed readers."""
from pathlib import Path
import re
import struct
from capstone import Cs, CS_ARCH_X86, CS_MODE_32
from capstone.x86 import X86_OP_MEM
from recovery_opaque_audit import NUMBER_ARRAY

CRC = 'decomp/reference/delphi7/Source/Indy/IdHashCRC.pas'
UTF = 'decomp/recovered/pascal-glscene-data-01/common/PersistentClasses.pas'
SPECS = [
    ('CRC32Table', CRC, 0x8f465c, 'longword', 256, [(0x4a1390,61),(0x4a13d0,54)]),
    ('bytesFromUTF8', UTF, 0x8fb31c, 'byte', 256, [(0x89d580,160)]),
    ('offsetsFromUTF8', UTF, 0x8fb41c, 'cardinal', 6, [(0x89d580,160)]),
]

def recover(root, pe, manifest):
    native_base=pe.OPTIONAL_HEADER.ImageBase
    decoder=Cs(CS_ARCH_X86,CS_MODE_32)
    decoder.detail=True
    rows=[]
    for name,path,va,type_name,count,readers in SPECS:
        match,=[m for m in NUMBER_ARRAY.finditer((root/path).read_bytes()) if m[1].decode()==name]
        if match[2].lower().decode()!=type_name:raise ValueError('Changed table type: '+name)
        values=[int(x.strip().replace(b'$',b'0x'),0) for x in match[3].split(b',') if x.strip()]
        if len(values)!=count:raise ValueError('Changed table extent: '+name)
        width=1 if type_name=='byte' else 4
        if name=='CRC32Table':
            for index,value in enumerate(values):
                crc=index
                for _ in range(8):
                    crc=(crc>>1)^(0xedb88320 if crc&1 else 0)
                if value!=crc:raise ValueError('CRC polynomial mismatch')
        else:
            fn,=[f for layer in manifest['pascal_layers'] for f in layer['functions'] if f['va']==readers[0][0]]
            if not fn['map_symbol'].endswith('DecodeUTF8'):raise ValueError('UTF-8 consumer changed')
            readers=[(fn['va'],fn['size'])]
        witnesses=[]
        for address,extent in readers:
            code=pe.get_data(address-native_base,extent)
            instructions=list(decoder.disasm(code,address))
            uses=[i for i in instructions if any(o.type==X86_OP_MEM and o.mem.disp==va and o.size==width and
                  ((o.mem.index and o.mem.scale==width) or (width==1 and o.mem.base)) for o in i.operands)]
            if not uses:raise ValueError('Missing typed operand for '+name+' at '+hex(address))
            if name=='CRC32Table' and not any(i.mnemonic=='shr' and i.op_str.endswith(', 8') for i in instructions):
                raise ValueError('CRC reader lacks shift')
            witnesses.extend(i.address for i in uses)
        raw=b''.join(v.to_bytes(width,'little') for v in values)
        if raw!=pe.get_data(va-native_base,len(raw)):raise ValueError('Different table initializer')
        rows.append(dict(va=va,offset=pe.get_offset_from_rva(va-native_base),size=len(raw),source=path,
                         kind='typed_table',symbol=name,width=width,values=values,readers=witnesses))
    return rows
