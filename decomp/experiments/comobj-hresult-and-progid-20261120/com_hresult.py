"""Identify stock OleCheck, exception ownership, and ProgID-to-CLSID conversion."""
from pathlib import Path

from call_bindings import import_thunks
from trial import require, v


HERE = Path(__file__).resolve().parent
BASE = v.D/'experiments'
COM = BASE/'comobj-activation-and-id-20261120/com_activation.py'
api = v.load('_stock_com_abi',COM)
INPUTS = (HERE/'com_hresult.py', COM, *api.INPUTS)
prove_owner = api.reg.prove_owner


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    observed = list(api.bindings(compiled,native,mapped,idr,map_text,pairs,index))
    left,right,gate = next(row for row in observed if row[2]['kind'].startswith('HRESULT sign test'))
    yield left,right,gate
    crole,nrole = gate['roles']
    yield crole['error'],nrole['error'],dict(kind='Typed OleError raised by the checked HRESULT gate',gate=gate)

    csuccess = crole['succeeded']
    nsuccess = nrole['succeeded']
    yield csuccess,nsuccess,dict(kind='Complete signed HRESULT predicate',code='a9000000800f94c0c3')
    cctor, = mapped[1,'comobj.eolesyserror.create']
    nctor, = idr['_unit212.eolesyserror.create']
    yield cctor,nctor,dict(kind='Unique Delphi constructor and paired native IDR',cls='EOleSysError')
    ccell,ncell = crole['exception_vmt']-76,nrole['exception_vmt']-76
    yield ccell,ncell,dict(kind='Paired relocated Delphi class cells',cls='EOleSysError')

    conversion, = mapped[1,'comobj.progidtoclassid']
    native_conversion = 0x6066C8
    require('OleCheck(CLSIDFromProgID(PWideChar(WideString(ProgID)), Result));' in
            api.SOURCE.read_text(encoding='latin1'),
            'Changed ProgID conversion source')
    for image, at in ((compiled,conversion),(native,native_conversion)):
        target = api.reg.direct_call(image,at+0x2D)
        require(import_thunks(image)(target)==(b'ole32.dll',b'CLSIDFromProgID'),
                'Different native ProgID frontend')
    require(index['ranges'][str(native_conversion)]['chunks']==[dict(start=native_conversion,
            end=native_conversion+89)],'Different bounded native ProgID conversion extent')
