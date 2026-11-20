"""Witness native window atoms and initialization storage in Controls."""
from pathlib import Path

from address_link import ansi_literal, relocation_types
from call_bindings import import_thunks
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
GLOBAL_PATH = BASE / 'fast-vcl-117/global_contracts.py'
STARTUP_PATH = BASE / 'vcl-forms-window-startup-20261119/forms_startup.py'
REFERENCE = v.D / 'recovered/pascal-vcl-142'
SOURCE = v.D / 'recovered/pascal-vcl-unicor-init-20261120/Controls.pas'
OLD_CONTROLS = v.D / 'recovered/pascal-vcl-107/Controls.pas'
REG = v.load('_unicor_controls_extent',REG_PATH)
GLOBAL = v.load('_unicor_controls_globals',GLOBAL_PATH)
STARTUP = v.load('_unicor_controls_module',STARTUP_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH,GLOBAL_PATH,STARTUP_PATH,REFERENCE/'Forms.pas',REFERENCE/'Controls.pas',
          SOURCE,OLD_CONTROLS,*STARTUP.INPUTS)
prove_owner = REG.prove_owner


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    images = compiled,native
    relocs = tuple(relocation_types(pe) for pe in images)
    ca, = mapped[1,'controls.initcontrols']
    na, = idr['controls.initcontrols']
    require(na==0x497140,'Native Controls.InitControls identity differs')
    starts = ca,na
    fields = [REG.code_fields(pe,at,388)[1] for pe,at in zip(images,starts)]
    stock = b'\n'.join(line.rstrip(b' \t') for line in (REFERENCE/'Controls.pas').read_bytes().splitlines()).rstrip()+b'\n'
    old = b"Format('Delphi%.8X',[GetCurrentProcessID])"
    new = b"Format('Unicor%.8X',[GetCurrentProcessID])"
    require(stock.count(old)==1 and SOURCE.read_bytes()==stock.replace(old,new),
            'Control source overlay must preserve the source outside the native atom prefix')
    source = SOURCE.read_text(encoding='latin1')

    def target_pair(offset, opcode):
        targets = tuple(table[offset].target for table in fields)
        for pe,rel,start in zip(images,relocs,starts):
            require(rel.get(start+offset)==3 and v.image_bytes(pe,start+offset-len(opcode),len(opcode))==opcode,
                    f'Unexpected relocated InitControls operand {offset:x}')
        return targets

    def api(offset, name):
        require(all(import_thunks(pe)(REG.direct_call(pe,at+offset))==name for pe,at in zip(images,starts)),
                'InitControls reaches a different Win32 API: '+str(name))

    for off, literal, va in ((0x33,b'Unicor%.8X',0x4972CC),(0x84,b'ControlOfs%.8X%.8X',0x4972E0)):
        targets = target_pair(off,b'\xb8')
        expected = bytes.fromhex('ffffffff')+len(literal).to_bytes(4,'little')+literal+b'\0'
        require(targets[1]==va and all(ansi_literal(pe,target)==expected for pe,target in zip(images,targets)),
                'Native window atom format differs')
        yield *targets,dict(kind='Exact native Delphi AnsiString registration format',text=literal.decode())
    api(0x21,(b'kernel32.dll',b'GetCurrentProcessId'))
    api(0x6F,(b'kernel32.dll',b'GetCurrentThreadId'))
    api(0x54,(b'kernel32.dll',b'GlobalAddAtomA'))
    api(0xA5,(b'kernel32.dll',b'GlobalAddAtomA'))
    api(0xBB,(b'user32.dll',b'RegisterWindowMessageA'))
    for name, dst, load, expected in (('WindowAtomString',0x40,0x4A,0x900080),
                                      ('ControlAtomString',0x91,0x9B,0x900084)):
        addresses = target_pair(dst,b'\xb8')
        require(addresses==target_pair(load,b'\xa1') and addresses[1]==expected and
                mapped[2,'controls.'+name.casefold()]=={addresses[0]} and
                all(REG.direct_call(pe,at+dst+4)==helper for pe,at,helper in
                    zip(images,starts,(next(iter(mapped[1,'system.@lstrasg'])),0x405454))),
                'Window atom append reads different Delphi string storage')
        if name=='ControlAtomString':
            require(addresses==target_pair(0xB1,b'\xa1'),'Registered window message name uses a different string')
        yield *addresses,dict(kind='Delphi string assignment and Win32 atom-name consumer',symbol=name,store=dst,read=load)
    for name, offset, va, opcode in (('WindowAtom',0x5B,0x90007C,b'\x66\xa3'),
                                     ('ControlAtom',0xAC,0x90007E,b'\x66\xa3'),
                                     ('RM_GetObjectInstance',0xC1,0x900088,b'\xa3')):
        addresses = target_pair(offset,opcode)
        require(addresses[1]==va and mapped[2,'controls.'+name.casefold()]=={addresses[0]},
                'Win32 atom or message result has another owner')
        yield *addresses,dict(kind='Win32 registration result stored to named Delphi variable',symbol=name,offset=offset)
    for a,b,observation in STARTUP.bindings(compiled,native,mapped,idr,map_text,pairs,index):
        if b==0x8FD668:
            yield a,b,observation
            break
    names = {row['symbol']:row['address'] for row in v.s.base.b.b.b.map_entries(map_text,compiled) if row['segment'] in (1,2)}
    data, reports = GLOBAL.pin(compiled,native,names,index,v.s)
    for offset, name, opcode in ((0xD2,'Controls.CanvasList',b'\xa3'),(0xE8,'Controls.Mouse',b'\xa3'),
                                (0xFC,'Forms.Screen',b'\x8b\x15'),(0x112,'Forms.Application',b'\x8b\x15')):
        addresses = target_pair(offset,opcode)
        require(data.get(addresses[0])==addresses[1],'Controls primitive allocation storage differs: '+name)
        witness, = [r for r in reports if r['symbol']==name]
        yield *addresses,dict(kind='Typed singleton assigned by pinned initializer',report=[witness])
    for cls, offset, na in (('TThreadList',0xC8,0x4223D8),('TMouse',0xDE,0x488528),
                            ('TScreen',0xF1,0x473060),('TApplication',0x107,0x4732B4)):
        vmts = v.s.class_identity(compiled,native,cls)
        cells = tuple(vm-76 for vm in vmts)
        require(cells==target_pair(offset,b'\xa1') and cells[1]==na and
                all(rel.get(cell)==3 and v.s.ptr(pe,cell)==vm for pe,rel,cell,vm in zip(images,relocs,cells,vmts)),
                'Delphi class self pointer differs in Controls initialization')
        yield *cells,dict(kind='Named Delphi class reference establishing constructor dispatch',cls=cls,vmts=vmts)
    for name, offset, opcode in (('CursorToIdent',0x127,b'\xb9'),('IdentToCursor',0x12C,b'\xba')):
        c_entry, = mapped[1,'controls.'+name.casefold()]
        native_entry, = idr['controls.'+name.casefold()]
        require(target_pair(offset,opcode)==(c_entry,native_entry),'Cursor conversion callback differs')
        yield c_entry,native_entry,dict(kind='Named cursor conversion callback registered by Controls',symbol=name)
    cursor = target_pair(0x131,b'\xa1')
    require(cursor[1]==0x48618C and 'TCursor = -32768..32767;' in source and
            all(rel.get(at)==3 and v.s.ptr(pe,at)==at+4 and
                v.image_bytes(pe,at+4,18)==b'\x01\x07TCursor\x02\x00\x80\xff\xff\xff\x7f\x00\x00'
                for pe,rel,at in zip(images,relocs,cursor)), 'Cursor range or Delphi RTTI differs')
    yield *cursor,dict(kind='Named signed-word TCursor runtime type information',minimum=-32768,maximum=32767)
    api(0x13F,(b'kernel32.dll',b'GetModuleHandleA'))
    api(0x150,(b'kernel32.dll',b'GetProcAddress'))
    for off, text, native_at in ((0x13B,b'USER32',0x4972F4),(0x14B,b'AnimateWindow',0x4972FC)):
        pair = target_pair(off,b'\x68')
        require(pair[1]==native_at and all(v.image_bytes(pe,at,len(text)+1)==text+b'\0'
                    for pe,at in zip(images,pair)),'GetProcAddress module or procedure text differs')
        yield *pair,dict(kind='Exact Win32 module or procedure identifier',name=text.decode())
    animator = target_pair(0x156,b'\xa3')
    require(animator[1]==0x8F3E50 and mapped[2,'controls.animatewindowproc']=={animator[0]} and
            all(v.image_bytes(pe,at,4)==bytes(4) for pe,at in zip(images,animator)),
            'GetProcAddress has a different initialized procedure-pointer destination')
    yield *animator,dict(kind='GetProcAddress loads AnimateWindow into named Delphi procedure slot',width=4)
