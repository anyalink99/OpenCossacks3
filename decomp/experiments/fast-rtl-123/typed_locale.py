"""Retain original SysUtils locale and MBCS globals for the direct-source carrier."""
import json
import re
from address_link import decode, image_bytes, relocation_types, sha

NATIVE_LEAD_INIT=0x411E9C
NATIVE_LOCALE_INIT=0x411F14
FIELDS={'DefaultLCID':0, 'PriLangID':4, 'SubLangID':8, 'FarEast':12, 'MiddleEast':13}

def writable(pe, va, size):
    section=pe.get_section_by_rva(va-pe.OPTIONAL_HEADER.ImageBase)
    offset=va-pe.OPTIONAL_HEADER.ImageBase-section.VirtualAddress
    assert section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
    assert 0<=offset and offset+size<=section.Misc_VirtualSize

def api_thunk(pe, va, name, prior):
    code=image_bytes(pe,va,6)
    assert code[:2]==b'\xff\x25' and relocation_types(pe).get(va+2)==3
    assert prior.imports(pe)[int.from_bytes(code[2:],'little')]==('kernel32.dll',name)

def pin(c,n,names,index,prior,source,idr,frozen_path):
    assert re.search(r'TSysLocale\s*=\s*packed record\s+DefaultLCID: Integer;\s+PriLangID: Integer;\s+SubLangID: Integer;\s+FarEast: Boolean;\s+MiddleEast: Boolean;\s*end;',source)
    assert re.search(r'\bLeadBytes:\s*set of Char\s*=\s*\[\];',source)
    assert re.search(r'sysutils.InitLeadBytes_00411E9C\b',idr,re.I)
    assert re.search(r'sysutils.InitSysLocale_00411F14\b',idr,re.I)
    assert 'Include(LeadBytes, Char(J));' in source
    rows=json.loads(frozen_path.read_bytes())['native_boundaries']
    previous,=[q for q in rows if q.get('kind')=='retained_native_initialized_TSysLocale']
    assert previous['native_initializer']==NATIVE_LOCALE_INIT and previous['field_offsets']==FIELDS and previous['size']==14
    nc=previous['native_va'];cc=names['SysUtils.SysLocale']
    src=image_bytes(n,NATIVE_LOCALE_INIT,previous['native_initializer_size'])
    assert sha(src)==previous['native_initializer_sha256'] and src.hex()==previous['native_initializer_bytes']
    for pe,va,owner in ((c,cc,names['SysUtils.InitSysLocale']),(n,nc,NATIVE_LOCALE_INIT)):
        writable(pe,va,14)
        start=(b'\xc7\x05'+va.to_bytes(4,'little')+b'\x09\x04\x00\x00'+
               b'\xc7\x05'+(va+4).to_bytes(4,'little')+b'\x09\x00\x00\x00'+
               b'\xc7\x05'+(va+8).to_bytes(4,'little')+b'\x01\x00\x00\x00'+b'\xe8')
        body=image_bytes(pe,owner,96)
        pos=body.index(start);assert body.count(start)==1
        assert all(relocation_types(pe).get(owner+pos+i)==3 for i in (2,12,22))
        target=owner+pos+35+int.from_bytes(body[pos+31:pos+35],'little',signed=True)
        api_thunk(pe,target,'GetThreadLocale',prior)

    lo=names['SysUtils.InitLeadBytes']
    assert str(NATIVE_LEAD_INIT) in index['ranges']
    def lead(pe,start,upper,handler):
        raw,graph=prior.managed.bounded(pe,start,upper,handler)
        ins=decode(raw,start)
        bit,=[i for i,q in enumerate(ins) if q.mnemonic=='bts']
        op=ins[bit]; prev=ins[bit-1]
        assert bytes(prev.bytes)==b'\x25\xff\x00\x00\x00'
        assert bytes(op.bytes[:3])==b'\x0f\xab\x05' and op.size==7
        assert relocation_types(pe).get(op.address+3)==3
        target=int.from_bytes(op.bytes[3:],'little')
        writable(pe,target,32)
        calls=[q for q in ins[:bit] if q.mnemonic=='call']
        assert len(calls)==2
        api_thunk(pe,calls[-1].operands[0].imm,'GetCPInfo',prior)
        return target,dict(initializer=start,size=len(raw),sha256=sha(raw),store=op.address,graph=graph)
    cl,cp=lead(c,lo,names['SysUtils.InitSysLocale'],names['System.@HandleFinally'])
    nu=max(p['end'] for p in index['ranges'][str(NATIVE_LEAD_INIT)]['chunks'])
    nl,np=lead(n,NATIVE_LEAD_INIT,nu,0x404D1C)
    assert cl==names['SysUtils.LeadBytes']
    spans=[dict(symbol='SysUtils.SysLocale',rebuilt=cc,native=nc,size=14),dict(symbol='SysUtils.LeadBytes',rebuilt=cl,native=nl,size=32)]
    report=[dict(kind='retained_direct_locale',fields=FIELDS,native_initializer_sha256=sha(src),**spans[0]),
            dict(kind='retained_lead_byte_set',compiled_evidence=cp,native_evidence=np,**spans[1])]
    return spans,report
