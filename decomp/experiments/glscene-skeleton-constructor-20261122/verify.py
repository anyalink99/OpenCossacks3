"""Replay TSkeleton.Create while retaining all three native owning allocation calls."""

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
PARENT_VA = 0x89D73C
PARENT_SYMBOL = "PersistentClasses.TPersistentObject.Create"
OWNED = (
    ("TSkeletonRootBoneList", "TSkeletonBoneList", 0x4F5BD0, 0x4F840C, 92, 96, 56, 20, 27, 12),
    ("TSkeletonFrameList", "TSkeletonFrameList", 0x4F59EC, 0x4F8308, 28, 32, 56, 20, 44, 16),
    ("TSkeletonColliderList", "TSkeletonColliderList", 0x4F5DD0, 0x4F89EC, 28, 32, 60, 32, 61, 28),
)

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


def native_child_allocations(boundaries, row, caller, index):
    compiled, native = boundaries.images
    unit = "GLVectorFileObjects"
    bounds = base.code_symbols(boundaries.map_text, compiled, unit, allow_methods=True)
    lines = base.old.scene.line_table(boundaries.map_text, compiled, unit)
    compiler_terms, engine_terms = boundaries.constructor()
    runtime = dict(zip(compiler_terms, engine_terms))
    callers = []
    for pe, at in ((compiled, caller), (native, row["va"])):
        body = base.image_bytes(pe, at, row["size"])
        fields = {item.offset: item for item in base.address_fields(base.decode(body, at), at, pe)}
        callers.append((body, fields))

    for concrete, declarer, right_cell, original, compiler_width, engine_width, size, disp, call, member in OWNED:
        native_name = f"oswvectorfileobjects.{concrete.lower()}.create"
        assert boundaries.native[native_name] == {original}
        assert index["ranges"][str(original)]["chunks"] == [
            {"start": original, "end": original + size}
        ]
        symbol = f"{unit}.{declarer}.CreateOwned"
        entry, = boundaries.named[symbol.lower()]
        code, graph = base.old.ctor.constructor_body(
            compiled, entry, bounds[entry]["upper_bound"], compiler_terms
        )
        raw, native_graph = base.old.ctor.constructor_body(native, original, original + size, engine_terms)
        assert len(code) == len(raw) == size
        source = base.source_ownership(
            row["source"], symbol, [line for pc, line in lines if entry <= pc < entry + size]
        )
        assert source["signature"].lower().startswith(f"constructor {declarer.lower()}.createowned(")

        halves = ((compiled, caller, entry, compiler_width), (native, row["va"], original, engine_width))
        metadata = []
        for (pe, caller_at, callee, width), (body, fields), relocs in zip(halves, callers, boundaries.relocs):
            assert body[call:call + 5] == bytes.fromhex("8bceb201a1")
            assert body[call + 9] == 0xE8
            assert body[call + 14:call + 17] == bytes((0x89, 0x46, member))
            cell_field, target_field = fields[call + 5], fields[call + 10]
            assert cell_field.kind == "image_memory" and target_field.kind == "relative_branch"
            assert target_field.target == callee and relocs.get(caller_at + call + 5) == 3
            cell = cell_field.target
            assert relocs.get(cell) == 3
            table = base.old.prior.ptr(pe, cell)
            assert table == cell + 76
            owner = base.old.scene.class_identity(pe, table)
            assert owner["name"] == concrete and owner["instance_size"] == width
            if pe is native:
                original_owner = boundaries.metadata[table]
                assert original_owner["name"] == concrete and original_owner["size"] == width
            normal_constructor = base.dispatch_target(pe, table, 12, "vmt", relocs)
            metadata.append(dict(owner=owner, cell=cell, vmt=table, entry=callee, constructor_slot=normal_constructor))
        assert metadata[1]["cell"] == right_cell

        compiler_fields, engine_fields = (
            base.address_fields(base.decode(body, at), at, pe)
            for pe, at, body in ((compiled, entry, code), (native, original, raw))
        )
        assert [(f.offset, f.width, f.kind) for f in compiler_fields] == [
            (f.offset, f.width, f.kind) for f in engine_fields
        ]
        for left, right in zip(compiler_fields, engine_fields):
            if entry <= left.target < entry + size:
                assert right.target == original + left.target - entry
            else:
                assert runtime[left.target] == right.target
        normalized = [bytearray(code), bytearray(raw)]
        for data, fields in zip(normalized, (compiler_fields, engine_fields)):
            for field in fields:
                data[field.offset:field.offset + field.width] = bytes(field.width)
        assert normalized[0][disp] == 24 and normalized[1][disp] == 28
        normalized[0][disp] = 28
        assert normalized[0] == normalized[1]
        assert code[25:30] == raw[25:30] == bytes.fromhex("8b08ff510c")

        witness = dict(
            kind="verified_native_owned_skeleton_child_allocator", symbol=symbol, source=source,
            native_name=native_name, graph=graph, native_graph=native_graph,
            compiled_body=code.hex(), native_body=raw.hex(),
            compiled=metadata[0], native=metadata[1],
            caller_owned_pointer_offset=member, constructor_owner_offsets=[24, 28],
        )
        boundaries.storage[entry, original] = witness
        boundaries.storage[metadata[0]["cell"], right_cell] = witness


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
        native_child_allocations(boundaries, row, address, index)
        proof = base.variant(native, compiled, index, dict(row, symbol=spelling[address, row["symbol"].lower()]),
                             address, bounds, lines, boundaries, {})
        assert any(binding.get("symbol") == PARENT_SYMBOL for binding in proof["bindings"].values())
        assert sum(binding.get("kind") == "verified_native_owned_skeleton_child_allocator"
                   for binding in proof["bindings"].values()) == 6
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
    input_files = [Path(__file__), cases, PARENT_REPORT, Path(base.old.ctor.__file__)]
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
