"""Bind Indy's ANSI dispatch table to stub indices, declared variables and interned export names."""
import re
import struct
from objects import ROOT,Object,require,blob

SOURCE='decomp/recovered/pascal-network-indy-20261115/IdWinsock2.pas'

def dispatch(pe,relocs):
    text=(ROOT/SOURCE).read_text(encoding='latin1')
    entries=text.split('WS2StubTable : Array',1)[1].split(');',1)[0]
    entries=re.sub(r'\{\$IFDEF UNICODE\}.*?\{\$ELSE\}(.*?)\{\$ENDIF\}',r'\1',entries,flags=re.S)
    rows=re.findall(r"StubProc:\s*@(\w+)\s*;\s*ProcVar:\s*@@(\w+)\s*;\s*Name:\s*'([\w ]+)'",entries)
    declarations=text[text.index('WSACleanup : lpfn_'):].split('TWSARecvExProc;',1)[0]
    slots=re.findall(r'(?m)^\s*(\w+)\s*:\s*(?:lpfn_\w+|T\w+Proc)\s*;',declarations+'TWSARecvExProc;')
    ordinal={name:i for i,name in enumerate(slots)}
    indices=dict(re.findall(r'procedure (WS2Stub_\w+)\s*;\s*asm\s+mov eax,\s*(\d+);\s*call WS2Call;',text,re.I))
    require(len(ordinal)==len(rows)==112,'Unexpected Winsock dispatch extent')
    init=blob(pe,0x5aeb8c,34)
    require(bytes.fromhex('b970000000b80c738f008bd08b5a048b12891383c00c4975f1') in init,'Missing Winsock installation loop')
    r=Object(0x8f730c,'WS2StubTable','Indy Winsock',SOURCE)
    r.witnesses=[0x5aeafc,0x5aeb9a]
    cursor=0x5ae448;pool={}
    for i,(stub,var,name) in enumerate(rows):
        va=0x5add48+16*i
        code=blob(pe,va,12)
        require(int(indices[stub])==i and code[:5]==b'\xb8'+struct.pack('<I',i) and
                code[5]==0xe8 and va+10+struct.unpack_from('<i',code,6)[0]==0x5aead8 and code[10:]==b'\xff\xe0',
                'Unbound stub '+stub)
        if name not in pool:
            pool[name]=cursor
            cursor=(cursor+len(name)+4)&~3
        require(blob(pe,pool[name],len(name)+1)==name.encode()+b'\0','Unbound export '+name)
        require(all(r.va+12*i+off in relocs for off in (0,4,8)),'Unrelocated Winsock entry')
        r.nums('I',[va,0x904140+4*ordinal[var],pool[name]],f'{stub}, {var}, {name!r}')
    return r
