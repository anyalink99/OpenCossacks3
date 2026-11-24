"""Produce PE HIGHLOW descriptors for named pointer fields of Delphi 7 VMT headers."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import struct

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
SYS="decomp/reference/delphi7/Source/Rtl/Sys/System.pas"
META="decomp/reference/delphi_metadata.json"
NATIVE="1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"

def get(p): return json.loads(p.read_bytes())
def encoded(v):return (json.dumps(v,separators=(",",":"),ensure_ascii=True)+"\n").encode()
def require(ok,msg):
    if not ok:raise ValueError(msg)

def declared_offsets(root):
    text=(root/SYS).read_bytes().decode("latin1")
    rows={k:int(v) for k,v in re.findall(r"^\s*(vmt\w+)\s*=\s*(-\d+)",text,re.M) if -76<=int(v)<0}
    require(len(rows)==19 and len(set(rows.values()))==19,"Incomplete Delphi VMT ABI")
    return rows

def generate(root,manifest,native):
    m=get(root/META)
    require(sha256(native).hexdigest()==m["input_sha256"]==NATIVE,"Changed image")
    known={int(k) for k in get(root/"decomp/reference/native_ranges.json")["ranges"]}
    known.update(e["address"] for e in m["entrypoints"])
    abi=declared_offsets(root)
    sections=manifest["sections"]
    section=next(s for s in sections if s["name"]==".reloc")
    pos=section["raw_offset"];last=pos+section["virtual_size"];entries={}
    while pos<last:
        page,size=struct.unpack_from("<II",native,pos)
        require(page%4096==0 and size>=8 and size%4==0 and pos+size<=last,"Bad page")
        for off in range(pos+8,pos+size,2):
            w,=struct.unpack_from("<H",native,off)
            if w:
                site=m["image_base"]+page+(w&4095)
                require(w>>12==3 and site not in entries,"Invalid HIGHLOW")
                entries[site]=off
        pos+=size
    def raw(va,size=4):
        for s in sections:
            if s["va"]<=va and va+size<=s["va"]+s["raw_size"]:
                return s["raw_offset"]+va-s["va"]
        return None
    def ptr(va):
        off=raw(va)
        return struct.unpack_from("<I",native,off)[0] if off is not None else None
    result=[]
    occupied=set()
    for c in m["classes"]:
        table=c["vmt"]
        require(c["header_slots"]==19 and c["vmt_header"]==table+abi["vmtSelfPtr"] and ptr(c["vmt_header"])==table,"Class anchor differs")
        for field,delta in abi.items():
            site=table+delta
            if site not in entries:continue
            target=ptr(site)
            if target is None or not target or raw(target) is None:continue
            if field=="vmtSelfPtr":
                ok=target==table
            elif field=="vmtClassName":
                name=c["name"].encode("ascii")
                p=raw(target,len(name)+1)
                ok=p is not None and native[p:p+len(name)+1]==bytes([len(name)])+name
            elif field=="vmtParent":
                ok=bool(c["parent"]) and ptr(target)==c["parent"]
            elif field=="vmtTypeInfo":
                pos=raw(target,2)
                ok=c["rtti"]==target and native[pos]==7
            elif field=="vmtInitTable":
                ok=c["init_table"]==target and bool(c["managed_fields"])
            elif field in ("vmtFieldTable","vmtMethodTable","vmtDynamicTable"):
                key={"vmtFieldTable":"fields","vmtMethodTable":"methods","vmtDynamicTable":"dynamic_methods"}[field]
                n,=struct.unpack_from("<H",native,raw(target))
                ok=n>0 and n==len(c[key])
            elif -32<=delta<0:
                ok=target in known and any(s["executable"] and s["va"]<=target<s["va"]+s["virtual_size"] for s in sections)
            else:
                continue
            if ok:
                require(site not in occupied,"Duplicate header site")
                occupied.add(site);result.append([entries[site],table,field])
    return sorted(result)

def entries(root):
    abi=declared_offsets(root)
    rows=get(HERE/"selection.json")
    classes={r["vmt"] for r in get(root/META)["classes"]}
    for output,table,field in rows:
        require(table in classes,"Unknown class")
        delta=abi[field]
        yield output,f"(3 << 12) | ((0x{table:x} - {-delta}) & 0xfff)",0x3000|((table+delta)&4095)

def verify(freeze=False,discover=False):
    manifest=get(ROOT/"decomp/recovered/project.json")
    native=(ROOT/"decomp/game/cossacks.exe").read_bytes()
    rows=generate(ROOT,manifest,native)
    section=next(s for s in manifest["sections"] if s["name"]==".reloc")
    spans=[]
    for o,_,_ in rows:
        va=section["va"]+o-section["raw_offset"]
        if spans and spans[-1][1]==va:spans[-1][1]=va+2
        else:spans.append([va,va+2])
    targets={"targets":[{"va":spans[0][0],"ranges":spans}]}
    if discover:
        (HERE/"recovery-targets.json").write_bytes(encoded(targets))
        print("Typed header relocation bytes:",len(rows)*2)
        return
    require(get(HERE/"recovery-targets.json")==targets,"Claim differs")
    if freeze:
        (HERE/"selection.json").write_bytes(encoded(rows))
    require(get(HERE/"selection.json")==rows,"Source selection changed")
    fields=list(entries(ROOT))
    require(len(fields)==len(rows),"Incomplete source emission")
    for off,_,value in fields:
        require(struct.unpack_from("<H",native,off)[0]==value,"Header relocation differs")
    report={"native_sha256":NATIVE,"physical_bytes":len(fields)*2,"classes":len({r[1] for r in rows}),
            "rows_sha256":sha256(encoded(rows)).hexdigest(),"abi_sha256":sha256((ROOT/SYS).read_bytes()).hexdigest()}
    if freeze:(HERE/"proof.json").write_bytes(encoded(report))
    require(get(HERE/"proof.json")==report,"Proof changed")
    print(json.dumps(report))

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--discover",action="store_true");p.add_argument("--freeze",action="store_true")
    a=p.parse_args();verify(a.freeze,a.discover)
