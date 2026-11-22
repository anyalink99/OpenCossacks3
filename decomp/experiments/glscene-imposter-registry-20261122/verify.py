"""Prove stock GLScene imposter factories, registry removal and fill ratio."""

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

SIZE_VERIFIER = EXPERIMENTS / "glscene-imposter-size-20261122" / "verify.py"
sizing = base.load("_stock_imposter_registry_sizing", SIZE_VERIFIER)


from address_link import closed_cfg


STOCK = "pascal-glscene-behaviours-156/GLImposter.pas"
VIEW = "pascal-glscene-imposter-registry-20261122/ImposterFill.pas"
PROBE = "pascal-glscene-imposter-registry-20261122/RegistryProbe.dpr"
SIZING_PROOF = "experiments/glscene-imposter-size-20261122/proof.json"
BASE_FACTORY = 0x55DF54
STATIC_FACTORY = 0x55F288
REMOVE = 0x55E3B4
FILL = 0x55FF18
NATIVE_CTOR = 0x55C4E0
NATIVE_REMOVE = 0x89E038
INDEX_OF = 0x89DF38
DELETE = 0x89DE54


def standalone(seed):
    entry = Path(PROBE)
    kept = [source for source in seed["sources"] if not source["path"].lower().endswith(".dpr")]
    extra = [dict(path=path, sha256=base.sha((base.P / path).read_bytes())) for path in (VIEW, PROBE)]
    sources = sorted([*kept, *extra], key=lambda item: item["path"])
    search = sorted({Path(source["path"]).parent.as_posix() for source in sources})
    return dict(seed, sources=sources, source_directory=entry.parent.as_posix(), entry_point=entry.name,
                output_image=entry.with_suffix(".dll").name, unit_directories=search)


class RegistryBoundaries(sizing.ImposterSizeBoundaries):
    def registry_dependencies(self, ledger):
        compiled, native = self.images
        assert ledger[NATIVE_REMOVE]["ranges"] == [[NATIVE_REMOVE, NATIVE_REMOVE + 31]]
        assert ledger[DELETE]["ranges"] == [[DELETE, DELETE + 46]]
        names = "PersistentClasses.TPersistentObjectList."
        stock_index, = self.named[(names + "IndexOf").lower()]
        code = base.image_bytes(compiled, stock_index, 71)
        raw = base.image_bytes(native, INDEX_OF, 71)
        assert code == raw and code.count(bytes.fromhex("f2af")) == 1
        for pe, block, at in ((compiled, code, stock_index), (native, raw, INDEX_OF)):
            decoded = base.decode(block, at)
            fields = base.address_fields(decoded, at, pe)
            assert all(f.relative and at <= f.target < at + 71 for f in fields)
            closed_cfg(decoded, at, fields)

        move, = self.named["system.move"]
        native_move, = self.native["system.move"]
        delete = self.retained_leaf(names + "Delete", DELETE, 46, {move: native_move})
        remove = self.retained_leaf(names + "Remove", NATIVE_REMOVE, 31, {stock_index: INDEX_OF, delete: DELETE})
        self.storage[remove, NATIVE_REMOVE]["typed_registry"] = dict(index_of_sha256=base.sha(raw), flags="REPNE SCASD")

    def factories(self, rows, index):
        compiled, native = self.images
        c_ctor, = self.named["glimposter.timposter.create"]
        rels = self.relocs
        c_terms, n_terms = self.constructor()
        ctor_witnesses = []
        for pe, reloc, ctor, width, selector, helpers in zip(
            self.images, rels, (c_ctor, NATIVE_CTOR), (92, 183), (0, 4), (c_terms, n_terms),
        ):
            table, = base.old.prior.base.meta.vmts(pe, "TImposter")
            assert base.dispatch_target(pe, table, selector, "vmt", reloc) == ctor
            upper = ctor + width
            if pe is native:
                assert index["ranges"][str(ctor)]["chunks"][0]["start"] == ctor
            code, graph = base.scoped_body(pe, ctor, upper, dict(constructor=True, size=width,
                                            epilogue="8bc75f5e5bc3", frames=0),
                                            self.finally_at if pe is compiled else base.FINALLY, helpers)
            assert code[15:25] == bytes.fromhex("8bf18bda8bf833d28bc7")
            assert code[30:33] == bytes.fromhex("897708")
            ctor_witnesses.append(dict(entry=ctor, selector=selector, metaclass=table, cfg=graph, builder_field=8))
        self.storage[c_ctor, NATIVE_CTOR] = dict(kind="TImposter_typed_constructor_EAX_DL_ECX_ABI", sides=ctor_witnesses)

        evidence = {}
        for row, stock_name, native_name, result_name in zip(
            rows[:2], ("TGLImposterBuilder", "TGLStaticImposterBuilder"),
            ("TOSWImposterBuilder", "TOSWStaticImposterBuilder"), ("TImposter", "TStaticImposter"),
        ):
            at, = self.named[row["symbol"]]
            class_cells = []
            factories = []
            for pe, reloc, owner_name, factory, ctor, ctor_info in zip(
                self.images, rels, (stock_name, native_name), (at, row["va"]),
                (c_ctor, NATIVE_CTOR), ctor_witnesses,
            ):
                owner, = base.old.prior.base.meta.vmts(pe, owner_name)
                value, = base.old.prior.base.meta.vmts(pe, result_name)
                assert base.dispatch_target(pe, owner, 56, "vmt", reloc) == factory
                assert base.dispatch_target(pe, value, ctor_info["selector"], "vmt", reloc) == ctor
                called = base.image_bytes(pe, factory, 15)
                assert called[:5] == bytes.fromhex("8bc8b201a1")
                cell, branch = base.address_fields(base.decode(called, factory), factory, pe)
                assert branch.relative and branch.target == ctor
                assert not cell.relative and reloc.get(cell.target) == 3 and base.old.prior.ptr(pe, cell.target) == value
                class_cells.append(cell.target)
                factories.append(dict(owner_vmt=owner, owner_slot=56, result_vmt=value, result_class=result_name,
                                      instance_size=base.old.scene.class_identity(pe, value)["instance_size"]))
            self.storage[tuple(class_cells)] = dict(kind="retained_typed_result_metaclass", sides=factories)
            self.entries[row["va"]] = at
            evidence[row["va"]] = dict(kind="paired_native_and_stock_imposter_factory_slot", sides=factories)
        return evidence, ctor_witnesses

    def unregister(self, row, ctor_witnesses):
        at, = self.named[row["symbol"]]
        owners = []
        for pe, reloc, target, ctor in zip(self.images, self.relocs, (at, REMOVE), ctor_witnesses):
            table = ctor["metaclass"]
            destructor = base.dispatch_target(pe, table, -4, "vmt", reloc)
            body = base.image_bytes(pe, destructor, 25)
            assert body[7:20] == bytes.fromhex("8bda8bf08b460885c074078bd6")
            assert body[20] == 0xE8 and destructor + 25 + int.from_bytes(body[21:25], "little", signed=True) == target
            registration = base.image_bytes(pe, ctor["entry"] + 48, 5)
            assert registration == bytes.fromhex("8bd78b4638")
            owners.append(dict(imposter=table, destructor=destructor, registered_builder_offset=8, register_list_offset=56,
                               destructor_edge=destructor + 20))
        self.entries[REMOVE] = at
        return dict(kind="typed_TImposter_destructor_unregister_call", sides=owners)

    def fill_ratio(self, row, ledger, index):
        compiled, native = self.images
        self.collection_abi(index)
        item, = self.named["classes.tcollection.getitem"]
        count, = self.named["classes.tcollection.getcount"]
        item_native, = self.native["classes.tcollection.getitem"]
        count_native, = self.native["classes.tcollection.getcount"]
        stock = "GLImposter.TGLStaticImposterBuilderCoronas."
        retrieve = self.retained_leaf(stock + "GetItems", 0x55E6AC, 18, {item: item_native})
        self.retained_leaf(stock + "SampleCount", 0x55E730, 48, {retrieve: 0x55E6AC, count: count_native})

        from_receipt = base.read(base.D / SIZING_PROOF)
        compute, = [p for p in from_receipt["functions"] if p["va"] == sizing.COMPUTE]
        assert compute["status"] == "full_pascal_exact" and compute["size"] == 274
        assert f"decomp/{SIZING_PROOF}" in ledger[sizing.COMPUTE]["proof_sources"]
        assert ledger[sizing.COMPUTE]["ranges"] == [[sizing.COMPUTE, sizing.COMPUTE + 274]]
        assert base.sha(base.image_bytes(native, sizing.COMPUTE, 274)) == compute["native_sha256"]
        c_compute, = self.named["glimposter.tglstaticimposterbuilder.computeoptimaltexturesize"]
        prefix = bytes.fromhex("5356575583c4e08914248bd8")
        assert base.image_bytes(compiled, c_compute, len(prefix)) == prefix
        assert base.image_bytes(native, sizing.COMPUTE, len(prefix)) == prefix
        self.storage[c_compute, sizing.COMPUTE] = dict(
            kind="admitted_stock_TGLPoint_computation", proof=SIZING_PROOF, abi=compute["native_owner"],
        )
        caller = 0x6B60D4
        site = 0x6B6117
        assert any(r["start"] <= site < r["end"] for r in index["ranges"][str(caller)]["chunks"])
        before_and_after = base.image_bytes(native, site - 3, 11)
        assert before_and_after[:4] == bytes.fromhex("8b401ce8")
        assert site + 5 + int.from_bytes(before_and_after[4:8], "little", signed=True) == FILL
        assert before_and_after[8:] == bytes.fromhex("d95dfc")

        parser = base.load("_imposter_fill_rtti", base.GLYPH_RTTI)
        at, = self.named[row["symbol"]]
        views = []
        for pe, reloc, cls, arm, out in zip(
            self.images, self.relocs, ("TImposterFillView", "TOSWStaticImposterBuilder"),
            ("TGLStaticImposterBuilderCoronas", "TOSWStaticImposterBuilderCoronas"), (at, FILL),
        ):
            owner, = base.old.prior.base.meta.vmts(pe, cls)
            assert base.parent_identity(pe, owner, reloc) == "tglimposterbuilder"
            assert base.old.scene.class_identity(pe, owner)["instance_size"] == 164
            props = parser.properties(pe, owner)
            assert (props["Coronas"]["get"], props["Coronas"]["type"]) == (0xFF000078, arm)
            assert (props["SampleSize"]["get"], props["SampleSize"]["type"]) == (0xFF00007C, "Integer")
            assert base.image_bytes(pe, out, 10) == bytes.fromhex("5383c4ec8bd88d542404")
            views.append(dict(view=owner, entry=out, coronas=props["Coronas"], samples=props["SampleSize"]))
        original = sizing.stock_statements(STOCK, "TGLStaticImposterBuilder", "TextureFillRatio")
        adapted = sizing.stock_statements(VIEW, "TImposterFillView", "TextureFillRatio")
        assert adapted.replace("timpostersizingaccess(self).", "") == original
        self.entries[FILL] = at
        return dict(kind="typed_Imposter_texture_fill_ratio", sides=views, native_call=site, caller=caller,
                    caller_FP_return_width=4)

    def witness(self, rows, ledger, index):
        self.entries = {}
        accepted = {r["va"]: r for r in ledger["functions"]}
        self.registry_dependencies(accepted)
        self.scope, constructors = self.factories(rows, index)
        self.scope[REMOVE] = self.unregister(rows[2], constructors)
        self.scope[FILL] = self.fill_ratio(rows[3], accepted, index)

    def owner_pair(self, row, at):
        assert self.entries[row["va"]] == at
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

    boundaries = RegistryBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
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
    input_files = [Path(__file__), cases, base.GLYPH_RTTI, base.P / STOCK, base.P / VIEW, base.P / PROBE, SIZE_VERIFIER, sizing.PARTICLE_VERIFIER, base.D / SIZING_PROOF]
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
