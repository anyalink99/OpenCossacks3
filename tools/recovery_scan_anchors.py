"""Resolve possible short native edges to exact compiled MAP entries without a byte search across the EXE."""
from collections import Counter,defaultdict
from functools import lru_cache
from address_link import decode,image_bytes,address_fields
from recovery_scan_strategies import destructor,slot

def mask(image,at,size):
    data=bytearray(image_bytes(image,at,size))
    ins=decode(bytes(data),at)
    fields=address_fields(ins,at,image)
    roles=[]
    for f in fields:
        inside=f.relative and at<=f.target<at+size
        roles.append((f.offset,f.width,f.kind,f.read_width,f.literal_read,f.target-at if inside else None))
        if not inside: data[f.offset:f.offset+f.width]=bytes(f.width)
    return bytes(data),roles

def pair_carrier(image,native,entries,compiled,parents,names,owners,classes,virtual,native_mask):
    receipts=[]
    symbols=defaultdict(set)
    for entry in entries:
        if entry['segment']==1: symbols[entry['symbol'].lower()].add(entry['address'])
    from bisect import bisect_right
    starts=sorted({v for vs in symbols.values() for v in vs})
    for symbol,cas in symbols.items():
        ns=names.get(symbol,())
        if len(cas)!=1 or len(ns)!=1: continue
        pn=next(iter(ns))
        if pn not in parents or pn not in owners: continue
        pc=next(iter(cas))
        size=owners[pn]-pn
        j=bisect_right(starts,pc)
        if size>4096 or j==len(starts) or starts[j]<pc+size: continue
        possible=[]
        for site,va in parents[pn]:
            at=pc+site-pn
            if not (pc<=at<=pc+size-5): continue
            data=image_bytes(image,at,5)
            if data[0]!=0xe8: continue
            target=at+5+int.from_bytes(data[1:],'little',signed=True)
            if target in compiled and compiled[target]['raw']==image_bytes(native,va,owners[va]-va):
                possible.append((va,target,site))
        if not possible: continue
        try:
            if mask(image,pc,size)!=native_mask(pn,size): continue
        except ValueError: continue
        for va,target,site in possible:
            receipts.append(dict(va=va,ca=target,symbol=compiled[target]['symbol'],upper=compiled[target]['upper'],
                via='paired_direct_call',caller=symbol,compiled_parent=pc,native_parent=pn,native_site=site))
    class_cache={}
    raw_shapes={r['raw'] for r in compiled.values()}
    for va,refs in virtual.items():
        if va not in owners or owners[va]-va>=8: continue
        if image_bytes(native,va,owners[va]-va) not in raw_shapes: continue
        for vm,off in refs:
            cl=classes.get(vm)
            if not cl or off<0: continue
            if cl not in class_cache:
                try:
                    a,b=destructor(image,cl),destructor(native,cl)
                    class_cache[cl]=a['root'] if a and b and a['chain']==b['chain'] and b['root']==vm else None
                except (ValueError,IndexError): class_cache[cl]=None
            root=class_cache[cl]
            if root is None: continue
            try: target=slot(image,root+off)
            except ValueError: continue
            if target in compiled and compiled[target]['raw']==image_bytes(native,va,owners[va]-va):
                receipts.append(dict(va=va,ca=target,symbol=compiled[target]['symbol'],upper=compiled[target]['upper'],
                    via='paired_vmt',cls=cl,offset=off,compiled_vmt=root,native_vmt=vm))
    return receipts
