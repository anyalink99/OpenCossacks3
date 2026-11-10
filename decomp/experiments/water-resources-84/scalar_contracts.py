"""Named four-byte retained native mask; no data installation or code exclusion."""
def pin(c,n,names,index,bindings,config):
    from address_link import image_bytes,sha
    rows=[]
    for q in config:
        assert q['type']=='Cardinal'and q['width']==4 and 0<=q['value']<=0xffffffff
        expected=q['value'].to_bytes(4,'little');at=names[q['symbol']];va=q['native_va']
        assert image_bytes(c,at,4)==image_bytes(n,va,4)==expected,'Typed mask payload differs'
        assert not any(a['start']<va+4 and va<a['end']for row in index['ranges'].values()for a in row['chunks']),'Mask overlaps indexed instruction ownership'
        for pe,address in [(c,at),(n,va)]:
            section=pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase)
            assert section and address+4<=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+section.Misc_VirtualSize
        assert not n.get_section_by_rva(va-n.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000
        assert at not in bindings or bindings[at]==va;bindings[at]=va
        rows.append(dict(q,compiled_va=at,payload_sha256=sha(expected),source_data_installed=False,source_credit=0,
                         role='Named typed Cardinal record field equals original read-only non-instruction mask; only address identity bound'))
    return rows
