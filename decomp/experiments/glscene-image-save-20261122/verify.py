"""Prove stock GLScene blank and float-data texture descriptor writers."""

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

from address_link import ansi_literal


STOCK = "pascal-glscene-scene/1000714-GLScene/GLTexture.pas"
VIEW = "pascal-glscene-image-save-20261122/TextureImageSave.pas"
PROBE = "pascal-glscene-image-save-20261122/ImageSaveProbe.dpr"
WRITER_PROOF = "experiments/save-replay-13/proof.json"
FORMAT_PROOF = "experiments/save-replay-15/proof.json"
CONSTRUCTOR_PROOF = "experiments/glscene-texture-image-subclasses-20261122/proof.json"
WRITER = 0x89A704
INTEGER_FORMAT = 0x40C758


def standalone(seed):
    entry = Path(PROBE)
    keep = [source for source in seed["sources"] if not source["path"].lower().endswith(".dpr")]
    extra = [dict(path=path, sha256=base.sha((base.P / path).read_bytes())) for path in (VIEW, PROBE)]
    sources = sorted([*keep, *extra], key=lambda item: item["path"])
    search = sorted({Path(source["path"]).parent.as_posix() for source in sources})
    return dict(seed, sources=sources, source_directory=entry.parent.as_posix(), entry_point=entry.name,
                output_image=entry.with_suffix(".dll").name, unit_directories=search)


def statements(path, owner, method):
    code = (base.P / path).read_text(encoding="latin1")
    raw, = re.findall(rf"(?ims)^procedure\s+{owner}\.{method}\b[^;]*;\s*(.*?)^end;", code)
    return re.sub(r"\s+", "", raw)


class ImageSaveBoundaries(base.Boundaries):
    def admitted(self, va, proof, ledger):
        _, native = self.images
        data = base.read(base.D / proof)
        assert data["pins"]["binary_sha256"] == base.sha(native.__data__)
        result, = [f for f in data["functions"] if f["va"] == va]
        assert result["status"] == "full_pascal_exact"
        assert f"decomp/{proof}" in ledger[va]["proof_sources"]
        assert ledger[va]["ranges"] == [[va, va + result["size"]]]
        assert base.sha(base.image_bytes(native, va, result["size"])) == result["native_sha256"]
        return result

    def output_dependencies(self, ledger):
        compiled, native = self.images
        writer = self.admitted(WRITER, WRITER_PROOF, ledger)
        assert writer["map_symbol"] == "C3OSWUtilities.WriteTextFile" and writer["size"] == 94
        stock_writer, = self.named["glutils.savestringtofile"]
        c = base.image_bytes(compiled, stock_writer, 17)
        n = base.image_bytes(native, WRITER, 18)
        assert c[:12] == bytes.fromhex("558bec5153568bf266baffff") and c[12] == 0xE8
        assert n[:13] == bytes.fromhex("558bec51538bda33c966baffff") and n[13] == 0xE8
        self.storage[stock_writer, WRITER] = dict(kind="retained_admitted_text_file_writer_EAX_EDX", donor=WRITER_PROOF,
                                                 native_sha256=writer["native_sha256"], stock_prologue=c.hex(),
                                                 native_prologue=n.hex())

        formatter = self.admitted(0x89D870, FORMAT_PROOF, ledger)
        targets = [p["native_target"] for p in formatter["patches"] if p["offset"] == 110]
        assert targets == [INTEGER_FORMAT] and INTEGER_FORMAT in self.native["sysutils.inttostr"]
        caller, = self.named["textureimagesave.ttextureimagesaveview.saveblanktofile"]
        prefix = base.image_bytes(compiled, caller, 49)
        assert prefix[44] == 0xE8
        stock = caller + 49 + int.from_bytes(prefix[45:49], "little", signed=True)
        assert stock in self.named["sysutils.inttostr"]
        block, cfg = base.old.prior.managed.bounded(compiled, stock, stock + 29, self.finally_at)
        raw, native_cfg = base.old.prior.managed.bounded(native, INTEGER_FORMAT, INTEGER_FORMAT + 29, base.FINALLY)
        actual = {}
        masked = []
        for pe, at, body in ((compiled, stock, block), (native, INTEGER_FORMAT, raw)):
            fields = base.address_fields(base.decode(body, at), at, pe)
            assert len(fields) == 2 and all(f.relative and f.width == 4 for f in fields)
            buffer = bytearray(body)
            for f in fields:
                buffer[f.offset:f.offset + f.width] = bytes(f.width)
            actual[str(at)] = [f.target for f in fields]
            masked.append(bytes(buffer))
        assert masked[0] == masked[1]
        self.storage[stock, INTEGER_FORMAT] = dict(
            kind="paired_signed_32_bit_IntToStr", caller=0x89D870, proof=FORMAT_PROOF,
            operand_targets=actual, cfg=cfg, native_cfg=native_cfg,
        )

    def witness(self, rows, ledger):
        compiled, native = self.images
        r_compiled, r_native = self.relocs
        accepted = {f["va"]: f for f in ledger["functions"]}
        self.output_dependencies(accepted)
        vmt = base.old.prior.base.meta.vmts
        view, = vmt(compiled, "TTextureImageSaveView")
        assert base.parent_identity(compiled, view, r_compiled) == "tglupdateableobject"
        abstract, = self.named["system.@abstracterror"]
        for slot in (20, 24, 28):
            assert base.dispatch_target(compiled, view, slot, "vmt", r_compiled) == abstract
        dynamic = base.load("_stock_image_save_dynamic_table", base.DISPATCH)

        self.entries = {}
        self.scope = {}
        for row in rows:
            label = row["image"]
            stock_class = f"TGL{label}Image"
            native_class = f"TOSW{label}Image"
            assert statements(STOCK, stock_class, "SaveToFile") == statements(VIEW, "TTextureImageSaveView", row["method"])
            at, = self.named[row["symbol"]]
            stock_save, = self.named[f"gltexture.{stock_class.lower()}.savetofile"]
            source_class, = vmt(compiled, stock_class)
            target_class, = vmt(native, native_class)
            assert base.parent_identity(compiled, source_class, r_compiled) == "tgltextureimage"
            assert base.parent_identity(native, target_class, r_native) == "tgltextureimage"
            assert base.old.scene.class_identity(native, target_class)["instance_size"] == 52
            stock_slot, = [slot for slot, item in dynamic.dmt(compiled, source_class, r_compiled).items()
                           if item["va"] == stock_save]
            assert base.dispatch_target(native, target_class, 32, "vmt", r_native) == row["va"]
            dimensions = {}
            for property_name, stock_slot_id, target_slot, field in (("height", 20, 24, 48), ("width", 24, 28, 44)):
                old, = self.named[f"gltexture.{stock_class.lower()}.get{property_name}"]
                real, = self.native[f"oswtexture.{native_class.lower()}.get{property_name}"]
                assert base.dispatch_target(compiled, source_class, stock_slot_id, "vmt", r_compiled) == old
                assert base.dispatch_target(native, target_class, target_slot, "vmt", r_native) == real
                assert base.image_bytes(native, real, 4) == bytes((0x8B, 0x40, field, 0xC3))
                dimensions[property_name] = dict(stock=old, compiled_slot=stock_slot_id, native=real,
                                                 native_slot=target_slot, field=field)
            constructor = row["constructor"]
            receipt = self.admitted(constructor, CONSTRUCTOR_PROOF, accepted)
            assert receipt["size"] == 67 and base.dispatch_target(native, target_class, 12, "vmt", r_native) == constructor
            defaults = base.image_bytes(native, constructor + 27, 14)
            assert defaults == bytes.fromhex("c7462c00010000c7463000010000")
            literal = f"[{label}Image]\r\nWidth=".encode("ascii")
            for pe, method in ((compiled, at), (native, row["va"])):
                code = base.image_bytes(pe, method, 138)
                assert code[38:41] == bytes.fromhex("ff521c") and code[61:64] == bytes.fromhex("ff5218")
                operands = {f.offset: f for f in base.address_fields(base.decode(code, method), method, pe)}
                for offset, wanted in ((30, literal), (53, b"\r\nHeight=")):
                    assert ansi_literal(pe, operands[offset].target)[8:] == wanted + b"\0"
            self.entries[row["va"]] = at
            self.scope[row["va"]] = dict(kind="native_image_save_and_typed_dimension_dispatch", view=view,
                                         stock_class=source_class, stock_slot=stock_slot, stock_dispatch="dmt",
                                         native_class=target_class,
                                         native_slot=32, dimensions=dimensions, constructor=constructor,
                                         constructor_proof=CONSTRUCTOR_PROOF, constructor_dimensions=[256, 256])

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

    boundaries = ImageSaveBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY

    boundaries.witness(rows, ledger)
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
    input_files = [Path(__file__), cases, base.GLYPH_RTTI, base.P / STOCK, base.P / VIEW, base.P / PROBE, base.D / WRITER_PROOF, base.D / FORMAT_PROOF, base.D / CONSTRUCTOR_PROOF]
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
