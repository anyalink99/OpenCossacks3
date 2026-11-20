"""Witness popup-menu singleton and Far East caption formatting dependencies."""
from pathlib import Path
import re
from struct import pack

from address_link import ansi_literal, image_bytes, relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG = BASE / 'tnt-unicode-registration-20261119/registration.py'
REBUILD = BASE / 'vcl-menu-handle-rebuild-20261119/proof.json'
LOCALE = BASE / 'ansi-menu-comparison-20261118/proof.json'
SOURCE = v.D / 'recovered/pascal-fast-vcl-129/Menus.pas'
WINDOWS = v.D / 'reference/delphi7/Source/Rtl/Win/Windows.pas'
INPUTS = (HERE / 'popup_menu.py', REG, REBUILD, LOCALE, SOURCE, WINDOWS)
support = v.load('_popup_menu_registration', REG)
prove_owner = support.prove_owner


def popup_allocation(image, slot, vmt, constructor):
    relocs = relocation_types(image)
    records = []
    for at, flag in relocs.items():
        section = image.get_section_by_rva(at - image.OPTIONAL_HEADER.ImageBase)
        if flag != 3 or not section or not section.Characteristics & 0x20000000:
            continue
        if v.s.ptr(image, at) != slot or image_bytes(image, at-13, 3) != b'\xb2\x01\xa1':
            continue
        if image_bytes(image, at-1, 1) != b'\xa3' or relocs.get(at-10) != 3:
            continue
        self_cell = v.s.ptr(image, at-10)
        if self_cell == vmt-76 and relocs.get(self_cell) == 3 and v.s.ptr(image, self_cell) == vmt:
            if support.direct_call(image, at-6) == constructor:
                records.append(dict(vmt=vmt, constructor=constructor, at=at-1, width=4,
                                    code=image_bytes(image,at-13,17).hex()))
    record, = records
    data = image.get_section_by_rva(slot - image.OPTIONAL_HEADER.ImageBase)
    require(data and data.Characteristics & 0x80000000 and not data.Characteristics & 0x20000000,
            'PopupList reference is not writable data')
    return record


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    source = SOURCE.read_text(encoding='latin1')
    for snippet in ('PopupList := TPopupList.Create;', 'PopupList.Remove(Self);',
                    'PopupList.Window, nil);', 'FItems.RebuildHandle;',
                    'if ACaption[I] in LeadBytes then'):
        require(snippet in source, 'Missing popup menu source statement: ' + snippet)
    for row in read(HERE / 'forecast.json')['bodies']:
        symbol = row['symbol']
        require(idr[symbol.casefold()] == {row['va']}, 'Native menu owner is not unique: ' + symbol)
    images = compiled, native
    relocs = tuple(relocation_types(pe) for pe in images)
    cslot, = mapped[2,'menus.popuplist']
    nslot = 0x900060
    cctor, = mapped[1,'system.tobject.create']
    nctor, = idr['system.tobject.create']
    vmts = v.s.class_identity(compiled,native,'TPopupList')
    records = [popup_allocation(pe, slot, vmt, ctor)
               for pe,slot,vmt,ctor in zip(images,(cslot,nslot),vmts,(cctor,nctor))]
    yield cslot,nslot,dict(kind='Typed TPopupList allocation and retained global', records=records)

    use, = (row for row in read(REBUILD)['functions'] if row['symbol']=='Menus.TMenuItem.RebuildHandle')
    cbody, nbody = (image_bytes(pe, at, use['size'])
                    for pe,at in zip(images,(use['compiled_va'],use['va'])))
    require(use['compiled_va'] in mapped[1,'menus.tmenuitem.rebuildhandle'] and
            [v.sha(cbody),v.sha(nbody)] == [use['compiled_sha256'],use['native_sha256']] and
            v.replay_link(cbody,use['compiled_va'],compiled,use['va'],v.proof(use)) == nbody,
            'Accepted TMenuItem.RebuildHandle no longer matches')
    yield use['compiled_va'],use['va'],dict(kind='Accepted menu rebuild exact replay', sha256=v.sha(nbody))

    win = {name:int(value) for name,value in re.findall(
        r'\b(TPM_(?:LEFTALIGN|RIGHTALIGN|CENTERALIGN|LEFTBUTTON|RIGHTBUTTON)) = (\d+);',
        WINDOWS.read_text(encoding='latin1'))}
    for name,ca,va,types,labels in (
        ('Flags',0x458CDC,0x8F3E40,'Boolean, TPopupAlignment',
         ('LEFTALIGN','RIGHTALIGN','CENTERALIGN','RIGHTALIGN','LEFTALIGN','CENTERALIGN')),
        ('Buttons',0x458CE8,0x8F3E4C,'TTrackButton',('RIGHTBUTTON','LEFTBUTTON')),
    ):
        spec, = re.findall(re.escape(f'{name}: array[{types}] of Word =')+r'(.*?);', source,re.S)
        require(tuple(re.findall(r'TPM_(\w+)',spec)) == labels and ca in mapped[2,'menus.'+name.casefold()],
                'Different popup Word table declaration')
        values = [win['TPM_'+label] for label in labels]
        raw = pack('<'+'H'*len(values),*values)
        require(all(image_bytes(pe,slot,len(raw)) == raw for pe,slot in zip(images,(ca,va))),
                'Popup menu table bytes differ')
        yield ca,va,dict(kind='Exact Win32 popup menu Word table', symbol=name, values=values)

    lead, = (row for row in read(LOCALE)['retained_locale_cells'] if row['symbol']=='SysUtils.LeadBytes')
    cdata, = mapped[2,'sysutils.leadbytes']
    ca,va = 0x459230,lead['native_cell']
    require(all(refs.get(cell)==3 and v.s.ptr(pe,cell)==target
                for pe,refs,cell,target in zip(images,relocs,(ca,va),(cdata,lead['native']))),
            'Different initialized LeadBytes set')
    yield ca,va,dict(kind='Retained SysUtils.LeadBytes initialized set', precedent=lead)

    for snippet in ("cDialogSuffix = '...';","cHotkeyPrefix = '&';","'(' + cHotkeyPrefix + AHotKey + ')'"):
        require(snippet in source, 'Different Far East accelerator format')
    for ca,va,value in ((0x4464CC,0x483FC4,b'...'),(0x4464D8,0x483FD0,b'('),
                        (0x4464E4,0x483FDC,b'&'),(0x4464F0,0x483FE8,b')')):
        raw = b'\xff'*4 + len(value).to_bytes(4,'little') + value + b'\0'
        require(all(ansi_literal(pe,slot)==raw for pe,slot in zip(images,(ca,va))),
                'Different Far East accelerator literal')
        yield ca,va,dict(kind='Exact Delphi caption AnsiString', text=value.decode('ascii'))
