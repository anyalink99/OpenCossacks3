"""Replay TGLParticleList.Create with its admitted parent and native list allocator."""

import argparse
from collections import defaultdict
import importlib.util
from pathlib import Path
import sys
import tempfile


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXPERIMENTS = HERE.parent
MODULE = HERE.name
REFERENCE = EXPERIMENTS / "library-glscene-lens-progress-20261121" / "verify.py"
PARENT_REPORT = EXPERIMENTS / "fast-script-98ac" / "proof.json"
LIST_REPORT = EXPERIMENTS / "library-glscene-vector-formats-20261121" / "proof.json"
PARENT_VA = 0x89D73C
PARENT_SYMBOL = "PersistentClasses.TPersistentObject.Create"
LIST_VA = 0x89DD0C
LIST_CELL = 0x89D1DC
LIST_SYMBOL = "PersistentClasses.TPersistentObjectList.Create"

spec = importlib.util.spec_from_file_location("_glscene_ownership_verifier", REFERENCE)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)


def parent_binding(boundaries, ledger, index, manifest, source):
    compiled, native = boundaries.images
    accepted, = [item for item in ledger["functions"] if item["va"] == PARENT_VA]
    report = base.read(PARENT_REPORT)
    assert report["pins"]["binary_sha256"] == base.sha(native.__data__)
    frozen, = [row for row in report["native_boundaries"] if row.get("va") == PARENT_VA]
    installed, = [row for row in manifest["pascal"]["functions"] if row["va"] == PARENT_VA]
    size = frozen["size"]
    assert frozen["symbol"] == PARENT_SYMBOL and frozen["kind"] == "accepted_native_dependency"
    assert accepted["ranges"] == [[PARENT_VA, PARENT_VA + size]]
    assert frozen["proof_sources"] == accepted["proof_sources"] == ["recovered/project.json:set0"]
    assert frozen["installed_symbol"] == installed["name"] == "TPersistentObject_Create"
    assert index["ranges"][str(PARENT_VA)]["chunks"] == [
        {"start": PARENT_VA, "end": PARENT_VA + size}
    ]
    assert installed["size"] == size

    address, = boundaries.named[PARENT_SYMBOL.lower()]
    limits = base.code_symbols(boundaries.map_text, compiled, "PersistentClasses", allow_methods=True)
    lines = base.old.scene.line_table(boundaries.map_text, compiled, "PersistentClasses")
    compiled_terms, native_terms = boundaries.constructor()
    code, graph = base.old.ctor.constructor_body(
        compiled, address, limits[address]["upper_bound"], compiled_terms
    )
    raw, native_graph = base.old.ctor.constructor_body(native, PARENT_VA, PARENT_VA + size, native_terms)
    assert len(code) == len(raw) == size
    assert base.sha(raw) == frozen["sha256"] == installed["baseline_sha256"]

    source_owner = base.source_ownership(
        source, PARENT_SYMBOL, [line for pc, line in lines if address <= pc < address + size]
    )
    assert source_owner["signature"] == "constructor TPersistentObject.Create;"
    object_constructor, = boundaries.named["system.tobject.create"]
    native_constructor, = boundaries.native["system.tobject.create"]
    pairs = {object_constructor: native_constructor, **dict(zip(compiled_terms, native_terms))}
    patches = base.prove_body(code, address, compiled, raw, PARENT_VA, native, pairs)
    assert [(p["offset"], p["native_target"]) for p in patches] == [
        (p["offset"], p["native_target"]) for p in installed["link_proof"]["patches"]
    ]
    link = dict(
        schema=1, native_va=PARENT_VA, compiled_va=address, size=size,
        compiled_sha256=base.sha(code), native_sha256=base.sha(raw),
        instruction_sizes=[ins.size for ins in base.decode(code, address)], patches=patches,
        compiled_finally_handlers=[],
    )
    assert base.replay_link(code, address, compiled, PARENT_VA, link) == raw
    boundaries.storage[address, PARENT_VA] = dict(
        kind="complete_admitted_PersistentClasses_parent_in_fresh_carrier",
        proof=PARENT_REPORT.relative_to(ROOT).as_posix(),
        symbol=PARENT_SYMBOL, source=source_owner, graph=graph, native_graph=native_graph, link=link,
    )


def list_allocator_binding(boundaries, row, caller, source):
    compiled, native = boundaries.images
    previous = base.read(LIST_REPORT)
    assert previous["pins"]["binary_sha256"] == base.sha(native.__data__)
    assert any(
        binding.get("kind") == "retained_original_TPersistentObjectList_constructor"
        and binding.get("width") == [24, 28]
        for proof in previous["functions"] for binding in proof["bindings"].values()
    )
    allocator, = boundaries.named[LIST_SYMBOL.lower()]
    assert boundaries.native["oswpersistentclasses.tpersistentobjectlist.create"] == {LIST_VA}
    assert "property GrowthDelta : integer read FGrowthDelta write FGrowthDelta;" in (
        base.P / source
    ).read_text(encoding="latin1")

    witnessed = []
    for pe, at, handle, allocate, width, relocations in zip(
        (compiled, native), (caller, row["va"]), (None, LIST_CELL), (allocator, LIST_VA),
        (24, 28), boundaries.relocs,
    ):
        body = base.image_bytes(pe, at, row["size"])
        fields = {item.offset: item for item in base.address_fields(base.decode(body, at), at, pe)}
        assert fields[31].kind == "image_memory" and fields[36].kind == "relative_branch"
        cell = fields[31].target
        assert handle is None or cell == handle
        assert fields[36].target == allocate
        assert body[28:31] == bytes.fromhex("b201a1") and body[35] == 0xE8
        assert body[40:52] == bytes.fromhex("8bf089770cc7461440000000")
        assert body[52:57] == bytes.fromhex("33c0894710")
        assert relocations.get(cell) == relocations.get(at + 31) == 3
        table = base.old.prior.ptr(pe, cell)
        assert table == cell + 76
        owner = base.old.scene.class_identity(pe, table)
        assert owner["name"] == "TPersistentObjectList" and owner["instance_size"] == width
        assert base.parent_identity(pe, table, relocations) == "tpersistentobject"
        assert base.dispatch_target(pe, table, 12, "vmt", relocations) == allocate
        witnessed.append(dict(cell=cell, vmt=table, owner=owner, caller=at, allocator=allocate))

    compiled_terms, native_terms = boundaries.constructor()
    bounds = base.code_symbols(boundaries.map_text, compiled, "PersistentClasses", allow_methods=True)
    code, graph = base.old.ctor.constructor_body(
        compiled, allocator, bounds[allocator]["upper_bound"], compiled_terms
    )
    raw, native_graph = base.old.ctor.constructor_body(native, LIST_VA, LIST_VA + 64, native_terms)
    assert len(code) == 60 and len(raw) == 64 and raw[18:22] == bytes.fromhex("c6461801")
    parent, = boundaries.named[PARENT_SYMBOL.lower()]
    assert boundaries.storage[parent, PARENT_VA]["symbol"] == PARENT_SYMBOL
    targets = {parent: PARENT_VA, **dict(zip(compiled_terms, native_terms))}
    normalized = []
    for pe, at, data in ((compiled, allocator, code), (native, LIST_VA, raw)):
        fields = base.address_fields(base.decode(data, at), at, pe)
        addresses = {field.offset: field.target for field in fields if not at <= field.target < at + len(data)}
        if pe is compiled:
            left = addresses
        else:
            assert {offset + (4 if offset >= 18 else 0): targets[target]
                    for offset, target in left.items()} == addresses
        result = bytearray(data)
        for field in fields:
            result[field.offset:field.offset + field.width] = bytes(field.width)
        normalized.append(result)
    assert normalized[0] == normalized[1][:18] + normalized[1][22:]
    witness = dict(
        kind="retained_original_list_allocator_and_typed_class",
        symbol=LIST_SYMBOL, proof=LIST_REPORT.relative_to(ROOT).as_posix(),
        compiled=witnessed[0], native=witnessed[1], graph=graph, native_graph=native_graph,
        compiled_body=code.hex(), native_body=raw.hex(),
        native_field_initializer=dict(offset=24, type="Boolean", value=True),
        caller_list_field=dict(offset=12, width=4), caller_growth_field=dict(offset=20, width=4, value=64),
    )
    boundaries.storage[allocator, LIST_VA] = witness
    boundaries.storage[witnessed[0]["cell"], LIST_CELL] = witness


def prove_carrier(home, carrier, native, index, manifest, ledger, catalog, can_install):
    seed, = [item for item in manifest["pascal_layers"] if item.get("module") == carrier[0]]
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
        base.native_dispatch_owner(native, row, metadata, relocations)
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

    boundaries = base.Boundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY
    parent_source, = [
        source["path"] for source in seed["sources"] if Path(source["path"]).name.lower() == "persistentclasses.pas"
    ]
    parent_binding(boundaries, ledger, index, manifest, parent_source)

    layer = dict(seed, module=f"{MODULE}-{carrier[0]}", origin="recovered_pascal", functions=[])
    proofs = []
    for row in rows:
        address, = named[row["symbol"].lower()]
        unit = row["symbol"].partition(".")[0]
        bounds = base.code_symbols(text, compiled, unit, allow_methods=True)
        lines = base.old.scene.line_table(text, compiled, unit)
        list_allocator_binding(boundaries, row, address, parent_source)
        proof = base.variant(native, compiled, index, dict(row, symbol=spelling[address, row["symbol"].lower()]),
                             address, bounds, lines, boundaries, {})
        assert any(binding.get("symbol") == PARENT_SYMBOL for binding in proof["bindings"].values())
        assert any(binding.get("symbol") == LIST_SYMBOL for binding in proof["bindings"].values())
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
    input_files = [Path(__file__), cases, PARENT_REPORT, LIST_REPORT, Path(base.old.ctor.__file__)]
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
