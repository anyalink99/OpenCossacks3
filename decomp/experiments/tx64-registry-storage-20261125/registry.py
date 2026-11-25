"""Resolve the TX64 Pascal initialization, native literal operands, and typed storage."""
import argparse
from collections import Counter
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = "decomp/recovered/"
EXP = f"decomp/experiments/{HERE.name}/"
UNITDIR = REC+"pascal-game-template-bodies-MnemonicRegistry-20261125/"
UNIT = UNITDIR+"MnemonicRegistry.pas"
DPR = UNITDIR+"GameTemplateBodiesMnemonicRegistry.dpr"
NATIVE = "decomp/game/cossacks.exe"
FUNCTION_PROOF = "decomp/experiments/game-template-bodies-MnemonicRegistry-20261125/proof.json"
BASELINE = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
BODY_HASH = "3f8c23803dc67a3a1a5f9a4b205bccf6d8416fe515976ef29a0d11c424f95a34"
START = 0x5226c8
SIZE = 4553
GROUP = 0x5225d4
FORM = 0x5221c8
CALLS = re.compile(r"^\s*(Mnemonics[.]GroupFor|[.]AddForm)\('((?:[^']|'')*)'\);?\s*$",re.I)
FORMAT = re.compile(r"(?:(?:args): *(?P<args>[a-z_0-9, ]*))?code: *\$(?P<code>[0-9a-fA-F]+) *"
                    r"(?:prefix: *(?:prOperand|prAddress)? *)?(?:(?:modRM|morRm): *(?:\"[/+r0-7]*\")?)? *")
PREFIX = "tx64_registry/chunk_"


def read(path):
    return (ROOT/path).read_bytes()


def load_module(name,path):
    spec = importlib.util.spec_from_file_location(name,path)
    loaded = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(loaded)
    return loaded


previous = load_module("_property_assembly_composer", HERE.parent/"published-property-bindings-20261125/producer.py")
require = previous.require
digest = previous.digest


def events(source):
    body = source.decode("ascii").split("\ninitialization\n",1)[1].split("\nend.",1)[0]
    result = []
    family = None
    for line in body.splitlines():
        if not line.strip() or line.strip() == "Mnemonics := TX64_Library.Create;":
            continue
        hit = CALLS.fullmatch(line)
        require(hit is not None, "Unknown source declaration: " + line)
        call, value = hit.groups()
        value = value.replace("''","'")
        if call.casefold().endswith("groupfor"):
            require(re.fullmatch(r"[a-z0-9.]+",value), "Invalid mnemonic")
            family = value
            kind = "group"
        else:
            require(family and FORMAT.fullmatch(value), "Unrecognized TX64 format: " + value)
            kind = "form"
        result.append((kind,family,value))
    require(Counter(row[0] for row in result) == {"group":74,"form":363}, "Incomplete TX64 registry")
    return result


def trace(pe, start, declarations, native):
    from pefile import PE
    base = pe.OPTIONAL_HEADER.ImageBase
    code = pe.get_data(start-base,SIZE)
    if native:
        require(digest(code)==BODY_HASH,"Unverified native registration code")
    require(code[:2] == bytes.fromhex("53bb") and code[-2:] == bytes.fromhex("5bc3"), "TX64 initialization extent")
    sites = {base+r.rva for block in pe.DIRECTORY_ENTRY_BASERELOC for r in block.entries if r.type == 3}
    pos = 0x21
    calls = {}
    result = []
    for kind,family,text in declarations:
        require(code[pos] == 0xba, "Expected AnsiString in EDX")
        site = start + pos + 1
        target, = struct.unpack_from("<I",code,pos+1)
        require(site in sites, "Missing absolute literal operand fixup")
        pos += 5
        if kind == "group":
            require(code[pos:pos+2] == bytes.fromhex("8b03"), "Wrong registry owner")
            pos += 2
        require(code[pos] == 0xe8, "Wrong declaration call")
        rel, = struct.unpack_from("<i",code,pos+1)
        callee = start + pos + 5 + rel
        if native:
            require(callee == (GROUP if kind == "group" else FORM), "Wrong native registry helper")
        require(calls.setdefault(kind,callee) == callee,"Unexpected registry helper")
        pos += 5
        raw = text.encode("ascii")
        encoded = struct.pack("<iI",-1,len(raw))+raw+b"\0"
        require(pe.get_data(target-base-8,len(encoded))==encoded,"Different compiled or native AnsiString")
        result.append((site,target))
    require(pos == SIZE-2 and calls["group"] != calls["form"], "Unconsumed registration code")
    return result


def fresh(declarations):
    import pefile
    tools = ROOT/REC/"tools/Delphi7"
    with tempfile.TemporaryDirectory(dir=ROOT/".local",prefix="txreg-") as tmp:
        stage=Path(tmp)
        for name in (UNIT,DPR):
            shutil.copyfile(ROOT/name,stage/Path(name).name)
        rc=subprocess.run([str(tools/"bin/DCC32.EXE"),"-B","-Q","-GD","-U"+str(tools/"lib"),
                           Path(DPR).name],cwd=stage,capture_output=True)
        require(rc.returncode==0,rc.stdout.decode("latin1")[-1600:]+rc.stderr.decode("latin1")[-400:])
        stem=Path(DPR).stem
        pe=pefile.PE(data=(stage/(stem+".dll")).read_bytes())
        m=(stage/(stem+".map")).read_text(encoding="latin1")
        labels={int(s,16) for s in re.findall(r"(?im)^\s*0001:([0-9A-F]+)\s+MnemonicRegistry\s*$",m)}
        require(len(labels)==1,"Ambiguous initialization symbol")
        rva=pe.sections[0].VirtualAddress+labels.pop()
        return trace(pe,pe.OPTIONAL_HEADER.ImageBase+rva,declarations,False)


def relocation_locations(native, manifest):
    directory, = [s for s in manifest["sections"] if s["name"]==".reloc"]
    mod = load_module("_tx64_rel_catalog",HERE.parent/"pascal-operand-relocations-20261124/operands.py")
    return mod.catalog(native,directory,manifest["image_base"])


def selection(native, manifest, ev, trace_rows, compiled_rows, mask):
    import pefile
    pe=pefile.PE(data=native)
    base=pe.OPTIONAL_HEADER.ImageBase
    reloc=relocation_locations(native,manifest)
    seen=set()
    compiled_targets={target: compiled_target for (_,target),(_,compiled_target) in zip(trace_rows,compiled_rows,strict=True)}
    selected=[]
    for index, ((kind,family,text),(site,target)) in enumerate(zip(ev,trace_rows,strict=True)):
        start = pe.get_offset_from_rva(target-base)-8
        length = 9 + len(text)
        if target not in seen:
            seen.add(target)
            if all(mask[start:start+length]):
                selected.append([start,index,"object"])
            gap=(-length)%4
            following=target+length+gap
            if gap and following in compiled_targets and compiled_targets[following]-compiled_targets[target]==length+gap:
                off=start+length
                if all(mask[off:off+gap]):
                    selected.append([off,index,"padding"])
        off = reloc[site]
        if all(mask[off:off+2]):
            selected.append([off,index,"highlow"])
    return sorted(selected)


def fields(reader):
    ev=events(reader(UNIT))
    rows=json.loads(reader(EXP+"selection.json"))
    # The position of each absolute EDX operand follows from the two call forms.
    sites=[]
    pos=START+0x21
    for kind,family,text in ev:
        sites.append(pos+1)
        pos+=12 if kind=="group" else 10
    require(pos==START+SIZE-2,"Incomplete TX64 source trace")
    output=[]
    for off,index,role in rows:
        kind,family,text=ev[index]
        symbol=f"TX64.{family}.{kind}.{index}"
        if role=="object":
            raw=text.encode("ascii")
            require(b"'" not in raw,"Unexpected quote in TX64 declaration")
            data=struct.pack("<iI",-1,len(raw))+raw+b"\0"
            asm=f"dd -1, {len(raw)}\n    db '{text}', 0"
        elif role=="padding":
            n=(-(9+len(text)))%4
            require(0<n<=3,"Expected Delphi literal alignment")
            data=bytes(n)
            asm=f"times {n} db 0"
        else:
            require(role=="highlow","Unknown TX64 storage role")
            site=sites[index]
            data=struct.pack("<H",0x3000|(site&4095))
            asm=f"dw (3 << 12) | ({site:#x} & 0xfff)"
        output.append((off,symbol,role,data,asm))
    return output


def pins(reader):
    for path,expected in json.loads(reader(EXP+"inputs-sha256.json")).items():
        require(digest(reader(path))==expected,"Changed pinned TX64 storage input: "+path)


def compose(prior, items, reader):
    result=[]
    for old,base,pair,source in previous.compose(prior,items,reader):
        new=dict(base,source=PREFIX+format(old["va"],"08x")+".asm")
        pair=dict(pair,new_source=new["source"],new_row=previous.row_hash(new))
        result.append((old,new,pair,source))
    return result


def prior_manifest(reader,current):
    pairs={p["new_source"]:p for p in json.loads(reader(EXP+"proof.json"))["chunks"]}
    changed=set()
    rows=[]
    for row in current["chunks"]:
        if row["source"] in pairs:
            pair=pairs[row["source"]]
            require(previous.row_hash(row)==pair["new_row"] and digest(reader(REC+row["source"]))==row["source_sha256"],
                    "Changed installed TX64 chunk")
            changed.add(row["source"])
            row=dict(row,source=pair["old_source"],source_sha256=pair["old_sha256"])
            require(previous.row_hash(row)==pair["old_row"] and digest(reader(REC+row["source"]))==row["source_sha256"],
                    "Changed TX64 predecessor")
        rows.append(row)
    require(changed==pairs.keys(),"Incomplete TX64 overlay")
    return dict(current,chunks=rows)


def declare(discover):
    import pefile
    native=read(NATIVE)
    require(digest(native)==BASELINE,"Wrong game image")
    manifest=json.loads(read(REC+"project.json"))
    ev=events(read(UNIT))
    tr=trace(pefile.PE(data=native),START,ev,True)
    proof=json.loads(read(FUNCTION_PROOF))
    function,=proof["functions"]
    require((function["va"],function["size"],function["native_sha256"]) == (START,SIZE,BODY_HASH),
            "Different independent Pascal function proof")
    records={}
    for (_,_,text),(_,target) in zip(ev,tr,strict=True):
        raw=text.encode("ascii")
        records[target]=digest(struct.pack("<iI",-1,len(raw))+raw+b"\0")
    known={r["native_va"]:r["record_sha256"] for r in proof["literal_bindings"]}
    require(records==known and len(known)==len(proof["literal_bindings"])==422,
            "Native registration storage differs from the compiled Pascal bindings")
    built=fresh(ev)
    require(len(built)==len(tr),"Missing compiled declarations")
    if discover:
        sys.path.insert(0,str(HERE.parent/"published-property-bindings-20261125"))
        import declarations
        mask=declarations.dependency_mask(manifest,native)
        selected=selection(native,manifest,ev,tr,built,mask)
        (HERE/"selection.json").write_bytes((json.dumps(selected,separators=(",",":"))+"\n").encode())
    else:
        selected=json.loads(read(EXP+"selection.json"))
        superset=selection(native,manifest,ev,tr,built,bytearray([1])*len(native))
        require(set(map(tuple,selected))<=set(map(tuple,superset)),"Selection outside the fresh source binding")
    data=fields(read)
    spans=[]
    counters=Counter()
    for off,symbol,role,payload,asm in data:
        require(native[off:off+len(payload)]==payload,"Different TX64 field value")
        section, = [s for s in manifest["sections"] if s["raw_offset"]<=off<s["raw_offset"]+s["raw_size"]]
        va=section["va"]+off-section["raw_offset"]
        require(not spans or spans[-1][1]<=va,"Overlapping TX64 fields")
        if spans and spans[-1][1]==va:
            spans[-1][1]=va+len(payload)
        else:
            spans.append([va,va+len(payload)])
        counters[role]+=len(payload)
    batch={"targets":[{"va":spans[0][0],"ranges":spans}]}
    if discover:
        (HERE/"recovery-targets.json").write_bytes((json.dumps(batch,separators=(",",":"))+"\n").encode())
    else:
        require(json.loads(read(EXP+"recovery-targets.json"))==batch,"Changed TX64 interval selection")
    print(dict(registered_events=len(ev),distinct_strings=len({s for _,s in tr}),
               selected_fields=len(data),physical_bytes=dict(counters)),flush=True)


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--discover",action="store_true")
    declare(parser.parse_args().discover)
