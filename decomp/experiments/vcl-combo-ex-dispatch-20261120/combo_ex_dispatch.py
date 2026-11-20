"""Witness extended combo dispatch, typed styles and inherited delegates."""
from pathlib import Path
import struct

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
COMBO = v.D / 'recovered/pascal-vcl-142/ComCtrls.pas'
FORMS = v.D / 'recovered/pascal-vcl-142/Forms.pas'
CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
COMMCTRL = v.D / 'reference/delphi7/Source/Rtl/Win/CommCtrl.pas'
REG = v.load('_combo_ex_dispatch_extent', REG_PATH)
DMT = v.load('_combo_ex_dispatch_dmt', DMT_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, DMT_PATH, COMBO, FORMS, CLASSES, COMMCTRL)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    relocs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, va = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        dispatch = row.get('dispatch')
        if dispatch:
            cls, kind, slot = (dispatch[key] for key in ('cls','kind','slot'))
            vmts = v.s.class_identity(compiled,native,cls)
            for pe,refs,vm,at in zip(images,relocs,vmts,(ca,va)):
                if kind == 'VMT':
                    require(refs.get(vm+slot) == 3 and v.s.ptr(pe,vm+slot) == at, 'Combo Ex virtual owner differs')
                else:
                    require(kind == 'DMT' and DMT.dmt(pe,vm,refs)[slot]['va'] == at,
                            'Combo Ex dynamic owner differs')
            yield ca, va, dict(kind='Paired extended combo VCL dispatcher', symbol=symbol, dispatcher=dispatch)
        else:
            require(idr[symbol.casefold()] == {va}, 'Native combo Ex method differs: '+symbol)
            yield ca, va, dict(kind='Paired Delphi MAP and extended combo native entry', symbol=symbol)
    source = COMBO.read_text(encoding='latin1')
    for cls in ('TComboBoxExStrings','TComboBoxExActionLink','TComboExItems','TComboExItem'):
        require(f'Result := {cls};' in source, 'Extended combo factory result differs')
        vmts = v.s.class_identity(compiled,native,cls)
        cells = tuple(vm-76 for vm in vmts)
        require(all(refs.get(cell)==3 and v.s.ptr(pe,cell)==vm for pe,refs,cell,vm in zip(images,relocs,cells,vmts)),
                'Named extended combo VMT cell differs')
        yield *cells, dict(kind='Named VMT self pointer for combo Ex factory', cls=cls, vmts=vmts)
    literal = b'ComboBoxEx32\0'
    chars = 0x476534, 0x45F94C
    require("WC_COMBOBOXEX = 'ComboBoxEx32';" in COMMCTRL.read_text(encoding='latin1') and
            'CreateSubClass(Params, WC_COMBOBOXEX);' in source and
            all(v.image_bytes(pe,at,len(literal)) == literal for pe,at in zip(images,chars)), 'Win32 combo Ex class differs')
    yield *chars, dict(kind='Exact WC_COMBOBOXEX string supplied to CreateSubClass', text=literal[:-1].decode())
    c_table, = mapped[2,'comctrls.comboboxexstyles']
    tables = c_table, 0x8F3A24
    require('TComboBoxExStyle = (csExDropDown, csExSimple, csExDropDownList);' in source and
            'CBS_DROPDOWN, CBS_SIMPLE, CBS_DROPDOWNLIST);' in source and
            all(v.image_bytes(pe,at,12) == struct.pack('<3I',2,1,3) for pe,at in zip(images,tables)),
            'Combo Ex VCL style flags differ')
    yield *tables, dict(kind='DWORD style table in TComboBoxExStyle order', flags=[2,1,3])
    for source_path, text, name, alias, nva, size, call_name, n_call in (
        (FORMS, 'Classes.FreeObjectInstance(ObjectInstance);', 'forms.freeobjectinstance',
         'forms.sub_00473734', 0x473734, 6, 'classes.freeobjectinstance', 0x42F4FC),
        (CLASSES, 'function TCollection.Owner: TPersistent;\nbegin\n  Result := GetOwner;', 'classes.tcollection.owner',
         'classes.getultimateowner', 0x42610C, 12, 'system.@calldynainst', 0x40477C),
    ):
        require(text in source_path.read_text(encoding='latin1') and idr[alias] == {nva} and n_call in idr[call_name],
                'Native extended combo helper ownership differs: '+name)
        cva, = mapped[1,name]
        c_call, = mapped[1,call_name]
        left, right = [v.image_bytes(pe,at,size) for pe, at in zip(images,(cva,nva))]
        require(left[-1] == right[-1] == 0xC3, 'Combo Ex retained delegate has no complete return')
        proof = v.prove_body(left,cva,compiled,right,nva,native,{c_call:n_call})
        require(len(proof) == 1, 'Unexpected operand in extended combo delegate')
        yield cva, nva, dict(kind='Paired complete Delphi delegate and matching RTL callee', symbol=name, patches=proof)
