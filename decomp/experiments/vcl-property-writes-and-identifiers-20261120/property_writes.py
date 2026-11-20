"""Witness VCL typed identifier tables and the Longint writer overload."""
from pathlib import Path
import re

from address_link import ansi_literal, relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
ABI_PATH = BASE / 'ds-array-support-20261117/runtime_abi.py'
NORMALIZED = BASE / 'save-replay-01/runtime_identity.py'
CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
D = v.D / 'recovered/pascal-vcl-142'
REG = v.load('_vcl_props_extent',REG_PATH)
ABI = v.load('_vcl_props_writer',ABI_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH,ABI_PATH,NORMALIZED,CLASSES,D/'Graphics.pas',D/'Controls.pas')
prove_owner = REG.prove_owner


def identifier_tables(compiled,native,mapped):
    images = compiled,native
    relocs = tuple(relocation_types(pe) for pe in images)
    require(re.search(r'TIdentMapEntry = record\s*Value: Integer;\s*Name: String;\s*end;',
                      CLASSES.read_text(encoding='latin1')), 'Delphi TIdentMapEntry layout differs')
    for unit, name, native_at in (('Graphics','Colors',0x8F3240),('Graphics','FontCharsets',0x8F33E0),
                                   ('Controls','Cursors',0x8F3E64)):
        source = (D/(unit+'.pas')).read_text(encoding='latin1')
        tail, = re.findall(r'\b'+name+r': array\[0\.\.(\d+)\] of TIdentMapEntry = ',source)
        block = re.search(r'\b'+name+r': array\[0\.\.\d+\] of TIdentMapEntry = \((.*?)\);',source,re.S)
        declared = re.findall(r"Value:\s*([\w-]+);\s*Name:\s*'([^']+)'",block.group(1))
        require(len(declared)==int(tail)+1, 'Typed identifier table declaration changed: '+name)
        ca, = mapped[2,f'{unit}.{name}'.casefold()]
        values = []
        for i,(value,label) in enumerate(declared):
            data = []
            chars = label.encode('ascii')
            expected = bytes.fromhex('ffffffff')+len(chars).to_bytes(4,'little')+chars+b'\0'
            for pe,rel,at in zip(images,relocs,(ca,native_at)):
                pos = at+8*i
                data.append(v.s.ptr(pe,pos))
                require(rel.get(pos+4)==3 and pos not in rel and ansi_literal(pe,v.s.ptr(pe,pos+4))==expected,
                        'Relocated identifier table entry differs: '+label)
            require(data[0]==data[1] and (not value.lstrip('-').isdigit() or data[0]==int(value)&0xffffffff),
                    'Native identifier table value differs: '+label)
            values.append([label,data[0]])
        yield ca,native_at,dict(kind='Complete typed Delphi identifier map with native matching string relocations', table=name,
                                width=8, entries=values)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'],row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()]=={na},'Native property output entry differs: '+symbol)
        yield ca,na,dict(kind='Paired Delphi MAP and native property owner',symbol=symbol)
    yield from identifier_tables(compiled,native,mapped)
    symbol = 'classes.twriter.writeinteger'
    ca,na = 0x41FC50,0x42C238
    require(ca in mapped[1,symbol] and na in idr[symbol] and
            'procedure TWriter.WriteInteger(Value: Longint);' in CLASSES.read_text(encoding='latin1'),
            'Longint writer overload identity differs')
    upper = v.code_symbols(map_text,compiled,'Classes',allow_methods=True)[ca]['upper_bound']
    code, _ = v.s.managed.bounded(compiled,ca,upper,0)
    ref, _ = v.s.managed.bounded(native,na,na+upper-ca,0)
    require(len(code)==len(ref),'Longint writer native extent differs')
    yield ca,na,dict(kind='Unique complete TWriter.WriteInteger(Longint) identity',**ABI.unique(code,ca,compiled,native,na))
