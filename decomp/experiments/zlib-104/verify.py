"""Recompile and prove the Delphi 7 zlib stream layer against the pinned EXE."""

import argparse
import copy
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile

if sys.flags.optimize:
    raise RuntimeError("ZLib proofs require assertions")

EXP = Path(__file__).resolve().parent
DECOMP = EXP.parents[1]
ROOT = DECOMP.parent
RECOVERED = DECOMP / "recovered"
MODULE = "zlib-104-streams"
UNIT = "pascal-zlib-104"
FILES = ("ZLib.pas", "ZlibProbe.dpr")
BINARY = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
INDEX = "dec02daa7e60854b1baa871e0207ad06e5346d1e2f2a37d67e6ed5697357edef"
FINALLY = 0x404D1C
FIRST, LAST = 0x497764, 0x497D28


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


stock = load("zlib_vcl117", DECOMP / "experiments/fast-vcl-117/build.py")
prior = stock.prior
from address_link import address_fields, decode, has_relocation, image_bytes, load_pe
from address_link import prove_body, relocation_types, replay_link, resource_string_identity, sha
from graph_link import code_symbols
from library_batch import map_entries


def read(path):
    return json.loads(path.read_bytes())


def write(path, value):
    path.write_bytes((json.dumps(value, indent=2, sort_keys=True) + "\n").encode())


def named_native():
    path = ROOT / "derived/cossacks_idr.map"
    names = {}
    for offset, symbol, address in re.findall(
            r"^ 0001:([0-9A-F]{8}) (\S+)_([0-9A-F]{8})$", path.read_text(encoding="utf8"), re.M):
        va = int(address, 16)
        if 0x401000 + int(offset, 16) == va:
            names.setdefault(va, set()).add(symbol.lower())
    return names


TERMINALS = {
    "system.@classcreate": (0x4048EC, "@classcreate"),
    "system.tobject.create": (0x404544, "tobject.create"),
    "system.@afterconstruction": (0x404944, "@afterconstruction"),
    "system.@beforedestruction": (0x404954, "@beforedestruction"),
    "system.tobject.destroy": (0x404564, "tobject.destroy"),
    "system.@classdestroy": (0x40493C, "@classdestroy"),
    "system.@handlefinally": (FINALLY, "@handlefinally"),
    "system.@calldynainst": (0x40477C, "@calldynainst"),
    "system.@raiseexcept": (0x404D54, "@raiseexcept"),
    "system.@lstrclr": (0x405400, "@lstrclr"),
    "system.@freemem": (0x402EAC, "@freemem"),
    "system.loadresstring": (0x407AE0, "loadstr"),
    "sysutils.allocmem": (0x40BC58, "allocmem"),
    "sysutils.exception.create": (0x410DD4, "exception.create"),
    "sysutils.exception.createres": (0x410E90, "exception.createres"),
    "classes.tstream.getposition": (0x427C64, "tstream.getposition"),
    "classes.tstream.setposition": (0x427C84, "tstream.setposition"),
    "classes.tstream.readbuffer": (0x427E90, "tstream.readbuffer"),
    "classes.tstream.writebuffer": (0x427EC8, "tstream.writebuffer"),
}


def bindings_for(carrier, native, source_names, natives):
    evidence = []
    bindings = {}
    for name, (va, idr_name) in TERMINALS.items():
        row, = [n for n in natives[va] if n.split(".", 1)[1] == idr_name]
        at = source_names[name]["address"]
        bindings[at] = va
        evidence.append(dict(symbol=name, idr=row, compiled_va=at, native_va=va))
    for va, names in natives.items():
        for name in names & source_names.keys():
            if name.startswith("zlib.") and FIRST <= va < 0x4A0630:
                at = source_names[name]["address"]
                assert at not in bindings
                bindings[at] = va
                evidence.append(dict(symbol=name, idr=name, compiled_va=at, native_va=va))
    for name in ("ECompressionError", "EDecompressionError", "TCustomZlibStream",
                 "TCompressionStream", "TDecompressionStream", "TStream"):
        cv, nv = prior.class_identity(carrier, native, name)
        assert relocation_types(carrier).get(cv-76) == relocation_types(native).get(nv-76) == 3
        assert prior.ptr(carrier, cv-76) == cv and prior.ptr(native, nv-76) == nv
        bindings[cv-76] = nv-76
        evidence.append(dict(class_name=name, compiled_vmt=cv, native_vmt=nv,
                             instance_size=prior.ptr(native, nv-40)))
    for va, label in ((0x8FBBD8, "Invalid stream operation"), (0x8FBEF0, "Error")):
        assert relocation_types(native).get(va) == 3
        native_descriptor = prior.ptr(native, va)
        assert resource_string_identity(native, native_descriptor) == (0x8FD668, {0: label})
        hits = []
        for at, kind in relocation_types(carrier).items():
            if kind != 3 or carrier.get_section_by_rva(at-carrier.OPTIONAL_HEADER.ImageBase).Characteristics & 0x20000000:
                continue
            identity = resource_string_identity(carrier, prior.ptr(carrier, at))
            if identity and identity[1] == {0: label}:
                hits.append(at)
        at, = hits
        bindings[at] = va
        evidence.append(dict(resource=label, compiled_cell=at, native_cell=va,
                             native_descriptor=native_descriptor,
                             native_descriptor_sha256=sha(image_bytes(native, native_descriptor, 8))))
    return bindings, sorted(evidence, key=lambda row: json.dumps(row, sort_keys=True))


def retained_constants(carrier, native, cb, nb, at, va):
    constants = {
        0x497914: b"1.0.4\0", 0x497B5C: b"1.0.4\0",
        0x8F3F8C: bytes((0, 1, 255, 9)),
    }
    left = address_fields(decode(cb, at), at, carrier)
    right = address_fields(decode(nb, va), va, native)
    spans = []
    for l, r in zip(left, right):
        value = constants.get(r.target)
        if value is None:
            continue
        size = len(value)
        assert image_bytes(carrier, l.target, size) == image_bytes(native, r.target, size) == value
        assert not has_relocation(carrier, l.target, size) and not has_relocation(native, r.target, size)
        spans.append(dict(rebuilt=l.target, native=r.target, size=size, sha256=sha(value)))
    return spans


def verify(config, carrier, map_text, native, index):
    natives = named_native()
    wanted = set(TERMINALS) | {n for values in natives.values() for n in values if n.startswith("zlib.")}
    names = {}
    for row in map_entries(map_text, carrier):
        key = row["symbol"].lower()
        if key not in wanted or row["segment"] != 1:
            continue
        assert key not in names or names[key] == row
        names[key] = row
    bounds = code_symbols(map_text, carrier, "ZLib", allow_methods=True)
    bindings, evidence = bindings_for(carrier, native, names, natives)
    ch = names["system.@handlefinally"]["address"]
    line_entries = stock.scene.line_table(map_text, carrier, "ZLib")
    source = (RECOVERED / UNIT / FILES[0]).read_bytes().decode("latin-1")
    implementation = source.lower().index("implementation")
    headers = list(re.finditer(r"(?im)^(?:function|procedure|constructor|destructor) ([\w.]+)",
                               source[implementation:]))
    rows = []
    for va in sorted(natives):
        if not FIRST <= va < LAST:
            continue
        name, = [n for n in natives[va] if n.startswith("zlib.") and n in names]
        symbol = names[name]["symbol"]
        at = names[name]["address"]
        cu = bounds[at]["upper_bound"]
        nu = min(v for v in natives if v > va)
        if name.endswith(".create"):
            keys = ("system.@classcreate", "system.@afterconstruction")
            cb, cg = stock.ctor.constructor_body(carrier, at, cu, tuple(names[k]["address"] for k in keys))
            nb, ng = stock.ctor.constructor_body(native, va, nu, tuple(TERMINALS[k][0] for k in keys))
        else:
            cb, cg = prior.managed.bounded(carrier, at, cu, ch)
            nb, ng = prior.managed.bounded(native, va, nu, FINALLY)
        spans = retained_constants(carrier, native, cb, nb, at, va)
        patches = prove_body(cb, at, carrier, nb, va, native, bindings, spans=spans,
                             finally_handlers=(FINALLY,))
        link = dict(schema=1, native_va=va, compiled_va=at, size=len(nb), compiled_sha256=sha(cb),
                    native_sha256=sha(nb), instruction_sizes=[i.size for i in decode(cb, at)],
                    patches=patches, compiled_finally_handlers=[ch])
        assert replay_link(cb, at, carrier, va, link) == nb
        indexed = sum(min(va+len(nb), c["end"])-max(va,c["start"])
                      for c in index.get(str(va), {}).get("chunks", [])
                      if max(va,c["start"]) < min(va+len(nb),c["end"]))
        source_ranges = []
        for i, h in enumerate(headers):
            if "zlib." + h[1].lower() != name:
                continue
            end = implementation + (headers[i+1].start() if i+1 < len(headers) else len(source)-implementation)
            lo, hi = [source.count("\n", 0, p)+1 for p in (implementation+h.start(), end)]
            if any(at <= address < at+len(cb) and lo <= line < hi for address, line in line_entries):
                body = source[implementation+h.start():end]
                assert re.search(r"\bbegin\b", body, re.I) and not re.search(r"\basm\b", body, re.I)
                source_ranges.append([lo, hi])
        source_lines, = source_ranges
        rows.append(dict(name=symbol.split(".",1)[1], map_symbol=symbol, va=va, size=len(nb),
                         indexed_bytes=indexed, link_proof=link, compiled_cfg=cg, native_cfg=ng,
                         source_lines=source_lines, map_upper=cu, native_upper=nu, retained_constants=spans,
                         compiled_bytes=cb.hex(), native_bytes=nb.hex(), status="full_pascal_exact"))
    assert len(rows) == 16
    inputs = [Path(m.__file__).resolve() for m in (stock, stock.base.carrier_compile, stock.ctor, prior, prior.managed)]
    inputs.extend(DECOMP / "toolchain/c3" / name for name in ("address_link.py", "graph_link.py", "library_batch.py"))
    inputs.append(Path(__file__).resolve())
    return dict(schema=1, module=MODULE, pins=dict(binary_sha256=BINARY, index_sha256=INDEX,
                compiler_sha256=config["compiler_sha256"], idr_sha256=sha((ROOT/"derived/cossacks_idr.map").read_bytes()),
                verifier_inputs={p.relative_to(ROOT).as_posix(): sha(p.read_bytes()) for p in inputs}),
                sources={f: sha((RECOVERED/UNIT/f).read_bytes()) for f in FILES}, terminals=evidence,
                functions=rows, full_image_tested=False, behavior_tested=False, source_edit_completed=False)


def manifest_layer(manifest, report, native, index):
    intervals = [(r["va"], r["va"]+r["size"]) for r in report["functions"]]
    selected = {r["va"] for r in report["functions"]}
    assert all(b <= c for (_, b), (c, _) in zip(intervals, intervals[1:]))

    def overlap(lo, hi):
        return any(lo < b and a < hi for a, b in intervals)

    assert not any(overlap(c["start"],c["end"]) for va,row in index.items() if int(va) not in selected for c in row["chunks"])
    for layer in [manifest["pascal"], *manifest["pascal_layers"]]:
        if layer.get("module") != MODULE:
            assert not any(overlap(r["va"], r["va"]+r["size"]) for r in layer.get("functions", []))
    for row in read(ROOT / "recovery/accepted.json")["functions"]:
        if row["va"] not in selected:
            assert not any(overlap(lo,hi) for lo,hi in row["ranges"])
        else:
            assert "decomp/experiments/zlib-104/proof.json" in row["proof_sources"]

    layer = copy.deepcopy(manifest["pascal"])
    layer.pop("skipped", None)
    layer.update(module=MODULE, origin="recovered_pascal", compiler_profile=stock.base.carrier_compile.PROFILE,
                 source_directory=UNIT, entry_point=FILES[1], output_image="ZlibProbe.dll",
                 claim="Delphi 7 ZLib stream adapters with retained native zlib core",
                 sources=[dict(path=f"{UNIT}/{f}", sha256=h) for f,h in report["sources"].items()],
                 functions=[dict(name=r["name"], map_symbol=r["map_symbol"], unit="ZLib", va=r["va"], size=r["size"],
                                 indexed_bytes=r["indexed_bytes"], file_offset=native.get_offset_from_rva(r["va"]-manifest["image_base"]),
                                 baseline_sha256=r["link_proof"]["native_sha256"],
                                 instructions=len(r["link_proof"]["instruction_sizes"]), link_proof=r["link_proof"])
                            for r in report["functions"]])
    return layer


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--freeze", action="store_true")
    args = parser.parse_args()
    index_path = DECOMP / "reference/native_ranges.json"
    native_path = DECOMP / "game/cossacks.exe"
    assert sha(index_path.read_bytes()) == INDEX and sha(native_path.read_bytes()) == BINARY
    index = read(index_path)["ranges"]
    native = load_pe(native_path.read_bytes())
    manifest_path = RECOVERED / "project.json"
    manifest = read(manifest_path)
    config = stock.settings(manifest)
    config.update(source_directory=UNIT, entry_point=FILES[1], output_image="ZlibProbe.dll")
    with tempfile.TemporaryDirectory(prefix="c3-zlib-") as temporary:
        project = Path(temporary)
        (project/UNIT).mkdir()
        for name in FILES:
            shutil.copyfile(RECOVERED/UNIT/name, project/UNIT/name)
        carrier = stock.base.carrier_compile.compile_carrier(project, config)
        map_text = (project/UNIT/"build/ZlibProbe.map").read_text(encoding="latin-1")
        report = verify(config, carrier, map_text, native, index)
    if args.freeze:
        assert not (EXP/"proof.json").exists()
    else:
        assert report == read(EXP/"proof.json")
    layer = manifest_layer(manifest, report, native, index)
    existing = [l for l in manifest["pascal_layers"] if l.get("module") == MODULE]
    if args.freeze:
        assert not existing
        manifest["pascal_layers"].append(layer)
        write(EXP/"proof.json", report)
        manifest_path.write_bytes((json.dumps(manifest, indent=2) + "\n").encode())
    else:
        assert existing == [layer]
    print(json.dumps(dict(bodies=len(report["functions"]), full_bytes=sum(r["size"] for r in report["functions"]),
                          indexed_bytes=sum(r["indexed_bytes"] for r in report["functions"]))))


if __name__ == "__main__":
    main()
