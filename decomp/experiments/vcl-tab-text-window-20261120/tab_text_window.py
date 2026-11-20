"""Verify tab text access and match its Delphi and Win32 constants."""
from pathlib import Path
import re
import struct

from address_link import relocation_types, resource_string_identity
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
LIST_PATH = BASE / 'vcl-listbox-text-20261119/listbox.py'
REG = v.load('_tab_text_extent', REG_PATH)
LIST = v.load('_tab_text_loader', LIST_PATH)
SOURCE = v.D / 'recovered/pascal-vcl-142/ComCtrls.pas'
COMSTRS = v.D / 'reference/delphi7/Source/Vcl/ComStrs.pas'
COMMCTRL = v.D / 'reference/delphi7/Source/Rtl/Win/CommCtrl.pas'
INPUTS = (Path(__file__).resolve(), REG_PATH, LIST_PATH, SOURCE, COMSTRS, COMMCTRL, *LIST.INPUTS)
prove_owner = REG.prove_owner


def owners(compiled,native,mapped):
    for item in read(HERE/'forecast.json')['bodies']:
        symbol = item['symbol']
        cls,slot = (item['dispatch'][key] for key in ('cls','slot'))
        require(item['dispatch']['kind']=='VMT','Expected a virtual tab method')
        ca, = mapped[1,symbol.casefold()]
        va = item['va']
        vmts = v.s.class_identity(compiled,native,cls)
        require(all(relocation_types(pe).get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at
                    for pe,vm,at in zip((compiled,native),vmts,(ca,va))), 'Tab override differs')
        yield ca,va,dict(kind='Named tab-related virtual method',symbol=symbol,cls=cls,slot=slot,vmts=vmts)


def style_tables(compiled,native):
    source = SOURCE.read_text(encoding='latin1')
    api = COMMCTRL.read_text(encoding='latin1')
    require('WC_TABCONTROL = \'SysTabControl32\';' in api and 'TCIF_RTLREADING = $0004;' in api and
            'CreateSubClass(Params, WC_TABCONTROL);' in source and
            'TTabPosition = (tpTop, tpBottom, tpLeft, tpRight);' in source and
            'TTabStyle = (tsTabs, tsButtons, tsFlatButtons);' in source and
            'AlignStyles: array[Boolean, TTabPosition] of DWORD' in source and
            'TabStyles: array[TTabStyle] of DWORD' in source and
            'RRStyles: array[Boolean] of DWORD = (0, TCS_RAGGEDRIGHT);' in source,
            'Delphi tab style or Win32 class declarations differ')
    for ca,va,label,words in (
        (0x4C4C0C,0x8F38A0,'Get RTL',[0,4]),
        (0x4C4C1C,0x8F38B0,'Insert RTL',[0,4]),
        (0x4C4C24,0x8F38B8,'AlignStyles',[0,2,0x80,0x82,0,2,0x82,0x80]),
        (0x4C4C44,0x8F38D8,'TabStyles',[0,0x100,0x108]),
        (0x4C4C50,0x8F38E4,'RRStyles',[0,0x800]),
    ):
        raw = struct.pack(f'<{len(words)}I', *words)
        require(v.image_bytes(compiled,ca,len(raw))==v.image_bytes(native,va,len(raw))==raw,
                'Native tab style table differs: '+label)
        yield ca,va,dict(kind='Complete typed Win32 style table',symbol=label,values=words)
    name = b'SysTabControl32\0'
    require(v.image_bytes(compiled,0x458C18,len(name))==v.image_bytes(native,0x451678,len(name))==name,
            'Tab control class constant differs')
    yield 0x458C18,0x451678,dict(kind='Exact ANSI Win32 WC_TABCONTROL identifier')


def tab_errors(compiled,native,mapped):
    owner, = mapped[2,'sysinit.hinstance']
    decl = COMSTRS.read_text(encoding='latin1')
    for name,ca,va in (('sTabFailRetrieve',0x4C5790,0x8FC3FC),('sTabFailSet',0x4C58E4,0x8FC978)):
        literal, = re.findall(r"^\s*"+name+r"\s*=\s*'([^']+)';",decl,re.M)
        for pe,at,module in ((compiled,ca,owner),(native,va,0x8FD668)):
            require(relocation_types(pe).get(at)==3 and resource_string_identity(pe,v.s.ptr(pe,at))==(module,{0:literal}),
                    'Tab error resource changed: '+name)
        yield ca,va,dict(kind='Delphi tab resource and module',symbol=name,text=literal)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from owners(compiled,native,mapped)
    yield from style_tables(compiled,native)
    yield from tab_errors(compiled,native,mapped)
    yield LIST.loader(compiled,native,mapped,idr,index)
    vmts = v.s.class_identity(compiled,native,'TTabSheet')
    for pe,vm,cell in zip((compiled,native),vmts,(0x448D34,0x44C720)):
        require(vm-76==cell and relocation_types(pe).get(cell)==3 and v.s.ptr(pe,cell)==vm,
                'TPageControl child type test differs')
    yield 0x448D34,0x44C720,dict(kind='Named Delphi TTabSheet VMT',vmts=vmts)
