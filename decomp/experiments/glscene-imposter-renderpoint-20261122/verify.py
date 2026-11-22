"""Prove the GLScene imposter RenderPoint setter and private callback."""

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


SETTER = 0x55E1A8
CALLBACK = 0x55E1F8
REMOVE = 0x890844
FREE = 0x42E490
ADD_CALLBACK = 0x4CEF34
REMOVE_CALLBACK = 0x4CEFB0
ARRAYS_PROOF = "experiments/library-glscene-renderpoint-arrays-20261121/proof.json"
FREE_PROOF = "experiments/action-family-20261118/proof.json"


class ImposterBoundaries(base.Boundaries):
    def retained_renderpoint(self, ledger, native_class):
        compiled, native = self.images
        frozen = base.read(base.D / ARRAYS_PROOF)
        assert frozen["pins"]["binary_sha256"] == base.sha(native.__data__)
        for symbol, native_at, stock_size, stack in (
            ("registercallback", ADD_CALLBACK, 121, 16),
            ("unregistercallback", REMOVE_CALLBACK, 251, 8),
        ):
            compiled_at, = self.named[f"glscene.tglrenderpoint.{symbol}"]
            witness, = [f for f in frozen["functions"] if f["va"] == native_at]
            accepted, = [f for f in ledger["functions"] if f["va"] == native_at]
            assert f"decomp/{ARRAYS_PROOF}" in accepted["proof_sources"]
            assert accepted["ranges"] == [[native_at, native_at + witness["size"]]]
            assert witness["status"] == "full_pascal_exact"
            assert witness["symbol"].lower() == f"renderpointcallbacks.trenderpointview.{symbol}"
            assert witness["native_owner"]["point_vmt"] == native_class
            raw = base.image_bytes(native, native_at, witness["size"])
            assert base.sha(raw) == witness["native_sha256"]
            limits = base.code_symbols(self.map_text, compiled, "GLScene", allow_methods=True)
            body, cfg = base.old.prior.managed.bounded(compiled, compiled_at, limits[compiled_at]["upper_bound"], self.finally_at)
            assert len(body) == stock_size
            stack_loads = []
            for data, at in ((body, compiled_at), (raw, native_at)):
                decoded = base.decode(data, at)
                returns = [op.op_str for op in decoded if op.mnemonic == "ret"]
                assert returns == [hex(stack) if stack > 9 else str(stack)]
                loads = [op.op_str.split(", ", 1)[1] for op in decoded if op.mnemonic == "mov"
                         and ", dword ptr [ebp + " in op.op_str]
                expected = ["dword ptr [ebp + 8]", "dword ptr [ebp + 0xc]"]
                if stack == 16:
                    expected = ["dword ptr [ebp + 0x10]", "dword ptr [ebp + 0x14]"] + expected
                assert loads == expected
                stack_loads.append(loads)
            self.storage[compiled_at, native_at] = dict(
                kind="admitted_RenderPoint_callback_abi", source=witness["source"], native_owner=witness["native_owner"],
                donor=ARRAYS_PROOF, compiled_cfg=cfg, native_sha256=witness["native_sha256"],
                method_pointer_loads=stack_loads, stack_pop=stack,
            )

    def retained_remove(self, render_vmt, operation_slot):
        compiled, native = self.images
        native_relocs = self.relocs[1]
        notification = base.dispatch_target(native, render_vmt, operation_slot, "vmt", native_relocs)
        handle, handle_cfg = base.old.prior.managed.bounded(native, REMOVE, REMOVE + 10, base.FINALLY)
        assert handle == bytes.fromhex("53b1018b18ff53105bc3")
        dispatch, dispatch_cfg = base.old.prior.managed.bounded(native, notification, notification + 15, base.FINALLY)
        assert dispatch[:9] == bytes.fromhex("80f901750985d27405") and dispatch[9] == 0xE8 and dispatch[-1:] == b"\xc3"
        target = notification + 14 + int.from_bytes(dispatch[10:14], "little", signed=True)
        assert self.native["classes.tcomponent.removefreenotification"] == {target}

        method, = self.named["classes.tcomponent.removefreenotification"]
        stock, stock_cfg = base.old.prior.managed.bounded(compiled, method, method + 27, self.finally_at)
        routine, routine_cfg = base.old.prior.managed.bounded(native, target, target + 27, base.FINALLY)
        assert stock == routine and len(stock) == 27
        dependency, = {op.target for op in base.address_fields(base.decode(stock, method), method, compiled)}
        removed, = {op.target for op in base.address_fields(base.decode(routine, target), target, native)}
        assert self.named["classes.tcomponent.removenotification"] == {dependency}
        assert self.native["classes.tcomponent.removenotification"] == {removed}
        stock_remove, stock_remove_cfg = base.old.prior.managed.bounded(
            compiled, dependency, dependency + 36, self.finally_at
        )
        native_remove, native_remove_cfg = base.old.prior.managed.bounded(native, removed, removed + 36, base.FINALLY)
        stock_fields = base.address_fields(base.decode(stock_remove, dependency), dependency, compiled)
        native_fields = base.address_fields(base.decode(native_remove, removed), removed, native)
        external = [(l, r) for l, r in zip(stock_fields, native_fields) if not dependency <= l.target < dependency + len(stock_remove)]
        bindings = {}
        for (left, right), symbol in zip(external, ("classes.tlist.remove", "system.tobject.free"), strict=True):
            assert self.named[symbol] == {left.target} and right.target in self.native[symbol]
            bindings[left.target] = right.target
        removal_patches = base.prove_body(stock_remove, dependency, compiled, native_remove, removed, native, bindings)
        self.storage[method, REMOVE] = dict(
            kind="typed_native_notification_bridge_to_RemoveFreeNotification", wrapper=handle.hex(),
            wrapper_cfg=handle_cfg, dispatcher=notification, dispatcher_cfg=dispatch_cfg,
            target=target, target_cfg=routine_cfg, stock_cfg=stock_cfg, stock_remove_cfg=stock_remove_cfg,
            native_remove_cfg=native_remove_cfg, removal_patches=removal_patches,
        )

    def witness(self, ledger, rows):
        compiled, native = self.images
        setter, callback = rows
        c_setter, = self.named[setter["symbol"]]
        c_callback, = self.named[callback["symbol"]]
        parser = base.load("_imposter_renderpoint_rtti", base.GLYPH_RTTI)
        owners = []
        for pe, relocs, owner_name, point_name, root, private in zip(
            self.images, self.relocs, ("TGLImposterBuilder", "TOSWImposterBuilder"),
            ("TGLRenderPoint", "TOSWRenderPoint"), (c_setter, SETTER), (c_callback, CALLBACK),
        ):
            builder, = base.old.prior.base.meta.vmts(pe, owner_name)
            render_point, = base.old.prior.base.meta.vmts(pe, point_name)
            assert base.parent_identity(pe, builder, relocs) == "tglupdateablecomponent"
            assert base.parent_identity(pe, render_point, relocs) == "tglimmaterialsceneobject"
            prop = parser.properties(pe, builder)["RenderPoint"]
            cell = prop["address"] + 8
            assert prop["get"] == 0xFF00003C and (prop["kind"], prop["type"]) == (7, point_name)
            assert relocs.get(cell) == 3 and base.old.prior.ptr(pe, cell) == root
            root_code = base.image_bytes(pe, root, setter["size"])
            assert relocs.get(root + 64) == 3 and base.old.prior.ptr(pe, root + 64) == private
            assert root_code[24:30] == root_code[55:61] == bytes.fromhex("538b038b403c")
            prepare = base.dispatch_target(pe, builder, 60, "vmt", relocs)
            if pe is compiled:
                assert self.named["glimposter.tglimposterbuilder.prepareimposters"] == {prepare}
            else:
                assert self.native["toswimposterbuilder.vmt[60]"] == {prepare}
            owners.append(dict(builder_vmt=builder, point_vmt=render_point, property=prop,
                               setter=root, callback=private, callback_relocation=root + 64,
                               prepare_slot=60, prepare=prepare))

        self.retained_renderpoint(ledger, owners[1]["point_vmt"])
        self.retained_remove(owners[1]["point_vmt"], 16)
        free_at, = self.named["classes.tcomponent.freenotification"]
        self.retarget_donors([FREE_PROOF], {(free_at, FREE)}, ledger)
        self.storage[c_callback, CALLBACK] = dict(
            kind="typed_private_RenderPointFreed_callback", owners=owners,
        )
        self.scope = {
            SETTER: dict(kind="typed_published_RenderPoint_setter", owners=owners),
            CALLBACK: dict(kind="typed_private_RenderPointFreed_callback", owners=owners),
        }
        self.compiled_entries = {SETTER: c_setter, CALLBACK: c_callback}

    def owner_pair(self, row, at):
        if row["va"] in self.scope and self.compiled_entries[row["va"]] == at:
            return self.scope[row["va"]]
        return super().owner_pair(row, at)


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

    boundaries = ImposterBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY

    boundaries.witness(ledger, rows)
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
    input_files = [Path(__file__), cases, base.GLYPH_RTTI, base.D / ARRAYS_PROOF, base.D / FREE_PROOF]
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
