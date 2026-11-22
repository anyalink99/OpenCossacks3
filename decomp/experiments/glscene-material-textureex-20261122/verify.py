"""Prove the GLScene material TextureEx accessors on the live native layout."""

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

STOCK = "pascal-glscene-scene/1000714-GLScene/GLTexture.pas"
VIEW = "pascal-glscene-material-textureex-20261122/MaterialTexture.pas"
PROBE = "pascal-glscene-material-textureex-20261122/MaterialProbe.dpr"
DONOR = "experiments/library-bounded-fast-script-98ae-20261121/proof.json"
TEXTURE_CREATE = 0x4EE69C


def standalone(seed):
    entry = Path(PROBE)
    kept = [source for source in seed["sources"] if not source["path"].lower().endswith(".dpr")]
    added = [dict(path=path, sha256=base.sha((base.P / path).read_bytes())) for path in (VIEW, PROBE)]
    sources = sorted([*kept, *added], key=lambda item: item["path"])
    search = sorted({Path(source["path"]).parent.as_posix() for source in sources})
    return dict(seed, sources=sources, source_directory=entry.parent.as_posix(), entry_point=entry.name,
                output_image=entry.with_suffix(".dll").name, unit_directories=search)


def stock_body(path, owner, method):
    code = (base.P / path).read_text(encoding="latin1")
    implementation = re.split(r"(?im)^implementation\b", code, maxsplit=1)[1]
    body, = re.findall(rf"(?ims)^((?:procedure|function)\s+{owner}\.{method}\b.*?^end;)", implementation)
    return re.sub(r"\s+", "", body.replace(owner + ".", "", 1)).casefold()


class MaterialBoundaries(base.Boundaries):
    def texture_constructor(self, ledger):
        compiled, native = self.images
        current, = self.named["gltexture.tgltextureex.create"]
        accepted, = [part for part in ledger["functions"] if part["va"] == TEXTURE_CREATE]
        assert f"decomp/{DONOR}" in accepted["proof_sources"]
        frozen = base.read(base.D / DONOR)
        assert frozen["pins"]["binary_sha256"] == base.sha(native.__data__)
        donor, = [f for f in frozen["functions"] if f["va"] == TEXTURE_CREATE]
        size = donor["size"]
        assert donor["status"] == "full_pascal_exact" and size == 66
        assert accepted["ranges"] == [[TEXTURE_CREATE, TEXTURE_CREATE + size]]
        profile = dict(constructor=True, epilogue="8bc75f5e5bc3", size=size, frames=0)
        limits = base.code_symbols(self.map_text, compiled, "GLTexture", allow_methods=True)
        compiled_helpers, native_helpers = self.constructor()
        code, cfg = base.scoped_body(compiled, current, limits[current]["upper_bound"],
                                     profile, self.finally_at, compiled_helpers)
        raw, native_cfg = base.scoped_body(native, TEXTURE_CREATE, TEXTURE_CREATE + size,
                                           profile, base.FINALLY, native_helpers)
        assert len(code) == len(raw) == size and base.sha(raw) == donor["native_sha256"]
        a, b = (
            {f.offset: f.target for f in base.address_fields(base.decode(data, at), at, pe)}
            for data, at, pe in ((code, current, compiled), (raw, TEXTURE_CREATE, native))
        )
        assert b == {f["offset"]: f["native_target"] for f in donor["patches"]}
        assert self.named["classes.tcollection.create"] == {a[32]}
        assert self.native["classes.tcollection.create"] == {b[32]}
        item = self.class_pair(a[23], b[23])
        assert item["compiled"]["name"] == "TGLTextureExItem"
        assert code[36:39] == bytes.fromhex("897718")
        link_map = dict(zip(compiled_helpers, native_helpers))
        link_map.update({a[23]: b[23], a[32]: b[32]})
        patches = base.prove_body(code, current, compiled, raw, TEXTURE_CREATE, native, link_map)
        link = dict(schema=1, native_va=TEXTURE_CREATE, compiled_va=current, size=size,
                    compiled_sha256=base.sha(code), native_sha256=base.sha(raw), patches=patches,
                    instruction_sizes=[op.size for op in base.decode(code, current)], compiled_finally_handlers=[])
        assert base.replay_link(code, current, compiled, TEXTURE_CREATE, link) == raw
        self.storage[current, TEXTURE_CREATE] = dict(
            kind="complete_stock_texture_collection_constructor", donor=DONOR,
            compiled_cfg=cfg, native_cfg=native_cfg, link=link, item_metaclass=item,
        )

    def witness(self, rows, ledger):
        self.texture_constructor(ledger)
        parser = base.load("_material_textureex_rtti", base.GLYPH_RTTI)
        ids = []
        for pe, relocs, material, texture, named in zip(
            self.images, self.relocs, ("TMaterialTextureView", "TOSWMaterial"),
            ("TGLTextureEx", "TOSWTextureEx"), (self.named, self.native),
        ):
            instance, = base.old.prior.base.meta.vmts(pe, material)
            collection, = base.old.prior.base.meta.vmts(pe, texture)
            assert base.parent_identity(pe, instance, relocs) == "tglupdateableobject"
            assert base.parent_identity(pe, collection, relocs) == "tcollection"
            assert base.old.scene.class_identity(pe, instance)["instance_size"] == 76
            assert base.old.scene.class_identity(pe, collection)["instance_size"] == 28
            assign = base.dispatch_target(pe, collection, 8, "vmt", relocs)
            assert named["classes.tcollection.assign"] == {assign}
            prop = parser.properties(pe, instance)["TextureEx"]
            assert prop["type"] == texture and prop["kind"] == 7
            ids.append(dict(material=instance, collection=collection, assign=assign, property=prop))

        self.scope = {}
        self.entries = {}
        for row in rows:
            at, = self.named[row["symbol"]]
            method = row["symbol"].rsplit(".", maxsplit=1)[-1]
            borrowed = stock_body(VIEW, "TMaterialTextureView", method)
            stock = stock_body(STOCK, "TGLMaterial", method)
            assert borrowed.replace("tglmaterial(self)", "self") == stock
            peers = []
            for pe, relocs, owner, entry in zip(self.images, self.relocs, ids, (at, row["va"])):
                pointer = owner["property"]["address"] + row["role"]
                assert relocs.get(pointer) == 3 and base.old.prior.ptr(pe, pointer) == entry
                code = base.image_bytes(pe, entry, row["size"])
                field_ops = ["cmp dword ptr [ebx + 0x34], 0"]
                if row["role"] == 4:
                    field_ops.extend(["mov dword ptr [ebx + 0x34], eax", "mov eax, dword ptr [ebx + 0x34]"])
                ops = [f"{op.mnemonic} {op.op_str}" for op in base.decode(code, entry)
                       if "[ebx + 0x34]" in op.op_str]
                assert ops == field_ops
                peers.append(dict(owner, accessor=entry, accessor_cell=pointer, texture_field=52, field_ops=ops))
            self.scope[row["va"]] = dict(kind="borrowed_material_TextureEx_property", sides=peers, original=stock)
            self.entries[row["va"]] = at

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

    boundaries = MaterialBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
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
    input_files = [Path(__file__), cases, base.GLYPH_RTTI, base.P / STOCK, base.P / VIEW, base.P / PROBE, base.D / DONOR]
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
