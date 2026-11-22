"""Prove stock GLScene sampling setters and stored predicates on a borrowed native layout."""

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

from address_link import closed_cfg


STOCK = "pascal-glscene-behaviours-156/GLImposter.pas"
VIEW = "pascal-glscene-imposter-sampling-20261122/ImposterSampling.pas"
PROBE = "pascal-glscene-imposter-sampling-20261122/ImposterProbe.dpr"
CLAMP = 0x4A6E64
NATIVE_CONSTRUCTOR = 0x55F1D4


def standalone(seed):
    entry = Path(PROBE)
    kept = [source for source in seed["sources"] if not source["path"].lower().endswith(".dpr")]
    added = [dict(path=path, sha256=base.sha((base.P / path).read_bytes())) for path in (VIEW, PROBE)]
    sources = sorted([*kept, *added], key=lambda item: item["path"])
    search = sorted({Path(source["path"]).parent.as_posix() for source in sources})
    return dict(seed, sources=sources, source_directory=entry.parent.as_posix(), entry_point=entry.name,
                output_image=entry.with_suffix(".dll").name, unit_directories=search)


def stock_body(path, owner, method):
    text = (base.P / path).read_text(encoding="latin1")
    text = re.split(r"(?im)^implementation\b", text, maxsplit=1)[1]
    result, = re.findall(rf"(?ims)^((?:procedure|function)\s+{owner}\.{method}\b.*?^end;)", text)
    return re.sub(r"\s+", "", result.replace(owner + ".", "", 1))


class SamplingBoundaries(base.Boundaries):
    def clamp_abi(self):
        compiled, native = self.images
        symbol = "vectorgeometry.clampvalue"
        at, = self.named[symbol]
        assert self.native["_unit87.sub_004a6e64"] == {CLAMP}
        limits = base.code_symbols(self.map_text, compiled, "VectorGeometry", allow_methods=True)
        code, cfg = base.old.prior.managed.bounded(compiled, at, limits[at]["upper_bound"], self.finally_at)
        raw = base.image_bytes(native, CLAMP, 99)
        instructions = base.decode(raw, CLAMP)
        fields = base.address_fields(instructions, CLAMP, native)
        closed_cfg(instructions, CLAMP, fields)
        assert all(CLAMP <= field.target < CLAMP + len(raw) for field in fields if field.relative)
        option, = [field for field in fields if not field.relative]
        assert (option.kind, option.read_width) == ("image_memory", 1)
        native_cfg = dict(instructions=[[op.address, op.mnemonic, op.op_str] for op in instructions],
                          cpu_dispatch_byte=option.target)
        assert len(code) == 42 and len(raw) == 99
        for data, start in ((code, at), (raw, CLAMP)):
            decoded = base.decode(data, start)
            assert [i.op_str for i in decoded if i.mnemonic == "ret"] == ["0xc", "0xc"]
            stack_inputs = {8, 12, 16}
            seen = {op.mem.disp for ins in decoded for op in ins.operands if op.type == 3
                    and ins.reg_name(op.mem.base) == "ebp" and op.mem.disp > 0}
            assert seen == stack_inputs
        assert [(op.mnemonic, op.op_str) for op in base.decode(raw[13:33], CLAMP + 13)] == [
            ("movd", "mm0, dword ptr [ebp + 0x10]"), ("movd", "mm1, dword ptr [ebp + 0xc]"),
            ("movd", "mm2, dword ptr [ebp + 8]"), ("pfmax", "mm0, mm1"), ("pfmin", "mm0, mm2"),
        ]
        self.storage[at, CLAMP] = dict(
            kind="native_three_Single_stack_ClampValue_with_x87_result",
            stock=code.hex(), native=raw.hex(), cfg=cfg, native_cfg=native_cfg,
        )

    def witness(self, rows):
        compiled, native = self.images
        table_c, = base.old.prior.base.meta.vmts(compiled, "TImposterSamplingView")
        table_n, = base.old.prior.base.meta.vmts(native, "TOSWStaticImposterBuilder")
        parser = base.load("_imposter_sampling_rtti", base.GLYPH_RTTI)
        properties = [parser.properties(pe, table) for pe, table in zip(self.images, (table_c, table_n))]
        abi = []
        for pe, table, relocs, stock_coll in zip(
            self.images, (table_c, table_n), self.relocs,
            ("TGLStaticImposterBuilderCoronas", "TOSWStaticImposterBuilderCoronas"),
        ):
            assert base.old.scene.class_identity(pe, table)["instance_size"] == 164
            assert base.parent_identity(pe, table, relocs) == "tglimposterbuilder"
            parent = base.old.prior.ptr(pe, base.old.prior.ptr(pe, table - 36))
            notify = base.dispatch_target(pe, table, 52, "vmt", relocs)
            assert notify == base.dispatch_target(pe, parent, 52, "vmt", relocs)
            named = self.named if pe is compiled else self.native
            function = "glimposter.tglimposterbuilder.notifychange" if pe is compiled else "toswimposterbuilder.vmt[52]"
            assert named[function] == {notify}
            collection, = base.old.prior.base.meta.vmts(pe, stock_coll)
            assert base.parent_identity(pe, collection, relocs) == "townedcollection"
            assign = base.dispatch_target(pe, collection, 8, "vmt", relocs)
            assert named["classes.tcollection.assign"] == {assign}
            abi.append(dict(table=table, parent=parent, notify=notify, collection=collection, assign=assign))

        allocator = base.dispatch_target(native, table_n, 44, "vmt", self.relocs[1])
        assert allocator == NATIVE_CONSTRUCTOR
        init = base.image_bytes(native, allocator + 65, 30)
        for index, offset in enumerate((0x98, 0x9C, 0xA0)):
            position = 10 * index
            expected = b"\xc7\x83" + offset.to_bytes(4, "little") + b"\x00\x00\x80\x3f"
            assert init[position:position + 10] == expected
        self.clamp_abi()
        self.scope = {}
        self.compiled_entries = {}
        for row in rows:
            at, = self.named[row["symbol"]]
            method = row["symbol"].split(".")[-1]
            original = stock_body(STOCK, "TGLStaticImposterBuilder", method)
            borrowed = stock_body(VIEW, "TImposterSamplingView", method)
            assert original.casefold() == borrowed.casefold()
            peers = []
            for pe, relocs, prop, entry in zip(self.images, self.relocs, properties, (at, row["va"])):
                prop_info = prop[row["property"]]
                raw_type = prop_info["type"]
                observed = raw_type.replace("TOSW", "TGL", 1)
                assert observed == row["field_type"] and prop_info["get"] == 0xFF000000 + row["field"]
                slot = prop_info["address"] + row["role"]
                assert relocs.get(slot) == 3 and base.old.prior.ptr(pe, slot) == entry
                peers.append(dict(entry=entry, property=prop_info, accessor_cell=slot))
            self.compiled_entries[row["va"]] = at
            self.scope[row["va"]] = dict(
                kind="borrowed_native_static_imposter_sampling_property", sides=peers, abi=abi,
                constructor=allocator, ratio_defaults=init.hex(), stock_body=original,
            )

    def owner_pair(self, row, at):
        assert self.compiled_entries[row["va"]] == at
        return self.scope[row["va"]]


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

    boundaries = SamplingBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY

    boundaries.witness(rows)
    layer = dict(seed, module=f"{MODULE}-{carrier[0]}", origin="recovered_pascal", functions=[])
    proofs = []
    for row in rows:
        address, = named[row["symbol"].lower()]
        unit = row["symbol"].partition(".")[0]
        bounds = base.code_symbols(text, compiled, unit, allow_methods=True)
        lines = base.old.scene.line_table(text, compiled, unit)
        owned = dict(row, symbol=spelling[address, row["symbol"].lower()])
        proof = base.variant(native, compiled, index, owned,
                             address, bounds, lines, boundaries, {})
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
    input_files = [Path(__file__), cases, base.GLYPH_RTTI, base.P / STOCK, base.P / VIEW, base.P / PROBE]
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
