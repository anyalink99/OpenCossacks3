"""Source for the named zlib diagnostics, level tuning and PE file alignment."""
import json
from objects import ROOT,SRC,Object,blob,require
from enumerations import discover

HERE='decomp/experiments/data-section-20261122/additional.py'
ENUM='decomp/recovered/source-initialized-data/enum-names.json'
def objects(pe,sec,relocs,refs,authoring=False):
    result=[]
    enum_source=json.loads((ROOT/ENUM).read_bytes())
    independently_found=[row for row in discover(pe,relocs,refs) if refs.get(row['va'])]
    if not authoring:require(enum_source==independently_found,'Delphi enum members, base, extent or literal pool changed')
    for row in enum_source:
        va=row['va'];r=Object(va,row['unit']+'.'+row['type'],'Delphi enum names',ENUM)
        pos=row['pool'];r.witnesses=[row['rtti'],*refs[va]]
        locations={}
        for item in row['members']:
            locations[item]=pos
            pos=((pos+len(item)+4)&~3)+8
        order=row.get('order',row['members'])
        require(len(order)==len(row['members']),'Changed fixed enum table extent')
        for item in order:r.nums('I',[locations[item]],item)
        result.append(r)

    version='1.0.4'
    strings={0x8f3f90:' deflate '+version+' Copyright 1995-1996 Jean-loup Gailly ',
             0x8f403d:version,0x8f4048:version,
             0x8f404e:'unknown compression method',0x8f4069:'invalid window size',
             0x8f407d:'incorrect header check',0x8f4094:'need dictionary',0x8f40a4:'incorrect data check',
             0x8f40bc:' inflate '+version+' Copyright 1995-1996 Mark Adler ',
             0x8f42d8:'oversubscribed dynamic bit lengths tree',0x8f4300:'incomplete dynamic bit lengths tree',
             0x8f4324:'oversubscribed literal/length tree',0x8f4347:'incomplete literal/length tree',
             0x8f4540:'invalid block type',0x8f4553:'invalid stored block lengths',
             0x8f4570:'too many length or distance symbols',0x8f4594:'invalid bit length repeat',
             0x8f45b0:'invalid literal/length code',0x8f45cc:'invalid distance code',
             0x8f4628:'invalid distance code',0x8f463e:'invalid literal/length code'}
    for va,message in strings.items():
        r=Object(va,message.strip(),'zlib',HERE)
        if 'Copyright' in message:
            require(pe.__data__.count(message.encode()+b'\0')==1,'Ambiguous version banner')
        else:require(any(0x497000<=a<0x4a1000 for a in refs.get(va,[])),'Missing codec call site')
        r.string(message.encode());r.zero(1,'C string terminator')
        r.witnesses=refs.get(va,[])[:4];result.append(r)
    level=Object(0x8f3fc5,'configuration_table','zlib',HERE)
    config=[(0,0,0,0),(4,4,8,4),(4,5,16,8),(4,6,32,32),(4,4,16,16),
            (8,16,32,32),(8,16,128,128),(8,32,128,256),(32,128,258,1024),(32,258,258,4096)]
    targets={'stored':0x498f80,'fast':0x499104,'slow':0x49945c}
    for i,params in enumerate(config):
        routine='stored' if i==0 else 'fast' if i<=3 else 'slow'
        require(level.va+12*i+8 in relocs,'Missing compression strategy relocation')
        level.nums('H',params,'good length, max lazy, nice length, max chain')
        level.nums('I',[targets[routine]],'deflate_'+routine)
    result.append(level)
    alignment=pe.OPTIONAL_HEADER.FileAlignment
    size=sec.Misc_VirtualSize
    end=(size+alignment-1)//alignment*alignment
    require(end==sec.SizeOfRawData and size<end,'Unexpected linker alignment')
    r=Object(pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+size,'PE file alignment','PE alignment',HERE)
    r.zero(end-size,'round initialized section size to FileAlignment');result.append(r)
    return result
