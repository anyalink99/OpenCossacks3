"""Prove GLScene particle lifetime routines through the typed owner and collection ABI."""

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

spec = importlib.util.spec_from_file_location("_glscene_ownership_verifier", REFERENCE)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)


GET_ITEMS = 0x88C214
MAX_LIFETIME = 0x88C240
PARTICLE_UNIT = "GLParticleFX"


class ParticleBoundaries(base.Boundaries):
    def collection_abi(self, index):
        compiled, native = self.images
        bounds = base.code_symbols(self.map_text, compiled, "Classes", allow_methods=True)
        list_get, = self.named["classes.tlist.get"]
        native_list_get, = self.native["classes.tlist.get"]
        for method, size, dependencies in (
            ("getcount", 7, {}),
            ("getitem", 19, {list_get: native_list_get}),
        ):
            symbol = f"Classes.TCollection.{method}"
            left, = self.named[symbol.lower()]
            right, = self.native[symbol.lower()]
            assert index["ranges"][str(right)]["chunks"] == [{"start": right, "end": right + size}]
            code, graph = base.old.prior.managed.bounded(
                compiled, left, bounds[left]["upper_bound"], self.finally_at
            )
            raw, native_graph = base.old.prior.managed.bounded(native, right, right + size, base.FINALLY)
            assert len(code) == len(raw) == size
            patches = base.prove_body(code, left, compiled, raw, right, native, dependencies)
            link = dict(
                schema=1, native_va=right, compiled_va=left, size=size,
                compiled_sha256=base.sha(code), native_sha256=base.sha(raw),
                instruction_sizes=[op.size for op in base.decode(code, left)], patches=patches,
                compiled_finally_handlers=[],
            )
            assert base.replay_link(code, left, compiled, right, link) == raw
            self.storage[left, right] = dict(
                kind="complete_stock_delphi_collection_abi", symbol=symbol,
                graph=graph, native_graph=native_graph, link=link,
            )

    def particle_owner(self, rows, index):
        compiled, native = self.images
        self.collection_abi(index)
        collection_tables = []
        collection_parents = []
        for pe, relocations, expected in zip(self.images, self.relocs, ("tcollection", "townedcollection")):
            table, = base.old.prior.base.meta.vmts(pe, "TPFXLifeColors")
            assert relocations.get(table - 76) == 3 and base.old.prior.ptr(pe, table - 76) == table
            assert base.parent_identity(pe, table, relocations) == expected
            collection_parents.append(expected)
            if expected == "townedcollection":
                parent_cell = base.old.prior.ptr(pe, table - 36)
                parent_table = base.old.prior.ptr(pe, parent_cell)
                assert base.parent_identity(pe, parent_table, relocations) == "tcollection"
            collection_tables.append(table)

        owners = ("TGLLifeColoredPFXManager", "TOSWLifeColoredPFXManager")
        owner_tables = []
        for pe, owner in zip(self.images, owners):
            table, = base.old.prior.base.meta.vmts(pe, owner)
            owner_tables.append(table)
        age_symbol = f"{PARTICLE_UNIT}.TGLLifeColoredPFXManager.MaxParticleAge"
        age, = self.named[age_symbol.lower()]
        native_age = 0x88C714
        assert index["ranges"][str(native_age)]["chunks"] == [{"start": native_age, "end": native_age + 25}]
        assert self.native["oswparticlefx.toswlifecoloredpfxmanager.sub_0088c714"] == {native_age}
        bounds = base.code_symbols(self.map_text, compiled, PARTICLE_UNIT, allow_methods=True)
        source_lines = base.old.scene.line_table(self.map_text, compiled, PARTICLE_UNIT)
        constructor, = self.named[f"{PARTICLE_UNIT}.TGLLifeColoredPFXManager.Create".lower()]
        allocator, = self.named[f"{PARTICLE_UNIT}.TPFXLifeColors.Create".lower()]
        native_constructor = 0x88C508
        assert self.native["oswparticlefx.toswlifecoloredpfxmanager.create"] == {native_constructor}
        horizons = (bounds[age]["upper_bound"], native_age + 25)
        life, = self.named[f"{PARTICLE_UNIT}.TPFXLifeColors.MaxLifeTime".lower()]
        age_witnesses = []
        for pe, table, labels, row_id, a, upper, length, store, create, allocate, col, bound, relocs in zip(
            self.images, owner_tables, owners, (96, 100), (age, native_age), horizons,
            (22, 25), (96, 136), (constructor, native_constructor), (allocator, 0x88C1D8),
            collection_tables, (self.finally_at, base.FINALLY), self.relocs,
        ):
            assert base.old.scene.class_identity(pe, table)["name"] == labels
            assert base.dispatch_target(pe, table, row_id, "vmt", relocs) == a
            code, graph = base.old.prior.managed.bounded(pe, a, upper, bound)
            assert len(code) == length
            field = 3 if store < 128 else 6
            expected = bytes((0x8B, 0x43, store)) if field == 3 else bytes((0x8B, 0x83)) + store.to_bytes(4, "little")
            assert code[4:4 + field] == expected
            call, = base.address_fields(base.decode(code, a), a, pe)
            assert call.relative and call.offset == 5 + field
            assert call.target == (life if pe is compiled else MAX_LIFETIME)
            constructor_segment = base.image_bytes(pe, create + 31, 14 + field)
            assert constructor_segment[:5] == bytes.fromhex("8bcbb201a1") and constructor_segment[9] == 0xE8
            assert constructor_segment[14:] == bytes((0x89,)) + expected[1:]
            cell = base.old.prior.ptr(pe, create + 36)
            assert relocs.get(create + 36) == relocs.get(cell) == 3
            assert col == cell + 76 and base.old.prior.ptr(pe, cell) == col
            assert create + 45 + int.from_bytes(constructor_segment[10:14], "little", signed=True) == allocate
            age_witnesses.append(dict(
                va=a, vmt=table, slot=row_id, graph=graph, code=code.hex(),
                collection_field=store, constructor=create, collection_vmt=col, allocator=allocate,
            ))
        assert bytes.fromhex(age_witnesses[0]["code"])[:4] == bytes.fromhex(age_witnesses[1]["code"])[:4]
        assert bytes.fromhex(age_witnesses[0]["code"])[12:] == bytes.fromhex(age_witnesses[1]["code"])[15:]
        age_source = base.source_ownership(
            rows[0]["source"], age_symbol, [line for pc, line in source_lines if age <= pc < age + 22]
        )

        parser = base.load("_particle_lifetime_rtti", base.GLYPH_RTTI)
        item_properties = []
        for pe in self.images:
            item_class, = base.old.prior.base.meta.vmts(pe, "TPFXLifeColor")
            prop = parser.properties(pe, item_class)["LifeTime"]
            assert prop["get"] == 0xFF000014 and prop["type"] == "Single"
            item_properties.append(prop)
        self.scope = dict(
            kind="typed_GLScene_particle_lifetime_owner", lifetime_manager=age_witnesses,
            manager_source=age_source, life_time_rtti=item_properties, collection_parents=collection_parents,
        )
        items, = self.named[f"{PARTICLE_UNIT}.TPFXLifeColors.GetItems".lower()]
        for pe, at, accessor in ((compiled, life, items), (native, MAX_LIFETIME, GET_ITEMS)):
            data = base.image_bytes(pe, at, 65)
            fields = {f.offset: f for f in base.address_fields(base.decode(data, at), at, pe)}
            assert fields[30].kind == "relative_branch" and fields[30].target == accessor
            assert data[34:37] == bytes.fromhex("d94014")
        self.owners_by_va = {MAX_LIFETIME: life, GET_ITEMS: items}

    def owner_pair(self, row, at):
        if getattr(self, "owners_by_va", {}).get(row["va"]) == at:
            return dict(self.scope, native_entry=row["va"], compiled_entry=at)
        return super().owner_pair(row, at)

    def retain_get_items(self, proof):
        if proof["va"] == GET_ITEMS:
            self.storage[proof["compiled_va"], GET_ITEMS] = dict(
                kind="complete_proved_GLScene_collection_accessor", symbol=proof["symbol"],
                native_sha256=proof["native_sha256"], size=proof["size"], native_owner=proof["native_owner"],
            )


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

    boundaries = ParticleBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY

    boundaries.particle_owner(rows, index)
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
        boundaries.retain_get_items(proof)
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
    input_files = [Path(__file__), cases, base.GLYPH_RTTI]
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
