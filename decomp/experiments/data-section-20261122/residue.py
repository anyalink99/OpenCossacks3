"""Partition the still-template-dependent DATA by observable PE evidence."""
from collections import Counter
from itertools import groupby
from objects import blob

def classify(pe,section,remaining,relocs,refs,eps):
    va=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress
    tags=['unbound storage' if flag else '' for flag in remaining]
    def assign(start,length,reason):
        for a in range(max(va,start),min(va+len(tags),start+length)):
            if tags[a-va]=='unbound storage':tags[a-va]=reason
    assign(eps,4,'EPSILON2 separate producer')
    for a in sorted(relocs):
        if not va<=a<va+len(tags):continue
        dest=int.from_bytes(blob(pe,a,4),'little')
        if 0x8fb9ec<=a<0x8fce24 and refs.get(a):
            assign(a,4,'referenced linker pointer slots')
        elif 0x401008<dest<0x8f2000:
            hdr=blob(pe,dest-8,8)
            n=int.from_bytes(hdr[4:],'little')
            if hdr[:4]==b'\xff'*4 and 0<n<65536 and blob(pe,dest+n,1)==b'\0':
                assign(a,4,'pointers to native AnsiString literals')
        assign(a,4,'other relocated addresses')
    counts=Counter(tag for tag in tags if tag)
    lines=['start_va\tend_va_exclusive\tfile_offset\tbytes\treason']
    i=0
    for tag,group in groupby(tags):
        n=sum(1 for _ in group)
        if tag:lines.append(f'0x{va+i:08x}\t0x{va+i+n:08x}\t0x{section.PointerToRawData+i:08x}\t{n}\t{tag}')
        i+=n
    return dict(counts),('\n'.join(lines)+'\n').encode('ascii')
