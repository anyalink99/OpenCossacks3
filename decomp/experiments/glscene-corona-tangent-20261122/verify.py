"""Prove the GLScene corona tangent table with the native bounds and managed-array layout."""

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
VIEW = "pascal-glscene-corona-tangent-20261122/CoronaTangent.pas"
PROBE = "pascal-glscene-corona-tangent-20261122/CoronaProbe.dpr"
COLLECTION_PROOF = "experiments/fast-behaviours-156/proof.json"
PREPARE = 0x55E79C
NATIVE_CALLER = 0x55F4E4
NATIVE_LOOKUP = 0x55E8FC
NATIVE_TAN = 0x4A6914
GET_ITEMS = 0x55E6AC


def standalone(seed):
    entry = Path(PROBE)
    kept = [source for source in seed["sources"] if not source["path"].lower().endswith(".dpr")]
    extra = [dict(path=path, sha256=base.sha((base.P / path).read_bytes())) for path in (VIEW, PROBE)]
    sources = sorted([*kept, *extra], key=lambda item: item["path"])
    search = sorted({Path(source["path"]).parent.as_posix() for source in sources})
    return dict(seed, sources=sources, source_directory=entry.parent.as_posix(), entry_point=entry.name,
                output_image=entry.with_suffix(".dll").name, unit_directories=search)


def original_body(path, owner):
    code = (base.P / path).read_text(encoding="latin1")
    cut, = re.findall(rf"(?ims)^procedure\s+{owner}\.PrepareCoronaTangentLookup;\s*(.*?)^end;", code)
    body = re.split(r"(?im)^begin\b", cut, maxsplit=1)[1]
    return re.sub(r"\s+", "", body).casefold()


class CoronaBoundaries(sizing.ImposterSizeBoundaries):
    def managed_array(self, pe, relocs, vmt, cell):
        read = base.old.prior.ptr
        assert relocs.get(vmt - 64) == 3
        init = read(pe, vmt - 64)
        assert base.image_bytes(pe, init, 10) == bytes.fromhex("0e000000000001000000")
        assert relocs.get(init + 10) == relocs.get(cell) == 3
        assert read(pe, init + 10) == cell and read(pe, init + 14) == 28
        type_info = read(pe, cell)
        tag, length = base.image_bytes(pe, type_info, 2)
        assert tag == 17
        type_data = type_info + 2 + length
        assert base.image_bytes(pe, type_data, 8) == bytes.fromhex("0c00000000000000")
        if pe is self.images[0]:
            suffix = bytes.fromhex("ffffffff00000000") + b"\x0dCoronaTangent"
        else:
            suffix = bytes.fromhex("ffffffff00000000") + b"\x0bOSWImposter"
        assert base.image_bytes(pe, type_data + 8, len(suffix)) == suffix
        return dict(vmt=vmt, table=init, type_cell=cell, type_info=type_info, instance_offset=28,
                    entry_size=12, managed_element_references=0)

    def dependencies(self, ledger, index):
        self.collection_abi(index)
        assert ledger[GET_ITEMS]["ranges"] == [[GET_ITEMS, GET_ITEMS + 18]]
        assert f"decomp/{COLLECTION_PROOF}" in ledger[GET_ITEMS]["proof_sources"]
        item, = self.named["classes.tcollection.getitem"]
        native_item, = self.native["classes.tcollection.getitem"]
        self.retained_leaf("GLImposter.TGLStaticImposterBuilderCoronas.GetItems", GET_ITEMS, 18, {item: native_item})

        compiled, native = self.images
        tangent, = self.named["vectorgeometry.tan"]
        assert self.native["_unit87.sub_004a6914"] == {NATIVE_TAN}
        original = bytes.fromhex("558becdb6d08d9f2ddd85dc20c00")
        cfgs = []
        for pe, at in ((compiled, tangent), (native, NATIVE_TAN)):
            code = base.image_bytes(pe, at, 14)
            assert code == original
            instructions = base.decode(code, at)
            closed_cfg(instructions, at, base.address_fields(instructions, at, pe))
            cfgs.append([[op.address, op.mnemonic, op.op_str] for op in instructions])
        self.storage[tangent, NATIVE_TAN] = dict(kind="complete_stock_x87_Extended_Tan", cfgs=cfgs,
                                               body_sha256=base.sha(original))

    def witness(self, row, ledger, index):
        accepted = {f["va"]: f for f in ledger["functions"]}
        self.dependencies(accepted, index)
        parser = base.load("_corona_tangent_field_rtti", base.GLYPH_RTTI)
        compiled, native = self.images
        at, = self.named[row["symbol"]]
        stock_entry, = self.named["glimposter.tglstaticimposterbuildercoronas.preparecoronatangentlookup"]
        stock_caller, = self.named["glimposter.tglstaticimposterbuilder.computestaticparams"]
        assert index["ranges"][str(NATIVE_CALLER)]["chunks"] == [{"start": NATIVE_CALLER, "end": NATIVE_CALLER + 193}]
        assert accepted[NATIVE_LOOKUP]["ranges"] == [[NATIVE_LOOKUP, NATIVE_LOOKUP + 142]]
        lookup = base.image_bytes(native, NATIVE_LOOKUP, 142)
        assert bytes.fromhex("8b431cd85804") in lookup
        assert bytes.fromhex("8b431c8b4008") in lookup

        vmt = base.old.prior.base.meta.vmts
        types, cells = [], []
        scale_cells, scale_values = [], []
        compiled_scale, = [
            entry["address"] for entry in base.map_entries(self.text, compiled)
            if entry["symbol"].casefold() == "vectorgeometry.cpidiv180"
        ]
        dispatches = []
        for pe, reloc, collection, owner, item, field, entry, call, old_entry in zip(
            self.images, self.relocs, ("TCoronaLookupView", "TOSWStaticImposterBuilderCoronas"),
            ("TGLStaticImposterBuilder", "TOSWStaticImposterBuilder"),
            ("TGLStaticImposterBuilderCorona", "TOSWStaticImposterBuilderCorona"),
            (96, 120), (at, PREPARE), (stock_caller, NATIVE_CALLER), (stock_entry, PREPARE),
        ):
            table, = vmt(pe, collection)
            assert base.parent_identity(pe, table, reloc) == "townedcollection"
            assert base.old.scene.class_identity(pe, table)["instance_size"] == 32
            builder, = vmt(pe, owner)
            role = parser.properties(pe, builder)["Coronas"]
            assert role["get"] == 0xFF000000 + field
            caller_code = base.image_bytes(pe, call, 16)
            assert caller_code[:11] == bytes.fromhex("535657518bf28bd88b43") + bytes((field,))
            assert caller_code[11] == 0xE8
            assert call + 16 + int.from_bytes(caller_code[12:], "little", signed=True) == old_entry

            corona, = vmt(pe, item)
            prop = parser.properties(pe, corona)["Elevation"]
            assert (prop["get"], prop["type"]) == (0xFF000010, "Single")

            code = base.image_bytes(pe, entry, 346)
            fix = {f.offset: f for f in base.address_fields(base.decode(code, entry), entry, pe)}
            ident = fix[27]
            assert ident.kind == "image_memory" and not ident.relative and ident.read_width == 4
            types.append(self.managed_array(pe, reloc, table, ident.target))
            cells.append(ident.target)

            scale = fix[268]
            assert scale.kind == "image_memory" and not scale.relative and scale.read_width == 4
            assert reloc.get(scale.target) == 3
            value = base.old.prior.ptr(pe, scale.target)
            assert value == (compiled_scale if pe is compiled else 0x8F4BE0)
            assert base.image_bytes(pe, value, 4) == bytes.fromhex("35fa8e3c")
            assert code[272:274] == bytes.fromhex("d808")
            scale_cells.append(scale.target)
            scale_values.append(value)
            dispatches.append(dict(builder=builder, arm=role, stock_target=old_entry, call=call + 11,
                                   elevation=prop, corona=corona))
            assert code.count(bytes.fromhex("c74482f8caf24971")) == 1
        self.storage[tuple(cells)] = dict(kind="typed_Delphi_array_of_12_byte_corona_lookup_records", sides=types)

        self.storage[tuple(scale_cells)] = dict(kind="retained_Delphi_Single_degrees_to_radians",
                                                value_addresses=scale_values, ieee754_le="35fa8e3c")

        original = original_body(STOCK, "TGLStaticImposterBuilderCoronas")
        adapted = original_body(VIEW, "TCoronaLookupView").replace("tglstaticimposterbuildercoronas(self).", "")
        assert adapted.count(".maxtan:=1e30;") == 1
        assert adapted.replace(".maxtan:=1e30;", ".mintan:=1e30;") == original
        self.entry = at
        self.scope = dict(kind="typed_native_corona_tangent_lookup_owner", dispatches=dispatches,
                          managed_array=types, retained_lookup=NATIVE_LOOKUP,
                          interval_high_field=4, interval_low_field=0, corona_pointer_field=8)

    def owner_pair(self, row, at):
        assert row["va"] == PREPARE and self.entry == at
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

    boundaries = CoronaBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.text = text
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY

    row, = rows
    boundaries.witness(row, ledger, index)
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
    input_files = [Path(__file__), cases, base.GLYPH_RTTI, base.P / STOCK, base.P / VIEW, base.P / PROBE, SIZE_VERIFIER, sizing.PARTICLE_VERIFIER, base.D / COLLECTION_PROOF]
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
