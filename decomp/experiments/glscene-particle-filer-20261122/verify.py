"""Prove the stock GLScene list filer override and its preserved native callback ABI."""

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


ENTRY = 0x888EA0
CALLBACK = 0x888EE4
BASE_READ = 0x89D86C
BASE_RAISE = 0x89D870
LIST_READ = 0x89E390
RAISE_PROOF = "experiments/save-replay-15/proof.json"


class ParticleFilerBoundaries(base.Boundaries):
    def retained_raise(self, at, ledger):
        compiled, native = self.images
        admitted, = [f for f in ledger["functions"] if f["va"] == BASE_RAISE]
        assert f"decomp/{RAISE_PROOF}" in admitted["proof_sources"]
        frozen = base.read(base.D / RAISE_PROOF)
        assert frozen["pins"]["binary_sha256"] == base.sha(native.__data__)
        donor, = [f for f in frozen["functions"] if f["va"] == BASE_RAISE]
        size = donor["size"]
        assert donor["status"] == "full_pascal_exact" and admitted["ranges"] == [[BASE_RAISE, BASE_RAISE + size]]
        limits = base.code_symbols(self.map_text, compiled, "PersistentClasses", allow_methods=True)
        code, cfg = base.old.prior.managed.bounded(compiled, at, limits[at]["upper_bound"], self.finally_at)
        raw, native_cfg = base.old.prior.managed.bounded(native, BASE_RAISE, BASE_RAISE + size, base.FINALLY)
        assert len(code) == len(raw) == size and base.sha(raw) == donor["native_sha256"]
        left, right = (
            {f.offset: f.target for f in base.address_fields(base.decode(data, origin), origin, pe)}
            for data, origin, pe in ((code, at, compiled), (raw, BASE_RAISE, native))
        )
        assert right == {p["offset"]: p["native_target"] for p in donor["patches"]}
        symbols = {
            58: "system.tobject.classname", 72: "system.@lstrfromstring", 91: "system.loadresstring",
            110: "sysutils.inttostr", 129: "system.@lstrcatn", 144: "sysutils.exception.create",
            149: "system.@raiseexcept", 178: "system.@lstrarrayclr", 191: "system.@lstrarrayclr",
            197: "system.@handlefinally",
        }
        for offset, symbol in symbols.items():
            assert left[offset] in self.named[symbol]
            native_symbol = "system.loadstr" if offset == 91 else symbol
            assert right[offset] in self.native[native_symbol]
        texts = []
        exception_vmts = []
        for pe, relocs, fields in zip(self.images, self.relocs, (left, right)):
            _, messages = base.resource_string_identity(pe, fields[86])
            assert {kind: string.strip() for kind, string in messages.items()} == {0: ": unknown archive version"}
            texts.append(messages[0])
            exception, = base.old.prior.base.meta.vmts(pe, "EFilerException")
            assert relocs.get(fields[139]) == 3 and base.old.prior.ptr(pe, fields[139]) == exception
            parent, = base.old.prior.base.meta.vmts(pe, "Exception")
            pointer = base.old.prior.ptr(pe, exception - 36)
            assert relocs.get(exception - 36) == relocs.get(pointer) == 3
            assert base.old.prior.ptr(pe, pointer) == parent
            exception_vmts.append(exception)

        bindings = {left[i]: right[i] for i in (*symbols, 86, 139)}
        patches = base.prove_body(code, at, compiled, raw, BASE_RAISE, native, bindings,
                                  finally_handlers=(base.FINALLY,))
        link = dict(schema=1, native_va=BASE_RAISE, compiled_va=at, size=size,
                    compiled_sha256=base.sha(code), native_sha256=base.sha(raw), patches=patches,
                    instruction_sizes=[i.size for i in base.decode(code, at)],
                    compiled_finally_handlers=[self.finally_at])
        assert base.replay_link(code, at, compiled, BASE_RAISE, link) == raw
        self.storage[at, BASE_RAISE] = dict(kind="retained_native_archive_version_exception", donor=RAISE_PROOF,
                                            message_texts=texts, exception_vmts=exception_vmts,
                                            link=link, cfg=cfg, native_cfg=native_cfg)

    def witness(self, ledger, row):
        compiled, native = self.images
        prefix = "persistentclasses.tpersistentobject"
        source, = self.named[row["symbol"]]
        callback, = self.named["glparticlefx.tglparticlelist.afteritemcreated"]
        reader_base, = self.named[prefix + ".readfromfiler"]
        helper, = self.named[prefix + "list.readfromfilerwithevent"]
        wrapper, = self.named[prefix + "list.readfromfiler"]
        raise_at, = self.named[prefix + ".raisefilerexception"]
        self.retained_raise(raise_at, ledger)

        owners = []
        base_read = []
        event_abi = []
        callback_abi = []
        virtual_reads = []
        classes = (
            ("TGLParticleList", "TGLParticle", 38, 56, 50, 32, source, callback, reader_base, helper, wrapper,
             25),
            ("TOSWParticleList", "TOSWParticle", 36, 36, 36, 68, ENTRY, CALLBACK, BASE_READ, LIST_READ,
             0x89E544, 28),
        )
        for pe, relocs, params in zip(self.images, self.relocs, classes):
            (name, particle, slot, ancestor_slot, list_slot, after_slot, method, event, ancestor,
             read_event, list_wrapper, event_size) = params
            particle_list, = base.old.prior.base.meta.vmts(pe, name)
            persistent, = base.old.prior.base.meta.vmts(pe, "TPersistentObject")
            obj_list, = base.old.prior.base.meta.vmts(pe, "TPersistentObjectList")
            assert base.parent_identity(pe, particle_list, relocs) == "tpersistentobject"
            assert base.parent_identity(pe, obj_list, relocs) == "tpersistentobject"
            assert base.old.scene.class_identity(pe, particle_list)["instance_size"] == 20
            assert base.dispatch_target(pe, particle_list, slot, "vmt", relocs) == method
            assert base.dispatch_target(pe, persistent, ancestor_slot, "vmt", relocs) == ancestor
            assert base.image_bytes(pe, ancestor, 1) == b"\xc3"
            owners.append(dict(class_name=name, vmt=particle_list, slot=slot, address=method))
            base_read.append(dict(vmt=persistent, slot=ancestor_slot, address=ancestor, size=1))

            assert base.dispatch_target(pe, obj_list, list_slot, "vmt", relocs) == list_wrapper
            leaf, graph = base.old.prior.managed.bounded(pe, list_wrapper, list_wrapper + 13, base.FINALLY)
            assert leaf[:7] == bytes.fromhex("508b088b49") + bytes((after_slot, 0x51))
            assert leaf[7] == 0xE8 and leaf[-1:] == b"\xc3"
            assert list_wrapper + 12 + int.from_bytes(leaf[8:12], "little", signed=True) == read_event

            size = list_wrapper - read_event - (3 if pe is compiled else 1)
            raw = base.image_bytes(pe, read_event, size)
            instructions = base.decode(raw, read_event)
            calls = []
            for three in zip(instructions, instructions[1:], instructions[2:]):
                args = [(i.mnemonic, i.op_str) for i in three]
                argument = "dword ptr [ebp - 4]" if pe is compiled else "edi"
                if args == [
                    ("mov", f"edx, {argument}"), ("mov", "eax, dword ptr [ebp + 0xc]"),
                    ("call", "dword ptr [ebp + 8]"),
                ]:
                    calls.append(three[-1].address)
            assert len(calls) == 2
            assert [i.address for i in instructions if (i.mnemonic, i.op_str) == ("call", "dword ptr [ebp + 8]")] == calls
            assert [i.op_str for i in instructions if i.mnemonic == "ret"] == ["", "", "8"]
            event_abi.append(dict(
                wrapper=list_wrapper, wrapper_slot=list_slot, wrapper_graph=graph, receiver_vmt=obj_list,
                method=read_event, size=size, sha256=base.sha(raw), callback_call_sites=calls, stack_pop=8,
            ))

            event_code, cfg = base.old.prior.managed.bounded(pe, event, event + event_size, base.FINALLY)
            assert len(event_code) == event_size
            assert event_code[:8] == bytes.fromhex("53568bf28bd88bc6")
            assert event_code[-3:] == bytes.fromhex("5e5bc3")
            middle = "895810" if pe is compiled else "8b5308895010"
            assert event_code[19:-3] == bytes.fromhex(middle)
            fields = base.address_fields(base.decode(event_code, event), event, pe)
            metaclass, cast = fields
            particle_class, = base.old.prior.base.meta.vmts(pe, particle)
            assert metaclass.kind == "image_memory" and relocs.get(metaclass.target) == 3
            assert base.old.prior.ptr(pe, metaclass.target) == particle_class
            assert cast.kind == "relative_branch"
            if pe is compiled:
                assert self.named["system.@asclass"] == {cast.target}
            else:
                assert self.native["system.@asclass"] == {cast.target}
            callback_abi.append(dict(
                address=event, cfg=cfg, bytes=event_code.hex(), particle_vmt=particle_class,
                cast=cast.target, stock_callback=pe is compiled,
            ))

            virtual, = base.old.prior.base.meta.vmts(pe, "TVirtualReader")
            entries = []
            for concrete in ("TBinaryReader",):
                derived, = base.old.prior.base.meta.vmts(pe, concrete)
                assert base.parent_identity(pe, derived, relocs) == "tvirtualreader"
                implementation = base.dispatch_target(pe, derived, 12, "vmt", relocs)
                if pe is compiled:
                    assert self.named[f"persistentclasses.{concrete.lower()}.readinteger"] == {implementation}
                else:
                    assert implementation in self.native[f"{concrete.lower()}.vmt[3]"]
                entries.append(dict(owner=concrete, vmt=derived, address=implementation))
            virtual_reads.append(dict(vmt=virtual, slot=12, implementations=entries))

        self.storage[reader_base, BASE_READ] = dict(kind="paired_inherited_empty_ReadFromFiler_slots", slots=base_read)
        self.storage[helper, LIST_READ] = dict(kind="serialized_collection_method_event_abi", sides=event_abi)
        self.storage[callback, CALLBACK] = dict(kind="retained_native_particle_item_callback", sides=callback_abi)
        self.scope = dict(kind="particle_list_virtual_ReadFromFiler", owners=owners, read_integer=virtual_reads)

    def owner_pair(self, row, at):
        assert row["va"] == ENTRY and self.scope["owners"][0]["address"] == at
        return self.scope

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

    boundaries = ParticleFilerBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY

    row, = rows
    boundaries.witness(ledger, row)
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
    input_files = [Path(__file__), cases, base.D / RAISE_PROOF]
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
