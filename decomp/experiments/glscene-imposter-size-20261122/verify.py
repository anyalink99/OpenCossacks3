"""Prove stock GLScene imposter size computation and its formatted property."""

import argparse
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import sys
import tempfile


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXPERIMENTS = HERE.parent
MODULE = HERE.name
REFERENCE = EXPERIMENTS / "library-glscene-lens-progress-20261121" / "verify.py"

spec = importlib.util.spec_from_file_location("_glscene_ownership_verifier", REFERENCE)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)

PARTICLE_VERIFIER = EXPERIMENTS / "glscene-particle-life-20261122" / "verify.py"
particle = base.load("_stock_collection_method_abi", PARTICLE_VERIFIER)

from address_link import closed_cfg


STOCK = "pascal-glscene-behaviours-156/GLImposter.pas"
VIEW = "pascal-glscene-imposter-size-20261122/ImposterTextureSize.pas"
PROBE = "pascal-glscene-imposter-size-20261122/SizeProbe.dpr"
COLLECTION_PROOF = "experiments/fast-behaviours-156/proof.json"
COMPUTE = 0x55FE04
FORMAT_SIZE = 0x55F3A0
COLLECTION_ITEM = 0x55E6AC
COLLECTION_SIZE = 0x55E730
CURRENT = 0x4BFA1C
MAX_INT = 0x4A6D18
ROUND = 0x89A218
GL_INTEGER = 0x4AFBC4


def standalone(seed):
    entry = Path(PROBE)
    kept = [source for source in seed["sources"] if not source["path"].lower().endswith(".dpr")]
    added = [dict(path=path, sha256=base.sha((base.P / path).read_bytes())) for path in (VIEW, PROBE)]
    sources = sorted([*kept, *added], key=lambda item: item["path"])
    search = sorted({Path(item["path"]).parent.as_posix() for item in sources})
    return dict(seed, sources=sources, source_directory=entry.parent.as_posix(), entry_point=entry.name,
                output_image=entry.with_suffix(".dll").name, unit_directories=search)


def stock_statements(path, owner, method):
    code = (base.P / path).read_text(encoding="latin1")
    implementation = re.split(r"(?im)^implementation\b", code, maxsplit=1)[1]
    body, = re.findall(rf"(?ims)^function\s+{owner}\.{method}\b(.*?)^end;", implementation)
    statements = re.split(r"(?im)^begin\b", body, maxsplit=1)[1]
    return re.sub(r"\s+", "", statements).casefold()


class ImposterSizeBoundaries(particle.ParticleBoundaries):
    def retained_leaf(self, symbol, native_at, size, dependencies):
        compiled, native = self.images
        at, = self.named[symbol.lower()]
        code, graph = base.old.prior.managed.bounded(compiled, at, at + size, self.finally_at)
        raw, native_graph = base.old.prior.managed.bounded(native, native_at, native_at + size, base.FINALLY)
        assert len(code) == len(raw) == size
        patches = base.prove_body(code, at, compiled, raw, native_at, native, dependencies)
        link = dict(schema=1, native_va=native_at, compiled_va=at, size=size, compiled_sha256=base.sha(code),
                    native_sha256=base.sha(raw), patches=patches, compiled_finally_handlers=[],
                    instruction_sizes=[op.size for op in base.decode(code, at)])
        assert base.replay_link(code, at, compiled, native_at, link) == raw
        self.storage[at, native_at] = dict(kind="complete_stock_library_leaf", symbol=symbol, link=link,
                                           graph=graph, native_graph=native_graph)
        return at

    def accumulation_abi(self, ledger, index):
        self.collection_abi(index)
        accepted = {f["va"]: f for f in ledger["functions"]}
        for va, size in ((COLLECTION_ITEM, 18), (COLLECTION_SIZE, 48)):
            assert accepted[va]["ranges"] == [[va, va + size]]
            assert f"decomp/{COLLECTION_PROOF}" in accepted[va]["proof_sources"]
        get_item, = self.named["classes.tcollection.getitem"]
        get_count, = self.named["classes.tcollection.getcount"]
        native_item, = self.native["classes.tcollection.getitem"]
        native_count, = self.native["classes.tcollection.getcount"]
        coronas = "GLImposter.TGLStaticImposterBuilderCoronas."
        item = self.retained_leaf(coronas + "GetItems", COLLECTION_ITEM, 18, {get_item: native_item})
        self.retained_leaf(coronas + "SampleCount", COLLECTION_SIZE, 48,
                           {get_count: native_count, item: COLLECTION_ITEM})
        assert accepted[ROUND]["ranges"] == [[ROUND, ROUND + 18]]
        self.retained_leaf("GLUtils.RoundUpToPowerOf2", ROUND, 18, {})

        compiled, native = self.images
        max_int, = self.named["vectorgeometry.maxinteger"]
        assert self.native["_unit87.sub_004a6d18"] == {MAX_INT}
        code = base.image_bytes(compiled, max_int, 6)
        raw = base.image_bytes(native, MAX_INT, 7)
        assert code == bytes.fromhex("39d00f4cc2c3")
        assert raw == bytes.fromhex("3bd07c028bc2c3")
        cfgs = []
        for pe, data, entry in ((compiled, code, max_int), (native, raw, MAX_INT)):
            instructions = base.decode(data, entry)
            closed_cfg(instructions, entry, base.address_fields(instructions, entry, pe))
            cfgs.append([[op.address, op.mnemonic, op.op_str] for op in instructions])
        self.storage[max_int, MAX_INT] = dict(
            kind="equivalent_signed_integer_max_EAX_EDX", stock=code.hex(), native=raw.hex(), cfgs=cfgs,
        )
        query, = self.named["opengl1x.glgetintegerv"]
        expected = (b"opengl32.dll", b"glGetIntegerv")
        assert all(hook(at) == expected for hook, at in zip(self.imports, (query, GL_INTEGER)))
        self.storage[query, GL_INTEGER] = dict(kind="matched_Win32_OpenGL_import", dll="opengl32.dll",
                                               symbol="glGetIntegerv", stack_argument_bytes=8)

    def current_context(self, index):
        compiled, native = self.images
        query, = self.named["glcontext.currentglcontext"]
        getter, cfg = base.old.prior.managed.bounded(compiled, query, query + 6, self.finally_at)
        lookup, native_cfg = base.old.prior.managed.bounded(native, CURRENT, CURRENT + 12, base.FINALLY)
        assert getter[0] == 0xA1 and getter[-1] == 0xC3
        slot = int.from_bytes(getter[1:5], "little")
        assert self.relocs[0].get(query + 1) == 3
        assert lookup[0] == 0xE8 and lookup[5:] == bytes.fromhex("8b8010000000c3")
        tls, = self.native["_unit1.@gettls"]
        assert CURRENT + 5 + int.from_bytes(lookup[1:5], "little", signed=True) == tls

        activate, = self.named["glcontext.tglcontext.activate"]
        limits = base.code_symbols(self.map_text, compiled, "GLContext", allow_methods=True)
        block = base.image_bytes(compiled, activate, limits[activate]["upper_bound"] - activate)
        writer = b"\x89\x1d" + slot.to_bytes(4, "little")
        position = block.find(writer)
        assert position >= 0 and block.count(writer) == 1
        assert self.relocs[0].get(activate + position + 2) == 3
        native_writer, = self.native["_unit100.sub_004c0464"]
        write = 0x4C04AD
        assert any(lo["start"] <= write < lo["end"] for lo in index["ranges"][str(native_writer)]["chunks"])
        sequence = base.image_bytes(native, write, 14)
        assert sequence[0] == 0xE8 and sequence[5:] == bytes.fromhex("8b55fc899010000000")
        assert write + 5 + int.from_bytes(sequence[1:5], "little", signed=True) == tls
        self.storage[query, CURRENT] = dict(
            kind="typed_current_GLContext_global_and_native_TLS_read", stock_activation=activate,
            stock_global=slot, stock_store=activate + position, native_activation=native_writer,
            native_store=write, tls_helper=tls, native_field=16, cfg=cfg, native_cfg=native_cfg,
        )

    def witness(self, rows, ledger, index):
        self.accumulation_abi(ledger, index)
        self.current_context(index)
        compiled, native = self.images
        c_compute, = self.named[rows[0]["symbol"]]
        c_format, = self.named[rows[1]["symbol"]]
        parser = base.load("_imposter_texture_size_rtti", base.GLYPH_RTTI)
        vmt = base.old.prior.base.meta.vmts
        sides = []
        for pe, relocs, label, coll, get, compute in zip(
            self.images, self.relocs, ("TImposterTextureSizeView", "TOSWStaticImposterBuilder"),
            ("TGLStaticImposterBuilderCoronas", "TOSWStaticImposterBuilderCoronas"),
            (c_format, FORMAT_SIZE), (c_compute, COMPUTE),
        ):
            owner, = vmt(pe, label)
            assert base.parent_identity(pe, owner, relocs) == "tglimposterbuilder"
            assert base.old.scene.class_identity(pe, owner)["instance_size"] == 164
            props = parser.properties(pe, owner)
            assert (props["Coronas"]["get"], props["Coronas"]["type"]) == (0xFF000078, coll)
            assert (props["SampleSize"]["get"], props["SampleSize"]["type"]) == (0xFF00007C, "Integer")
            point = props["TextureSizeInfo"]
            assert point["get"] == get and point["type"] == "String" and relocs.get(point["address"] + 4) == 3
            code = base.image_bytes(pe, get, 207)
            edge, = [f for f in base.address_fields(base.decode(code, get), get, pe) if f.offset == 38]
            assert edge.relative and edge.target == compute
            # D7 passes the eight-byte point-result storage in EDX after the receiver in EAX.
            assert code[32:37] == bytes.fromhex("8d55f88bc3")
            sides.append(dict(vmt=owner, size_getter=point, compute=compute, caller_edge=get + 38,
                              fields={name: props[name] for name in ("Coronas", "SampleSize")}))
        for row in rows:
            original = stock_statements(STOCK, "TGLStaticImposterBuilder", row["method"])
            adapted = stock_statements(VIEW, "TImposterTextureSizeView", row["method"])
            assert original == adapted
        self.entries = {COMPUTE: c_compute, FORMAT_SIZE: c_format}
        self.scope = dict(kind="typed_published_TextureSizeInfo_and_bounded_TGLPoint_callee", sides=sides)

    def owner_pair(self, row, at):
        assert self.entries[row["va"]] == at
        return self.scope


def prove_carrier(home, carrier, native, index, manifest, ledger, catalog, can_install):
    seed, = [item for item in manifest["pascal_layers"] if item.get("module") == carrier[0]]
    seed = standalone(seed)
    rows = carrier[1]["candidates"]
    metadata = base.read(base.META)
    relocations = base.relocation_types(native)
    native_entries = {
        method["address"] for cls in metadata["classes"]
        for method in cls["virtual_methods"] + cls["dynamic_methods"]
    }
    for cls in metadata["classes"]:
        cell = cls["vmt"] - 4
        if relocations.get(cell) == 3:
            native_entries.add(base.old.prior.ptr(native, cell))
    assert metadata["input_sha256"] == base.sha(native.__data__)
    for row in rows:
        va, end = row["va"], row["va"] + row["size"]
        assert row["source"] in {source["path"] for source in seed["sources"]}
        assert can_install(va, end)
        assert not any(va < addr < end for addr in native_entries)
        assert not any(va < item["va"] < end and (item["names"] or item["ranges"]) for item in catalog)
        for owner, body in index["ranges"].items():
            for chunk in body["chunks"]:
                if int(owner) == va:
                    assert va <= chunk["start"] < chunk["end"] <= end
                else:
                    assert end <= chunk["start"] or chunk["end"] <= va

    compiled, text, _ = base.compile_sources(home, seed, manifest)
    named = defaultdict(set)
    spelling = {}
    for entry in base.map_entries(text, compiled):
        if entry["segment"] == 1:
            symbol = entry["symbol"]
            named[symbol.lower()].add(entry["address"])
            spelling[entry["address"], symbol.lower()] = symbol

    boundaries = ImposterSizeBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY

    boundaries.witness(rows, ledger, index)
    layer = dict(seed, module=f"{MODULE}-{carrier[0]}", origin="recovered_pascal", functions=[])
    proofs = []
    admitted = {}
    for row in rows:
        address, = named[row["symbol"].lower()]
        unit = row["symbol"].partition(".")[0]
        bounds = base.code_symbols(text, compiled, unit, allow_methods=True)
        lines = base.old.scene.line_table(text, compiled, unit)
        owned = dict(row, symbol=spelling[address, row["symbol"].lower()])
        proof = base.variant(native, compiled, index, owned,
                             address, bounds, lines, boundaries, admitted)
        admitted[address] = row["va"]
        proofs.append(proof)
        old = base.image_bytes(native, row["va"], row["size"])
        link = {key: proof[key] for key in (
            "schema", "native_va", "compiled_va", "size", "compiled_sha256", "native_sha256",
            "instruction_sizes", "patches", "compiled_finally_handlers",
        )}
        layer["functions"].append(dict(
            name=proof["name"], unit=proof["symbol"].partition(".")[0], va=row["va"], size=row["size"],
            indexed_bytes=proof["indexed_bytes"], map_symbol=proof["symbol"],
            file_offset=native.get_offset_from_rva(row["va"] - manifest["image_base"]),
            baseline_sha256=base.sha(old), instructions=len(link["instruction_sizes"]), link_proof=link,
        ))
        print(f"PROVED {row['va']:08X} {row['size']} {proof['symbol']}", flush=True)
    return layer, proofs


def main():
    if sys.flags.optimize:
        raise RuntimeError("Proofs require Python assertions")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--install", action="store_true")
    args = parser.parse_args()
    native, index, manifest, pins = base.old.base.p.inputs()
    ledger = base.read(ROOT / "recovery/accepted.json")
    catalog = base.read(ROOT / "decomp/reference/native_index_v2.json")["rows"]
    cases = HERE / "cases.json"
    report = HERE / "proof.json"
    input_pins = base.inputs(REFERENCE.with_name("selection.json"))
    input_files = [Path(__file__), cases, base.GLYPH_RTTI, base.P / STOCK, base.P / VIEW, base.P / PROBE, PARTICLE_VERIFIER, base.D / COLLECTION_PROOF]
    input_pins.update({path.relative_to(base.D).as_posix(): base.sha(path.read_bytes()) for path in input_files})
    layer_module = lambda key: f"{MODULE}-{key}"
    carriers = base.read(cases)["carriers"]
    known_layers = {layer_module(key) for key in carriers}
    accepted = [pair for item in ledger["functions"] if report.relative_to(ROOT).as_posix() not in item["proof_sources"]
                for pair in item["ranges"]]
    installed = [(row["va"], row["va"] + row["size"]) for layer in [manifest["pascal"], *manifest["pascal_layers"]]
                 if layer.get("module") not in known_layers for row in layer["functions"]]
    def can_install(start, end):
        return all(end <= lo or hi <= start for lo, hi in (*accepted, *installed))

    layers = []
    functions = []
    for carrier in sorted(carriers.items()):
        with tempfile.TemporaryDirectory(prefix="gsc-", dir=ROOT / ".local") as temp:
            layer, proofs = prove_carrier(Path(temp), carrier, native, index, manifest, ledger, catalog, can_install)
        layers.append(layer)
        functions.extend(proofs)
    doc = dict(
        module=MODULE, functions=functions, accepted_count=len(functions),
        full_native_bytes=sum(row["size"] for row in functions),
        indexed_bytes=sum(row["indexed_bytes"] for row in functions),
        outside_index_bytes=sum(row["outside_index_bytes"] for row in functions),
        pins={key: value for key, value in pins.items() if key != "manifest_sha256"},
        sources={source["path"]: source["sha256"] for layer in layers for source in layer["sources"]},
        source_edit_tested=False, runtime_tested=False,
    )
    pins_file = HERE / "inputs-sha256.json"
    current_layers = [layer for layer in manifest["pascal_layers"] if layer.get("module") in known_layers]
    if args.install:
        assert not current_layers
        assert not report.exists() and not pins_file.exists()
        report.write_bytes(base.encoded(doc))
        pins_file.write_bytes(base.encoded(input_pins))
        manifest["pascal_layers"].extend(layers)
        (base.P / "project.json").write_bytes(base.encoded(manifest))
    else:
        assert base.read(report) == doc
        assert base.read(pins_file) == input_pins
        assert current_layers == layers


if __name__ == "__main__":
    main()
