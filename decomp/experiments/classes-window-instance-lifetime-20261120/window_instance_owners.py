"""Prove the Delphi callback pool and registered utility window operands."""
from pathlib import Path

from address_link import ansi_literal, relocation_types, resource_string_identity
from call_bindings import import_thunks
from runtime_slots import slot, storage
from string_filer import SOURCE, exact, named
from trial import require, v

HERE = Path(__file__).resolve().parent
INPUTS = (HERE/'window_instance_owners.py', SOURCE, SOURCE.parent/'TypInfo.pas', SOURCE.parent/'SysUtils.pas')


def window_instance_bindings(compiled,native,mapped,idr,rows):
    images=compiled,native
    rt=tuple(relocation_types(pe) for pe in images)
    source=SOURCE.read_text(encoding='latin1')
    for label,ca,va,decl in (
        ('InstBlockList',0x424884,0x8FFD44,'PInstanceBlock'),
        ('InstFreeList',0x424888,0x8FFD48,'PObjectInstance'),
    ):
        symbol='Classes.'+label
        require(mapped[2,symbol.casefold()]=={ca} and f'{label}: {decl};' in source,
                'Different Delphi callback pool declaration')
        for pe,at in zip(images,(ca,va)):
            storage(pe,at)
            sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
            require(sec.SizeOfRawData==0,'Expected an independently zero-initialized callback pool slot')
        yield ca,va,dict(kind='Paired zero-initialized pointer state for object instances',symbol=symbol,pointer_type=decl)

    code=0x423480,0x8F31E4
    require('BlockCode: array[1..2] of Byte = (' in source and
            'Move(BlockCode, Block^.Code, SizeOf(BlockCode));' in source and
            all(v.image_bytes(pe,at,2)==b'\x59\xe9' and at not in rel and at+1 not in rel
                for pe,rel,at in zip(images,rt,code)), 'Different declared runtime callback block data')
    yield *code,dict(kind='Paired two-byte Pascal block template retained as zero-credit data',width=2)

    wnd=0x4221AC,0x42F43C
    require(named(mapped,idr,'Classes.StdWndProc')==wnd and
            'LParam: Longint): Longint; stdcall; assembler;' in source,
            'Different stdcall window procedure ABI')
    yield *wnd,dict(kind='Complete paired retained Delphi window procedure',proof=exact(images,wnd,30,()))

    record=0x423484,0x8F31E8
    require(mapped[2,'classes.utilwindowclass']=={record[0]} and
            'UtilWindowClass: TWndClass = (' in source and "lpszClassName: 'TPUtilWindow');" in source
            and 'UtilWindowClass.hInstance := HInstance;' in source,
            'Different window class registration source and packed storage')
    api=0x406000,0x40888C
    for pe,rel,at,target in zip(images,rt,record,api):
        view=v.image_bytes(pe,at,40)
        require(view[:4]==bytes(4) and view[8:36]==bytes(28) and
                [p-at for p in range(at,at+40) if p in rel]==[4,36] and
                slot(pe,at+4)==target and import_thunks(pe)(target)==(b'user32.dll',b'DefWindowProcA')
                and v.image_bytes(pe,slot(pe,at+36),13)==b'TPUtilWindow\0',
                'Different packed Win32 WNDCLASS state, string or default procedure')
    yield *api,dict(kind='Identical DefWindowProcA import from paired window class')
    for field,offset in (('record',0),('hInstance',16),('lpszClassName',36)):
        yield *(at+offset for at in record),dict(kind='Validated field in 40-byte utility WNDCLASS',
                                               field=field,offset=offset)
    empty=0x422340,0x42F5D0
    require("Result := CreateWindowEx(WS_EX_TOOLWINDOW, UtilWindowClass.lpszClassName,\n    '', WS_POPUP" in source
            and all(v.image_bytes(pe,at,1)==b'\0' and at not in rel for pe,rel,at in zip(images,rt,empty)),
            'Different typed empty utility window caption')
    yield *empty,dict(kind='Paired empty PChar passed to CreateWindowExA')

    module=0x424660,0x8FD668
    require(mapped[2,'sysinit.hinstance']=={module[0]}, 'Different SysInit module symbol')
    for pe,at,cell in zip(images,module,(0x423534,0x8FBEF8)):
        storage(pe,at)
        require(resource_string_identity(pe,slot(pe,cell))==(at,{0:'String list does not allow duplicates'}),
                'Paired resource descriptor uses another module')
    yield *module,dict(kind='Paired writable SysInit module used by Classes resource and window registration')
    yield from enum_bindings(compiled,native,mapped,idr)


def enum_bindings(compiled,native,mapped,idr):
    images=compiled,native
    typinfo=(SOURCE.parent/'TypInfo.pas').read_text(encoding='latin1')
    sysutils=(SOURCE.parent/'SysUtils.pas').read_text(encoding='latin1')
    boolean=0x401000,0x401000
    require('TypeInfo = System.TypeInfo(Boolean)' in typinfo,'Different Delphi Boolean RTTI comparison')
    for pe,at in zip(images,boolean):
        rtti=slot(pe,at)
        require(rtti==at+4 and v.image_bytes(pe,rtti,18)==b'\x03\x07Boolean\x01'+bytes(4)+b'\x01\0\0\0',
                'Different Boolean ordinal RTTI and range [0, 1]')
    yield *boolean,dict(kind='Paired Delphi Boolean TypeInfo cell, kind tkEnumeration and ordinals 0 and 1')

    strings=0x42345C,0x8F3174
    require(mapped[2,'typinfo.booleanidents']=={strings[0]} and
            "BooleanIdents: array [Boolean] of string = ('False', 'True');" in typinfo,
            'Different Delphi Boolean label declaration')
    for pe,at in zip(images,strings):
        for off,label in enumerate((b'False',b'True')):
            record=ansi_literal(pe,slot(pe,at+off*4))
            require(record and record[8:]==label+b'\0','Different paired Boolean AnsiString label')
    yield *strings,dict(kind='Matched two-entry Boolean AnsiString lookup',values=['False','True'])

    prefix=0x4236CC,0x8FCBA8
    expected,=mapped[2,'sysutils.hexdisplayprefix']
    target=tuple(slot(pe,at) for pe,at in zip(images,prefix))
    require(target==(expected,0x8F2858) and "HexDisplayPrefix: string = '$';" in sysutils
            and "if ModuleIsCpp then HexDisplayPrefix := '0x';" in sysutils
            and "SameText(HexDisplayPrefix, '0x')" in typinfo, 'Different initialized display prefix')
    for pe,at in zip(images,target):
        storage(pe,at)
        require(ansi_literal(pe,slot(pe,at))==bytes.fromhex('ffffffff010000002400'),
                'Different initialized Delphi prefix AnsiString')
    yield *prefix,dict(kind='Paired indirect named AnsiString display prefix and initial value',initial='$')

    convert=0x407924,0x40C758
    require('function IntToStr(Value: Integer): string;' in sysutils
            and convert[0] in mapped[1,'sysutils.inttostr'] and convert[1] in idr['sysutils.inttostr'],
            'Different 32-bit Pascal integer formatting overload')
    deps=(named(mapped,idr,'SysUtils.CvtInt'),named(mapped,idr,'System.@LStrFromPCharLen'))
    yield *convert,dict(kind='Complete 32-bit signed Integer-to-AnsiString overload',proof=exact(images,convert,29,deps))
