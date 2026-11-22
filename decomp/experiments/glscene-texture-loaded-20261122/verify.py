"""Prove the stock GLScene scene-object, material, and collection loading chain."""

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

PARTICLE_VERIFIER = EXPERIMENTS / "glscene-particle-life-20261122" / "verify.py"
particle = base.load("_stock_collection_method_abi", PARTICLE_VERIFIER)


STOCK = "pascal-glscene-scene/1000714-GLScene/GLTexture.pas"
SCENE = "pascal-glscene-scene/1000714-GLScene/GLScene.pas"
VIEW = "pascal-glscene-texture-loaded-20261122/TextureLoaded.pas"
PROBE = "pascal-glscene-texture-loaded-20261122/LoadedProbe.dpr"
MATRIX_PROOF = "experiments/library-glscene-texture-matrix-20261121/proof.json"
MATERIAL_PROOF = "experiments/glscene-material-textureex-20261122/proof.json"
COLLECTION_LOAD = 0x4EE7D8
MATERIAL_LOAD = 0x4EF41C
SCENE_LOAD = 0x4CD0DC
SCENE_CREATE = 0x4CD008
ITEM_GET = 0x4EE808
MATRIX = 0x4EE638
PARENT_LOAD = 0x4C9AA4


def standalone(seed):
    entry = Path(PROBE)
    kept = [source for source in seed["sources"] if not source["path"].lower().endswith(".dpr")]
    added = [dict(path=path, sha256=base.sha((base.P / path).read_bytes())) for path in (VIEW, PROBE)]
    sources = sorted([*kept, *added], key=lambda item: item["path"])
    search = sorted({Path(source["path"]).parent.as_posix() for source in sources})
    return dict(seed, sources=sources, source_directory=entry.parent.as_posix(), entry_point=entry.name,
                output_image=entry.with_suffix(".dll").name, unit_directories=search)


def stock_body(path, owner):
    code = (base.P / path).read_text(encoding="latin1")
    implementation = re.split(r"(?im)^implementation\b", code, maxsplit=1)[1]
    body, = re.findall(rf"(?ims)^procedure\s+{owner}\.Loaded;\s*(.*?)^end;", implementation)
    return re.sub(r"\s+", "", body).casefold()


class LoadBoundaries(particle.ParticleBoundaries):
    def item_abi(self, ledger, index, item_table):
        compiled, native = self.images
        self.collection_abi(index)
        get_at, = self.named["gltexture.tgltextureex.getitems"]
        accepted = {r["va"]: r for r in ledger["functions"]}
        assert accepted[ITEM_GET]["ranges"] == [[ITEM_GET, ITEM_GET + 18]]
        limits = base.code_symbols(self.map_text, compiled, "GLTexture", allow_methods=True)
        code, cfg = base.old.prior.managed.bounded(compiled, get_at, limits[get_at]["upper_bound"], self.finally_at)
        raw, native_cfg = base.old.prior.managed.bounded(native, ITEM_GET, ITEM_GET + 18, base.FINALLY)
        assert len(code) == len(raw) == 18
        a, = self.named["classes.tcollection.getitem"]
        b, = self.native["classes.tcollection.getitem"]
        assert self.storage[a, b]["kind"] == "complete_stock_delphi_collection_abi"
        patches = base.prove_body(code, get_at, compiled, raw, ITEM_GET, native, {a: b})
        link = dict(schema=1, native_va=ITEM_GET, compiled_va=get_at, size=18,
                    compiled_sha256=base.sha(code), native_sha256=base.sha(raw), patches=patches,
                    instruction_sizes=[op.size for op in base.decode(code, get_at)], compiled_finally_handlers=[])
        assert base.replay_link(code, get_at, compiled, ITEM_GET, link) == raw
        self.storage[get_at, ITEM_GET] = dict(kind="complete_stock_texture_item_accessor", link=link,
                                               cfg=cfg, native_cfg=native_cfg)

        matrix_at, = self.named["gltexture.tgltextureexitem.calculatetexturematrix"]
        proof = base.read(base.D / MATRIX_PROOF)
        assert proof["pins"]["binary_sha256"] == base.sha(native.__data__)
        donor, = [q for q in proof["functions"] if q["va"] == MATRIX]
        assert donor["status"] == "full_pascal_exact" and donor["symbol"] == "GLTexture.TGLTextureExItem.CalculateTextureMatrix"
        assert donor["native_owner"]["native_vmt"] == item_table
        assert accepted[MATRIX]["ranges"] == [[MATRIX, MATRIX + donor["size"]]]
        assert f"decomp/{MATRIX_PROOF}" in accepted[MATRIX]["proof_sources"]
        matrix = base.image_bytes(native, MATRIX, donor["size"])
        assert base.sha(matrix) == donor["native_sha256"] and matrix[-1] == 0xC3
        stock_matrix, matrix_cfg = base.old.prior.managed.bounded(
            compiled, matrix_at, limits[matrix_at]["upper_bound"], self.finally_at
        )
        assert stock_matrix[-1] == 0xC3
        self.storage[matrix_at, MATRIX] = dict(
            kind="retained_typed_texture_matrix_callback", donor=MATRIX_PROOF, owner=donor["native_owner"],
            signature=donor["source"]["signature"], native_sha256=donor["native_sha256"], stock_cfg=matrix_cfg,
        )

    def witness(self, rows, ledger, index):
        compiled, native = self.images
        compiled_relocs, native_relocs = self.relocs
        collection_row, material_row, scene_row = rows
        c_coll, = self.named[collection_row["symbol"]]
        c_material, = self.named[material_row["symbol"]]
        c_scene, = self.named[scene_row["symbol"]]
        vmt = base.old.prior.base.meta.vmts
        native_item, = vmt(native, "TOSWTextureExItem")
        self.item_abi(ledger, index, native_item)

        accepted = {row["va"]: row for row in ledger["functions"]}
        material_vmt, = vmt(native, "TOSWMaterial")
        stock_material, = vmt(compiled, "TMaterialLoadView")
        native_scene, = vmt(native, "TOSWCustomSceneObject")
        stock_scene, = vmt(compiled, "TSceneMaterialLoadView")
        scenes = []
        for pe, relocs, scene, material, scene_at, material_at, collection_at in zip(
            self.images, self.relocs, (stock_scene, native_scene), (stock_material, material_vmt),
            (c_scene, SCENE_LOAD), (c_material, MATERIAL_LOAD), (c_coll, COLLECTION_LOAD),
        ):
            assert base.old.scene.class_identity(pe, material)["instance_size"] == 76
            assert base.old.scene.class_identity(pe, scene)["instance_size"] == 168
            assert base.parent_identity(pe, scene, relocs) == "tglbasesceneobject"
            assert base.parent_identity(pe, material, relocs) == "tglupdateableobject"
            scene_parent = base.old.prior.ptr(pe, base.old.prior.ptr(pe, scene - 36))
            inherited = base.dispatch_target(pe, scene_parent, 12, "vmt", relocs)
            assert base.dispatch_target(pe, scene, 12, "vmt", relocs) == scene_at
            material_type = base.image_bytes(pe, scene_at, 23)
            assert material_type[10:16] == bytes.fromhex("8b83a0000000")
            signature = base.address_fields(base.decode(material_type, scene_at), scene_at, pe)
            calls = [field.target for field in signature if field.relative]
            assert calls == [inherited, material_at]
            material_load = base.image_bytes(pe, material_at, 15)
            assert material_load[:3] == bytes.fromhex("8b5034")
            call, = [f.target for f in base.address_fields(base.decode(material_load, material_at), material_at, pe)
                     if f.relative and not material_at <= f.target < material_at + 15]
            assert call == collection_at
            scenes.append(dict(scene=scene, material=material, inherited=inherited,
                               material_field=160, texture_ex_field=52, material_call=material_at,
                               collection_call=collection_at))

        constructor, = [r for r in self.native["oswscene.toswcustomsceneobject.create"]]
        assert constructor == SCENE_CREATE
        assert base.dispatch_target(native, native_scene, 44, "vmt", native_relocs) == constructor
        _, n_helpers = self.constructor()
        init, ctor_cfg = base.scoped_body(
            native, constructor, constructor + 76, dict(constructor=True, epilogue="8bc65e5bc3", size=73, frames=0),
            base.FINALLY, n_helpers,
        )
        cell = base.old.prior.ptr(native, constructor + 32)
        assert native_relocs.get(constructor + 32) == native_relocs.get(cell) == 3
        assert base.old.prior.ptr(native, cell) == material_vmt
        assert init[41:47] == bytes.fromhex("8986a0000000")

        source_proof, = [p for p in base.read(base.D / MATERIAL_PROOF)["functions"] if p["va"] == 0x4EF398]
        assert f"decomp/{MATERIAL_PROOF}" in accepted[source_proof["va"]]["proof_sources"]
        assert accepted[source_proof["va"]]["ranges"] == [[0x4EF398, 0x4EF3B7]]
        original = base.image_bytes(native, 0x4EF398, 31)
        assert base.sha(original) == source_proof["native_sha256"]
        assert source_proof["native_owner"]["sides"][1]["material"] == material_vmt
        target_texture, = vmt(native, "TOSWTextureEx")
        assert source_proof["native_owner"]["sides"][1]["collection"] == target_texture
        assert source_proof["native_owner"]["sides"][1]["texture_field"] == 52

        c_parent, = self.named["glscene.tglbasesceneobject.loaded"]
        assert c_parent == scenes[0]["inherited"] and scenes[1]["inherited"] == PARENT_LOAD
        assert self.native["oswscene.toswbasesceneobject.loaded"] == {PARENT_LOAD}
        assert accepted[PARENT_LOAD]["ranges"] == [[PARENT_LOAD, PARENT_LOAD + 60]]
        self.storage[c_parent, PARENT_LOAD] = dict(
            kind="admitted_inherited_Loaded_slot", slot=12,
            stock_parent=scenes[0]["scene"], native_parent=scenes[1]["scene"],
            donor=accepted[PARENT_LOAD]["proof_sources"],
        )

        assert stock_body(SCENE, "TGLCustomSceneObject") == stock_body(VIEW, "TSceneMaterialLoadView")
        original = stock_body(STOCK, "TGLMaterial").replace("inherited;", "").replace("textureex.loaded", "ftextureex.loaded")
        assert original == stock_body(VIEW, "TMaterialLoadView")
        receipt = dict(kind="typed_scene_material_and_texture_Loaded_chain", sides=scenes,
                       constructor=ctor_cfg, texture_rtti=source_proof["native_owner"], material_view=True)
        self.entries = {COLLECTION_LOAD: c_coll, MATERIAL_LOAD: c_material, SCENE_LOAD: c_scene}
        self.scope = receipt

    def owner_pair(self, row, at):
        assert self.entries[row["va"]] == at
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

    boundaries = LoadBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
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
    input_files = [Path(__file__), cases, base.GLYPH_RTTI, base.P / STOCK, base.P / SCENE, base.P / VIEW, base.P / PROBE, PARTICLE_VERIFIER, base.D / MATRIX_PROOF, base.D / MATERIAL_PROOF]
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
