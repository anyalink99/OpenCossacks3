"""Bind Delphi menu platform state, resources, classes and callbacks."""
from pathlib import Path
import re

from address_link import address_fields, relocation_types, resource_string_identity
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REGISTRATION = BASE / 'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_menu_render_extent', REGISTRATION)
GLOBALS = BASE / 'fast-vcl-117/global_contracts.py'
LOCALE = BASE / 'ansi-menu-comparison-20261118/proof.json'
CALLBACKS = BASE / 'vcl-menu-callback-bodies-20261119/proof.json'
BIDI = BASE / 'vcl-menu-bidi-handler-20261119/proof.json'
REBUILD = BASE / 'vcl-menu-handle-rebuild-20261119/proof.json'
CONSTS = v.D / 'reference/delphi7/Source/Vcl/Consts.pas'
SOURCE = v.D / 'recovered/pascal-fast-vcl-129/Menus.pas'
INPUTS = (Path(__file__).resolve(), REGISTRATION, GLOBALS, LOCALE, CALLBACKS, BIDI, REBUILD, CONSTS,
          v.D / 'recovered/pascal-vcl-107/Controls.pas', *REG.INPUTS)
prove_owner = REG.prove_owner


def platform_bindings(compiled, native, mapped, idr):
    c_init, = mapped[1, 'sysutils.initplatformid']
    n_init, = idr['sysutils.initplatformid']
    for name, field, offset, c_cell, n_cell in (
        ('Win32Platform', 16, 28, 0x45923C, 0x8FCDB8),
        ('Win32MajorVersion', 4, 37, 0x458F7C, 0x8FC000),
        ('Win32MinorVersion', 8, 46, 0x459130, 0x8FC83C),
    ):
        c_data, = mapped[2, 'sysutils.' + name.casefold()]
        records = []
        for pe, start, cell in ((compiled, c_init, c_cell), (native, n_init, n_cell)):
            raw = v.image_bytes(pe, start, 50)
            require(raw[:15] == bytes.fromhex('81c46cffffffc704249400000054e8')
                    and raw[19:23] == bytes.fromhex('85c07450')
                    and raw[offset-5:offset] == bytes((0x8B, 0x44, 0x24, field, 0xA3)),
                    'GetVersionExA branch or store differs')
            target = start+19+int.from_bytes(raw[15:19], 'little', signed=True)
            require(import_thunks(pe)(target) == (b'kernel32.dll', b'GetVersionExA'), 'Different version import')
            relocations = relocation_types(pe)
            value = v.s.ptr(pe, start+offset)
            require(relocations.get(start+offset) == relocations.get(cell) == 3
                    and v.s.ptr(pe, cell) == value, 'Version data reference differs')
            section = pe.get_section_by_rva(value-pe.OPTIONAL_HEADER.ImageBase)
            require(section and section.Characteristics & 0x80000000
                    and not section.Characteristics & 0x20000000, 'Version data is not writable')
            records.append(dict(initializer=start, store=start+offset-1, storage=value, cell=cell))
        require(records[0]['storage'] == c_data, 'Version data lacks its Delphi MAP owner')
        yield c_cell, n_cell, dict(kind='GetVersionExA version field store and relocated reference', symbol=name,
                                 field_offset=field, records=records)


def retained_data(compiled, native, mapped, map_text, index):
    names = {row['symbol']: row['address'] for row in v.s.base.b.b.b.map_entries(map_text, compiled)}
    globals_helper = v.load('_vcl_menu_draw_application', GLOBALS)
    addresses, report = globals_helper.pin(compiled, native, names, index, v.s)
    application, = (row for row in report if row['symbol']=='Forms.Application')
    ca, = application['compiled_cells']
    va, = application['native_cells']
    require(addresses[ca] == va == 0x8FC6AC, 'Menu Application cell differs')
    yield ca, va, application

    for name, c_cell in (('LeadBytes', 0x459230), ('SysLocale', 0x459248)):
        prior, = (row for row in read(LOCALE)['retained_locale_cells'] if row['symbol']=='SysUtils.'+name)
        c_data, = mapped[2, 'sysutils.' + name.casefold()]
        va = prior['native_cell']
        for pe, address, target in ((compiled,c_cell,c_data), (native,va,prior['native'])):
            require(relocation_types(pe).get(address) == 3 and v.s.ptr(pe, address)==target,
                    'Locale state cell differs: ' + name)
        yield c_cell, va, dict(kind='Relocated reference to previously proved Delphi locale state', evidence=prior)

    for name, wanted in (('TMainMenu', 0x480300), ('TPopupMenu', 0x4805E4), ('TMenuItem', 0x47FDE8)):
        cv, nv = v.s.class_identity(compiled, native, name)
        evidence = v.scene.class_cell(compiled, cv-76, native, nv-76)
        require(evidence and nv-76 == wanted and evidence['compiled_class']['name'] ==
                evidence['native_class']['name'] == name, 'Menu class VMT differs: ' + name)
        yield cv-76, nv-76, evidence

    resource, = re.findall(r"\bSOutOfResources\s*=\s*'([^']+)';",CONSTS.read_text(encoding='latin1'))
    hinstance, = mapped[2, 'sysinit.hinstance']
    for pe, cell, module in ((compiled, 0x458EC8, hinstance), (native,0x8FBC9C,0x8FD668)):
        require(relocation_types(pe).get(cell)==3 and
                resource_string_identity(pe, v.s.ptr(pe, cell)) == (module, {0: resource}),
                'Menu handle failure resource differs')
    yield 0x458EC8, 0x8FBC9C, dict(kind='Complete SOutOfResources descriptor and module', text=resource)

    prop = b'ShortCutText'
    header = b'\xff'*4 + len(prop).to_bytes(4,'little')
    for pe, at in ((compiled,0x443F48),(native,0x4819D4)):
        require(v.image_bytes(pe,at-8,len(header)+len(prop)+1)==header+prop+b'\0',
                'DefineProperties name differs')
    yield 0x443F48,0x4819D4,dict(kind='Complete Delphi static string',text=prop.decode())


def command_pool(compiled,native,mapped,idr,index):
    source = SOURCE.read_text(encoding='latin1')
    require(all(statement in source for statement in ('CommandPool: TBits;', 'CommandPool := TBits.Create;',
            'CommandPool.Free;', 'CommandPool[FCommand] := False;')), 'Command pool lifecycle changed')
    ca, = mapped[2, 'menus.commandpool']
    va = 0x90006C
    records = []
    for symbol, offset in (('menus.tmenuitem.destroy', 0x84), ('menus.finalization', 0x2E)):
        left, = mapped[1, symbol]
        right, = idr[symbol]
        for pe, base, data in ((compiled,left,ca),(native,right,va)):
            hit = base+offset
            require(relocation_types(pe).get(hit)==3 and v.s.ptr(pe,hit)==data
                    and v.image_bytes(pe,hit-1,6)==b'\xa1'+data.to_bytes(4,'little')+b'\xe8',
                    'Expected CommandPool object load before managed call')
            section = pe.get_section_by_rva(data-pe.OPTIONAL_HEADER.ImageBase)
            require(section and section.Characteristics & 0x80000000
                    and not section.Characteristics & 0x20000000, 'CommandPool storage is not data')
            records.append(dict(symbol=symbol,consumer=base,operand=hit,storage=data))
    yield ca,va,dict(kind='Menu CommandPool object read by native destructor and finalization', evidence=records)


def binding_rows(compiled,native,mapped,idr,map_text,pairs,index):
    for path, va, symbol in ((CALLBACKS,0x483804,'Menus.TMenuItem.SubItemChanged'),
                             (BIDI,0x4853F4,'Menus.TMenu.ParentBiDiModeChanged'),
                             (REBUILD,0x481824,'Menus.TMenuItem.RebuildHandle')):
        row, = (row for row in read(path)['functions'] if row['va']==va and row['symbol']==symbol)
        require(row['compiled_va'] in mapped[1,symbol.casefold()], 'Accepted menu owner lacks MAP entry')
        ca, size = row['compiled_va'], row['size']
        code = v.image_bytes(compiled,ca,size)
        raw = v.image_bytes(native,va,size)
        require(v.sha(code)==row['compiled_sha256'] and v.sha(raw)==row['native_sha256']
                and v.replay_link(code,ca,compiled,va,v.proof(row))==raw, 'Accepted menu owner differs: '+symbol)
        yield ca,va,dict(kind='Accepted complete Pascal body replay', symbol=symbol, native_sha256=v.sha(raw))

    c_iter, = mapped[1,'menus.iteratemenus']
    n_iter, = idr['menus.iteratemenus']
    c_sub, = mapped[1,'menus.tmenuitem.subitemchanged']
    for symbol, ca, va, size, dependencies in (
        ('Menus.AddIn',0x443C3C,0x4816C8,27, {'menus.tmenuitem.appendto'}),
        ('Menus.TMenuItem.ReadShortCutText',0x443CC8,0x481754,86,
         {'classes.treader.readstring','menus.texttoshortcut','menus.tmenuitem.setshortcut',
          'system.@lstrclr','system.@handlefinally'}),
        ('Menus.UpdateItem',0x4462A4,0x483D70,39, set()),
        ('Menus.UpdateItem',0x446CB0,0x4847A8,39, set()),
    ):
        require(ca in mapped[1,symbol.casefold()] and va in idr[symbol.casefold()], 'Menu callback MAP or IDR differs')
        bindings = {c_iter:n_iter,c_sub:0x483804}
        for name in dependencies:
            c_dep, = mapped[1,name]
            n_dep, = idr[name]
            bindings[c_dep] = n_dep
        left = v.image_bytes(compiled,ca,size)
        raw = v.image_bytes(native,va,size)
        patches = v.prove_body(left,ca,compiled,raw,va,native,bindings,finally_handlers=(0x404D1C,))
        yield ca,va,dict(kind='Complete menu callback CFG, source role and retained dependencies',
                        symbol=symbol,native_sha256=v.sha(raw),patches=patches)

    source = SOURCE.read_text(encoding='latin1')
    c_proc, = mapped[1,'menus.tpopuplist.mainwndproc']
    n_proc, = idr['menus.tpopuplist.mainwndproc']
    require('FWindow := Classes.AllocateHWnd(MainWndProc);' in source, 'Popup window procedure assignment differs')
    c_add, = mapped[1,'menus.tpopuplist.add']
    n_add, = idr['menus.tpopuplist.add']
    for pe, owner, target in ((compiled,c_add,c_proc),(native,n_add,n_proc)):
        code = v.image_bytes(pe,owner,38)
        callbacks = [field for field in address_fields(v.decode(code,owner),owner,pe)
                     if field.kind=='image_immediate' and field.target==target]
        require(len(callbacks)==1 and relocation_types(pe).get(owner+callbacks[0].offset)==3,
                'Popup window method pointer is unproved')
    yield c_proc,n_proc,dict(kind='Named Delphi window callback in matching AllocateHWnd call site',
                            symbol='Menus.TPopupList.MainWndProc')


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from platform_bindings(compiled,native,mapped,idr)
    yield from retained_data(compiled,native,mapped,map_text,index)
    yield from command_pool(compiled,native,mapped,idr,index)
    yield from binding_rows(compiled,native,mapped,idr,map_text,pairs,index)
