"""Bind editable game configuration keys to reachable calls of named parser methods."""
import argparse
from bisect import bisect_right
from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path
import re
import struct
import sys

import capstone
from capstone.x86_const import X86_OP_IMM

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
REC="decomp/recovered/"
EXP="decomp/experiments/"+HERE.name+"/"
BASELINE="1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
FIXUP_DIR=HERE.parent/"pascal-operand-relocations-20261124"
sys.path.insert(0,str(FIXUP_DIR))
import operands
sys.path.insert(0,str(ROOT/"tools"))
from recovery_opaque_audit import dependencies

# Root-level reference schemas and a few representative configs from different systems.
GLOBS=("objects/ref/*.prop","materials/ref/*.mat","actors/ref/*.actor","terrain/ref/*.mat","terrain/ref/*.lib",
       "hud/ref/*.cfg","game/var/*.cfg","gen/*.cfg","brushes/*.cfg")
FILES=("cameras/camera.cfg","cameras/cameradebug.cfg","cameras/camerascreenshot.cfg","projects/project.main.prj",
       "posteffects/posteffects.mat","posteffects/posteffects.shaders","gui/menu.cfg","gui/minimap.cfg",
       "pfx/source.ref","pfx/material.ref","pfx/fx.tree","water/water.mat","resources/config.res",
       "sounds/manager.cfg","env/env.cfg","env/time.cfg","hud/bar.lib","hud/bar.load.game.cfg",
       "hud/font.lib","actors/misc/balloon.actor","objects/misc/balloon.prop","objects/misc/box.prop")
ASSIGN=re.compile(r"^\s*([A-Za-z_][A-Za-z_0-9.*\[\]]*)\s*(?:=|:\s*(?:section|struct)\.begin\b)",re.I)
TOKEN=re.compile(r"[A-Za-z_][A-Za-z_0-9]*")
UNITS={"c3oswproperties.tnode","c3castleimport.toswparserstruct","c3oswgraph.toswparserstruct",
       "c3oswvalues.tnode"}
EQ=0x40be30


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def read(path):
    return (ROOT/path).read_bytes()


def dump(name,obj):
    (HERE/name).write_bytes((json.dumps(obj,sort_keys=True,separators=(",",":"))+"\n").encode())


def schema_keys(directory):
    root=Path(directory)
    paths={root/path for path in FILES}
    for pattern in GLOBS:
        paths.update(root.glob(pattern))
    files={}
    keys=defaultdict(list)
    for path in sorted(paths):
        if not path.is_file() or path.stat().st_size>5_000_000:
            continue
        data=path.read_bytes()
        if b"\0" in data[:4096]:
            continue
        rel=path.relative_to(root).as_posix()
        files[rel]=sha256(data).hexdigest()
        seen=set()
        for ordinal,line in enumerate(data.decode("latin1").splitlines(),1):
            match=ASSIGN.match(line)
            if not match:
                continue
            schema=match[1]
            for token in sorted({schema,*TOKEN.findall(schema)}):
                if token not in seen:
                    keys[token].append((rel,ordinal,schema))
                    seen.add(token)
    return files,keys


def payload(text):
    raw=text.encode("ascii")
    return struct.pack("<iI",-1,len(raw))+raw+b"\0"


def accepted_methods(project,ledger):
    accepted={r["va"] for r in ledger["functions"]}
    result={}
    for layer in project["pascal_layers"]:
        for f in layer["functions"]:
            symbol=f.get("map_symbol","")
            parts=symbol.split(".")
            if len(parts)!=3 or ".".join(parts[:2]).casefold() not in UNITS or f["va"] not in accepted:
                continue
            unit,cls,name=parts
            paths=[r for r in layer["sources"] if Path(r["path"]).stem.casefold()==unit.casefold()]
            if len(paths)!=1:
                continue
            src=paths[0]
            content=read(REC+src["path"])
            require(sha256(content).hexdigest()==src["sha256"],"Changed parser unit")
            pattern=rb"^\s*(?:function|procedure)\s+"+re.escape((cls+"."+name).encode())+rb"\(([^)]*)\)"
            match=re.search(pattern,content,re.M|re.I)
            if not match:
                includes={m.decode("ascii").casefold() for m in re.findall(rb"\{\$I\s+([\w.]+)\}",content,re.I)}
                for inc in layer["sources"]:
                    if Path(inc["path"]).parent!=Path(src["path"]).parent or Path(inc["path"]).name.casefold() not in includes:
                        continue
                    fragment=read(REC+inc["path"])
                    require(sha256(fragment).hexdigest()==inc["sha256"],"Changed parser include")
                    match=re.search(pattern,fragment,re.M|re.I)
                    if match:
                        src=inc
                        break
            if not match:
                continue
            params=match[1].decode("latin1")
            reg=None
            if re.match(r"^(?:const\s+)?(?:Name|Key)\b",params,re.I) and re.match(r"^(?:Read|Write|Find)",name,re.I):
                reg="edx"
            elif re.match(r"^var\s+Output(?::\w+)?;\s*(?:const\s+)?Key\s*:\s*AnsiString\b",params,re.I) and name.startswith("Get"):
                reg="ecx"
            if reg:
                result[f["va"]]=[reg,symbol,REC+src["path"],src["sha256"]]
    return result


def native_bounds():
    index=json.loads(read("decomp/reference/native_index_v2.json"))
    by_owner={row["va"]:[(r["start"],r["end"]) for r in row["ranges"]] for row in index["rows"]
              if row["ownership_status"] in ("accepted_owner","frozen_owner")}
    ledger=json.loads(read("recovery/accepted.json"))
    by_owner.update({row["va"]:[tuple(r) for r in row["ranges"]] for row in ledger["functions"]})
    ranges=[(a,b,owner) for owner,spans in by_owner.items() for a,b in spans]
    ranges.sort()
    return ranges,[r[0] for r in ranges],by_owner


def reachable(blob, delta, md, owner, spans):
    lookup={}
    pending=[owner]
    while pending:
        pos=pending.pop()
        if pos in lookup or not any(a<=pos<b for a,b in spans):
            continue
        hit=next(md.disasm(blob[pos-delta:pos-delta+15],pos,count=1),None)
        if not hit or not any(a<=pos and pos+hit.size<=b for a,b in spans):
            continue
        lookup[pos]=hit
        if hit.group(capstone.CS_GRP_RET) or hit.mnemonic in ("iret","ud2","int3"):
            continue
        if hit.group(capstone.CS_GRP_JUMP):
            if hit.operands and hit.operands[0].type==X86_OP_IMM:
                pending.append(hit.operands[0].imm)
            if hit.mnemonic=="jmp":
                continue
        pending.append(pos+hit.size)
    return lookup


def trace(blob, delta, md, site, reg, owner, spans, cfgs):
    if owner not in cfgs:
        cfgs[owner]=reachable(blob,delta,md,owner,spans)
    body=cfgs[owner]
    inst=body.get(site-1)
    if not inst or inst.mnemonic!="mov" or inst.size!=5 or inst.op_str.split(",")[0]!=reg:
        return None
    pos=site+4
    for _ in range(8):
        ins=body.get(pos)
        if not ins:
            return None
        if ins.mnemonic=="call":
            if ins.operands[0].type==X86_OP_IMM:
                return pos,ins.operands[0].imm
            return None
        if ins.mnemonic not in ("mov","lea","push","fld","xor","add","sub","fstp","wait"):
            return None
        written={md.reg_name(r) for r in ins.regs_access()[1]}
        aliases={"ecx":{"ecx","cx","cl","ch"},"edx":{"edx","dx","dl","dh"}}[reg]
        if written & aliases:
            return None
        pos+=ins.size
    return None


def dependency_mask(project,blob):
    mask=dependencies(project,blob,1,False)[0]
    for chunk in project["chunks"]:
        for key in ("source_alignment_fill","source_literal_constants","source_enum_typeinfo"):
            for r in chunk.get(key,()):
                off=chunk["file_offset"]+r["offset"]
                mask[off:off+r["size"]]=bytes(r["size"])
    return mask


def compiler_names(blob, code, mask, keys):
    strings={}
    for match in re.finditer(b"\xff\xff\xff\xff",blob):
        off=match.start()
        if not code["raw_offset"]<=off<code["raw_offset"]+code["raw_size"]-9:
            continue
        n=int.from_bytes(blob[off+4:off+8],"little")
        if not 1<=n<=128 or blob[off+8+n]!=0:
            continue
        raw=blob[off+8:off+8+n]
        if not raw.isascii():
            continue
        name=raw.decode("ascii")
        if name not in keys or mask is not None and not all(mask[off:off+9+n]):
            continue
        strings[off+8+code["va"]-code["raw_offset"]]=(off,name)
    return strings


def derive(project, keys, blob, mask):
    ledger=json.loads(read("recovery/accepted.json"))
    methods=accepted_methods(project,ledger)
    code=next(s for s in project["sections"] if s["name"]=="CODE")
    directory=next(s for s in project["sections"] if s["name"]==".reloc")
    lookup=operands.catalog(blob,directory,project["image_base"])
    delta=code["va"]-code["raw_offset"]
    strings=compiler_names(blob,code,mask,keys)
    ranges,starts,by_owner=native_bounds()
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    md.detail=True
    cfgs={}
    typed=defaultdict(list)
    compared=defaultdict(list)
    for site in lookup:
        pos=site-delta
        if not 1<=pos<len(blob)-4 or blob[pos-1] not in (0xba,0xb9):
            continue
        ptr=int.from_bytes(blob[pos:pos+4],"little")
        if ptr not in strings:
            continue
        reg="edx" if blob[pos-1]==0xba else "ecx"
        idx=bisect_right(starts,site-1)-1
        if idx<0 or not ranges[idx][0]<=site-1<ranges[idx][1]:
            continue
        owner=ranges[idx][2]
        call=trace(blob,delta,md,site,reg,owner,by_owner[owner],cfgs)
        if not call:
            continue
        at,target=call
        off,key=strings[ptr]
        row=[off,key,owner,site,at,target]
        if target in methods and methods[target][0]==reg:
            typed[off].append(row)
        elif target==EQ and reg=="edx":
            after=cfgs[owner].get(at+5)
            if after and after.mnemonic=="test" and after.op_str=="al, al":
                compared[owner].append(row)
    # A general equality routine supplies a dispatch witness only when three distinct
    # keys used by the same caller also occur together in the same asset schema.
    dispatch={}
    for owner,group in compared.items():
        schemas=defaultdict(set)
        for row in group:
            for witness in keys[row[1]]:
                schemas[witness[0]].add(row[1])
        for row in group:
            wh=[w for w in keys[row[1]] if len(schemas[w[0]])>=3]
            if wh:
                witness=min(wh)
                peers=sorted(schemas[witness[0]]-{row[1]})[:2]
                evidence=[min(r for r in group if r[1]==key) for key in peers]
                dispatch.setdefault(row[0],(row,witness,evidence))
    output=[]
    for off in sorted(set(typed)|set(dispatch)):
        if off in typed:
            row=min(typed[off])
            witness=min(keys[row[1]])
            peers=[]
        else:
            row,witness,peers=dispatch[off]
        output.append([*row,list(witness),peers])
    return output,methods


def main(args):
    blob=read("decomp/game/cossacks.exe")
    require(sha256(blob).hexdigest()==BASELINE,"Wrong reference executable")
    manifest=json.loads(read(REC+"project.json"))
    if args.discover:
        files,keys=schema_keys(args.assets)
        rows,methods=derive(manifest,keys,blob,dependency_mask(manifest,blob))
        chunks=sorted(manifest["chunks"],key=lambda c:c["file_offset"])
        starts=[c["file_offset"] for c in chunks]
        def in_one_chunk(row):
            off,key=row[:2]
            chunk=chunks[bisect_right(starts,off)-1]
            return chunk["file_offset"]<=off and off+len(payload(key))<=chunk["file_offset"]+chunk["size"]
        rows=[r for r in rows if in_one_chunk(r)]
        files={r[6][0]:files[r[6][0]] for r in rows}
        dump("assets.json",files)
        dump("selection.json",rows)
        used={r[5] for r in rows}
        dump("methods.json",{str(k):v for k,v in methods.items() if k in used})
        spans=[]
        for off,text,owner,site,at,target,w,peers in rows:
            lo=off+0x400c00
            hi=lo+len(payload(text))
            if spans and spans[-1][1]==lo:spans[-1][1]=hi
            else:spans.append([lo,hi])
        dump("recovery-targets.json",{"targets":[{"va":spans[0][0],"ranges":spans}]})
    else:
        rows=json.loads(read(EXP+"selection.json"))
        methods=accepted_methods(manifest,json.loads(read("recovery/accepted.json")))
        required={str(r[5]):methods[r[5]] for r in rows if r[5]!=EQ}
        require(required==json.loads(read(EXP+"methods.json")),"Changed source parser bindings")
        verify_sites(manifest,rows,blob,methods)
        if args.assets:
            files,keys=schema_keys(args.assets)
            required=json.loads(read(EXP+"assets.json"))
            require(all(files.get(k)==v for k,v in required.items()),"Different reference asset")
            for row in rows:
                require(tuple(row[6]) in keys[row[1]],"Changed source property name")
                for peer in row[7]:
                    require(any(file==row[6][0] for file,_,_ in keys[peer[1]]),"Changed dispatch schema")
    print(json.dumps(dict(fields=len(rows),bytes=sum(len(payload(r[1])) for r in rows),
                          typed=sum(r[5]!=EQ for r in rows),dispatch=sum(r[5]==EQ for r in rows))))


def verify_sites(project,rows,blob,methods):
    directory=next(s for s in project["sections"] if s["name"]==".reloc")
    lookup=operands.catalog(blob,directory,project["image_base"])
    _,_,owners=native_bounds()
    delta=0x400c00
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    md.detail=True
    cache={}
    def verify(row):
        off,text,owner,site,at,target=row[:6]
        data=payload(text)
        require(blob[off:off+len(data)]==data,"Wrong Delphi string object")
        require(site in lookup and int.from_bytes(blob[site-delta:site-delta+4],"little")==off+8+delta,
                "Different relocated AnsiString argument")
        reg="edx" if target==EQ else methods[target][0]
        require(trace(blob,delta,md,site,reg,owner,owners[owner],cache)==(at,target),"Unknown parser call")
        if target==EQ:
            ins=cache[owner].get(at+5)
            require(ins and ins.mnemonic=="test" and ins.op_str=="al, al","Unused equality result")
    for row in rows:
        verify(row)
        if row[5]==EQ:
            require(len({row[1],*(p[1] for p in row[7])})==3 and
                    all(p[2]==row[2] and p[5]==EQ for p in row[7]),"Inconsistent dispatch group")
            for peer in row[7]:verify(peer)
        else:require(not row[7],"Unexpected generic dispatch")


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--discover",action="store_true")
    parser.add_argument("--assets",type=Path)
    args=parser.parse_args()
    require(not args.discover or args.assets,"Supply the shipped game data directory")
    main(args)
