"""Check buttonless Unicode VCL controls through typed properties and callbacks."""
from pathlib import Path
import re

from address_link import relocation_types, resource_string_identity
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REGISTRATION = BASE/'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_tnt_text_control_extent',REGISTRATION)
DMT_PATH = BASE/'vcl-control-message-dispatch-20261118/verify.py'
DMT = v.load('_tnt_listbox_message_slots',DMT_PATH)
RTTI_PATH = BASE/'vcl-property-and-named-methods-20261118/verify.py'
RTTI = v.load('_tnt_edit_property_owner',RTTI_PATH)
FILE_PATH = BASE/'tnt-file-primitives-20261119/file_primitives.py'
FILE = v.load('_tnt_text_unicode_state',FILE_PATH)
SOURCE = v.D/'recovered/pascal-fast-tnt-112/TntStdCtrls.pas'
CONSTS = v.D/'reference/delphi7/Source/Vcl/Consts.pas'
TNT = BASE/'fast-tnt-112/proof.json'
UNICODE = BASE/'unicode-ui-20261116b/proof.json'
INPUTS = (Path(__file__).resolve(),REGISTRATION,DMT_PATH,RTTI_PATH,FILE_PATH,SOURCE,CONSTS,TNT,UNICODE,
          *REG.INPUTS,*FILE.INPUTS)
prove_owner = REG.prove_owner


def class_methods(compiled,native,mapped):
    for klass,method,offset,va in (
        ('TD7PatchedComboBoxStrings','Add',56,0x8DCFBC),
        ('TD7PatchedComboBoxStrings','Insert',96,0x8DD040),
        ('TTntComboBoxStrings','Add',56,0x8DD1E8),
        ('TTntComboBoxStrings','Insert',100,0x8DD2A4),
        ('TTntCustomLabel','DoDrawText',180,0x8DF95C),
    ):
        ca, = mapped[1,('TntStdCtrls.'+klass+'.'+method).casefold()]
        cv,nv = v.s.class_identity(compiled,native,klass)
        for pe,vm,address in ((compiled,cv,ca),(native,nv,va)):
            require(relocation_types(pe).get(vm+offset)==3 and v.s.ptr(pe,vm+offset)==address,
                    'Different source-owned VMT method: '+klass+'.'+method)
        yield ca,va,dict(kind='Named Delphi class virtual method',name=klass,slot=offset)


def resource(compiled,native,mapped,idr,index):
    source = SOURCE.read_text(encoding='latin1')
    require('raise EOutOfResources.Create(SInsertLineError)' in source,'Combo box insertion failure path differs')
    message, = re.findall(r"\bSInsertLineError\s*=\s*'([^']+)';",CONSTS.read_text(encoding='latin1'))
    owner, = mapped[2,'sysinit.hinstance']
    for pe,cell,module in ((compiled,0x488250,owner),(native,0x8FBEE0,0x8FD668)):
        require(relocation_types(pe).get(cell)==3 and resource_string_identity(pe,v.s.ptr(pe,cell))==(module,{0:message}),
                'SInsertLineError resource text or module differs')
    yield 0x488250,0x8FBEE0,dict(kind='Complete SInsertLineError resource text and module',text=message)
    cv,nv = v.s.class_identity(compiled,native,'EOutOfResources')
    require(nv-76==0x422298 and all(v.s.ptr(pe,vm-76)==vm and relocation_types(pe).get(vm-76)==3
                                  for pe,vm in ((compiled,cv),(native,nv))),'EOutOfResources class VMT differs')
    yield cv-76,nv-76,dict(kind='Retained EOutOfResources class and instance size',size=v.s.ptr(native,nv-40))
    yield FILE.LISTBOX.loader(compiled,native,mapped,idr,index)


def edit_and_listbox(compiled,native,mapped):
    source = SOURCE.read_text(encoding='latin1')
    require('property PasswordChar: WideChar read GetPasswordChar write SetPasswordChar' in source
            and 'TntCustomEdit_SetPasswordChar(Self, FPasswordChar, Value);' in source
            and 'message LB_GETTEXTLEN;' in source,'TNT password or list box source contract differs')
    ca, = mapped[1,'tntstdctrls.ttntcustomedit.setpasswordchar']
    helper, = mapped[1,'tntstdctrls.tntcustomedit_setpasswordchar']
    cv,nv = v.s.class_identity(compiled,native,'TTntEdit')
    row = dict(cls='TTntEdit',unit='TntStdCtrls',property='PasswordChar',accessor='set',property_type=[9,'WideChar'])
    records = []
    for pe,vm,setter,target in ((compiled,cv,ca,helper),(native,nv,0x8DCED8,0x8DCD80)):
        actual,cell = RTTI.property_slot(pe,vm,row,relocation_types(pe))
        require(actual==setter and REG.direct_call(pe,setter+8)==target,
                'Published WideChar setter does not reach the native helper')
        records.append(dict(vmt=vm,property_cell=cell,setter=setter,helper=target))
    yield helper,0x8DCD80,dict(kind='Published WideChar PasswordChar setter calls helper',records=records)

    cv,nv = v.s.class_identity(compiled,native,'TTntCustomListBox')
    ca, = mapped[1,'tntstdctrls.tntcustomlistbox_lbgettextlen']
    records = []
    for pe,vm,target in ((compiled,cv,ca),(native,nv,0x8DF3A0)):
        dispatch = DMT.dmt(pe,vm,relocation_types(pe))
        handler = dispatch[0x18A]
        require(REG.direct_call(pe,handler['va']+0x16)==target,'LB_GETTEXTLEN dispatch calls another helper')
        records.append(dict(vmt=vm,handler=handler,callee=target))
    yield ca,0x8DF3A0,dict(kind='LB_GETTEXTLEN message handler in TTntCustomListBox DMT',records=records)


def retained_methods(compiled,native,mapped):
    for proof,name,va in (
        (TNT,'TntStdCtrls.TntCustomListBox_GetOwnerData',0x8DF208),
        (TNT,'TntStdCtrls.TntCustomEdit_GetPasswordChar',0x8DCD54),
        (UNICODE,'TntStdCtrls.TntLabel_DoDrawText',0x8DF6C4),
    ):
        row, = (row for row in read(proof)['functions'] if row['va']==va)
        ca, = mapped[1,name.casefold()]
        native_code = v.image_bytes(native,va,row['size'])
        require(row.get('map_symbol',row.get('symbol')).casefold()==name.casefold()
                and row['status']=='full_pascal_exact' and v.sha(native_code)==row['native_sha256'],
                'Retained Unicode control helper differs: '+name)
        yield ca,va,dict(kind='Previously accepted named TNT control helper',symbol=name,
                         size=len(native_code),native_sha256=v.sha(native_code))
    ca, = mapped[1,'tntstdctrls.widechartoansichar']
    va = 0x8DCD48
    raw = bytes.fromhex('663dff007602b02ac3')
    require(v.image_bytes(compiled,ca,len(raw))==v.image_bytes(native,va,len(raw))==raw,
            'WideChar scalar fallback no longer maps out-of-range code units to an asterisk')
    yield ca,va,dict(kind='Full WideChar to ANSI byte or asterisk leaf',patches=v.prove_body(raw,ca,compiled,raw,va,native,{}))


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from class_methods(compiled,native,mapped)
    yield from resource(compiled,native,mapped,idr,index)
    yield from edit_and_listbox(compiled,native,mapped)
    yield from retained_methods(compiled,native,mapped)
    yield next(FILE.scalar_bindings(compiled,native,mapped))
