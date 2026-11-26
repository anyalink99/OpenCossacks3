"""Prove static AnsiString envelope fields from a reachable typed use and a second linked object."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import csv
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import re
import struct
import shutil
import subprocess
import tempfile
import sys
import capstone
from capstone.x86 import X86_OP_IMM

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
sys.path.insert(0,str(HERE.parent/"editor-published-schema-20261126"))
from delphi import DelphiImage,require
from declarations import EDITOR, EDITOR_SHA, NATIVE_SHA, source_reads

def load(path):
    spec=importlib.util.spec_from_file_location("_staticstring_"+path.stem,path)
    m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
    return m

def dump(name,data):
    (HERE/name).write_bytes((json.dumps(data,separators=(",",":"))+"\n").encode())

def objects(pe):
    result=defaultdict(list)
    for site in pe.reloc:
        if not pe.lo<=site<=pe.hi-4:continue
        addr=pe.u32(site)
        if not pe.lo+8<=addr<pe.hi or addr%4 or pe.u32(addr-8)!=0xffffffff:continue
        n=pe.u32(addr-4)
        if not 1<=n<=65535 or addr+n>=pe.hi:continue
        off=addr-pe.delta
        text=pe.data[off:off+n]
        if 0 not in text and pe.data[off+n]==0:
            result[addr].append(site)
    return result

def source_apis(project):
    groups={"system.@LStrAsg":"edx","system.@LStrLAsg":"edx","system.@LStrCat":"edx",
            "system.@LStrCat3":"edx ecx","system.@LStrCmp":"eax edx","system.@LStrLen":"eax",
            "system.@LStrToPChar":"eax","system.@LStrPos":"eax edx","system.@WStrFromLStr":"edx",
            "sysutils.UpperCase":"eax","sysutils.LowerCase":"eax","sysutils.CompareStr":"eax edx",
            "sysutils.CompareText":"eax edx","sysutils.SameText":"eax edx","sysutils.StrToInt":"eax",
            "sysutils.FileExists":"eax","sysutils.DirectoryExists":"eax","sysutils.ExpandFileName":"eax"}
    mapped=(ROOT/"derived/cossacks_idr.map").read_text(encoding="latin1")
    candidates={}
    for name,regs in groups.items():
        matches=re.findall(r"^\s*0001:([0-9A-F]+)\s+"+re.escape(name)+r"_([0-9A-F]{8})\s*$",mapped,re.M|re.I)
        if len(matches)==1:
            va=int(matches[0][1],16)
            require(0x401000+int(matches[0][0],16)==va,"Invalid IDR segment")
            candidates[va]=(name,set(regs.split()))
    return candidates

def follows(body,md,site,reg,addr,apis):
    mov=body.get(site-1)
    if not mov or mov.mnemonic!="mov" or mov.imm_offset!=1 or mov.imm_size!=4 or mov.size!=5:
        return None
    if mov.reg_name(mov.operands[0].reg)!=reg or mov.operands[1].type!=X86_OP_IMM or mov.operands[1].imm!=addr:
        return None
    aliases={"eax":{"eax","ax","al","ah"},"edx":{"edx","dx","dl","dh"},"ecx":{"ecx","cx","cl","ch"}}[reg]
    pc=site+4
    for _ in range(12):
        i=body.get(pc)
        if not i:return None
        if i.mnemonic=="call":
            if i.operands[0].type==X86_OP_IMM and i.operands[0].imm in apis:
                name,regs=apis[i.operands[0].imm]
                if reg in regs:return (pc,i.operands[0].imm,name)
            return None
        if i.mnemonic not in ("mov","lea","push","fld","fstp","xor","add","sub","wait","nop"):
            return None
        if aliases & {i.reg_name(r) for r in i.regs_access()[1]}:return None
        pc+=i.size
    return None

def compiler_fixture():
    compiler=ROOT/"decomp/recovered/tools/Delphi7"
    with tempfile.TemporaryDirectory(prefix="static26-") as temp:
        work=Path(temp)
        shutil.copyfile(HERE/"StaticWitness.dpr",work/"StaticWitness.dpr")
        r=subprocess.run([str(compiler/"bin/DCC32.EXE"),"-B","-Q","-U"+str(compiler/"lib"),"StaticWitness.dpr"],
                         cwd=work,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        require(r.returncode==0,r.stdout.decode("latin1"))
        image=DelphiImage((work/"StaticWitness.exe").read_bytes())
    expected=b"DelphiStaticWitness26"
    hits=[va for va in objects(image) if image.data[va-image.delta:va-image.delta+len(expected)+1]==expected+b"\0"]
    require(len(hits)==1 and image.u32(hits[0]-4)==len(expected),"Fresh Delphi static string declaration")


def main(args):
    compiler_fixture()
    game=DelphiImage((ROOT/"decomp/game/cossacks.exe").read_bytes());editor=DelphiImage(args.editor.read_bytes())
    require(game.digest==NATIVE_SHA and editor.digest==EDITOR_SHA,"Different images")
    project=json.loads((ROOT/"decomp/recovered/project.json").read_bytes())
    game_objects=objects(game); editor_objects=objects(editor); etext=defaultdict(list)
    for addr in editor_objects:
        at=addr-editor.delta
        data=editor.data[at:editor.data.index(0,at)]
        etext[data].append(addr)
    donor=load(HERE.parent/"asset-property-keys-20261125/schema.py")
    apis=source_apis(project)
    for va,(reg,name,*_) in donor.accepted_methods(project,json.loads((ROOT/"recovery/accepted.json").read_bytes())).items():
        apis[va]=(name,{reg})
    ranges,starts,owners=donor.native_bounds()
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
    if args.discover:
        free=bytearray(len(game.data))
        with open(Path(args.discover)/"physical-ranges.csv",encoding="utf-8-sig") as stream:
            for r in csv.DictReader(stream):
                if r["source_availability"]=="no_accepted_pascal":
                    a,b=int(r["file_start"],16),int(r["file_end"],16);free[a:b]=b"\1"*(b-a)
        if args.exclusions:
            for t in json.loads(Path(args.exclusions).read_bytes())["targets"]:
                for a,b in t["ranges"]:free[a-game.delta:b-game.delta]=bytes(b-a)
        oldmap=None
    else:
        oldmap={r[0]:r for r in json.loads((HERE/"objects.json").read_bytes())}
    wants=defaultdict(list)
    spans=source_reads() if args.discover else None
    for addr,sites in game_objects.items():
        if oldmap is not None and addr not in oldmap:continue
        off=addr-game.delta;size=game.u32(addr-4)
        text=game.data[off:off+size]
        others=[other for other in etext[text] if other!=addr]
        if not others:continue
        other=min(others)
        if oldmap is None:
            occupied=[(off-8,4),(off-4,4),(off+size,1)]
            keep=[]
            for a,n in occupied:
                i=bisect_right(spans[0],a)-1
                if i>=0 and a+n<=spans[1][i][1] and all(free[a:a+n]):keep.append(a-off)
            if not keep:continue
        else:
            other=oldmap[addr][1];require(other in others,"Different editor witness")
            keep=oldmap[addr][-1]
            sites=[oldmap[addr][4]]
        for site in sites:
            if game.data[site-game.delta-1] not in (0xb8,0xb9,0xba):continue
            i=bisect_right(starts,site-1)-1
            if i>=0 and ranges[i][0]<=site-1 and site+4<=ranges[i][1]:
                wants[ranges[i][2]].append((addr,site,other,size,keep))
    selected={}
    for owner,items in sorted(wants.items()):
        body=donor.reachable(game.data,game.delta,md,owner,owners[owner])
        for addr,site,other,size,keep in items:
            reg={0xb8:"eax",0xb9:"ecx",0xba:"edx"}[game.data[site-game.delta-1]]
            use=follows(body,md,site,reg,addr,apis)
            if use:
                text=game.data[addr-game.delta:addr-game.delta+size]
                row=[addr,other,size,owner,site,*use,sha256(text).hexdigest(),keep]
                if addr not in selected or row<selected[addr]:selected[addr]=row
    rows=sorted(selected.values());total=0
    selected_spans=[]
    for addr,*_,keep in rows:
        for rel in keep:
            width=4 if rel<0 else 1
            selected_spans.append([addr+rel,addr+rel+width]);total+=width
    selected_spans.sort()
    if args.discover:
        dump("objects.json",rows)
        dump("recovery-targets.json",dict(targets=[dict(va=selected_spans[0][0],ranges=selected_spans)]))
    else:require(rows==list(oldmap.values()),"Different typed native witnesses")
    print(json.dumps(dict(objects=len(rows),bytes=total)))

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--discover");p.add_argument("--editor",type=Path,default=EDITOR);p.add_argument("--exclusions");main(p.parse_args())
