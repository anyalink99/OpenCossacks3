"""Retained SysUtils platform data and formatting defaults from their native writers."""
import re
from address_link import ansi_literal, decode, image_bytes, relocation_types, sha

PLATFORM_INIT=0x4115E4
FORMAT_INIT=0x41208C

def pin(c,n,names,index,prior,source,idr):
    native_labels={'SysUtils.InitPlatformId':PLATFORM_INIT,'SysUtils.CheckWin32Version':0x411654,
                   'SysUtils.GetFormatSettings':FORMAT_INIT,'SysUtils.StringReplace':0x412404,
                   'SysUtils.GetLocaleStr':0x4105E4,'SysUtils.GetLocaleChar':0x410630,
                   'System.@LStrAsg':0x405454,'System.@LStrFromArray':0x405670}
    for name,va in native_labels.items():
        assert re.search(re.escape(f'{name}_{va:08X}')+r'\b',idr,re.I)
    platform_names=('Win32Platform','Win32MajorVersion','Win32MinorVersion','Win32BuildNumber','Win32CSDVersion')
    for name,field in zip(platform_names,('dwPlatformId','dwMajorVersion','dwMinorVersion','dwBuildNumber','szCSDVersion')):
        assert name+' := '+field in source
    char_fields=(('ThousandSeparator','LOCALE_STHOUSAND',0x0F,','),('DecimalSeparator','LOCALE_SDECIMAL',0x0E,'.'),
                 ('DateSeparator','LOCALE_SDATE',0x1D,'/'),('TimeSeparator','LOCALE_STIME',0x1E,':'),
                 ('ListSeparator','LOCALE_SLIST',0x0C,','))
    for name,macro,num,char in char_fields:
        assert f"{name} := GetLocaleChar(DefaultLCID, {macro}, '{char}');" in source
    str_fields=(('TimeAMString','LOCALE_S1159',0x28,'am'),('TimePMString','LOCALE_S2359',0x29,'pm'))
    for name,macro,num,string in str_fields:
        assert f"{name} := GetLocaleStr(DefaultLCID, {macro}, '{string}');" in source

    cr,nr=relocation_types(c),relocation_types(n)
    def bounded(label,nend):
        a=names[label]
        v=native_labels[label]
        u=min(x for x in names.values() if x>a)
        cb,cg=prior.managed.bounded(c,a,u,names['System.@HandleFinally'])
        nb,ng=prior.managed.bounded(n,v,nend,0x404D1C)
        return (a,cb,cg),(v,nb,ng)
    def import_contract(pe,target,expected):
        raw=image_bytes(pe,target,6)
        assert raw[:2]==b'\xff\x25' and relocation_types(pe).get(target+2)==3
        assert prior.imports(pe)[int.from_bytes(raw[2:],'little')]==expected
    def platform(pe,owner,rel,from_chars):
        at,code,_=owner
        assert code[:14]==bytes.fromhex('81c46cffffffc704249400000054') and code[14]==0xe8
        target=at+19+int.from_bytes(code[15:19],'little',signed=True)
        import_contract(pe,target,('kernel32.dll','GetVersionExA'))
        for offset,expected in ((0x17,b'\x8b\x44\x24\x10'),(0x20,b'\x8b\x44\x24\x04'),
                                (0x29,b'\x8b\x44\x24\x08'),(0x3b,b'\x8b\x44\x24\x0c\x25\xff\xff\x00\x00'),
                                (0x4b,b'\x8b\x44\x24\x0c'),(0x59,b'\x8d\x54\x24\x14\xb9\x80\x00\x00\x00')):
            assert code[offset:offset+len(expected)]==expected
        assert code[0x62]==0xE8 and at+0x67+int.from_bytes(code[0x63:0x67],'little',signed=True)==from_chars
        def store(pos,opcode):
            assert code[pos]==opcode and rel.get(at+pos+1)==3
            return int.from_bytes(code[pos+1:pos+5],'little'),at+pos
        a=[store(offset,0xA3) for offset in (0x1b,0x24,0x2d,0x44)]
        assert store(0x4f,0xA3)[0]==a[-1][0]
        return a+[store(0x54,0xB8)]
    def format_fields(pe,owner,rel,charloc,strloc,assign):
        at,code,_=owner
        seq=decode(code,at)
        result={}
        for i,call in enumerate(seq):
            if call.mnemonic!='call':continue
            target=call.operands[0].imm
            if target not in (charloc,strloc):continue
            sel=seq[i-2]
            assert seq[i-1].bytes==b'\x8b\xc3' and sel.bytes[:1]==b'\xba'
            selector=sel.operands[1].imm
            if target==charloc:
                words=[(name,text) for name,_,num,text in char_fields if num==selector]
                if not words:continue
                name,default=words[0]
                assert seq[i-3].bytes==b'\xb1'+default.encode('ascii')
                store=seq[i+1]
                assert store.bytes[:1]==b'\xa2'
            else:
                words=[(name,text) for name,_,num,text in str_fields if num==selector]
                if not words:continue
                name,default=words[0]
                literal=seq[i-3]
                assert literal.bytes[:1]==b'\xb9' and rel.get(literal.address+1)==3
                assert ansi_literal(pe,literal.operands[1].imm)[8:-1]==default.encode('ascii')
                move,store,assign_call=seq[i+1:i+4]
                assert move.bytes[:2]==b'\x8b\x55' and store.bytes[:1]==b'\xb8'
                assert assign_call.mnemonic=='call' and assign_call.operands[0].imm==assign
            assert name not in result and rel.get(store.address+1)==3
            result[name]=(int.from_bytes(store.bytes[1:],'little'),store.address)
        assert len(result)==len(char_fields)+len(str_fields)
        return result
    bindings={}
    reports=[]
    def record(name,cfield,nfield,width,owner,typ):
        x,y=cfield[0],nfield[0]
        symbol='SysUtils.'+name
        assert x==names[symbol]
        for pe,va in ((c,x),(n,y)):
            sec=pe.get_section_by_rva(va-pe.OPTIONAL_HEADER.ImageBase)
            offset=va-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
            assert sec.Characteristics & 0x80000000 and not sec.Characteristics & 0x20000000
            assert 0<=offset and offset+width<=sec.Misc_VirtualSize
            if offset<sec.SizeOfRawData:assert image_bytes(pe,va,width)==bytes(width)
        bindings[x]=y
        reports.append(dict(symbol=symbol,type=typ,size=width,compiled_va=x,native_va=y,native_writer=nfield[1],
                            compiled_writer=cfield[1],native_initializer=owner,native_storage_retained=True,source_data_installed=False))
    pc,pn=bounded('SysUtils.InitPlatformId',native_labels['SysUtils.CheckWin32Version'])
    ca=platform(c,pc,cr,names['System.@LStrFromArray'])
    na=platform(n,pn,nr,native_labels['System.@LStrFromArray'])
    for name,x,y in zip(platform_names,ca,na):
        record(name,x,y,4,PLATFORM_INIT,'AnsiString' if name=='Win32CSDVersion' else 'Integer')
    fc,fn=bounded('SysUtils.GetFormatSettings',native_labels['SysUtils.StringReplace'])
    ca=format_fields(c,fc,cr,names['SysUtils.GetLocaleChar'],names['SysUtils.GetLocaleStr'],names['System.@LStrAsg'])
    na=format_fields(n,fn,nr,native_labels['SysUtils.GetLocaleChar'],native_labels['SysUtils.GetLocaleStr'],native_labels['System.@LStrAsg'])
    for name in sorted(ca):
        width=1 if any(r[0]==name for r in char_fields) else 4
        record(name,ca[name],na[name],width,FORMAT_INIT,'Char' if width==1 else 'AnsiString')
    initializers=[dict(symbol=name,compiled_va=co[0],native_va=no[0],compiled_sha256=sha(co[1]),native_sha256=sha(no[1]),
                       compiled_graph=co[2],native_graph=no[2])
                  for name,co,no in [('SysUtils.InitPlatformId',pc,pn),('SysUtils.GetFormatSettings',fc,fn)]]
    return bindings,reports,initializers
