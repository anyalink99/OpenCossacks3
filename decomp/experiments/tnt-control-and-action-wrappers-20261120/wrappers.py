"""Bind TNT forwarding targets and verify virtual or dynamic method ownership."""
from pathlib import Path

from address_link import address_fields, image_bytes, relocation_types
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG = BASE / 'tnt-unicode-registration-20261119/registration.py'
DISPATCH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
ACTN = BASE / 'ui-unicode-20261116c/proof.json'
LISTBOX = BASE / 'tnt-unicode-text-controls-20261119/proof.json'
ASSIGN = BASE / 'tnt-action-propagation-20261119/proof.json'
SOURCE = v.D / 'recovered/pascal-fast-tnt-112'
INPUTS = (HERE/'wrappers.py', REG, DISPATCH, ACTN, LISTBOX, ASSIGN,
          *(SOURCE/(unit+'.pas') for unit in ('TntActnList','TntStdActns','TntButtons','TntStdCtrls')))
reg = v.load('_tnt_wrapper_extent', REG)
dispatch = v.load('_tnt_wrapper_dispatch', DISPATCH)


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    info = item['dispatch']
    slot = info['slot']
    vmts = v.s.class_identity(compiled,native,info['cls'])
    records = []
    for image,vmt in zip((compiled,native),vmts):
        relocs = relocation_types(image)
        if info['kind']=='VMT':
            field = vmt+slot
            require(relocs.get(field)==3, 'Missing TNT virtual slot relocation')
            record = dict(cell=field,va=v.s.ptr(image,field))
        else:
            require(info['kind']=='DMT','Unknown TNT method table')
            record = dispatch.dmt(image,vmt,relocs)[slot]
        records.append(record)
    require([row['va'] for row in records]==[ca,item['va']], 'Wrong TNT method owner')
    row = reg.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    row['ownership'] = dict(info,compiled=records[0],native=records[1])
    return row


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    for report,va,symbol in (
        (ACTN,0x8D8F58,'TntActnList.TntControl_BeforeInherited_ActionChange'),
        (LISTBOX,0x8DF3A0,'TntStdCtrls.TntCustomListBox_LBGetTextLen'),
        (ASSIGN,0x8DFF08,'TntStdActns.TntStdActn_AfterInherited_Assign'),
    ):
        prior, = (row for row in read(report)['functions'] if row['va']==va and row['symbol']==symbol)
        ca, = mapped[1,symbol.casefold()]
        require(prior['status']=='full_pascal_exact' and prior['compiled_va']==ca,
                'Retained TNT helper owner differs')
        code = image_bytes(compiled,ca,prior['size'])
        reference = image_bytes(native,va,prior['size'])
        require(v.sha(code)==prior['compiled_sha256'] and v.sha(reference)==prior['native_sha256'] and
                v.replay_link(code,ca,compiled,va,v.proof(prior))==reference,'Retained TNT helper replay differs')
        yield ca,va,dict(kind='Previously proved TNT helper exact replay', symbol=symbol,
                         proof=report.relative_to(v.D).as_posix(), native_sha256=v.sha(reference))

    source = (SOURCE/'TntStdCtrls.pas').read_text(encoding='latin1')
    require('if not TntCombo_ComboWndProc(Self, Message, ComboWnd, ComboProc, DoEditCharMsg) then' in source and
            'if IsWindowUnicode(ComboWnd) then' in source and
            'Result := SendMessageW(ComboWnd, WM_CHAR, WParam, LParam);' in source,
            'TNT combo helper source differs')
    ca, = mapped[1,'tntstdctrls.tntcombo_combowndproc']
    va, = idr['tntstdctrls.sub_008dd72c']
    require(va==0x8DD72C and idr['tntstdctrls.sub_008dd8d4']=={va+424},
            'Changed native combo helper bounds')
    size = 421
    chunks = index['ranges'][str(va)]['chunks']
    require(chunks[0]['start']==va and chunks[-1]['end']==va+size, 'Different indexed combo helper extent')
    evidence = []
    shapes = []
    for image,at in ((compiled,ca),(native,va)):
        raw = image_bytes(image,at,size)
        require(raw[-3:]==b'\xc2\x0c\x00', 'Different TNT combo helper cleanup width')
        fields = address_fields(v.decode(raw,at),at,image)
        thunks = import_thunks(image)
        imports = []
        for offset,entry in ((0x3B,b'IsWindowUnicode'),(0xAC,b'IsWindowUnicode'),
                             (0x10B,b'IsWindowUnicode'),(0x16B,b'SendMessageW')):
            target = reg.direct_call(image,at+offset)
            require(thunks(target)==(b'user32.dll',entry),'Unexpected TNT combo message targets')
            imports.append(dict(offset=offset,import_name=entry.decode('ascii')))
        normalized = bytearray(raw)
        external = []
        for field in fields:
            if not at <= field.target < at+size:
                external.append((field.offset,field.width,field.kind))
                normalized[field.offset:field.offset+field.width]=bytes(field.width)
            elif field.kind != 'relative_branch':
                normalized[field.offset:field.offset+field.width]=(field.target-at).to_bytes(field.width,'little')
        shapes.append((bytes(normalized),external))
        evidence.append(dict(code_sha256=v.sha(raw), imports=imports))
    require(shapes[0]==shapes[1], 'TNT combo helper code or instruction fields differ')
    yield ca,va,dict(kind='Complete combo helper instruction shape and Win32 import identities',
                     body_size=size,evidence=evidence)
