"""Prove native VCL IME imports and edit-specific constants and state."""
from pathlib import Path
import re
import struct

from address_link import relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_FILE = BASE / 'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_vcl_ime_body_extent', REG_FILE)
LOCALE = BASE / 'ansi-menu-comparison-20261118/proof.json'
CARRIER = v.D / 'recovered/pascal-vcl-142'
WINDOWS = v.D / 'reference/delphi7/Source/Rtl/Win/Windows.pas'
CONSTS = v.D / 'reference/delphi7/Source/Vcl/Consts.pas'
INPUTS = (Path(__file__).resolve(), REG_FILE, LOCALE, WINDOWS, CONSTS, *REG.INPUTS)
prove_owner = REG.prove_owner
IMM_START = 0x496D44


def thunk(pe, start, name):
    address = REG.direct_call(pe,start)
    require(import_thunks(pe)(address)==(b'kernel32.dll',name), f'Wrong Windows API at {start:#x}')
    return address


def relocated(pe, at, prefix):
    require(relocation_types(pe).get(at)==3 and v.image_bytes(pe,at-len(prefix),len(prefix))==prefix,
            f'Relocated operand does not follow {prefix.hex()} at {at:#x}')
    return v.s.ptr(pe,at)


def writable(pe, address, width, zero=False):
    section = pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase)
    require(section and section.Characteristics&0x80000000 and not section.Characteristics&0x20000000,
            'Expected writable data section')
    offset = address-pe.OPTIONAL_HEADER.ImageBase-section.VirtualAddress
    require(0<=offset and offset+width<=section.Misc_VirtualSize, 'Data slot crosses PE section')
    if zero and offset < section.SizeOfRawData:
        require(v.image_bytes(pe,address,width)==bytes(width), 'Source-initialized storage is not zero')


def ime(compiled,native,mapped,idr):
    source = (CARRIER/'Controls.pas').read_text(encoding='latin1')
    require("Imm32ModName = 'imm32.dll';" in source and 'IMM32DLL: THandle = 0;' in source
            and 'OldError := SetErrorMode(SEM_NOOPENFILEERRORBOX);' in source
            and 'SetErrorMode(OldError);' in source, 'Delphi IME setup or cleanup changed')
    ca, = mapped[1,'controls.initimm32']
    images = ((compiled,ca),(native,IMM_START))
    library_cells = []
    for pe, at in images:
        thunk(pe,at+0x3D,b'GetModuleHandleA')
        thunk(pe,at+0x66,b'LoadLibraryA')
        require(thunk(pe,at+0x19,b'SetErrorMode')==thunk(pe,at+0x160,b'SetErrorMode'),
                'IME error mode API changed in finally')
        handle = relocated(pe,at+0x6C,b'\xa3')
        require(relocated(pe,at+0x56,b'\x83\x3d')==relocated(pe,at+0x72,b'\x83\x3d')==handle,
                'IMM32DLL zero check and post-load check use different slots')
        writable(pe,handle,4,zero=True)
        library_cells.append(handle)
    require(set(library_cells[:1])==mapped[2,'controls.imm32dll'] and library_cells[1]==0x8F3F80,
            'IMM32DLL native or MAP storage changed')
    yield *library_cells,dict(kind='Loaded IMM32 module handle with declared zero initializer')

    for offset,literal in ((0x39,b'USER32'),(0x62,b'imm32.dll')):
        addresses = [relocated(pe,at+offset,b'\x68') for pe,at in images]
        require(all(v.image_bytes(pe,data,len(literal)+1)==literal+b'\0'
                    for (pe,_),data in zip(images,addresses)), 'IME module name differs')
        yield *addresses,dict(kind='Complete Win32 module name constant',module=literal.decode())

    slots = (('WINNLSEnableIME',0x44,0x4A,'WINNLSEnableIME'),
             ('ImmGetContext',0x7D,0x88,'ImmGetContext'),
             ('ImmReleaseContext',0x92,0x9D,'ImmReleaseContext'),
             ('ImmGetConversionStatus',0xA7,0xB2,'ImmGetConversionStatus'),
             ('ImmSetConversionStatus',0xBC,0xC7,'ImmSetConversionStatus'),
             ('ImmSetOpenStatus',0xD1,0xDC,'ImmSetOpenStatus'),
             ('ImmSetCompositionWindow',0xE6,0xF1,'ImmSetCompositionWindow'),
             ('ImmSetCompositionFont',0xFB,0x106,'ImmSetCompositionFontA'),
             ('ImmGetCompositionString',0x110,0x11B,'ImmGetCompositionStringA'),
             ('ImmIsIME',0x125,0x130,'ImmIsIME'),
             ('ImmNotifyIME',0x13A,0x145,'ImmNotifyIME'))
    for ordinal,(name,push,call,api) in enumerate(slots):
        c_slot, = mapped[2,'controls._'+name.casefold()]
        handle = 'UserHandle' if ordinal==0 else 'IMM32DLL'
        require(re.search(rf"@_{name} := (?:Windows\.)?GetProcAddress\({handle}, '{api}'\);",source),
                'Pascal IME procedure slot assignment differs')
        literals = []
        addresses = []
        raw = api.encode()+b'\0'
        for (pe,at),library in zip(images,library_cells):
            literal = relocated(pe,at+push+1,b'\x68')
            require(v.image_bytes(pe,literal,len(raw))==raw, 'Full IME export name differs: '+api)
            if ordinal:
                require(relocated(pe,at+push+6,b'\xa1')==library and v.image_bytes(pe,at+call-1,1)==b'\x50',
                        'IMM32 export lookup uses another module')
            else:
                require(v.image_bytes(pe,at+0x42,2)==b'\x8b\xd8'
                        and v.image_bytes(pe,at+call-1,1)==b'\x53', 'USER32 module handle argument differs')
            thunk(pe,at+call,b'GetProcAddress')
            address = relocated(pe,at+call+6,b'\xa3')
            writable(pe,address,4,zero=True)
            literals.append(literal)
            addresses.append(address)
        require(addresses==[c_slot,0x9000C4+4*ordinal], 'Native IME procedure slot differs: '+name)
        yield *literals,dict(kind='Complete IMM32 or USER32 export string',name=api)
        yield *addresses,dict(kind='Declared IME function pointer written by GetProcAddress',
                              variable='_'+name, export=api, module=handle, operand=call+6)


def edit_constants(compiled,native,mapped):
    source = (CARRIER/'StdCtrls.pas').read_text(encoding='latin1')
    windows = WINDOWS.read_text(encoding='latin1')
    params = source.split('procedure TCustomEdit.CreateParams(', 1)[1].split('\nbegin', 1)[0]
    edit, = mapped[1,'stdctrls.tcustomedit.createparams']
    for name, va, operand in (('BorderStyles',0x8F3AAC,0x30),('Passwords',0x8F3AC4,0x44),
                              ('ReadOnlys',0x8F3ACC,0x53),('CharCases',0x8F3AD4,0x62),
                              ('HideSelections',0x8F3AE0,0x71),('OEMConverts',0x8F3AE8,0x80)):
        declaration = source if name == 'BorderStyles' else params
        operands, = re.findall(r'\b'+name+r':\s*array\[[^]]+\]\s*of DWORD\s*=\s*\(([^)]+)\);',declaration)
        values = []
        for expression in operands.split(','):
            token = expression.strip()
            if not token.isdecimal():
                token, = re.findall(r'^\s*'+token+r'\s*=\s*(\$?[0-9A-Fa-f]+);',windows,re.M)
            values.append(int(token[1:],16) if token.startswith('$') else int(token))
        raw = struct.pack('<'+'I'*len(values),*values)
        ca = relocated(compiled,edit+operand,bytes.fromhex('0b0495'))
        require(ca in mapped[2,'stdctrls.'+name.casefold()]
                and relocated(native,0x468B6C+operand,bytes.fromhex('0b0495'))==va,
                'Window style reference is not the declared table: '+name)
        for pe,at in ((compiled,ca),(native,va)):
            relocations = relocation_types(pe)
            require(v.image_bytes(pe,at,len(raw))==raw and not any(at+i in relocations for i in range(len(raw))),
                    'Complete window style table differs: '+name)
        yield ca,va,dict(kind='Full typed Win32 window style table', name=name, masks=values)
    require("CreateSubClass(Params, 'EDIT');" in source and "SetWindowText(Handle, '');" in source
            and "CreateWindowEx(ExStyle, WinClassName, ''," in source, 'Edit class or window text source differs')
    for ca,va,raw,label in ((0x482554,0x468C20,b'EDIT\0','Edit subclass name'),
                            (0x482F18,0x4695E4,b'\0','Memo initial window caption'),
                            (0x48232C,0x4689F8,b'\0','Empty edit caption')):
        require(v.image_bytes(compiled,ca,len(raw))==v.image_bytes(native,va,len(raw))==raw,
                'Win32 class name or caption differs')
        yield ca,va,dict(kind='Complete Win32 C string', name=label, text=raw[:-1].decode())


def window_flags(compiled,native,mapped,idr):
    source = (CARRIER/'Controls.pas').read_text(encoding='latin1')
    require('NewStyleControls := Lo(GetVersion) >= 4;' in source,'NewStyleControls initialization differs')
    ca, = mapped[2,'controls.newstylecontrols']
    records = []
    for pe, at, cell, expected in ((compiled,0x4A8B1F,0x4C5724,ca),(native,0x4973BB,0x8FC264,0x900074)):
        require(thunk(pe,at-17,b'GetVersion') and
                v.image_bytes(pe,at-12,9)==bytes.fromhex('25ff0000006683f804')
                and relocated(pe,at,b'\x0f\x93\x05')==expected
                and relocation_types(pe).get(cell)==3 and v.s.ptr(pe,cell)==expected,
                'NewStyleControls version threshold or storage differs')
        writable(pe,expected,1,zero=True)
        records.append(dict(initializer_operand=at,cell=cell,storage=expected))
    yield 0x4C5724,0x8FC264,dict(kind='NewStyleControls Boolean set by Win32 major version >= 4',records=records)

    row, = (r for r in read(LOCALE)['retained_locale_cells'] if r['symbol']=='SysUtils.SysLocale')
    ca, = mapped[2,'sysutils.syslocale']
    for pe,cell,target in ((compiled,0x4C5A24,ca),(native,row['native_cell'],row['native'])):
        require(v.s.ptr(pe,cell)==target and relocation_types(pe).get(cell)==3,'SysLocale data reference differs')
        writable(pe,target,14)
    yield 0x4C5A24,row['native_cell'],dict(kind='Previously proved SysLocale identity',evidence=row)

    ca, = mapped[2,'sysutils.win32platform']
    c_init, = mapped[1,'sysutils.initplatformid']
    n_init, = idr['sysutils.initplatformid']
    records = []
    for pe,begin,cell,value in ((compiled,c_init,0x4C5A14,ca),(native,n_init,0x8FCDB8,0x8F27F0)):
        thunk(pe,begin+14,b'GetVersionExA')
        require(relocated(pe,begin+28,bytes.fromhex('8b442410a3'))==value
                and relocation_types(pe).get(cell)==3 and v.s.ptr(pe,cell)==value,'Win32Platform identity differs')
        writable(pe,value,4)
        records.append(dict(initializer=begin,cell=cell,storage=value))
    yield 0x4C5A14,0x8FCDB8,dict(kind='OSVERSIONINFOA dwPlatformId initialized state',records=records)


def module_instance(compiled,native,mapped):
    text, = re.findall(r"\bSOutOfResources\s*=\s*'([^']+)';",CONSTS.read_text(encoding='latin1'))
    instance, = mapped[2,'sysinit.hinstance']
    require(instance == 0x4C6668,'Delphi HInstance MAP changed')
    records = []
    for pe,cell,owner in ((compiled,0x4C559C,instance),(native,0x8FBC9C,0x8FD668)):
        require(relocation_types(pe).get(cell)==3,'HInstance reference is not relocated')
        descriptor = v.s.ptr(pe,cell)
        require(resource_string_identity(pe,descriptor)==(owner,{0:text}), 'Resource HInstance ownership differs')
        writable(pe,owner,4)
        records.append(dict(descriptor=descriptor,module=owner))
    yield instance,0x8FD668,dict(kind='HInstance established by matching Delphi resource descriptor',records=records)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from window_flags(compiled,native,mapped,idr)
    yield from edit_constants(compiled,native,mapped)
    yield from module_instance(compiled,native,mapped)
    yield from ime(compiled,native,mapped,idr)
