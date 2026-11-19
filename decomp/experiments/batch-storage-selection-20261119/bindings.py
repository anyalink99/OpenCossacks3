"""Independent typed identities for the two selected families."""
from trial import v, require, import_thunks
import re
import struct


def additional(unit, images, mapped, idr, index):
    source = (v.D/'recovered'/v.UNIT/(unit+'.pas')).read_text(encoding='latin1')
    def anchors(symbol):
        key = (unit+'.'+symbol).casefold()
        ca, = mapped[1,key]
        va, = idr[key]
        require(str(va) in index['ranges'], 'Missing native witness')
        return ca, va

    def field(pe, at, prefix):
        require(v.image_bytes(pe,at,len(prefix)) == prefix, 'Different operand opcode')
        site = at+len(prefix)
        require(v.relocation_types(pe).get(site)==3, 'Missing HIGHLOW')
        return int.from_bytes(v.image_bytes(pe,site,4),'little')

    def api(pe, at, expected):
        ins, = v.decode(v.image_bytes(pe,at,5),at)
        require(ins.mnemonic=='call' and import_thunks(pe)(ins.operands[0].imm)==expected,'Different API call')

    if unit != 'ComCtrls':
        return form_table(images, anchors, field, api, source)
    require('MenuToolBar2 := Self;' in source and
            'ToolMenuKeyHook := SetWindowsHookEx(WH_GETMESSAGE, @ToolMenuKeyMsgHook, 0,' in source and
            'UnhookWindowsHookEx(ToolMenuKeyHook)' in source, 'Hook source differs')
    handles, bars = [], []
    for pe, start, release, toolbar, callback in zip(images, anchors('InitToolMenuKeyHooks'),
            anchors('ReleaseToolMenuKeyHooks'), anchors('TToolBar.InitMenu'), anchors('ToolMenuKeyMsgHook')):
        api(pe,start+9,(b'kernel32.dll',b'GetCurrentThreadId'))
        require(v.image_bytes(pe,start+14,3)==bytes.fromhex('506a00') and
                field(pe,start+17,b'\xb8')==callback and
                v.image_bytes(pe,start+22,3)==bytes.fromhex('506a03'), 'Hook callback or arguments differ')
        api(pe,start+25,(b'user32.dll',b'SetWindowsHookExA'))
        handle=field(pe,start+30,b'\xa3')
        require(handle==field(pe,release+9,b'\xa1') and v.image_bytes(pe,release+14,1)==b'\x50','Different hook argument')
        api(pe,release+15,(b'user32.dll',b'UnhookWindowsHookEx'))
        require(v.image_bytes(pe,toolbar,7)==bytes.fromhex('5356578bfa8bd8') and
                v.image_bytes(pe,toolbar+7,14)==bytes.fromhex('6a00b901000000ba490400008bc3'),
                'Different Self or toolbar message')
        bar=field(pe,toolbar+26,b'\x89\x1d')
        for address in (handle,bar):
            section=pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase)
            require(section and section.Characteristics&0x80000000 and not section.Characteristics&0x20000000,
                    'Expected writable data')
        handles.append(handle)
        bars.append(bar)
    for symbol,pair in [('ToolMenuKeyHook',handles),('MenuToolBar2',bars)]:
        require(mapped[2,('ComCtrls.'+symbol).lower()]=={pair[0]}, 'MAP cell identity differs')
    return dict([handles,bars])


def form_table(images, anchors, field, api, source):
    owner, = re.findall(r'^procedure TCustomForm\.SetWindowState\(Value: TWindowState\);(.*?)^end;',source,re.M|re.S)
    require('TWindowState = (wsNormal, wsMinimized, wsMaximized);' in source and
            'ShowWindow(Handle, ShowCommands[Value]);' in owner,'Different enum or consumer')
    items, = re.findall(r'ShowCommands: array\[TWindowState\] of Integer =\s*\(([^()]+)\);',owner)
    win=(v.D/'reference/delphi7/Source/Rtl/Win/Windows.pas').read_text(encoding='latin1')
    values=[]
    for name in items.split(','):
        value, = re.findall(r'^\s*'+re.escape(name.strip())+r'\s*=\s*(\d+);',win,re.M)
        values.append(int(value))
    data=struct.pack('<3i',*values)
    pair=[]
    for pe,entry in zip(images,anchors('TCustomForm.SetWindowState')):
        locations=[]
        for section in pe.sections:
            raw=section.get_data()
            at=raw.find(data)
            while at!=-1:
                locations.append(pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+at)
                at=raw.find(data,at+1)
        require(v.image_bytes(pe,entry+2,4)==bytes.fromhex('8bda8bf0') and
                v.image_bytes(pe,entry+35,4)==bytes.fromhex('33c08ac3'),'Different typed Value register')
        address=field(pe,entry+39,bytes.fromhex('8b0485'))
        require(locations==[address] and address%4==0 and
                v.image_bytes(pe,entry+46,1)==b'\x50','Expected unique complete source table used as argument')
        api(pe,entry+55,(b'user32.dll',b'ShowWindow'))
        pair.append(address)
    return {pair[0]:pair[1]}
