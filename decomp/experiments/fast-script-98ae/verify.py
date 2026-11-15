"""Fresh exact scene bounds, silhouette and stack proofs."""
import argparse
import copy
import importlib.util
import json
import re
import shutil
import sys
import tempfile
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError("Scene proofs require assertions")

EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
MODULE = "fast-script-98ae"
SOURCE = "pascal-glscene-scene/1000714-GLScene"
PROBE = "GeometryCatalogProbe"
SELECTION = {
    "GLScene.TGLBaseSceneObject.AxisAlignedDimensionsUnscaled": (0x4CA690, 26),
    "GLScene.TGLBaseSceneObject.GenerateSilhouette": (0x4CA980, 370),
    "GLScene.TGLSceneBuffer.PopModelViewMatrix": (0x4D19AC, 74),
}


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


jpeg = load("_scene98ae_jpeg", D/"experiments/fast-script-98aa/verify.py")
metadata = load("_scene98ae_metadata", D/"experiments/glscene-lifecycle-20261025/metadata_boundaries.py")
stock, prior, base = jpeg.stock, jpeg.prior, jpeg.base
read, encoded, link = jpeg.read, jpeg.encoded, jpeg.proof
from address_link import address_fields, closed_cfg, decode, image_bytes, prove_body, relocation_types, replay_link, sha
from geometry_catalog import linked_body
from graph_link import code_symbols


def source_hashes():
    p = D/"recovered"/SOURCE
    return {q.relative_to(D/"recovered").as_posix():sha(q.read_bytes())
            for q in sorted(p.iterdir()) if q.suffix.lower() in (".pas",".inc",".res",".dpr")}


def inputs():
    paths = {D/p for p in jpeg.input_hashes()}
    paths.update(D/"recovered"/p for p in source_hashes())
    paths.add(D/"recovered/pascal-glscene-scene/SILHOUETTE.md")
    paths.add(Path(metadata.__file__).resolve())
    paths.update(EXP/p for p in ("README.md","verify.py","accepted-dependencies.json"))
    return {p.relative_to(D).as_posix():sha(p.read_bytes()) for p in sorted(paths)}


def stock_bindings(c, n, names, manifest):
    old = stock.read

    def scoped(name):
        values = old(name)
        if name in ("imports.json","frozen-boundaries.json"):
            return [q for q in values if q.get("symbol") in names]
        if name in ("classes.json","class-cells.json"):
            return []
        return values

    stock.read = scoped
    try:
        bindings, evidence = stock.terminals(c,n,names)
    finally:
        stock.read = old
    installed = {q["va"]:q for layer in [manifest["pascal"],*manifest["pascal_layers"]]
                 for q in layer["functions"]}
    accepted = {}
    for spec in read(EXP/"accepted-dependencies.json"):
        va = spec["va"]
        q = installed[va]
        assert spec["installed"] == q.get("map_symbol",q["name"])
        assert spec["sha256"] == q["baseline_sha256"] == sha(image_bytes(n,va,spec["size"]))
        accepted[va] = spec
    return bindings, evidence, accepted


def append_boundary(c, n, ca, na, cc, nc, count):
    # The two Delphi overloads append int32 values in EDX/ECX, with the
    # additional third value on the callee-cleaned stack for the triple.
    cs, ns = decode(cc,ca), decode(nc,na)
    assert cs[-1].bytes == ns[-1].bytes == (b"\xc3" if count==2 else b"\xc2\x04\x00")
    assert (bytes.fromhex("834308")+bytes([count])) in nc
    assert bytes.fromhex("ff5140") in nc and bytes.fromhex("8b4324") in nc
    assert bytes.fromhex("8d4490")+bytes([256-4*count]) in nc
    assert (bytes.fromhex("8930897804") if count==2 else bytes.fromhex("89308b55fc8950048b5508895008")) in nc
    closed_cfg(ns,na,address_fields(ns,na,n))
    closed_cfg(cs,ca,address_fields(cs,ca,c))
    cv,nv = prior.class_identity(c,n,"TIntegerList")
    return dict(kind="retained_integer_append_ABI",symbol="VectorLists.TIntegerList.Add",
                compiled_va=ca,native_va=na,arguments=count,compiled_vmt=cv,native_vmt=nv,
                native_code=nc.hex(),compiled_code=cc.hex(),source_credit=0)


def prove():
    n,index,manifest,pins=base.p.inputs()
    cfg=stock.settings(manifest)
    cfg.update(source_directory=SOURCE,entry_point=PROBE+".dpr",output_image=PROBE+".dll")
    scratch=ROOT/".local"/MODULE
    scratch.mkdir(parents=True,exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix="proof-",dir=scratch))
    shutil.copytree(D/"recovered"/SOURCE,out/SOURCE,ignore=shutil.ignore_patterns("build"))
    c=base.carrier_compile.compile_carrier(out,cfg)
    mt=(out/SOURCE/"build"/(PROBE+".map")).read_text()
    entries=base.b.b.b.map_entries(mt,c)
    names={q["symbol"]:q["address"] for q in entries}
    symbols={q["address"]:q["symbol"] for q in entries}
    starts=sorted({q["address"] for q in entries if q["segment"]==1})

    def owner(at):
        return min(x for x in starts if x>at)

    def retained(ca, na, expected):
        assert symbols[ca]==expected
        chunks=index["ranges"][str(na)]["chunks"]
        assert len(chunks)==1 and chunks[0]["start"]==na
        raw=linked_body(n,na,chunks[0]["end"])
        code=linked_body(c,ca,owner(ca))
        assert raw is not None and code is not None
        return code,raw

    bounds=code_symbols(mt,c,"GLScene",allow_methods=True)
    bindings, evidence, accepted=stock_bindings(c,n,names,manifest)
    c_reloc,n_reloc=relocation_types(c),relocation_types(n)
    pending=[]
    for symbol,(va,size) in SELECTION.items():
        at,={q["address"] for q in entries if q["symbol"]==symbol}
        assert index["ranges"][str(va)]["chunks"]==[dict(start=va,end=va+size)]
        code=linked_body(c,at,bounds[at]["upper_bound"])
        raw=linked_body(n,va,va+size)
        assert len(code)==len(raw)==size
        left=address_fields(decode(code,at),at,c)
        right=address_fields(decode(raw,va),va,n)
        assert [(f.offset,f.width,f.kind) for f in left]==[(f.offset,f.width,f.kind) for f in right]
        pending.append((symbol,at,va,size,code,raw,list(zip(left,right))))

    radius_at=names["GLScene.TGLBaseSceneObject.BoundingSphereRadiusUnscaled"]
    c_radius,n_radius=retained(radius_at,0x4CA85C,"GLScene.TGLBaseSceneObject.BoundingSphereRadiusUnscaled")
    cr,nr=decode(c_radius,radius_at),decode(n_radius,0x4CA85C)
    assert len(cr)==len(nr)==15 and len(c_radius)==len(n_radius)==38
    assert cr[6].bytes==bytes.fromhex("ff514c") and nr[6].bytes==bytes.fromhex("ff5154")
    assert all(a.bytes==b.bytes for i,(a,b) in enumerate(zip(cr,nr)) if i not in (6,8))
    cv,=base.meta.vmts(c,"TGLBaseSceneObject")
    nv,=base.meta.vmts(n,"TOSWBaseSceneObject")
    assert prior.ptr(c,cv+0x4C)==pending[0][1] and prior.ptr(n,nv+0x54)==0x4CA690
    cr_target,nr_target=cr[8].operands[0].imm,nr[8].operands[0].imm
    assert nr_target==0x4A3224
    code,raw=retained(cr_target,nr_target,"VectorGeometry.VectorLength")
    patches=prove_body(code,cr_target,c,raw,nr_target,n,{})
    assert not patches
    bindings[radius_at]=0x4CA85C
    evidence.append(dict(kind="retained_radius_with_independent_VMT_dispatch",compiled_va=radius_at,native_va=0x4CA85C,
                         compiled_code=c_radius.hex(),native_code=n_radius.hex(),native_length=nr_target,
                         native_length_sha256=sha(raw),compiled_slot=0x4C,native_slot=0x54,
                         compiled_vmt=cv,native_vmt=nv,source_credit=0))

    for _,at,_,size,_,_,fields in pending:
        for a,b in fields:
            ca,na=a.target,b.target
            if ca in bindings or at<=ca<at+size:
                continue
            if a.relative and na in accepted:
                dep=accepted[na]
                assert symbols[ca]==dep["symbol"]
                bindings[ca]=na
                evidence.append(dict(dep,kind="accepted_native_dependency",compiled_va=ca,native_va=na,source_credit=0))
                continue
            if a.relative and na in (0x4A31FC,0x4A6644,0x4AA598,0x4AA5D0):
                name={0x4A31FC:"VectorGeometry.VectorLength",0x4A6644:"VectorGeometry.SinCos",
                      0x4AA598:"VectorLists.TIntegerList.Add",0x4AA5D0:"VectorLists.TIntegerList.Add"}[na]
                code,raw=retained(ca,na,name)
                if na in (0x4AA598,0x4AA5D0):
                    proof=append_boundary(c,n,ca,na,code,raw,2 if na==0x4AA598 else 3)
                else:
                    patches=prove_body(code,ca,c,raw,na,n,{})
                    proof=dict(kind="complete_native_math_helper",symbol=name,compiled_va=ca,native_va=na,
                               native_code=raw.hex(),patches=patches,source_credit=0)
                bindings[ca]=na
                evidence.append(proof)
                continue
            if a.relative or c_reloc.get(ca)!=3 or n_reloc.get(na)!=3:
                continue
            cls=stock.scene.class_cell(c,ca,n,na)
            if cls:
                assert cls["native_class"]["name"]=="TOSWSilhouette"
                assert cls["native_class"]["instance_size"]==cls["compiled_class"]["instance_size"]==44
                bindings[ca]=na
                evidence.append(dict(cls,compiled_va=ca,native_va=na))
                continue
            symbol=symbols.get(prior.ptr(c,ca))
            widths={"VectorGeometry.XVector":12,"VectorGeometry.YVector":12,"VectorGeometry.NullHmgPoint":16}
            if symbol in widths:
                width=widths[symbol]
                exact=image_bytes(c,prior.ptr(c,ca),width)
                assert exact==image_bytes(n,prior.ptr(n,na),width)
                bindings[ca]=na
                evidence.append(dict(kind="complete_typed_vector_constant",symbol=symbol,width=width,
                                     compiled_va=ca,native_va=na,sha256=sha(exact)))
                continue
            layout=metadata.matrix_array_boundary(c,ca,n,na)
            if layout:
                bindings[ca]=na
                evidence.append(dict(layout,compiled_va=ca,native_va=na))

    pascal=(D/"recovered"/SOURCE/"GLScene.pas").read_text(encoding="latin-1")
    pascal=re.sub(r"\{.*?\}|\(\*.*?\*\)|//[^\n]*",lambda m:"\n"*m[0].count("\n"),pascal,flags=re.S)
    heads=list(re.finditer(r"(?im)^[ \t]*(?:procedure|function)\s+([\w.]+)",pascal))
    lines=stock.scene.line_table(mt,c,"GLScene")
    rows=[]
    for symbol,at,va,size,code,raw,_ in pending:
        patches=prove_body(code,at,c,raw,va,n,bindings)
        first=symbol.split(".",1)[1]
        candidates=[]
        for i,h in enumerate(heads):
            if h[1].lower()!=first.lower():
                continue
            end=heads[i+1].start() if i+1<len(heads) else len(pascal)
            body=pascal[h.start():end]
            if not re.search(r"\bbegin\b",body,re.I) or re.search(r"\b(asm|assembler|external)\b",body,re.I):
                continue
            lo,hi=pascal.count("\n",0,h.start())+1,pascal.count("\n",0,end)+1
            if any(at<=address<at+size and lo<=line<=hi for address,line in lines):
                candidates.append((lo,hi))
        loc,=candidates
        ci,ni=decode(code,at),decode(raw,va)
        row=dict(symbol=symbol,map_symbol=symbol,name=first,va=va,compiled_va=at,size=size,
                 indexed_bytes=size,outside_index_bytes=0,native_chunks=[dict(start=va,end=va+size)],
                 compiled_sha256=sha(code),native_sha256=sha(raw),code=code.hex(),native=raw.hex(),
                 instruction_sizes=[i.size for i in ci],compiled_finally_handlers=[],patches=patches,
                 graph=dict(MAP_upper=bounds[at]["upper_bound"],offsets=[i.address-at for i in ci]),
                 native_graph=dict(index_end=va+size,offsets=[i.address-va for i in ni]),
                 source_lines=loc,status="full_pascal_exact")
        assert replay_link(code,at,c,va,link(row))==raw
        rows.append(row)
        print(f"MATCH {va:08X} {size} {symbol}",flush=True)
    targets={patch["compiled_target"] for row in rows for patch in row["patches"]}
    result=dict(schema=1,module=MODULE,functions=rows,native_boundaries=[q for q in evidence if q["compiled_va"] in targets],
                pins={k:v for k,v in pins.items() if k!="manifest_sha256"},sources=source_hashes(),
                accepted_count=len(rows),indexed_bytes=sum(q["size"] for q in rows),full_native_bytes=sum(q["size"] for q in rows),
                outside_index_bytes=0,source_edit_completed=False,behavior_tested=False,full_image_tested=False)
    (out/"proof.json").write_bytes(encoded(result))
    return json.loads(encoded(result)),n,index,manifest


def install(result,n,index,manifest,update):
    rows=result["functions"]
    spans=sorted((q["va"],q["va"]+q["size"]) for q in rows)
    assert len(spans)==len(set(spans))==3 and result["indexed_bytes"]==470
    assert all(a[1]<=b[0] for a,b in zip(spans,spans[1:]))
    roots={q["va"] for q in rows}

    def overlaps(lo,hi):
        return any(lo<b and a<hi for a,b in spans)

    for va,row in index["ranges"].items():
        if int(va) not in roots:
            assert not any(overlaps(ch["start"],ch["end"]) for ch in row["chunks"])
    for layer in [manifest["pascal"],*manifest["pascal_layers"]]:
        if layer.get("module")!=MODULE:
            assert not any(overlaps(q["va"],q["va"]+q["size"]) for q in layer["functions"])
    for q in read(ROOT/"recovery/accepted.json")["functions"]:
        if q["va"] in roots:
            assert "decomp/experiments/fast-script-98ae/proof.json" in q["proof_sources"]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in q["ranges"])
    part=copy.deepcopy(manifest["pascal"])
    part.pop("skipped",None)
    part.update(module=MODULE,origin="recovered_pascal",compiler_profile=base.carrier_compile.PROFILE,
                source_directory=SOURCE,entry_point=PROBE+".dpr",output_image=PROBE+".dll",
                sources=[dict(path=p,sha256=h) for p,h in result["sources"].items()],
                claim="Exact original GLScene scene bounds, silhouette and model-view stack pop",
                functions=[dict(name=q["name"],unit="GLScene",map_symbol=q["map_symbol"],va=q["va"],size=q["size"],
                                indexed_bytes=q["indexed_bytes"],instructions=len(q["instruction_sizes"]),
                                file_offset=n.get_offset_from_rva(q["va"]-manifest["image_base"]),
                                baseline_sha256=q["native_sha256"],link_proof=link(q)) for q in rows])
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
    result,n,index,manifest=prove()
    assert inputs()==hashes
    install(result,n,index,manifest,args.freeze)
    if args.freeze:
        assert not (EXP/"proof.json").exists()
        (EXP/"proof.json").write_bytes(encoded(result))
        (EXP/"inputs-sha256.json").write_bytes(encoded(hashes))
    else:
        assert result==read(EXP/"proof.json")
    print(json.dumps({k:result[k] for k in ("accepted_count","indexed_bytes","full_native_bytes")}),flush=True)


if __name__=="__main__":
    main()
