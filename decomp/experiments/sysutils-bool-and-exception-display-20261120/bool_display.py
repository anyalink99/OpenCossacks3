"""Bind SysUtils's typed Boolean arrays and the retained System output fields."""
from pathlib import Path
import re

from address_link import ansi_literal, has_relocation, resource_string_identity
from trial import digest, read, require, v
from runtime_slots import INPUTS as RTL_INPUTS, SOURCE, UPSTREAM, SYSTEM, call, slot, storage

INPUTS = Path(__file__).resolve(), *RTL_INPUTS


def literal(text, images, addresses):
    raw = b'\xff'*4 + len(text).to_bytes(4,'little') + text + b'\0'
    require(all(ansi_literal(pe,at)==raw for pe,at in zip(images,addresses)), 'Different Delphi string literal')
    return dict(kind='Identical Delphi AnsiString records',text=text.decode('ascii'))


def display_bindings(compiled, native, mapped, idr, rows):
    images=compiled,native
    source=SOURCE.read_text(encoding='latin1')
    system=SYSTEM.read_text(encoding='latin1')
    require(digest(SOURCE)==read(UPSTREAM)['sources'][SOURCE.name]['sha256'], 'Changed Delphi SysUtils source')
    entries={a for vals in idr.values() for a in vals}
    for r in rows:
        a,b=r['va'],r['va']+r['size']
        require(idr[r['original_symbol']]=={a} and not any(a<x<b for x in entries), 'Ambiguous SysUtils code owner')

    roots=mapped[1,'sysutils.verifyboolstrarray'],idr['sysutils.verifyboolstrarray']
    for name,tw,at,default,descriptor in (
        ('TrueBoolStrs',0x01,0x11,b'True',(0x406EF8,0x40BA5C)),
        ('FalseBoolStrs',0x38,0x48,b'False',(0x406F1C,0x40BA80)),
    ):
        label=default.decode('ascii')
        require(f'{name}: array of String;' in source and f'SetLength({name}, 1);' in source
                and f'{name}[0] := Default{label}BoolStr;' in source and
                re.search(rf"Default{label}BoolStr\s*=\s*'{label}';",source), 'Different Boolean string initialization')
        writer=[]
        for pe,vals in zip(images,roots):
            owner,=vals
            a=slot(pe,owner+tw)
            require(slot(pe,owner+at)==a, 'Boolean reader and SetLength use different arrays')
            storage(pe,a)
            writer.append(a)
        require(mapped[2,'sysutils.'+name.casefold()]=={writer[0]}, 'Wrong Boolean string array MAP owner')
        yield *writer,dict(kind='Matched open array reader and SetLength target',symbol=name,element='AnsiString')

        descriptors=[]
        for pe,vals,at_ptr in zip(images,roots,descriptor):
            owner,=vals
            require(slot(pe,owner+at+11)==at_ptr, 'Different bound dynamic array TypeInfo cell')
            rtti=slot(pe,at_ptr)
            raw=v.image_bytes(pe,rtti,33)
            require(raw[:2]==b'\x11\x03' and raw[5:9]==b'\x04\0\0\0' and raw[13:17]==b'\x48\0\0\0'
                    and raw[21:30]==b'\x08SysUtils', 'Not the Delphi SysUtils array-of-string TypeInfo')
            elem=slot(pe,rtti+9)
            require(slot(pe,rtti+17)==elem and v.image_bytes(pe,slot(pe,elem),8)==b'\x0a\x06String',
                    'Dynamic Boolean conversion array has a different element type')
            descriptors.append(dict(typeinfo=rtti,element=elem,type_name=raw[2:5].decode('ascii')))
        yield *descriptor,dict(kind='Relocated Delphi tkDynArray with a verified four-byte AnsiString element',
                               symbol=name,records=descriptors)
        addresses=(0x407C84,0x40CAB8) if label=='True' else (0x407C94,0x40CAC8)
        yield *addresses,literal(default,images,addresses)

    pair=0x423144,0x8F2864
    require("cSimpleBoolStrs: array [boolean] of String = ('0', '-1');" in source
            and mapped[2,'sysutils.csimpleboolstrs']=={pair[0]}, 'Different Boolean string table')
    for i,text in enumerate((b'0',b'-1')):
        literal(text,images,tuple(slot(pe,at+4*i) for pe,at in zip(images,pair)))
    yield *pair,dict(kind='Two Boolean alternatives of the pinned AnsiString type',values=['0','-1'])

    pair=0x407DAC,0x40CBE0
    require('Value := LResult <> 0' in source and all(
        v.image_bytes(pe,at,4)==bytes(4) and not has_relocation(pe,at,4) for pe,at in zip(images,pair)),
        'Different numeric zero operand')
    yield *pair,dict(kind='Exact single-precision zero constant in the floating comparison')

    extended=0x4098F4,0x40EB0C
    require('function TryStrToFloat(const S: string; out Value: Extended): Boolean;' in source
            and extended[0] in mapped[1,'sysutils.trystrtofloat'] and extended[1] in idr['sysutils.trystrtofloat'],
            'Different Extended overload')
    bodies=[]
    pchar=mapped[1,'system.@lstrtopchar'],idr['system.@lstrtopchar']
    for pe,at,converter,known in zip(images,extended,(0x409744,0x40E95C),pchar):
        raw=bytearray(v.image_bytes(pe,at,25))
        require(known=={call(pe,at+8)} and call(pe,at+0x11)==converter and raw[15:17]==b'\x33\xc9'
                and raw[-3:]==b'\x5e\x5b\xc3', 'Wrong Extended formatter ABI in TryStrToFloat')
        raw[9:13]=raw[0x12:0x16]=bytes(4)
        bodies.append(raw)
    require(bodies[0]==bodies[1], 'Extended overload body differs')
    yield *extended,dict(kind='Matched string conversion and fvExtended formatter ABI')

    console=mapped[1,'system.writeerrormessage'],idr['system.writeerrormessage']
    for name,off,opcode,system_use,sysutils_use,roots in (
        ('IsConsole',3,b'\x80\x3d','if IsConsole then','if IsConsole then',(0x42366C,0x8FC8A0)),
        ('Output',31,b'\xb8','with TTextRec(Output) do','Flush(Output)',(0x423540,0x8FBF68)),
    ):
        require(system_use in system and sysutils_use in source, 'Different console and file writer plan')
        addresses=[]
        for pe,vals in zip(images,console):
            owner,=vals
            require(v.image_bytes(pe,owner+off-len(opcode),len(opcode))==opcode,
                    'Different System console writer operand')
            addresses.append(slot(pe,owner+off))
        require(mapped[2,'system.'+name.casefold()]=={addresses[0]}, 'Wrong Delphi console writer field')
        require(tuple(slot(pe,at) for pe,at in zip(images,roots))==tuple(addresses),
                'Exception display and System writer consume different console or output slots')
        yield *roots,dict(kind='Paired console output operands in System.WriteErrorMessage',symbol=name,
                         system_slots=addresses)

    title=0x423514,0x8FBE4C
    modules=mapped[2,'sysinit.hinstance'],{0x8FD668}
    for pe,at,mod in zip(images,title,modules):
        identity=resource_string_identity(pe,slot(pe,at))
        require(identity and mod=={identity[0]} and identity[1]=={0:'Application Error'},
                'Different title resource or module identity')
    yield *title,dict(kind='Same exception dialog title resource and module',text='Application Error')
    yield next(iter(modules[0])),next(iter(modules[1])),dict(kind='HInstance of the matching Windows resource')
    sline=0x40BB4C,0x410DAC
    require('WriteFile(GetStdHandle(STD_ERROR_HANDLE), sLineBreak, 2' in source and
            all(v.image_bytes(pe,at,2)==b'\r\n' and not has_relocation(pe,at,2)
                for pe,at in zip(images,sline)), 'Different stderr line terminator')
    yield *sline,dict(kind='Two-byte CRLF passed to Win32 WriteFile')
