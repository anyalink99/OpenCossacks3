"""Bind Win32 dialog options, callbacks and explicitly typed retained state."""
from pathlib import Path
import re
import struct

from address_link import ansi_literal, relocation_types
from call_bindings import import_thunks
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
IME_PATH = BASE / 'vcl-ime-edit-20261119/ime_edit.py'
GLOBAL_PATH = BASE / 'fast-vcl-117/global_contracts.py'
STARTUP_PATH = BASE / 'vcl-forms-window-startup-20261119/forms_startup.py'
D = v.D / 'recovered/pascal-vcl-142'
SOURCE = D / 'Dialogs.pas'
OLD_CONTROLS = v.D / 'recovered/pascal-vcl-107/Controls.pas'
REF = v.D / 'reference/delphi7/Source/Rtl/Win/CommDlg.pas'
REG = v.load('_file_find_extent', REG_PATH)
IME = v.load('_file_find_flag', IME_PATH)
GLOBAL = v.load('_file_find_globals', GLOBAL_PATH)
STARTUP = v.load('_file_find_module', STARTUP_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH,IME_PATH,GLOBAL_PATH,STARTUP_PATH,SOURCE,D/'Forms.pas',D/'Controls.pas',
          OLD_CONTROLS,REF,*STARTUP.INPUTS,*IME.INPUTS)
prove_owner = REG.prove_owner


def paired_entries(mapped, idr, symbol):
    ca, = mapped[1,symbol]
    na, = idr[symbol]
    return ca,na


def binding_tables(images, mapped, source):
    reference = REF.read_text(encoding='latin1')
    for name,enum,ca,na,count in (('OpenOptions','TOpenOption',0x4C4820,0x8F3560,22),
                                  ('OpenOptionsEx','TOpenOptionEx',0x4C4878,0x8F35B8,1),
                                  ('FindOptions','TFindOption',0x4C48F0,0x8F35BC,13)):
        body, = re.findall(r'\b'+name+r': array\s*\['+enum+r'\] of DWORD =\s*\(([^)]+)\);',source)
        values = []
        for item in body.split(','):
            literal, = re.findall(r'(?m)^\s*'+item.strip()+r'\s*=\s*\$([0-9A-Fa-f]+);',reference)
            values.append(int(literal,16))
        expected = struct.pack('<'+'I'*len(values),*values)
        require(len(values)==count and mapped[2,'dialogs.'+name.casefold()]=={ca} and
                all(v.image_bytes(pe,at,len(expected))==expected for pe,at in zip(images,(ca,na))),
                'Win32 dialog option array differs: '+name)
        yield ca,na,dict(kind='Typed Win32 dialog option flags in Pascal declaration order', symbol=name, flags=values)


def platform(images, relocs, mapped, idr):
    entries = paired_entries(mapped,idr,'sysutils.initplatformid')
    for suffix, offset, field, cc, nc in (
        ('Win32Platform',0x1C,0x10,0x4C5A14,0x8FCDB8), ('Win32MajorVersion',0x25,4,0x4C5680,0x8FC000),
        ('Win32MinorVersion',0x2E,8,0x4C589C,0x8FC83C),
    ):
        storage, = mapped[2,'sysutils.'+suffix.casefold()]
        slots = []
        for pe,rel,start,cell in zip(images,relocs,entries,(cc,nc)):
            pos = start+offset
            require(v.image_bytes(pe,pos-5,5)==bytes((0x8B,0x44,0x24,field,0xA3)) and
                    import_thunks(pe)(REG.direct_call(pe,start+0x0E))==(b'kernel32.dll',b'GetVersionExA') and
                    rel.get(pos)==rel.get(cell)==3 and v.s.ptr(pe,pos)==v.s.ptr(pe,cell),
                    'Win32 dialog version field does not come from GetVersionExA')
            slots.append(v.s.ptr(pe,cell))
        require(slots[0]==storage, 'Win32 version lives outside named MAP slot')
        yield cc,nc,dict(kind='GetVersionExA member stored as '+suffix, initialize=entries, offset=offset, storage=slots)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    refs = tuple(relocation_types(pe) for pe in images)
    source = SOURCE.read_text(encoding='latin1')
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, va = row['symbol'], row['va']
        ca, na = paired_entries(mapped,idr,symbol.casefold())
        require(na==va,'Native Dialogs entry differs: '+symbol)
        yield ca,na,dict(kind='Paired Delphi MAP and native Dialogs entry',symbol=symbol)
    for symbol in ('DialogHook','ExplorerHook','FindReplaceWndProc','GetTopWindow'):
        ca,na = paired_entries(mapped,idr,'dialogs.'+symbol.casefold())
        yield ca,na,dict(kind='Paired Delphi MAP and native Dialogs callback', symbol=symbol)
    yield from binding_tables(images,mapped,source)
    yield from platform(images,refs,mapped,idr)
    yield next(IME.window_flags(compiled,native,mapped,idr))
    for a,b,report in STARTUP.bindings(compiled,native,mapped,idr,map_text,pairs,index):
        if b==0x8FD668:
            yield a,b,report
            break
    names = {q['symbol']:q['address'] for q in v.s.base.b.b.b.map_entries(map_text,compiled) if q['segment'] in (1,2)}
    addresses, witnesses = GLOBAL.pin(compiled,native,names,index,v.s)
    require(addresses.get(0x4C5828)==0x8FC6AC, 'Application global reference differs')
    witness, = [q for q in witnesses if q['symbol']=='Forms.Application']
    yield 0x4C5828,0x8FC6AC,dict(kind='Named Forms.Application set by Controls.InitControls', report=[witness])
    require("lpstrInitialDir := '.'" in source and "Filer.DefineProperty('FileEditStyle'," in source and
            all(v.image_bytes(pe,at,2)==b'.\0' for pe,at in zip(images,(0x433E78,0x43F360))) and
            all(ansi_literal(pe,at)==b'\xff\xff\xff\xff\x0d\0\0\0FileEditStyle\0' for pe,at in zip(images,(0x433B58,0x43F040))),
            'Dialog initial directory or old filer property literal differs')
    yield 0x433E78,0x43F360,dict(kind='Exact Win32 current-directory PChar', text='.')
    yield 0x433B58,0x43F040,dict(kind='Exact Delphi persisted property name', text='FileEditStyle')
    vmts = v.s.class_identity(compiled,native,'TRedirectorWindow')
    require(all(rel.get(vmt-76)==3 and v.s.ptr(pe,vmt-76)==vmt for pe,rel,vmt in zip(images,refs,vmts)),
            'Find-replace redirector class VMT self pointer differs')
    yield vmts[0]-76,vmts[1]-76,dict(kind='Named TRedirectorWindow VMT',vmts=vmts)
    init = paired_entries(mapped,idr,'dialogs.initglobals')
    hook = paired_entries(mapped,idr,'dialogs.dialoghook')
    atom = (0x4C481C,0x8F355C)
    creation = (0x4C4818,0x8F3558)
    current = (0x4C4814,0x8F3554)
    require('WndProcPtrAtom := GlobalAddAtom(StrFmt(AtomText,' in source and 'CreationControl := nil;' in source
            and 'ForceCurrentDirectory: Boolean = False;' in source, 'Dialogs retained data source differs')
    for pe,rel,init_at,hook_at,atom_at,creation_at,current_at in zip(images,refs,init,hook,atom,creation,current):
        require(rel.get(init_at+0x59)==3 and v.s.ptr(pe,init_at+0x59)==atom_at and
                v.image_bytes(pe,init_at+0x57,2)==b'\x66\xa3' and
                import_thunks(pe)(REG.direct_call(pe,init_at+0x52))==(b'kernel32.dll',b'GlobalAddAtomA'),
                'Dialog atom does not come from GlobalAddAtomA')
        require(all(rel.get(hook_at+off)==3 and v.s.ptr(pe,hook_at+off)==creation_at for off in (0x1E,0x26,0x38)) and
                v.image_bytes(pe,creation_at,4)==bytes(4) and v.image_bytes(pe,current_at,1)==bytes(1) and
                creation_at-current_at==atom_at-creation_at==4, 'Dialog creation pointer and adjacent Boolean storage differ')
    for name,(ca,na) in (('WndProcPtrAtom',atom),('CreationControl',creation),('ForceCurrentDirectory',current)):
        require(mapped[2,'dialogs.'+name.casefold()]=={ca},'Dialog storage lacks named Delphi slot: '+name)
        yield ca,na,dict(kind='Typed Dialogs data verified with initializer and window hook anchors',symbol=name,init=init,hook=hook)
