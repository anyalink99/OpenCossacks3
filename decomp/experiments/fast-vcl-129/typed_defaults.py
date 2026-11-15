"""Typed mask and border defaults, plus the named Menus ownership initializer."""
from dataclasses import asdict
import re
import struct
from address_link import decode, image_bytes, relocation_types, sha
from graph_link import bounded_body

def data_sections(pe):
    for section in pe.sections:
        if section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000:
            yield pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress,section.get_data()

def writable(pe,va,size):
    section=pe.get_section_by_rva(va-pe.OPTIONAL_HEADER.ImageBase)
    offset=va-pe.OPTIONAL_HEADER.ImageBase-section.VirtualAddress
    assert section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
    assert 0<=offset and offset+size<=section.Misc_VirtualSize
    return section,offset

def pin(c,n,names,index,prior,sources,idr):
    nr,cr=relocation_types(n),relocation_types(c)
    mask=sources['MaskUtils']
    assert re.search(r"var\s+DefaultBlank: Char = '_';\s+MaskFieldSeparator: Char = ';';\s+MaskNoSave: Char = '0';",mask)
    mask_symbols=['MaskUtils.'+q for q in ('DefaultBlank','MaskFieldSeparator','MaskNoSave')]
    mc=names[mask_symbols[0]]
    assert [names[q]-mc for q in mask_symbols]==[0,4,8]
    mask_matches=[]
    for at,body in data_sections(n):
        mask_matches.extend(at+off for off in range(0,len(body)-8,4)
                            if body[off:off+9:4]==b'_;0' and not any(at+off+k in nr for k in range(9)))
    mn,=mask_matches
    reports=[]
    spans=[]
    for i,symbol in enumerate(mask_symbols):
        compiled,native=mc+4*i,mn+4*i
        assert image_bytes(c,compiled,1)==image_bytes(n,native,1)==b'_;0'[i:i+1]
        assert compiled not in cr and native not in nr
        writable(c,compiled,1)
        writable(n,native,1)
        spans.append(dict(rebuilt=compiled,native=native,size=1))
        reports.append(dict(kind='named_mask_default',symbol=symbol,compiled_va=compiled,
                            native_va=native,default=b'_;0'[i],size=1,native_storage_retained=True))
    tool=sources['ToolWin']
    assert "InnerStyles: array[TEdgeStyle] of Integer = (0, BDR_RAISEDINNER, BDR_SUNKENINNER);" in tool
    assert "OuterStyles: array[TEdgeStyle] of Integer = (0, BDR_RAISEDOUTER, BDR_SUNKENOUTER);" in tool
    assert "Ctl3DStyles: array[Boolean] of Integer = (BF_MONO, 0);" in tool
    style=struct.pack('<8I',0,4,8,0,1,2,0x8000,0)
    sc=names['ToolWin.InnerStyles']
    assert names['ToolWin.OuterStyles']==sc+12 and names['ToolWin.Ctl3DStyles']==sc+24
    assert image_bytes(c,sc,len(style))==style
    style_matches=[]
    for at,body in data_sections(n):
        style_matches.extend(at+q.start() for q in re.finditer(re.escape(style),body))
    sn,=style_matches
    for at,rel in ((sc,cr),(sn,nr)):
        assert not any(at+i in rel for i in range(len(style)))
    for offset,size,name in ((0,12,'InnerStyles'),(12,12,'OuterStyles'),(24,8,'Ctl3DStyles')):
        spans.append(dict(rebuilt=sc+offset,native=sn+offset,size=size))
        reports.append(dict(kind='named_Border_style_table',symbol='ToolWin.'+name,compiled_va=sc+offset,
                            native_va=sn+offset,size=size,initial_bytes=style[offset:offset+size].hex(),native_storage_retained=True))

    ni=0x4860E8
    assert 'Menus.Initialization_004860E8' in idr
    assert all(line in sources['Menus'] for line in ('CommandPool := TBits.Create;',
           'PopupList := TPopupList.Create;', 'ShortCutItems := TMenuItemStack.Create;'))
    ci=names['Menus.Menus']
    upper=min(int(key) for key in index['ranges'] if int(key)>ni)
    assert upper==0x488898 and 'Controls.ChangeBiDiModeAlignment_00488898' in idr
    compiled_upper=min(va for va in names.values() if va>ci)
    code,cg=bounded_body(c,ci,compiled_upper,profile='recovery')
    raw,ng=bounded_body(n,ni,upper,profile='recovery')
    def stores(pe,raw,at,class_cell,rel,ctor):
        seq=decode(raw,at)
        hits=[]
        for i in range(1,len(seq)-2):
            p,q,r,s=seq[i-1:i+3]
            if bytes(q.bytes)!=b'\xa1'+class_cell.to_bytes(4,'little'):continue
            if bytes(p.bytes)!=b'\xb2\x01' or bytes(s.bytes[:1])!=b'\xa3' or r.mnemonic!='call':continue
            assert r.operands[0].imm==ctor and rel.get(q.address+1)==rel.get(s.address+1)==3
            hits.append((int.from_bytes(s.bytes[1:],'little'),s.address))
        result,=hits
        sec,offset=writable(pe,result[0],4)
        if offset<sec.SizeOfRawData:assert image_bytes(pe,result[0],4)==bytes(4)
        return result
    bindings={}
    info=[('CommandPool','TBits','System.TObject.Create',0x404544),
          ('PopupList','TPopupList','System.TObject.Create',0x404544),
          ('ShortCutItems','TMenuItemStack','Contnrs.TOrderedList.Create',0x43A8D4)]
    assert 'Contnrs.TOrderedList.Create_0043A8D4' in idr
    for var,typ,constructor,na in info:
        cv,nv=prior.class_identity(c,n,typ)
        comp=stores(c,code,ci,cv-76,cr,names[constructor])
        native=stores(n,raw,ni,nv-76,nr,na)
        sym='Menus.'+var
        assert comp[0]==names[sym]
        bindings[comp[0]]=native[0]
        reports.append(dict(kind='retained_native_menu_instance',symbol=sym,type=typ,
            compiled_va=comp[0],native_va=native[0],native_vmt=nv,compiled_vmt=cv,initializer=ni,
            initializer_sha256=sha(raw),native_initializer_fields=[asdict(q) for q in ng],compiled_initializer_fields=[asdict(q) for q in cg],
            native_store=native[1],compiled_store=comp[1],native_storage_retained=True,source_data_installed=False))
    return bindings,spans,reports
