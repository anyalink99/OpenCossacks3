"""Verify retained Delphi exception and formatting runtime bindings."""
from pathlib import Path
import re

from address_link import has_relocation, relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import digest, read, require, v

HERE = Path(__file__).resolve().parent
SOURCE = v.D/'recovered/pascal-fast-rtl-123/SysUtils.pas'
UPSTREAM = SOURCE.parent/'upstream.json'
RTL = v.D/'reference/delphi7/Source/Rtl/Sys'
SYSTEM = RTL/'System.pas'
VARIANTS = RTL/'Variants.pas'
INPUTS = HERE/'runtime_slots.py', SOURCE, UPSTREAM, SYSTEM, VARIANTS


def slot(image, at):
    require(relocation_types(image).get(at)==3, 'Expected a Delphi HIGHLOW relocation')
    return v.s.ptr(image, at)


def call(image, at):
    code = v.image_bytes(image, at, 5)
    require(code[0] == 0xE8, 'Expected a direct Delphi call')
    return at+5+int.from_bytes(code[1:],'little',signed=True)


def storage(image, at):
    rva = at-image.OPTIONAL_HEADER.ImageBase
    sec = image.get_section_by_rva(rva)
    require(sec and 0 <= rva-sec.VirtualAddress <= sec.Misc_VirtualSize-4
            and sec.Characteristics & 0x80000000 and not sec.Characteristics & 0x20000000,
            'Expected a writable Delphi runtime slot')


def runtime_bindings(compiled, native, mapped, idr, rows):
    images = compiled, native
    source = SOURCE.read_text(encoding='latin1')
    system = SYSTEM.read_text(encoding='latin1')
    variant = VARIANTS.read_text(encoding='latin1')
    require(digest(SOURCE)==read(UPSTREAM)['sources'][SOURCE.name]['sha256'],
            'Different pinned Delphi SysUtils source')
    entries = {a for values in idr.values() for a in values}
    for row in rows:
        start,end=row['va'],row['va']+row['size']
        require(idr[row['original_symbol']]=={start} and not any(start<a<end for a in entries),
                'Ambiguous SysUtils native owner')

    module = mapped[2,'sysinit.hinstance'], {0x8FD668}
    for name,ca,va,expected in (
        ('SAbstractError',0x42352C,0x8FBEB8,'Abstract Error'),
        ('SOutOfMemory',0x423518,0x8FBE60,'Out of memory'),
        ('SInvalidPointer',0x423610,0x8FC5C0,'Invalid pointer operation'),
    ):
        require('@'+name in source, 'Different SysUtils exception resource use')
        records = [resource_string_identity(pe,slot(pe,at)) for pe,at in zip(images,(ca,va))]
        require(all(record and allowed=={record[0]} and record[1]=={0:expected}
                    for record,allowed in zip(records,module)), 'Different Delphi exception resource')
        yield ca,va,dict(kind='Same Delphi exception resource text and module owner',symbol=name,text=expected)

    for name,ca,va in (('EAbstractError',0x406D88,0x40B814),('EOutOfMemory',0x4065C4,0x40B050),
                      ('EInvalidPointer',0x406A4C,0x40B4D8),('Exception',0x4064AC,0x40AF14)):
        require(tuple(slot(pe,at) for pe,at in zip(images,(ca,va)))==
                tuple(v.s.class_identity(compiled,native,name)), 'Different typed exception VMT cell')
        yield ca,va,dict(kind='Relocated paired Delphi exception VMT and RTTI',class_name=name)

    roots = mapped[1,'sysutils.initexceptions'],idr['sysutils.initexceptions']
    owners = tuple(next(iter(a)) for a in roots)
    require(all(len(a)==1 for a in roots),'Ambiguous exception initialization owner')
    for name,off,class_name in (('OutOfMemory',0x13,'EOutOfMemory'),('InvalidPointer',0x2A,'EInvalidPointer')):
        require(f'{name} := {class_name}.CreateRes(' in source and f'{name}.AllowFree := True;' in source,
                'Different paired exception object lifecycle')
        addresses = []
        for pe,at in zip(images,owners):
            require(v.image_bytes(pe,at+off-1,1)==b'\xa3', 'Expected exception object store')
            addresses.append(slot(pe,at+off))
            storage(pe,addresses[-1])
        require(mapped[2,'sysutils.'+name.casefold()]=={addresses[0]}, 'Wrong exception object MAP slot')
        yield *addresses,dict(kind='Paired exception constructor and cleanup global',symbol=name,class_name=class_name)

    hooks = (
        ('ErrorProc','ErrorHandler',0x2F,0x35,False),
        ('ExceptProc','ExceptHandler',0x3A,0x40,False),
        ('ExceptClsProc','GetExceptionClass',0x52,0x58,False),
        ('ExceptObjProc','GetExceptionObject',0x5D,0x63,False),
        ('AssertErrorProc','AssertErrorHandler',0x6E,0x68,True),
        ('AbstractErrorProc','AbstractErrorHandler',0x7B,0x75,True),
        ('ExceptionClass','Exception',0x45,0x4B,False),
    )
    for name,producer,off,value_off,eax_source in hooks:
        require(re.search(r'\b'+name+r' := @?'+producer+r';',source) and
                re.search(r'(?im)^\s*'+name+r'\s*:',system), 'Different RTL exception hook declaration or role')
        classes = name=='ExceptionClass'
        if classes:
            expected = ({0x4064AC},{0x40AF14})
        else:
            expected = mapped[1,'sysutils.'+producer.casefold()],idr['sysutils.'+producer.casefold()]
        aliases = []
        for pe,owner,names in zip(images,owners,expected):
            require(v.image_bytes(pe,owner+off-(2 if eax_source else 1),2 if eax_source else 1)
                    == (b'\x8b\x15' if eax_source else b'\xa1') and
                    names=={slot(pe,owner+value_off)}, 'Different retained RTL hook writer')
            if eax_source:
                require(v.image_bytes(pe,owner+value_off-1,1)==b'\xb8' and
                        v.image_bytes(pe,owner+off+4,2)==b'\x89\x02', 'Unexpected register hook store')
            elif classes:
                require(v.image_bytes(pe,owner+value_off-2,2)==b'\x8b\x15' and
                        v.image_bytes(pe,owner+value_off+4,2)==b'\x89\x10', 'Unexpected exception class store')
            else:
                require(v.image_bytes(pe,owner+value_off-2,2)==b'\xc7\x00', 'Unexpected addressed hook store')
            alias = slot(pe,owner+off)
            if pe is compiled:
                require(mapped[2,'system.'+name.casefold()]=={slot(pe,alias)}, 'Wrong RTL hook MAP storage')
            storage(pe,slot(pe,alias))
            aliases.append(alias)
        yield *aliases,dict(kind='Paired System exception hook and named initialized callback',symbol=name,callback=producer)
        if not classes:
            yield next(iter(expected[0])),next(iter(expected[1])),dict(
                kind='Named Delphi exception callback with paired initialization',symbol=producer)

    classes_text = source[source.index('  ExceptMap: array'):source.index('procedure ErrorHandler(ErrorCode: Byte;')]
    classes = re.findall(r'\(EClass:\s*(\w+);',classes_text)[:22]
    require(len(classes)==22 and 'TExceptRec = record\n    EClass: ExceptClass;\n    EIdent: string;' in source,
            'Different indexed exception class table')
    table = 0x423264,0x8F2984
    require(mapped[2,'sysutils.exceptmap']=={table[0]}, 'Wrong Delphi ExceptMap address')
    identities = {name:v.s.class_identity(compiled,native,name) for name in set(classes)}
    for i,name in enumerate(classes):
        require(tuple(slot(pe,at+8*i) for pe,at in zip(images,table))==tuple(identities[name]),
                'RTL exception map class order differs')
    yield *(at-3*8 for at in table),dict(kind='Paired Delphi exception class table and index bias',
                                        first=3,stride=8,class_names=classes)

    v_init = mapped[1,'variants.variants'],idr['variants.initialization']
    for suffix,string_type,off in (('L','AnsiString',0x76),('W','WideString',0x83)):
        proc=f'VarTo{suffix}StrProc'
        require(f'{proc}: procedure (var Dest: {string_type}; const Source: TVarData)' in system and
                f'System.{proc} := @_VarTo{suffix}Str;' in variant, 'Different typed Variant formatter callback')
        callbacks = mapped[1,'variants.@varto'+suffix.casefold()+'str'],idr['variants.@varto'+suffix.casefold()+'str']
        aliases = []
        for pe,owners,known in zip(images,v_init,callbacks):
            owner, = owners
            require(v.image_bytes(pe,owner+off-7,1)==b'\xb8' and
                    v.image_bytes(pe,owner+off-2,2)==b'\x8b\x15' and
                    v.image_bytes(pe,owner+off+4,2)==b'\x89\x02' and
                    known=={slot(pe,owner+off-6)}, 'Different Variant formatter callback writer')
            alias = slot(pe,owner+off)
            dest = slot(pe,alias)
            if pe is compiled:
                require(mapped[2,'system.'+proc.casefold()]=={dest}, 'Wrong typed Delphi formatter MAP slot')
            storage(pe,dest)
            aliases.append(alias)
        yield *aliases,dict(kind='Paired initialized Delphi Variant string conversion procedure',symbol=proc,type=string_type)

    drive = mapped[1,'sysutils.initdrivespaceptr'],idr['sysutils.initdrivespaceptr']
    fallback = mapped[1,'sysutils.backfillgetdiskfreespaceex'],idr['sysutils.backfillgetdiskfreespaceex']
    require("@GetDiskFreeSpaceEx := GetProcAddress(Kernel, 'GetDiskFreeSpaceExA');" in source and
            'GetDiskFreeSpaceEx := @BackfillGetDiskFreeSpaceEx;' in source,
            'Different SysUtils drive callback producer')
    aliases = []
    for pe,owners,known in zip(images,drive,fallback):
        owner, = owners
        for off,dll,entry in ((0x06,b'kernel32.dll',b'GetModuleHandleA'),(0x17,b'kernel32.dll',b'GetProcAddress')):
            require(import_thunks(pe)(call(pe,owner+off))==(dll,entry), 'Different drive callback import')
        require(known=={slot(pe,owner+0x2B)}, 'Different typed drive callback fallback')
        alias = slot(pe,owner+0x1D)
        storage(pe,alias)
        require(slot(pe,owner+0x23)==alias==slot(pe,owner+0x30), 'Different drive callback storage identity')
        aliases.append(alias)
    require(mapped[2,'sysutils.getdiskfreespaceex']=={aliases[0]}, 'Wrong drive callback MAP slot')
    yield *aliases,dict(kind='Matched GetDiskFreeSpaceExA initialized procedure variable')
    yield next(iter(fallback[0])),next(iter(fallback[1])),dict(kind='Paired typed disk-space fallback implementation')
    for text,ca,va in ((b'kernel32.dll\0',0x40D35C,0x41267C),(b'GetDiskFreeSpaceExA\0',0x40D36C,0x41268C)):
        require(all(v.image_bytes(pe,at,len(text))==text and not has_relocation(pe,at,len(text))
                    for pe,at in zip(images,(ca,va))), 'Different drive API lookup string')
        yield ca,va,dict(kind='Identical static disk-space resolver string',text=text[:-1].decode('ascii'))
