"""Bind Win32 dialog extension points and VCL control-state witnesses."""
from pathlib import Path
import re

from capstone.x86_const import X86_OP_MEM

from address_link import Field, address_fields, closed_cfg, relocation_types
from call_bindings import import_thunks
from trial import require, v


HERE = Path(__file__).resolve().parent
REGISTRATION = HERE.parent / 'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_dialog_control_extent', REGISTRATION)
IME_PATH = HERE.parent / 'vcl-ime-edit-20261119/ime_edit.py'
IME = v.load('_dialog_hinstance_witness', IME_PATH)
CARRIER = v.D / 'recovered/pascal-vcl-142'
COMMDLG = v.D / 'reference/delphi7/Source/Rtl/Win/CommDlg.pas'
CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
INPUTS = (Path(__file__).resolve(), REGISTRATION, IME_PATH, COMMDLG, CLASSES,
          *REG.INPUTS, *IME.INPUTS)
prove_owner = REG.prove_owner


def dialog_bindings(compiled,native,mapped,idr):
    source = (CARRIER/'Dialogs.pas').read_text(encoding='latin1')
    consts = COMMDLG.read_text(encoding='latin1')
    c_init, = mapped[1,'dialogs.initglobals']
    n_init, = idr['dialogs.initglobals']
    images = ((compiled,c_init),(native,n_init))
    for variable, name, operand, store, va in (
        ('HelpMsg','HelpMsgString',0x4,0xE,0x8FFF38),
        ('FindMsg','FindMsgString',0x13,0x1D,0x8FFF3C),
        ('WndProcPtrAtom',None,0x44,0x59,0x8F355C),
    ):
        if name:
            require(f'{variable} := RegisterWindowMessage({name});' in source,
                    'Dialog message registration changed')
            literal, = re.findall(r'\b'+name+r"\s*=\s*'([^']+)';",consts,re.I)
            expect_import = b'user32.dll',b'RegisterWindowMessageA'
            invoke = operand+4
            width = 4
        else:
            literal = 'WndProcPtr%.8X%.8X'
            require('WndProcPtrAtom := GlobalAddAtom(StrFmt(AtomText,' in source
                    and f"'{literal}', [HInstance, GetCurrentThreadID]" in source, 'Dialog window atom source changed')
            expect_import = b'kernel32.dll',b'GlobalAddAtomA'
            invoke = 0x52
            width = 2
        raw = literal.encode('ascii')+b'\0'
        constants = []
        addresses = []
        for pe, start in images:
            address = IME.relocated(pe,start+operand,b'\x68' if name else b'\xba')
            require(v.image_bytes(pe,address,len(raw))==raw,'Complete dialog name or format differs')
            require(import_thunks(pe)(REG.direct_call(pe,start+invoke))==expect_import,
                    'Different dialog registration API')
            slot = IME.relocated(pe,start+store,b'\xa3' if name else b'\x66\xa3')
            IME.writable(pe,slot,width,zero=True)
            constants.append(address)
            addresses.append(slot)
        require(set(addresses[:1])==mapped[2,'dialogs.'+variable.casefold()] and addresses[1]==va,
                'Dialog state does not match the Delphi MAP and native store')
        yield *constants,dict(kind='Complete C string for Win32 dialog registration',text=literal)
        yield *addresses,dict(kind='Native and Delphi slot written by matching dialog registration',
                              name=variable,width=width)

    for dialog, api, va in (('Open','GetOpenFileName',0x43DDFC),('Save','GetSaveFileName',0x43DE04)):
        symbol = 'commdlg.'+api.casefold()
        ca, = mapped[1,symbol]
        require(f'Result := DoExecute(@{api});' in source, 'Different common dialog callback')
        for pe,address in ((compiled,ca),(native,va)):
            require(import_thunks(pe)(address)==(b'comdlg32.dll',(api+'A').encode()),
                    'Wrong common dialog Win32 import')
        yield ca,va,dict(kind='Exact imported stdcall passed to TOpenDialog.DoExecute',
                         symbol='CommDlg.'+api, method='T'+dialog+'Dialog.Execute')


def control_classes(compiled,native):
    for name, va in (('TCustomForm',0x471D8C),('TMemoryStream',0x422CFC),('TWriter',0x423164)):
        cv,nv = v.s.class_identity(compiled,native,name)
        metadata = v.scene.class_cell(compiled,cv-76,native,nv-76)
        require(metadata and nv-76==va and metadata['compiled_class']['name']==
                metadata['native_class']['name']==name, 'Class used by control or stream differs')
        yield cv-76,nv-76,metadata


def column_sets(compiled,native,mapped):
    cls = CLASSES.read_text(encoding='latin1')
    enum, = re.findall(r'\bTComponentState\s*=\s*set of\s*\(([^)]+)\)',cls)
    members = [part.strip() for part in enum.split(',')]
    source = (CARRIER/'ComCtrls.pas').read_text(encoding='latin1')
    require('([csLoading, csReading] * LV.ComponentState <> [])' in source,
            'List column stream guard set changed')
    ca, = mapped[1,'comctrls.writecols']
    for ordinal, offset, va, value in (
        (0,0x31,0x4544F0,sum(1<<members.index(item) for item in ('csLoading','csReading'))),
        (1,0x38,0x4544F4,0),
    ):
        leaves = []
        raw = value.to_bytes(4,'little')
        for pe,start in ((compiled,ca),(native,0x4543FC)):
            _,fields = REG.code_fields(pe,start,241)
            field = fields[offset]
            require(field.kind=='image_memory' and relocation_types(pe).get(start+offset)==3
                    and v.image_bytes(pe,field.target,4)==raw, 'Delphi component state constant differs')
            leaves.append(field.target)
        require(leaves[1]==va,'Native component set moved')
        yield *leaves,dict(kind='Complete TComponentState set mask', value=value, empty=bool(ordinal))


def retained_showing(compiled,native,mapped,idr,index):
    symbol = 'Controls.TWinControl.UpdateShowing'
    ca, = mapped[1,symbol.casefold()]
    va, size = 0x48F91C,250
    source = (CARRIER/'Controls.pas').read_text(encoding='latin1')
    require('except\n        FShowing := not ShowControl;\n        raise;' in source,
            'Showing rollback and rethrow source changed')
    require(index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+0xD6),dict(start=va+0xF3,end=va+size)],
            'Showing indexed ownership differs')
    normalized = []
    shape = []
    for pe,start in ((compiled,ca),(native,va)):
        code = v.image_bytes(pe,start,size)
        ins = v.decode(code,start)
        fields = address_fields(ins,start,pe)
        by_offset = {field.offset:field for field in fields}
        fs = [(i.address-start,i.bytes.hex()) for i in ins
              if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)]
        require(fs==[(0xB5,'64ff30'),(0xB8,'648920'),(0xD1,'648910')]
                and relocation_types(pe).get(start+0xB1)==3 and by_offset[0xB1].target==start+0xD6
                and code[0xD4:0xD7]==b'\xeb\x1d\xe9' and code[0xDB:0xE9]==bytes.fromhex('8a45fb34018b55fc8882a6010000')
                and code[0xE9]==code[0xEE]==0xE8 and code[-1:]==b'\xc3',
                'Delphi showing exception frame or rollback differs')
        names = {0x7A:'classes.tlist.get',0xC8:'controls.tcontrol.perform',0xD7:'system.@handleanyexception',
                 0xEA:'system.@raiseagain',0xEF:'system.@doneexcept'}
        masked = bytearray(code)
        for field in fields:
            if start<=field.target<start+size:
                if pe is compiled:
                    shape.append((field.offset,field.target-start))
                else:
                    require((field.offset,field.target-start) in shape,'Showing internal branch differs')
            else:
                expected = (mapped[1,names[field.offset]] if pe is compiled else idr[names[field.offset]])
                require(expected=={field.target},'Showing calls a different Delphi dependency')
            masked[field.offset:field.offset+field.width] = bytes(field.width)
        # The registered Delphi runtime resumes at the rollback immediately
        # after its JMP. Include that entry only after checking the exact frame.
        implicit = Field(0,0,'verified_any_except_resume',start+0xDB,False)
        closed_cfg(ins,start,fields+[implicit])
        normalized.append(bytes(masked))
    require(normalized[0]==normalized[1],'Showing non-address instructions differ')
    return ca,va,dict(kind='Complete retained showing update and typed exception resume',
                      native_sha256=v.sha(v.image_bytes(native,va,size)),size=size,resume=va+0xDB)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from IME.module_instance(compiled,native,mapped)
    yield from dialog_bindings(compiled,native,mapped,idr)
    yield from control_classes(compiled,native)
    yield from column_sets(compiled,native,mapped)
    yield retained_showing(compiled,native,mapped,idr,index)
