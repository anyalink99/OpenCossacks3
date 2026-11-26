"""Relocation locations for reachable x86 operands with independent symbol witnesses."""
import argparse
from bisect import bisect_right
from collections import Counter, defaultdict
import csv
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import struct
import sys
import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix()+"/"
REC = "decomp/recovered/"
OLD = HERE.parent/"asset-property-keys-20261125/schema.py"
BASE = HERE.parent/"pascal-operand-relocations-20261124/operands.py"


def load(path):
    spec = importlib.util.spec_from_file_location("_reloc_"+path.stem, path)
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


def require(test, msg):
    if not test:
        raise ValueError(msg)


def write(name, value):
    (HERE/name).write_bytes((json.dumps(value,separators=(",",":"))+"\n").encode())


def registry(project, ledger):
    """Source proof witnesses for each distinct address, independent of the candidate body."""
    accepted = {r["va"] for r in ledger["functions"]}
    groups = defaultdict(dict)
    for layer in project["pascal_layers"]:
        if layer.get("origin") != "recovered_pascal":
            continue
        for f in layer["functions"]:
            if f["va"] not in accepted:
                continue
            for p in f.get("link_proof",{}).get("patches",[]):
                if p["kind"] not in ("image_immediate","image_memory") or p.get("relative") is not False or p["width"]!=4:
                    continue
                if p.get("evidence")!="pinned_symbol_binding" and not p.get("evidence","").startswith("readonly_literal_"):
                    continue
                target = p["native_target"]
                ref = (f["va"],p["offset"])
                if f["va"] not in groups[target]:
                    groups[target][f["va"]] = ref
    return groups


def operand(ins):
    """Return explicit image memory fields and address operands of MOV/PUSH only."""
    result=[]
    if ins.disp_size == 4:
        for op in ins.operands:
            if op.type==X86_OP_MEM and not op.mem.base and not op.mem.segment:
                result.append((ins.disp_offset, op.mem.disp & 0xffffffff, "memory"))
    if ins.imm_size==4 and ins.mnemonic in ("mov","push"):
        for op in ins.operands:
            if op.type==X86_OP_IMM:
                result.append((ins.imm_offset, op.imm & 0xffffffff, "address"))
    return result


def main(directory=None):
    reader=lambda path:(ROOT/path).read_bytes()
    project=json.loads(reader(REC+"project.json"))
    ledger=json.loads(reader("recovery/accepted.json"))
    evidence=registry(project,ledger)
    native=reader("decomp/game/cossacks.exe")
    require(sha256(native).hexdigest()==project["original_sha256"],"Wrong native image")
    code,=[s for s in project["sections"] if s["name"]=="CODE"]
    reloc,=[s for s in project["sections"] if s["name"]==".reloc"]
    delta=code["va"]-code["raw_offset"]
    lookup=load(BASE).catalog(native,reloc,project["image_base"])
    donor=load(OLD)
    ranges,starts,owners=donor.native_bounds()
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    md.detail=True
    if directory:
        free=bytearray(len(native))
        with open(Path(directory)/"physical-ranges.csv",encoding="utf-8-sig") as stream:
            for r in csv.DictReader(stream):
                if r["source_availability"]=="no_accepted_pascal":
                    a,b=int(r["file_start"],16),int(r["file_end"],16)
                    free[a:b]=b"\1"*(b-a)
        pending=defaultdict(set)
        for site,word in lookup.items():
            if not all(free[word:word+2]) or not code["va"]<=site<=code["va"]+code["raw_size"]-4:
                continue
            target=struct.unpack_from("<I",native,site-delta)[0]
            if target not in evidence:
                continue
            i=bisect_right(starts,site)-1
            if i>=0:
                a,b,owner=ranges[i]
                if a<=site and site+4<=b:
                    pending[owner].add(site)
        selected=None
        frozen={}
    else:
        selected=json.loads(reader(EXP+"selection.json"))
        frozen={word:(witness,witness_delta) for word,_,_,_,_,witness,witness_delta in selected}
        pending=defaultdict(set)
        for word,owner,ins_offset,field_offset,kind,witness,witness_delta in selected:
            pending[owner].add(owner+ins_offset+field_offset)
    out=[]
    for owner,wanted in pending.items():
        body=donor.reachable(native,delta,md,owner,owners[owner])
        for ip,ins in body.items():
            for pos,target,kind in operand(ins):
                location=ip+pos
                if location not in wanted:
                    continue
                require(struct.unpack_from("<I",native,location-delta)[0]==target,"Decoded operand value mismatch")
                witnesses=evidence.get(target,{})
                eligible=[ref for unit,ref in witnesses.items() if unit!=owner]
                if eligible:
                    witness,witness_delta=frozen.get(lookup[location],min(eligible))
                    require((witness,witness_delta) in eligible,"Changed accepted Pascal witness")
                    require(witness+witness_delta in lookup and
                            struct.unpack_from("<I",native,witness+witness_delta-delta)[0]==target,
                            "Independent Pascal operand does not hold the same relocated address")
                    out.append([lookup[location],owner,ip-owner,pos,kind,witness,witness_delta])
    out.sort()
    require(len({row[0] for row in out})==len(out),"Ambiguous relocation owner")
    if directory:
        write("selection.json",out)
        spans=[]
        for o,*_ in out:
            va=reloc["va"]+o-reloc["raw_offset"]
            if spans and spans[-1][1]==va:spans[-1][1]=va+2
            else:spans.append([va,va+2])
        write("recovery-targets.json",dict(targets=[dict(va=spans[0][0],ranges=spans)]))
    else:
        require(out==selected,"Independent operand and Pascal witness replay differs")
    print(json.dumps(dict(words=len(out),bytes=2*len(out),owners=len({r[1] for r in out}),kinds=Counter(r[4] for r in out))))


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--discover")
    main(parser.parse_args().discover)
