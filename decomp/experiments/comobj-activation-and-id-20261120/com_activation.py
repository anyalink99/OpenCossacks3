"""Pin the stock COM activation helpers and their retained HRESULT gate."""
from pathlib import Path
import re
from uuid import UUID

from address_link import readonly_literal, relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG = BASE / 'tnt-unicode-registration-20261119/registration.py'
SEEN = BASE / 'vcl-ole-interface-and-server-20261120/proof.json'
SYSTEM = v.D / 'reference/delphi7/Source/Rtl/Sys/System.pas'
REFERENCE = v.D / 'reference/delphi7/Source/Rtl/Common/ComObj.pas'
SOURCE = v.D / 'recovered/pascal-com-activation-20261120/ComObj.pas'
DPR = SOURCE.parent/'ComActivationProbe.dpr'
INPUTS = (HERE/'com_activation.py',REG,SEEN,SYSTEM,REFERENCE,SOURCE,DPR)
reg = v.load('_com_activation_extent',REG)


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    name = item['symbol'].partition('.')[2]
    prior, = (row for row in read(SEEN)['bindings'].values() if row.get('symbol')==name)
    require(prior['native_sha256']==item['native_sha256'] and
            prior['kind']=='Bounded COM API with identical imports and argument shape',
            'Missing independent OleServer COM API identity')
    row = reg.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    row['ownership'] = dict(kind='COM API body bound by OleServer and fresh stock Pascal source',
                            prior_report=SEEN.relative_to(v.D).as_posix(),native_sha256=prior['native_sha256'])
    return row


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    require(SOURCE.read_text(encoding='latin1')==REFERENCE.read_text(encoding='latin1'),
            'Stock ComObj source differs from pinned reference')
    source = SOURCE.read_text(encoding='latin1')
    require('if not Succeeded(Result) then OleError(Result);' in source and
            "raise EOleSysError.Create('', ErrorCode, 0);" in source,
            'Missing stock HRESULT and exception type source')
    ccheck, = mapped[1,'comobj.olecheck']
    cerr, = mapped[1,'comobj.oleerror']
    csucceeded, = mapped[1,'activex.succeeded']
    cctor, = mapped[1,'comobj.eolesyserror.create']
    craise, = mapped[1,'system.@raiseexcept']
    ncheck,nerr,nsucceeded = 0x606684,0x606668,0x421BD0
    nctor, = idr['_unit212.eolesyserror.create']
    nraise, = idr['system.@raiseexcept']
    vmts = v.s.class_identity(compiled,native,'EOleSysError')
    code = []
    for pe,check,error,succeeded,ctor,raise_,vmt in zip(
            (compiled,native),(ccheck,ncheck),(cerr,nerr),(csucceeded,nsucceeded),
            (cctor,nctor),(craise,nraise),vmts):
        raw = v.image_bytes(pe,check,23)
        require(raw[:5]==bytes.fromhex('538bd88bc3') and raw[10:16]==bytes.fromhex('84c075078bc3') and
                raw[-2:]==b'\x5b\xc3' and reg.direct_call(pe,check+5)==succeeded and
                reg.direct_call(pe,check+16)==error, 'Different HRESULT check frame')
        require(v.image_bytes(pe,succeeded,9)==bytes.fromhex('a9000000800f94c0c3'),
                'Different HRESULT sign predicate')
        prefix = v.image_bytes(pe,error,11)
        relocs = relocation_types(pe)
        require(prefix==bytes.fromhex('538bd8536a0033c9b201a1') and
                relocs.get(error+11)==relocs.get(vmt-76)==3 and
                v.s.ptr(pe,error+11)==vmt-76 and v.s.ptr(pe,vmt-76)==vmt and
                reg.direct_call(pe,error+0xF)==ctor and reg.direct_call(pe,error+0x14)==raise_,
                'HRESULT failure does not construct and raise the typed COM exception')
        code.append(dict(check=check,error=error,succeeded=succeeded,exception_vmt=vmt))
    yield ccheck,ncheck,dict(kind='HRESULT sign test and typed EOleSysError failure flow', roles=code)

    ccreate, = mapped[1,'comobj.createcomobject']
    ncreate = 0x606750
    system = SYSTEM.read_text(encoding='latin1')
    require('IUnknown = IInterface;' in system, 'Different IUnknown interface alias')
    uuid, = re.findall(r'\bIInterface = interface\s*\[\'\{([^}]+)\}\']',system)
    iid = UUID(uuid).bytes_le
    targets = []
    for pe,at in ((compiled,ccreate),(native,ncreate)):
        operand = at+0xF
        require(relocation_types(pe).get(operand)==3 and v.image_bytes(pe,operand-1,1)==b'\x68',
                'CreateComObject has another interface argument')
        target = v.s.ptr(pe,operand)
        require(readonly_literal(pe,target,16)==iid,'CreateComObject IUnknown GUID differs')
        targets.append(target)
    yield *targets,dict(kind='Exact Delphi IUnknown GUID', guid=str(UUID(bytes_le=iid)))
