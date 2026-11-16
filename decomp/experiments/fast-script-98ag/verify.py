"""Exact native Variant SAFEARRAY clearing and dispatch from the original unit."""
import argparse
import bisect
import copy
import importlib.util
import json
import re
import shutil
import sys
import tempfile
import uuid
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError("Variant proofs require assertions")

EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
MODULE = "fast-script-98ag"
FIRST = D / "experiments/fast-script-98af"
RTL = D / "experiments/fast-rtl-128"
sys.path.insert(0, str(FIRST))
spec = importlib.util.spec_from_file_location("_variant_first_batch", FIRST / "verify.py")
view = importlib.util.module_from_spec(spec)
spec.loader.exec_module(view)

from address_link import image_bytes, readonly_literal, sha

base, prior, stock = view.base, view.prior, view.stock
read, encoded, link = view.read, view.encoded, view.link
SOURCE, UNIT, PROBE, HANDLER = view.SOURCE, view.UNIT, view.PROBE, view.HANDLER
native_abi = view.native_abi
address_fields, decode, prove_body, replay_link = view.address_fields, view.decode, view.prove_body, view.replay_link


def inputs():
    hashes = view.inputs()
    frozen = read(FIRST / "inputs-sha256.json")
    assert {name: hashes[name] for name in frozen} == frozen
    assert hashes.keys() - frozen.keys() <= {"experiments/fast-script-98ag/verify.py"}
    paths = [FIRST / "proof.json", FIRST / "inputs-sha256.json",
             RTL / "proof.json", RTL / "original-runtime-source.txt",
             D / "recovered/pascal-fast-rtl-128/NativeInterfaces128.pas"]
    paths.extend(EXP / name for name in ("README.md", "verify.py", "original-dispatch-source.txt",
                                         "selection.json", "native-idr-evidence.map"))
    hashes.update({p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths})
    return hashes


def retained(c, n, names, idr, bindings):
    evidence = []
    rows = read(FIRST / "proof.json")["functions"]
    for symbol, va in (("VariantView98af.InBounds",0x419868), ("VariantView98af._VarClear",0x419AEC),
                       ("VariantView98af.VarCastError",0x419260), ("VariantView98af.VarCastError",0x4192B4),
                       ("VariantView98af.VarInvalidOp",0x419350), ("VariantView98af.VarResultCheck",0x41973C),
                       ("VariantView98af.FindCustomVariantType",0x4207C4)):
        row, = [q for q in rows if q["va"]==va and q["symbol"]==symbol]
        ca, size = row["compiled_va"], row["size"]
        assert image_bytes(c, ca, size).hex()==row["code"]
        assert image_bytes(n, va, size).hex()==row["native"]
        bindings[ca] = va
        evidence.append(dict(kind="prior_exact_Pascal_body",symbol=symbol,compiled_va=ca,native_va=va,
                             proof_file="decomp/experiments/fast-script-98af/proof.json",source_credit=0))

    row,=read(RTL / "proof.json")["functions"]
    assert row["symbol"]=="NativeInterfaces128.RecoveredGetInterface" and row["va"]==0x404628 and row["size"]==158
    assert image_bytes(n,row["va"],row["size"]).hex()==row["native"]
    original=(RTL / "original-runtime-source.txt").read_text(encoding="latin-1")
    actual=(D / "recovered/pascal-fast-rtl-128/NativeInterfaces128.pas").read_text()
    assert "function TObject.GetInterface(const IID: TGUID; out Obj): Boolean;" in original
    assert "function RecoveredGetInterface(AObject: TObject; const IID: TGUID; out Obj): Boolean;" in actual
    assert idr[row["va"]]=="system.TObject.GetInterface"
    ca=names["System.TObject.GetInterface"]
    bindings[ca]=row["va"]
    evidence.append(dict(kind="installed_original_TObject_GetInterface_ABI",symbol="System.TObject.GetInterface",
                         compiled_va=ca,native_va=row["va"],proof_file="decomp/experiments/fast-rtl-128/proof.json",
                         registers=dict(EAX="TObject",EDX="const TGUID pointer",ECX="out interface pointer",AL="Boolean")))
    return evidence


def special_names(c, n, names, reverse, idr, index, owner):
    ci, ni = names["VariantView98af.VariantView98af"], 0x420A7C
    assert idr[ni]=="variants.Initialization"
    cc, nc = (image_bytes(pe,init+0x24,10) for pe,init in ((c,ci),(n,ni)))
    assert cc[:1]==nc[:1]==b"\xb8" and cc[5:6]==nc[5:6]==b"\xa3"
    ca, na = (int.from_bytes(x[1:5],"little") for x in (cc,nc))
    assert reverse[ca]=="VariantView98af._DispInvokeError" and idr[na]=="variants.sub_00419800"
    assert reverse[int.from_bytes(cc[6:],"little")]=="VariantView98af.VarDispProc"
    idr[na]="variants._DispInvokeError"
    witnesses=[dict(kind="native_VarDispProc_initializer",compiled_initializer=ci,native_initializer=ni,
                    compiled_va=ca,native_va=na,native_slot=int.from_bytes(nc[6:],"little"))]
    for method, va, callee in (("RaiseCastError",0x420744,0x419260),("RaiseInvalidOp",0x42074C,0x419350),
                               ("RaiseDispError",0x420754,0x419800)):
        assert idr[va]==f"variants.sub_{va:08X}"
        body=image_bytes(n,va,6)
        assert body[:1]==b"\xe8" and body[5:]==b"\xc3" and native_abi.direct_call(n,va)==callee
        idr[va]="variants.TCustomVariantType."+method
        witnesses.append(dict(kind="distinct_original_dispatch_exception_target",native_va=va,callee=callee))

    # The nested Increment shares its stack ABI with VarArrayClear, whose full
    # exact caller proof below must resolve its call to the independently
    # bounded index root. No external call or object-layout assumptions apply.
    va, ca=0x419898,0x40E878
    assert 0x419868 < va < 0x4198F4 and idr[0x4198F4]=="variants.VarArrayClear"
    assert index["ranges"][str(va)]["chunks"]==[dict(start=va,end=0x4198F3)]
    assert reverse[ca]=="VariantView98af.Increment" and owner[ca]["upper_bound"]==names["VariantView98af.VarArrayClear"]
    idr[va]="variants.Increment"
    witnesses.append(dict(kind="indexed_nested_VarArrayClear_Increment",native_va=va,compiled_va=ca,native_parent=0x4198F4))
    return witnesses


def dispatch_guid(c,n,fields,paired,bindings):
    declaration=(EXP / "original-dispatch-source.txt").read_text()
    source_id=re.search(r"IDispatch = interface\(IUnknown\)\s*\['\{([0-9A-F-]+)\}'\]",declaration)
    value=uuid.UUID(source_id[1]).bytes_le
    candidates=[(a.target,b.target) for a,b in zip(fields,paired)
                if a.kind==b.kind=="image_immediate" and readonly_literal(c,a.target,16)==value]
    (ca,na),=candidates
    assert readonly_literal(n,na,16)==value
    bindings[ca]=na
    return dict(kind="original_readonly_IDispatch_IID",compiled_va=ca,native_va=na,bytes=value.hex())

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
    unique = view.unique_names(entries)
    starts = sorted({q["address"] for q in entries if q["segment"]==1})

    def next_symbol(at):
        return starts[bisect.bisect_right(starts,at)]

    owner = view.code_symbols(mt,c,"VariantView98af",allow_methods=True)
    idr = {int(va,16):name for name,va in re.findall(r"^ 0001:[0-9A-Fa-f]{8} (.+)_([0-9A-Fa-f]{8})$",
           (EXP/"native-idr-evidence.map").read_text(),re.M)}
    normal = lambda value: re.sub(r"[@_]", "", value.lower()).replace("variantview98af.","variants.")
    bindings, abi = view.stock_bindings(c,n,names)
    slots, custom, ole_proof = view.named_storage(c,n,names,reverse,index,next_symbol,bindings)
    abi.extend(custom)
    abi.extend(retained(c,n,names,idr,bindings))
    symbol_witnesses=special_names(c,n,names,reverse,idr,index,owner)
    classes={q["vmt"]:q for q in read(D/"reference/delphi_metadata.json")["classes"]}
    cr,nr=view.relocation_types(c),view.relocation_types(n)
    ic,inn=prior.imports(c),prior.imports(n)
    handler=names["System.@HandleFinally"]
    raw_source=(SOURCE/"VariantView98af.pas").read_text(encoding="latin-1")
    clean=re.sub(r"\{.*?\}|\(\*.*?\*\)|//[^\n]*",lambda q:"\n"*q[0].count("\n"),raw_source,flags=re.S)
    headings=list(re.finditer(r"(?im)^([ \t]*)(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)",clean))
    lines=stock.scene.line_table(mt,c,"VariantView98af")
    rows=[]
    for q in read(EXP/"selection.json"):
        symbol,at,va=q["symbol"],q["at"],q["va"]
        assert reverse[at]==symbol and normal(idr[va])==normal(symbol)
        upper=owner[at]["upper_bound"] if at in owner else next_symbol(at)
        code,raw,g,ng,parts=view.body_pair(c,n,at,va,upper,index,handler)
        assert len(raw)==q["size"]
        indexed=sum(p["end"]-p["start"] for p in parts)
        assert indexed==q["indexed"]
        left=address_fields(decode(code,at),at,c)
        right=address_fields(decode(raw,va),va,n)
        if va==0x41DF24:
            abi.append(dispatch_guid(c,n,left,right,bindings))
        assert [(v.offset,v.width,v.kind) for v in left]==[(v.offset,v.width,v.kind) for v in right]
        for a,b in zip(left,right):
            ca,na=a.target,b.target
            if ca in bindings or at<=ca<at+len(code):
                continue
            if not a.relative:
                evidence=view.indirect_identity(c,n,ca,na,names,reverse,slots,cr,nr,classes)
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
        source=view.source_lines(name,at,len(raw),clean,headings,lines)
        use_map=view.canonical(symbol) in unique
        if use_map:
            assert unique[view.canonical(symbol)]==at
        rows.append(dict(proof,source_lines=source,unique_MAP_name=use_map,status="full_pascal_exact"))
        print(f"MATCH {va:08X} {indexed} {symbol}",flush=True)

    caller,=[q for q in rows if q["va"]==0x4198F4]
    assert any(p["compiled_target"]==0x40E878 and p["native_target"]==0x419898 and p["kind"]=="relative_branch"
               for p in caller["patches"])
    targets={p["compiled_target"] for row in rows for p in row["patches"]}
    report=dict(schema=1,module=MODULE,functions=rows,source_identity_witnesses=symbol_witnesses,
                native_boundaries=[q for q in abi if q["compiled_va"] in targets],native_ole_proc_owner=ole_proof,
                pins={k:v for k,v in pins.items() if k!="manifest_sha256"},sources=view.sources(),
                accepted_count=len(rows),indexed_bytes=sum(q["indexed_bytes"] for q in rows),
                full_native_bytes=sum(q["size"] for q in rows),outside_index_bytes=sum(q["outside_index_bytes"] for q in rows),
                source_edit_completed=False,behavior_tested=False,full_image_tested=False)
    (archive/"proof.json").write_bytes(encoded(report))
    return json.loads(encoded(report)),n,index,manifest


def install(report,n,index,manifest,update):
    rows=report["functions"]
    assert (len(rows),report["indexed_bytes"],report["full_native_bytes"])==(13,1013,1013)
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
            assert "decomp/experiments/fast-script-98ag/proof.json" in q["proof_sources"]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in q["ranges"])

    part=copy.deepcopy(manifest["pascal"])
    part.pop("skipped",None)
    part.update(module=MODULE,origin="recovered_pascal",compiler_profile=base.carrier_compile.PROFILE,
                source_directory=UNIT,entry_point=PROBE+".dpr",output_image=PROBE+".dll",
                sources=[dict(path=p,sha256=h) for p,h in report["sources"].items()],
                claim="Original Delphi 7 Pascal Variant SAFEARRAY clearing and IDispatch conversion",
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
