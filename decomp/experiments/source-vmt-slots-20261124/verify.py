"""Build Delphi classes and link their virtual method fields to accepted implementations."""
from collections import defaultdict
from hashlib import sha256
from pathlib import Path
import argparse
import json
import re
import struct
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0,str(HERE.parent/"cadencer-subscriber-properties-20261121"))
from pascal_batch import base, read, PROJECT, BASELINE
from address_link import image_bytes, relocation_types
from recovery_scan_inputs import names_and_bounds
from recovery_opaque_audit import dependencies

SEEDS = ("official-vcl-142", "fast-rtl-123", "fast-tnt-112", "synedit-78", "fast-vcl-117", "fast-script-98ab", "fast-vcl-120", "fast-script-98aa", "delphi-stock-support-units-20261120")
META = ROOT/"decomp/reference/delphi_metadata.json"
SELECTION = HERE/"selection.json"


def require(value, message):
    if not value:
        raise ValueError(message)


def encode(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"))+"\n").encode()


def longword(image, at):
    return struct.unpack("<I",image_bytes(image,at,4))[0]


def classes(image):
    """A Delphi VMT points back to itself and its length-prefixed class name."""
    result = defaultdict(set)
    relocations = relocation_types(image)
    for at in relocations:
        if relocations[at] != 3 or longword(image,at) != at+76 or relocations.get(at+32) != 3:
            continue
        name_at = longword(image,at+32)
        length = image_bytes(image,name_at,1)[0]
        name = image_bytes(image,name_at+1,length)
        if re.fullmatch(rb"[A-Za-z_][A-Za-z_0-9]*",name):
            result[name.decode().lower()].add(at+76)
    return result


def symbols(manifest, ledger):
    accepted = {r["va"] for r in ledger["functions"]}
    result = defaultdict(set)
    for layer in manifest["pascal_layers"]:
        if layer.get("origin") != "recovered_pascal":
            continue
        for f in layer["functions"]:
            if f["va"] in accepted:
                source = f.get("map_symbol") or f["unit"]+"."+f["name"]
                result[source.casefold()].add(f["va"])
    return result


def collect(manifest,ledger,discovery):
    image = base.engine.load_image()
    native_records = read(META)
    require(native_records["input_sha256"] == BASELINE,"Wrong Delphi metadata")
    mask = dependencies(manifest, image.__data__, 1, False)[0] if discovery else None
    native_vmt = classes(image)
    native_rel = relocation_types(image)
    targets = symbols(manifest,ledger)
    idr_names = names_and_bounds()[0]
    result = {}
    for seed_name in SEEDS:
        print("Compiling", seed_name, flush=True)
        seed, = [l for l in manifest["pascal_layers"] if l.get("module") == seed_name]
        with tempfile.TemporaryDirectory(dir=ROOT/".local",prefix="vmt24-") as tmp:
            work = Path(tmp)/"c"
            compiled,text = base.shared.compile_owned(base.helper,work,seed)
            rows = base.map_entries(text,compiled)
            cu = classes(compiled)
            crel = relocation_types(compiled)
            code_labels = defaultdict(set)
            source_units = {Path(p["path"]).stem.casefold() for p in seed["sources"] if p["path"].lower().endswith(".pas")}
            declarations = defaultdict(set)
            for src in seed["sources"]:
                path = Path(src["path"])
                if path.suffix.casefold() != ".pas":
                    continue
                contents = (work/path).read_text(encoding="latin1")
                contents = re.sub(r"\{.*?\}|\(\*.*?\*\)|//[^\n]*","",contents,flags=re.S)
                for symbol in re.findall(r"(?im)^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*class\s*\(",contents):
                    declarations[symbol.casefold()].add(path.stem.casefold())
            compiled_symbols = defaultdict(set)
            for r in rows:
                if r["segment"] == 1:
                    label = r["symbol"].casefold()
                    if "." in label:
                        code_labels[r["address"]].add(label)
                        compiled_symbols[label].add(r["address"])
            for cls in native_records["classes"]:
                name = cls["name"].casefold()
                unit = (cls.get("unit") or "").casefold()
                if len(declarations[name]) != 1 or (unit and unit not in declarations[name]) or len(cu[name]) != 1 or native_vmt[name] != {cls["vmt"]}:
                    continue
                cv, = cu[name]; nv = cls["vmt"]
                if longword(compiled,cv-40) != cls["size"] or longword(image,nv-40) != cls["size"]:
                    continue
                if cls["parent"]:
                    parent_cell = longword(compiled,cv-36)
                    if (not parent_cell or longword(compiled,parent_cell) not in cu[cls["parent_name"].casefold()]):
                        continue
                for method in cls["virtual_methods"]:
                    slot = method["slot"]
                    if method["offset"] != 4*slot:
                        raise ValueError("Invalid native slot record")
                    address = nv+4*slot
                    ca = cv+4*slot
                    if crel.get(ca) != 3 or native_rel.get(address) != 3:
                        continue
                    target = longword(compiled,ca)
                    candidates = [(s,next(iter(targets[s]))) for s in code_labels[target] if
                                  len(targets[s])==1 and compiled_symbols[s]=={target} and idr_names.get(s)==targets[s]]
                    if len(candidates) != 1:
                        continue
                    label, expected = candidates[0]
                    if longword(image,address) != expected or method["address"] != expected:
                        continue
                    output = image.get_offset_from_rva(address-manifest["image_base"])
                    if mask is not None and not all(mask[output:output+4]):
                        continue
                    result.setdefault(output,[output,cls["name"],nv,slot,label,seed_name])
    return sorted(result.values())


def code_entries(root):
    root = Path(root)
    rows = read(SELECTION)
    targets = symbols(read(root/"decomp/recovered/project.json"),read(root/"recovery/accepted.json"))
    for output,name,vmt,slot,label,seed in rows:
        target, = targets[label]
        # Symbol spelling is suitable for the composing NASM emitter.
        yield output, f"0x{target:x}", target


def main():
    p=argparse.ArgumentParser()
    p.add_argument("--discover",action="store_true")
    p.add_argument("--freeze",action="store_true")
    args=p.parse_args()
    manifest=read(PROJECT/"project.json")
    rows=collect(manifest,read(ROOT/"recovery/accepted.json"),args.discover)
    if not args.discover and not args.freeze:
        saved = read(SELECTION)
        candidates = set(map(tuple,rows))
        require(all(tuple(r) in candidates for r in saved),"Fresh Delphi slot evidence differs")
        rows = saved
    section,=[s for s in manifest["sections"] if s["name"]=="CODE"]
    spans=[]
    for offset,name,vmt,slot,label,seed in rows:
        lo=vmt+4*slot
        require(lo-section["va"]+section["raw_offset"]==offset,"Wrong output position")
        if spans and lo==spans[-1][1]:
            spans[-1][1]+=4
        else:
            spans.append([lo,lo+4])
    batch={"targets":[{"va":spans[0][0],"ranges":spans}]} if spans else {"targets":[]}
    print("Slots",len(rows),"classes",len({r[1] for r in rows}),"ranges",len(spans),flush=True)
    if args.discover:
        (HERE/"recovery-targets.json").write_bytes(encode(batch))
        return
    if args.freeze:
        with SELECTION.open("xb") as out:
            out.write(encode(rows))
    saved=read(SELECTION)
    candidates=set(map(tuple,rows))
    require(all(tuple(r) in candidates for r in saved),"Fresh Delphi slot evidence differs")
    require(batch==read(HERE/"recovery-targets.json"),"Reserved slot positions differ")
    native=(ROOT/"decomp/game/cossacks.exe").read_bytes()
    result=bytearray(native)
    for r in saved:
        offset=r[0];result[offset:offset+4]=bytes(x^255 for x in result[offset:offset+4])
    for offset,expr,value in code_entries(ROOT):
        struct.pack_into("<I",result,offset,value)
    require(result==native,"VMT source challenge differs")
    proof=dict(physical_bytes=len(saved)*4,classes=len({r[1] for r in saved}),native_sha256=BASELINE,
               selection_sha256=sha256(encode(saved)).hexdigest())
    if args.freeze:
        with (HERE/"proof.json").open("xb") as out:
            out.write(encode(proof))
    require(proof==read(HERE/"proof.json"),"Changed VMT proof")


if __name__=="__main__":
    main()

