"""Fresh original Variant source, complete body, native ABI and replay proofs."""
import argparse
import bisect
import copy
import importlib.util
import json
import re
import shutil
import sys
import tempfile
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError("Variant proofs require assertions")

EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
MODULE = "fast-script-98af"
UNIT = "pascal-" + MODULE
SOURCE = D / "recovered" / UNIT
PROBE = "VariantProbe98af"
HANDLER = 0x404D1C

spec = importlib.util.spec_from_file_location("_variants98af_jpeg", D / "experiments/fast-script-98aa/verify.py")
jpeg = importlib.util.module_from_spec(spec)
spec.loader.exec_module(jpeg)
base, prior, stock = jpeg.base, jpeg.prior, jpeg.stock
read, encoded, link = jpeg.read, jpeg.encoded, jpeg.proof
from address_link import address_fields, ansi_literal, decode, image_bytes, prove_body
from address_link import relocation_types, replay_link, resource_string_identity, sha
from capstone.x86_const import X86_OP_MEM, X86_REG_FS
from geometry_catalog import linked_body
from graph_link import code_symbols
from library_batch import unique_names
from rtl_catalog import canonical
import native_abi


def sources():
    return {str(p.relative_to(D / "recovered").as_posix()): sha(p.read_bytes())
            for p in sorted(SOURCE.iterdir()) if p.suffix in (".pas", ".dpr")}


def inputs():
    paths = {D / path for path in jpeg.input_hashes()}
    paths.update(p for p in SOURCE.iterdir() if p.is_file())
    paths.update(EXP / p for p in ("README.md", "verify.py", "native_abi.py",
                                    "selection.json", "native-idr-evidence.map"))
    return {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}


def stock_bindings(c, n, names):
    old = stock.read

    def scoped(name):
        values = old(name)
        if name in ("imports.json", "frozen-boundaries.json"):
            return [q for q in values if q.get("symbol") in names]
        if name in ("classes.json", "class-cells.json"):
            return []
        return values

    stock.read = scoped
    try:
        return stock.terminals(c, n, names)
    finally:
        stock.read = old


def named_storage(c, n, names, reverse, index, next_symbol, bindings):
    imports_c, imports_n = prior.imports(c), prior.imports(n)
    slots, ole_proof = native_abi.ole_slots(c, n, names, imports_c, imports_n)
    storage, evidence = native_abi.runtime_storage(c, n, names, reverse, imports_c, imports_n)
    cr, nr = relocation_types(c), relocation_types(n)
    ct = names["VariantView98af.CText"]
    nt = storage[ct]
    for offset in range(0, 21*4, 4):
        assert cr[ct+offset] == nr[nt+offset] == 3
        a = ansi_literal(c, prior.ptr(c, ct+offset))
        b = ansi_literal(n, prior.ptr(n, nt+offset))
        assert a is not None and a == b
    evidence.append(dict(kind="complete_managed_string_array",symbol="VariantView98af.CText",
                         count=21,compiled_va=ct,native_va=nt))
    for ca, na in storage.items():
        assert ca not in bindings or bindings[ca] == na
        bindings[ca] = na

    prefix = names["SysUtils.HexDisplayPrefix"]
    literal = ansi_literal(c, prior.ptr(c, prefix))
    assert literal is not None
    candidates = []
    for at, kind in nr.items():
        sec = n.get_section_by_rva(at-n.OPTIONAL_HEADER.ImageBase)
        if kind != 3 or sec is None or not sec.Characteristics & 0x80000000 or sec.Characteristics & 0x20000000:
            continue
        if ansi_literal(n, prior.ptr(n, at)) == literal:
            candidates.append(at)
    nprefix, = candidates
    assert nprefix == 0x8F2858
    slots[prefix] = (nprefix, "SysUtils.HexDisplayPrefix")

    ca, na = names["SysUtils.CvtInt"], 0x40C6AC
    # The two contiguous native index fragments are within the same named
    # private assembler routine. Neither fragment receives source credit.
    assert index["ranges"][str(na)]["chunks"] == [dict(start=na, end=0x40C6C2)]
    assert index["ranges"][str(0x40C6C2)]["chunks"] == [dict(start=0x40C6C2,end=0x40C6F8)]
    code = linked_body(c, ca, next_symbol(ca))
    raw = linked_body(n, na, 0x40C6F8)
    assert len(raw) == len(code) == 76
    patches = prove_body(code,ca,c,raw,na,n,{})
    bindings[ca] = na
    evidence.append(dict(kind="strict_retained_RTL_body",symbol="SysUtils.CvtInt",compiled_va=ca,
                         native_va=na,native=raw.hex(),code=code.hex(),patches=patches,source_credit=0))
    return slots, evidence, ole_proof


def body_pair(c, n, at, va, upper, index, handler):
    pieces = index["ranges"][str(va)]["chunks"]
    native_upper = max(q["end"] for q in pieces)
    try:
        native_upper = prior.native_bounds.upper(n, va, index, HANDLER)
    except ValueError:
        pass
    try:
        code, cg = prior.managed.bounded(c, at, upper, handler)
        raw, ng = prior.managed.bounded(n, va, native_upper, HANDLER)
    except ValueError:
        code, raw = linked_body(c, at, upper), linked_body(n, va, native_upper)
        assert not any(op.type == X86_OP_MEM and op.mem.segment == X86_REG_FS
                       for blob, start in ((code,at),(raw,va)) for i in decode(blob,start) for op in i.operands)
        cg = dict(MAP_upper=upper, offsets=[i.address-at for i in decode(code,at)])
        ng = dict(index_upper=native_upper, offsets=[i.address-va for i in decode(raw,va)])
    assert all(va <= q["start"] < q["end"] <= va+len(raw) for q in pieces)
    assert len(code) == len(raw)
    return code, raw, cg, ng, pieces


def indirect_identity(c, n, ca, na, names, reverse, slots, cr, nr, classes):
    widths = {"VariantView98af.CRelationshipToBoolean": 18,
              "VariantView98af.CInvalidCustomVariantType": 4}
    symbol = reverse.get(ca)
    if symbol in widths:
        size = widths[symbol]
        a = image_bytes(c, ca, size)
        assert a == image_bytes(n, na, size)
        return dict(kind="full_typed_constant_value", symbol=symbol, size=size, initial_sha256=sha(a))
    if cr.get(ca) != 3 or nr.get(na) != 3:
        return None

    cp, np = prior.ptr(c, ca), prior.ptr(n, na)
    if cp in slots and slots[cp][0] == np:
        return dict(kind="named_retained_pointer_cell",symbol=slots[cp][1],compiled_storage=cp,native_storage=np)
    a, b = resource_string_identity(c, cp), resource_string_identity(n, np)
    if a and b and a[1] == b[1] and a[0] == names["SysInit.HInstance"] and b[0] == 0x8FD668:
        return dict(kind="complete_resource_string_identity",languages=a[1])
    cls = classes.get(np)
    if not cls or not cls["name"].startswith("E"):
        return None
    try:
        class_text = prior.ptr(c, cp-44)
        width = image_bytes(c,class_text,1)[0]
        name = image_bytes(c,class_text+1,width).decode("ascii")
        if name == cls["name"] and prior.ptr(c,cp-76) == cp and prior.ptr(c,cp-40) == cls["size"]:
            return dict(kind="named_exception_metadata_cell", name=name, compiled_class=cp, native_class=np,
                        instance_extent=cls["size"])
    except (ValueError, UnicodeError):
        return None
    return None


def source_lines(name, at, size, text, headings, lines):
    result = []
    for i, h in enumerate(headings):
        if h[2].lower() != name.lower():
            continue
        end = next((q.start() for q in headings[i+1:] if len(q[1]) <= len(h[1])), len(text))
        body = text[h.start():end]
        if not re.search(r"\bbegin\b",body,re.I) or re.search(r"\b(asm|assembler|external)\b",body,re.I):
            continue
        lo,hi = text.count("\n",0,h.start())+1,text.count("\n",0,end)+1
        if any(at <= pc < at+size and lo <= line <= hi for pc,line in lines):
            result.append((lo,hi))
    location, = result
    return location


def prove():
    n,index,manifest,pins = base.p.inputs()
    cfg = stock.settings(manifest)
    cfg.update(source_directory=UNIT,entry_point=PROBE+".dpr",output_image=PROBE+".dll")
    scratch = ROOT/".local"/MODULE
    scratch.mkdir(parents=True,exist_ok=True)
    archive = Path(tempfile.mkdtemp(prefix="proof-",dir=scratch))
    shutil.copytree(SOURCE,archive/UNIT,ignore=shutil.ignore_patterns("build"))
    c = base.carrier_compile.compile_carrier(archive,cfg)
    mt = (archive/UNIT/"build"/(PROBE+".map")).read_text()
    entries = base.b.b.b.map_entries(mt,c)
    names = {q["symbol"]:q["address"] for q in entries}
    reverse = {q["address"]:q["symbol"] for q in entries}
    unique = unique_names(entries)
    starts = sorted({q["address"] for q in entries if q["segment"]==1})

    def next_symbol(at):
        return starts[bisect.bisect_right(starts,at)]

    owner = code_symbols(mt,c,"VariantView98af",allow_methods=True)
    idr = {int(va,16):name for name,va in re.findall(r"^ 0001:[0-9A-Fa-f]{8} (.+)_([0-9A-Fa-f]{8})$",
           (EXP/"native-idr-evidence.map").read_text(),re.M)}
    assert idr[0x420A04] == "variants.Finalization" and idr[0x420A7C] == "variants.Initialization"
    assert idr[0x40C6AC] == "sysutils.CvtInt" and idr[0x40C6F8] == "sysutils.CvtIntW"
    normal = lambda value: re.sub(r"[@_]", "", value.lower()).replace("variantview98af.","variants.")
    bindings, abi = stock_bindings(c,n,names)
    slots, custom, ole_proof = named_storage(c,n,names,reverse,index,next_symbol,bindings)
    abi.extend(custom)
    classes={q["vmt"]:q for q in read(D/"reference/delphi_metadata.json")["classes"]}
    cr,nr=relocation_types(c),relocation_types(n)
    ic,inn=prior.imports(c),prior.imports(n)
    handler=names["System.@HandleFinally"]
    raw_source=(SOURCE/"VariantView98af.pas").read_text(encoding="latin-1")
    clean=re.sub(r"\{.*?\}|\(\*.*?\*\)|//[^\n]*",lambda q:"\n"*q[0].count("\n"),raw_source,flags=re.S)
    headings=list(re.finditer(r"(?im)^([ \t]*)(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)",clean))
    lines=stock.scene.line_table(mt,c,"VariantView98af")
    rows=[]
    dependencies=[]
    for q in read(EXP/"selection.json"):
        symbol,at,va=q["symbol"],q["at"],q["va"]
        assert reverse[at]==symbol and normal(idr[va])==normal(symbol)
        upper=owner[at]["upper_bound"] if at in owner else next_symbol(at)
        code,raw,g,ng,parts=body_pair(c,n,at,va,upper,index,handler)
        assert len(raw)==q["size"]
        indexed=sum(p["end"]-p["start"] for p in parts)
        assert indexed==q["indexed"]
        left=address_fields(decode(code,at),at,c)
        right=address_fields(decode(raw,va),va,n)
        assert [(v.offset,v.width,v.kind) for v in left]==[(v.offset,v.width,v.kind) for v in right]
        for a,b in zip(left,right):
            ca,na=a.target,b.target
            if ca in bindings or at<=ca<at+len(code):
                continue
            if not a.relative:
                evidence=indirect_identity(c,n,ca,na,names,reverse,slots,cr,nr,classes)
                if evidence:
                    bindings[ca]=na
                    abi.append(dict(evidence,compiled_va=ca,native_va=na))
                continue
            try:
                ae,be=native_abi.import_identity(c,ca,ic),native_abi.import_identity(n,na,inn)
            except (ValueError,AssertionError,KeyError):
                continue
            assert ae==be
            bindings[ca]=na
            abi.append(dict(kind="full_named_PE_import_thunk",import_entry=ae,compiled_va=ca,native_va=na))
        patches=prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(HANDLER,))
        assert at not in bindings or bindings[at]==va
        bindings[at]=va
        name=symbol.split(".",1)[1]
        proof=dict(name=name,map_symbol=symbol,symbol=symbol,va=va,compiled_va=at,size=len(raw),
                   indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,native_chunks=parts,
                   compiled_sha256=sha(code),native_sha256=sha(raw),code=code.hex(),native=raw.hex(),
                   graph=g,native_graph=ng,patches=patches,compiled_finally_handlers=[handler],
                   instruction_sizes=[i.size for i in decode(code,at)])
        assert replay_link(code,at,c,va,link(proof))==raw
        if q["credit"]:
            source=source_lines(name,at,len(raw),clean,headings,lines)
            use_map=canonical(symbol) in unique
            if use_map:
                assert unique[canonical(symbol)]==at
            rows.append(dict(proof,source_lines=source,unique_MAP_name=use_map,status="full_pascal_exact"))
            print(f"MATCH {va:08X} {indexed} {symbol}",flush=True)
        else:
            dependencies.append(dict(proof,source_credit=0,status="zero_credit_dependency"))

    targets={p["compiled_target"] for row in rows+dependencies for p in row["patches"]}
    report=dict(schema=1,module=MODULE,functions=rows,zero_credit_dependencies=dependencies,
                native_boundaries=[q for q in abi if q["compiled_va"] in targets],native_ole_proc_owner=ole_proof,
                pins={k:v for k,v in pins.items() if k!="manifest_sha256"},sources=sources(),
                accepted_count=len(rows),indexed_bytes=sum(q["indexed_bytes"] for q in rows),
                full_native_bytes=sum(q["size"] for q in rows),outside_index_bytes=sum(q["outside_index_bytes"] for q in rows),
                source_edit_completed=False,behavior_tested=False,full_image_tested=False)
    (archive/"proof.json").write_bytes(encoded(report))
    return json.loads(encoded(report)),n,index,manifest


def install(report,n,index,manifest,update):
    rows=report["functions"]
    assert (len(rows),report["indexed_bytes"],report["full_native_bytes"])==(47,3533,3603)
    spans=sorted((q["va"],q["va"]+q["size"]) for q in rows)
    assert all(a[1]<=b[0] for a,b in zip(spans,spans[1:]))
    vas={q["va"] for q in rows}
    assert len(vas)==len(rows)

    def overlaps(lo,hi):
        return any(lo<b and a<hi for a,b in spans)

    for va,file in index["ranges"].items():
        if int(va) not in vas:
            assert not any(overlaps(q["start"],q["end"]) for q in file["chunks"])
    for layer in [manifest["pascal"],*manifest["pascal_layers"]]:
        if layer.get("module")!=MODULE:
            assert not any(overlaps(q["va"],q["va"]+q["size"]) for q in layer["functions"])
    for q in read(ROOT/"recovery/accepted.json")["functions"]:
        if q["va"] in vas:
            assert "decomp/experiments/fast-script-98af/proof.json" in q["proof_sources"]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in q["ranges"])

    part=copy.deepcopy(manifest["pascal"])
    part.pop("skipped",None)
    part.update(module=MODULE,origin="recovered_pascal",compiler_profile=base.carrier_compile.PROFILE,
                source_directory=UNIT,entry_point=PROBE+".dpr",output_image=PROBE+".dll",
                sources=[dict(path=p,sha256=h) for p,h in report["sources"].items()],
                claim="Original Delphi 7 Pascal Variant conversions, tagged setters, registry and error handling",
                functions=[dict(name=q["name"],unit="VariantView98af",va=q["va"],size=q["size"],
                                indexed_bytes=q["indexed_bytes"],file_offset=n.get_offset_from_rva(q["va"]-manifest["image_base"]),
                                baseline_sha256=q["native_sha256"],instructions=len(q["instruction_sizes"]),link_proof=link(q),
                                **({"map_symbol":q["map_symbol"]} if q["unique_MAP_name"] else {})) for q in rows])
    old=[q for q in manifest["pascal_layers"] if q.get("module")==MODULE]
    if update:
        assert not old
        manifest["pascal_layers"].append(part)
        (D/"recovered/project.json").write_bytes((json.dumps(manifest,indent=2)+"\n").encode())
    else:
        assert old==[part]


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--freeze",action="store_true")
    args=ap.parse_args()
    hashes=inputs()
    if not args.freeze:
        assert hashes==read(EXP/"inputs-sha256.json")
    original=read(SOURCE/"upstream.json")
    raw=(SOURCE/"VariantView98af.pas").read_bytes()
    assert sha(raw)==original["edited_sha256"]
    assert raw.count(b"unit VariantView98af;")==1
    assert sha(raw.replace(b"unit VariantView98af;",b"unit Variants;"))==original["original_sha256"]
    report,n,index,manifest=prove()
    assert hashes==inputs()
    install(report,n,index,manifest,args.freeze)
    if args.freeze:
        assert not (EXP/"proof.json").exists()
        (EXP/"proof.json").write_bytes(encoded(report))
        (EXP/"inputs-sha256.json").write_bytes(encoded(hashes))
    else:
        assert report==read(EXP/"proof.json")
    print(json.dumps({k:report[k] for k in ("accepted_count","indexed_bytes","full_native_bytes")}),flush=True)


if __name__=="__main__":
    main()
