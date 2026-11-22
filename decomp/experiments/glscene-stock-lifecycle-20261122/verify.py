"""Prove stock GLScene factory and destructor bodies against scoped native lifetimes."""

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
FACTORY_REPORT = EXPERIMENTS / "glscene-osw-scene-lifecycle-20261121/proof.json"

spec = importlib.util.spec_from_file_location("_glscene_ownership_verifier", REFERENCE)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)


DESTRUCTORS = {
    0x4CD2C4: (
        "GLScene.TGLCamera.SetTargetObject", 0x4CE668, "TargetObject",
        "TGLBaseSceneObject", "TOSWBaseSceneObject",
        "GLScene.TGLBaseSceneObject.Destroy", 0x4C980C,
    ),
    0x8892D0: (
        "GLParticleFX.TGLParticleFXEffect.SetManager", 0x88935C, "Manager",
        "TGLObjectPostEffect", "TOSWObjectPostEffect",
        "GLScene.TGLBaseBehaviour.Destroy", 0x4CC9E0,
    ),
}


class LifecycleBoundaries(base.Boundaries):
    def prove_scoped_owner(self, row, address, ledger):
        compiled, native = self.images
        assert self.native[row["native_name"].lower()] == {row["va"]}
        source_class, engine_class = (row[key].split(".")[1] for key in ("symbol", "native_name"))
        source_table, = base.old.prior.base.meta.vmts(compiled, source_class)
        engine_record, = [item for item in self.classes["classes"] if item["name"] == engine_class]
        engine_table = engine_record["vmt"]
        classes = [base.old.scene.class_identity(pe, vmt) for pe, vmt in
                   zip(self.images, (source_table, engine_table))]
        assert [item["name"] for item in classes] == [source_class, engine_class]
        assert classes[1]["instance_size"] == engine_record["size"]
        for pe, table, relocs in zip(self.images, (source_table, engine_table), self.relocs):
            assert relocs.get(table - 76) == 3 and base.old.prior.ptr(pe, table - 76) == table

        fields = [
            {f.offset: f for f in base.address_fields(
                base.decode(base.image_bytes(pe, at, row["size"]), at), at, pe
            )}
            for pe, at in zip(self.images, (address, row["va"]))
        ]
        target = row["va"]
        if target in DESTRUCTORS:
            owner = self.destructor_boundary(
                row, address, (source_table, engine_table), engine_record, fields, DESTRUCTORS[target]
            )
        else:
            assert target == 0x4CC7CC
            owner = self.collection_factory(row, address, engine_table, fields, ledger)
        self.current_owner = (target, address, dict(owner, classes=classes))

    def owner_pair(self, row, at):
        # The common checker asks about other functions while linking address
        # operands. Only the independently checked root receives this witness.
        target, address, evidence = getattr(self, "current_owner", (None, None, None))
        if (row["va"], at) == (target, address):
            return evidence
        return super().owner_pair(row, at)

    def destructor_boundary(self, row, address, tables, engine_record, fields, terms):
        setter_symbol, setter, prop_name, source_ancestor, engine_ancestor, parent_symbol, parent = terms
        compiled, native = self.images
        left, = self.named[setter_symbol.lower()]
        retained_parent, = self.named[parent_symbol.lower()]
        assert [(f[16].target, f[28].target) for f in fields] == [(left, retained_parent), (setter, parent)]
        assert all(f[16].kind == f[28].kind == "relative_branch" for f in fields)

        parser = base.load("_scoped_destructor_property_rtti", base.GLYPH_RTTI)
        property_pair = [parser.properties(pe, table)[prop_name] for pe, table in zip(self.images, tables)]
        properties = [(p["kind"], p["type"].lower().replace("tosw", "tgl", 1)) for p in property_pair]
        assert properties[0] == properties[1]
        original_property, = [p for p in engine_record["properties"] if p["name"] == prop_name]
        assert original_property["set"] == dict(kind="Static", value=setter)

        ancestors = []
        for pe, table, at, ancestor_name, parent_entry, prop_entry, prop, relocs in zip(
            self.images, tables, (address, row["va"]), (source_ancestor, engine_ancestor),
            (retained_parent, parent), (left, setter), property_pair, self.relocs,
        ):
            assert base.dispatch_target(pe, table, -4, "vmt", relocs) == at
            parent_cell = base.old.prior.ptr(pe, table - 36)
            assert relocs.get(table - 36) == relocs.get(parent_cell) == 3
            ancestor = base.old.prior.ptr(pe, parent_cell)
            identity = base.old.scene.class_identity(pe, ancestor)
            assert identity["name"] == ancestor_name
            assert base.dispatch_target(pe, ancestor, -4, "vmt", relocs) == parent_entry
            assert relocs.get(prop["address"] + 8) == 3
            assert base.old.prior.ptr(pe, prop["address"] + 8) == prop_entry
            assert base.image_bytes(pe, at + 11, 5) == bytes.fromhex("33d28bc6e8")
            ancestors.append(identity)
        self.storage[left, setter] = dict(
            kind="paired_native_and_source_property_setter", symbol=setter_symbol, property=prop_name,
            rtti=property_pair, abi=["EAX Self", "EDX nil object reference"],
        )
        self.storage[retained_parent, parent] = dict(
            kind="actual_direct_parent_destructor_slot", symbol=parent_symbol, ancestors=ancestors,
            slot=-4, abi=["EAX Self", "DL destructor flags"],
        )
        return dict(kind="paired_scoped_glscene_destructor_slot", tables=tables, slot=-4,
                    accessed_instance_fields=[])

    def collection_factory(self, row, address, engine_table, fields, ledger):
        native = self.images[1]
        proof = base.read(FACTORY_REPORT)
        native_getter = 0x4CC3E4
        getter, = [item for item in proof["functions"] if item["va"] == native_getter]
        accepted = {item["va"]: item for item in ledger["functions"]}
        assert proof["pins"]["binary_sha256"] == base.sha(native.__data__)
        assert accepted[native_getter]["ranges"] == [[native_getter, native_getter + 40]]
        raw = base.image_bytes(native, native_getter, 40)
        assert base.sha(raw) == getter["native_sha256"]
        assert raw[12:17] == bytes.fromhex("8bcbb201a1") and raw[21] == 0xE8
        op = {f.offset: f for f in base.address_fields(base.decode(raw, native_getter), native_getter, native)}
        assert op[17].kind == "image_memory" and op[22].kind == "relative_branch"
        assert op[17].target == engine_table - 76 and op[22].target == row["va"]
        relocations = self.relocs[1]
        assert relocations.get(native_getter + 17) == relocations.get(engine_table - 76) == 3
        assert base.old.prior.ptr(native, engine_table - 76) == engine_table

        original_parent = 0x4C4624
        parent, = self.named["xcollection.txcollection.create"]
        assert [(f[23].kind, f[23].target) for f in fields] == [
            ("relative_branch", parent), ("relative_branch", original_parent)
        ]
        assert accepted[original_parent]["ranges"] == [[original_parent, original_parent + 75]]
        assert accepted[original_parent]["proof_sources"] == ["recovered/project.json:set0"]
        self.storage[parent, original_parent] = dict(
            kind="accepted_native_collection_constructor", symbol="XCollection.TXCollection.Create",
            proof_sources=accepted[original_parent]["proof_sources"],
            abi=["EAX Self", "DL inherited constructor flag", "ECX AOwner"],
        )
        return dict(kind="accepted_typed_glscene_collection_factory", getter=native_getter,
                    factory_report=FACTORY_REPORT.relative_to(ROOT).as_posix(),
                    factory_sha256=getter["native_sha256"], vmt=engine_table, caller_operand=22)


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

    boundaries = LifecycleBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY

    layer = dict(seed, module=f"{MODULE}-{carrier[0]}", origin="recovered_pascal", functions=[])
    proofs = []
    for row in rows:
        address, = named[row["symbol"].lower()]
        unit = row["symbol"].partition(".")[0]
        bounds = base.code_symbols(text, compiled, unit, allow_methods=True)
        lines = base.old.scene.line_table(text, compiled, unit)
        owned = dict(row, symbol=spelling[address, row["symbol"].lower()])
        boundaries.prove_scoped_owner(owned, address, ledger)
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
    input_files = [Path(__file__), cases, FACTORY_REPORT, base.GLYPH_RTTI, Path(base.old.ctor.__file__)]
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
        assert report.read_bytes() == base.encoded(doc)
        assert base.read(pins_file) == input_pins
        assert current_layers == layers


if __name__ == "__main__":
    main()
