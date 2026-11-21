"""Bind Forms message state and the Pascal state used by menu and mask bit tests."""
import json

from address_link import ansi_literal
from runtime_slots import call,slot


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native, entries, text, idr, selection, known):
    require=helper.require
    mapped,_=helper.symbols(entries)
    names={r['symbol']:r['address'] for r in entries if mapped[r['segment'],r['symbol'].casefold()]=={r['address']}}
    images=(compiled,native)
    menu=selection['units']==['menus']
    sources=v.D/'recovered'/('pascal-fast-vcl-129' if menu else 'pascal-vcl-142')
    rtl=v.D/'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
    require('LeadBytes: set of Char = [];' in rtl.read_text(encoding='latin1'),
            'Different Pascal character-set type')
    def compiled_symbol(label, segment=1):
        value,=mapped[segment,label.casefold()]
        return value
    def native_symbol(label):
        value,=idr[label.casefold()]
        return value
    def bind(a,b,row):
        known[a][b].append(row)

    label='SysUtils.InitLeadBytes'
    roots=compiled_symbol(label),native_symbol(label)
    cells=(0x459230 if menu else 0x4C6A50),0x8FCD8C
    sets=compiled_symbol('SysUtils.LeadBytes',2),0x8F2838
    for im,root,cell,data in zip(images,roots,cells,sets):
        sec=im.get_section_by_rva(data-im.OPTIONAL_HEADER.ImageBase)
        require(slot(im,root+61)==slot(im,cell)==data and sec.Characteristics&0x80000000
                and sec.VirtualAddress+sec.Misc_VirtualSize>=data-im.OPTIONAL_HEADER.ImageBase+32,
                'Different initialized Delphi set of Char')
    bind(*cells,dict(kind='paired_lead_bytes_256_bit_charset',symbol='SysUtils.LeadBytes',width=4,
                     set_size=32,storage=sets,initializer=roots,operand=61))
    previous=v.load('_paired_installed_vcl_menu_operands',exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')

    def class_cell(cls):
        cv,nv=v.s.class_identity(compiled,native,cls)
        a,b=cv-76,nv-76
        require(slot(compiled,a)==cv and slot(native,b)==nv,'Different VCL class layout '+cls)
        bind(a,b,dict(kind='paired_vcl_class',symbol=cls,width=4,vmt=(cv,nv),size=v.s.ptr(native,nv-40)))

    if menu:
        source=(sources/'Menus.pas').read_text(encoding='latin1')
        require("ValidMenuHotkeys: string = '1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ';" in source
                and 'LAvailable := ValidMenuHotkeys;' in source,
                'Different menu hotkey AnsiString state')
        a,b=compiled_symbol('Menus.ValidMenuHotkeys',2),0x8F3D64
        roots=compiled_symbol('Menus.Finalization'),native_symbol('Menus.Finalization')
        clearances=compiled_symbol('System.@LStrClr'),native_symbol('System.@LStrClr')
        raw=b'1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ'
        typed=b'\xff'*4+len(raw).to_bytes(4,'little')+raw+b'\0'
        for im,root,cell,clear in zip(images,roots,(a,b),clearances):
            require(v.image_bytes(im,root+76,1)==b'\xb8' and slot(im,root+77)==cell
                    and call(im,root+81)==clear and ansi_literal(im,slot(im,cell))==typed,
                    'Different typed Menu hotkey declaration or finalization')
        bind(a,b,dict(kind='paired_hotkey_initialized_ansistring',symbol='Menus.ValidMenuHotkeys',
                      width=4,finalization=roots,expected_value=raw.decode()))
        locale_archive=json.loads((exp/'ansi-menu-comparison-20261118/proof.json').read_bytes())
        locale,=(r for r in locale_archive['retained_locale_cells'] if r['symbol']=='SysUtils.SysLocale')
        a,b=0x459248,locale['native_cell']
        c=compiled_symbol('SysUtils.SysLocale',2)
        require(slot(compiled,a)==c and slot(native,b)==locale['native'],'Different retained locale record')
        bind(a,b,dict(kind='accepted_delphi_locale_record',symbol='SysUtils.SysLocale',width=4,evidence=locale))
        class_cell('TStringList')
        label='Menus.TMenuItem.GetAutoHotkeys'
        ca,va=compiled_symbol(label),0x484640
        rec,=(r for l in manifest['pascal_layers'] for r in l['functions'] if r['va']==va)
        record,=(r for r in ledger['functions'] if r['va']==va)
        size=rec['size']
        require(rec['map_symbol']==label and record['ranges']==[[va,va+size]]
                and rec['baseline_sha256']==v.sha(v.image_bytes(native,va,size)),
                'Different accepted auto-hotkey ABI')
        previous.paired_fields(v,compiled,native,ca,va,size)
        bind(ca,va,dict(kind='accepted_exact_menu_auto_hotkeys',symbol=label,width=4))
    else:
        mask=(sources/'Mask.pas').read_text(encoding='latin1')
        require('ArrowKey: array[Boolean] of Word = (VK_LEFT, VK_RIGHT);' in mask,
                'Different Pascal key table declaration')
        a,b=compiled_symbol('Mask.ArrowKey',2),0x8F7958
        for im,at in zip(images,(a,b)):
            require(v.image_bytes(im,at,4)==bytes.fromhex('25002700'),'Different arrow key table bytes')
        bind(a,b,dict(kind='typed_boolean_to_vcl_arrow_key',symbol='Mask.ArrowKey',width=4,values=(37,39)))
        class_cell('TControlCanvas')
        forms=(sources/'Forms.pas').read_text(encoding='latin1')
        require('FocusMessages: Boolean = True;' in forms
                and 'FocusMessages := False;' in forms and 'FocusMessages := True;' in forms
                and "RM_TaskBarCreated := RegisterWindowMessage('TaskbarCreated');" in forms,
                'Different Forms initialization or focus ownership')
        roots=compiled_symbol('Forms.TApplication.WndProc'),native_symbol('Forms.TApplication.WndProc')
        focus=(compiled_symbol('Forms.FocusMessages',2),0x8F3C1C)
        for im,root,base,cell in zip(images,roots,(1266,1263),focus):
            require(v.image_bytes(im,cell,1)==b'\x01'
                    and all(v.image_bytes(im,root+off-2,2)==b'\xc6\x05'
                        and slot(im,root+off)==cell and v.image_bytes(im,root+off+4,1)==bytes([value])
                        for off,value in ((base,0),(base+58,1))),
                    'Different VCL FocusMessages writes')
        bind(*focus,dict(kind='paired_focus_flag_producer',symbol='Forms.FocusMessages',width=1,owner=roots))
        roots=compiled_symbol('Forms.Forms'),native_symbol('Forms.Initialization')
        cells=(compiled_symbol('Forms.RM_TaskbarCreated',2),0x900040)
        for im,root,cell in zip(images,roots,cells):
            site=root+35
            literal=slot(im,site-10)
            require(slot(im,site)==cell and v.image_bytes(im,site-11,1)==b'\x68'
                    and v.image_bytes(im,site-1,1)==b'\xa3'
                    and v.image_bytes(im,literal,15)==b'TaskbarCreated\0'
                    and helper.import_thunks(im)(call(im,site-6))==(b'user32.dll',b'RegisterWindowMessageA'),
                    'Different Forms registered taskbar message')
        bind(*cells,dict(kind='paired_taskbar_registration',symbol='Forms.RM_TaskbarCreated',width=4,initializer=roots))
        verifier=v.load('_paired_vcl_forms_initialized_objects',exp/'official-vcl-142/object_globals.py')
        pairs,reports=verifier.pin(compiled,native,names,index,v.s)
        screen,=(r for r in reports if r['symbol']=='Forms.Screen')
        a,b=screen['compiled_va'],screen['native_va']
        require(pairs[a]==b,'Different Forms.Screen instance')
        bind(a,b,screen)
    result={}
    for case in selection['candidates']:
        label,va=case['symbol'],case['va']
        ca=compiled_symbol(label)
        require(native_symbol(label)==va,'Different native VCL entry point')
        basis=dict(kind='native_and_compiled_named_vcl_map_owner',symbol=label,width=4)
        result[va]=(ca,basis)
        bind(ca,va,basis)
    return result
