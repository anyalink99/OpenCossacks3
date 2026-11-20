"""Bind Delphi help manager classes, interfaces and compiler cleanup."""
from pathlib import Path
import re
from uuid import UUID

from address_link import readonly_literal, relocation_types, resource_string_identity
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
RTL_PROOF = BASE / 'rtl-core-20261116/proof.json'
HISTORICAL = BASE / 'save-replay-10/native-bindings.json'
SOURCE = v.D / 'recovered/pascal-fast-vcl-129/HelpIntfs.pas'
SYSTEM = v.D / 'reference/delphi7/Source/Rtl/Sys/System.pas'
REG = v.load('_help_manager_extent', REG_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, RTL_PROOF, HISTORICAL, SOURCE, SYSTEM)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    references = tuple(relocation_types(pe) for pe in images)
    source = SOURCE.read_text(encoding='latin1')
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1, symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Help manager native method differs: ' + symbol)
        yield ca, na, dict(kind='Paired Delphi MAP and native help-manager method', symbol=symbol)
    for cls in ('TStringList', 'EHelpSystemException', 'THelpViewerNode'):
        vmts = v.s.class_identity(compiled, native, cls)
        cells = tuple(vmt-76 for vmt in vmts)
        require(all(refs.get(cell) == 3 and v.s.ptr(pe, cell) == vmt
                    for pe, refs, cell, vmt in zip(images,references,cells,vmts)), 'Help class VMT cell differs')
        yield *cells, dict(kind='Named help-manager dependency VMT self pointer', cls=cls, vmts=vmts)
    cm, = mapped[2, 'sysinit.hinstance']
    modules = cm, 0x8FD668
    for name, ca, na in (('hNothingFound',0x425058,0x43B374), ('hNoContext',0x425060,0x43B37C),
                         ('hNoTopics',0x425068,0x43B384)):
        message, = re.findall(r'\b'+name+r"\s*=\s*'([^']+)';", source)
        require(all(resource_string_identity(pe, at) == (module, {0: message})
                    for pe, at, module in zip(images, (ca,na), modules)), 'Help resource differs: '+name)
        yield ca, na, dict(kind='Complete HelpIntfs resourcestring', symbol=name, text=message)
    type_cells = (('IExtendedHelpViewer',0x424D54,0x43B070), ('ISpecialWinHelpViewer',0x424D90,0x43B0AC))
    guids = set()
    for name, ca, na in type_cells:
        guid, = re.findall(r'\b'+name+r" = interface\(\w+\)\s*\['(\{[0-9A-Fa-f-]+\})'\]", source)
        guids.add(UUID(guid))
        expected = bytes((15,len(name)))+name.encode('ascii')
        require(all(refs.get(cell) == 3 and v.s.ptr(pe, cell) == cell+4 and
                    v.image_bytes(pe, cell+4, len(expected)) == expected
                    for pe, refs, cell in zip(images,references,(ca,na))), 'Help-interface type descriptor differs: '+name)
        yield ca, na, dict(kind='Linked Delphi interface typeinfo cell with typed name and kind', name=name)
    guid, = guids
    for ca, na in ((0x425624,0x43B940),(0x42594C,0x43BC68),(0x425A50,0x43BD6C),(0x42530C,0x43B628)):
        require(all(readonly_literal(pe, at, 16) == guid.bytes_le for pe, at in zip(images,(ca,na))),
                'Help-interface GUID differs')
        yield ca, na, dict(kind='Complete Delphi help-interface GUID', guid=str(guid))
    name = 'System.@FinalizeArray'
    ca, = mapped[1, name.casefold()]
    na = read(HISTORICAL)[name]
    prefix = bytes.fromhex('83f9000f84e00000005053565789c389d689cf31d28a068a56013c0a74253c0b743e'
                           '3c0c74513c0d745c3c0e74763c0f0f84840000003c110f848b000000e997')
    require(na == 0x406270 and 'procedure _FinalizeArray(p: Pointer; typeInfo: Pointer; elemCount: Cardinal);' in
            SYSTEM.read_text(encoding='latin1') and index['ranges'][str(na)]['chunks'] == [dict(start=na,end=na+234)] and
            v.image_bytes(compiled,ca,len(prefix)) == v.image_bytes(native,na,len(prefix)) == prefix,
            'Delphi FinalizeArray managed type dispatch differs')
    yield ca, na, dict(kind='Pinned compiler intrinsic with complete type selector dispatch prefix', symbol=name)
    ca, na = 0x40CD40, 0x412B28
    choices = mapped[1,'sysutils.supports']
    require(ca in choices and na in idr['sysutils.supports'], 'Support interface overload identity differs')
    accepted, = [row for row in read(RTL_PROOF)['functions'] if row['va'] == na]
    left, cg = v.s.managed.bounded(compiled, ca, min(at for at in choices if at > ca), 0)
    right, ng = v.s.managed.bounded(native, na, na+34, 0)
    require(left == right and len(right) == accepted['size'] == 34 and v.sha(right) == accepted['native_sha256'],
            'Previously accepted IInterface overload body differs')
    require(all(row['evidence'] == 'same_internal_instruction' for row in v.prove_body(left,ca,compiled,right,na,native,{})),
            'Unexpected external reference in Supports overload')
    yield ca, na, dict(kind='Previously accepted IInterface/IID/out Supports overload', sha256=v.sha(right))
