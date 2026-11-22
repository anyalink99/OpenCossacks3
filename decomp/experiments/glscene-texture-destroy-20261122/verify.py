"""Prove stock GLScene texture, material, and scene handle destruction."""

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

from address_link import readonly_literal


STOCK = "pascal-glscene-scene/1000714-GLScene/GLTexture.pas"
SCENE = "pascal-glscene-scene/1000714-GLScene/GLScene.pas"
VIEW = "pascal-glscene-texture-destroy-20261122/TextureHandleState.pas"
PROBE = "pascal-glscene-texture-destroy-20261122/HandlesProbe.dpr"
ANCESTOR_PROOF = "experiments/glscene-scene-batch-20261025/pass08/report.json"
SCENE_RECEIPT = "experiments/glscene-texture-loaded-20261122/proof.json"
TEXTURE_DESTROY = 0x4ED22C
MATERIAL_DESTROY = 0x4EFD18
SCENE_DESTROY = 0x4CD104
PARENT_DESTROY = 0x4C99A8
CONTEXT_DESTROY = 0x4C0710


def standalone(seed):
    entry = Path(PROBE)
    kept = [source for source in seed["sources"] if not source["path"].lower().endswith(".dpr")]
    extra = [dict(path=path, sha256=base.sha((base.P / path).read_bytes())) for path in (VIEW, PROBE)]
    sources = sorted([*kept, *extra], key=lambda item: item["path"])
    search = sorted({Path(item["path"]).parent.as_posix() for item in sources})
    return dict(seed, sources=sources, source_directory=entry.parent.as_posix(), entry_point=entry.name,
                output_image=entry.with_suffix(".dll").name, unit_directories=search)


def stock_body(path, owner, method):
    code = (base.P / path).read_text(encoding="latin1")
    implementation = re.split(r"(?im)^implementation\b", code, maxsplit=1)[1]
    result, = re.findall(rf"(?ims)^procedure\s+{owner}\.{method};\s*(.*?)^end;", implementation)
    return re.sub(r"\s+", "", result).casefold()


class HandleBoundaries(base.Boundaries):
    def inherited_binding(self, ledger):
        compiled, native = self.images
        accepted = {item["va"]: item for item in ledger["functions"]}
        assert f"decomp/{ANCESTOR_PROOF}" in accepted[PARENT_DESTROY]["proof_sources"]
        document = base.read(base.D / ANCESTOR_PROOF)
        source, = [r for r in document["functions"] if r["va"] == PARENT_DESTROY]
        assert source["symbol"] == "GLScene.TGLBaseSceneObject.DestroyHandle" and source["size"] == 15
        assert accepted[PARENT_DESTROY]["ranges"] == [[PARENT_DESTROY, PARENT_DESTROY + 15]]
        assert any(p["offset"] == 10 and p["native_target"] == CONTEXT_DESTROY and p["relative"]
                   for p in source["patches"])
        c_parent, = self.named["glscene.tglbasesceneobject.destroyhandle"]
        c_context, = self.named["glcontext.tglcontexthandle.destroyhandle"]
        code, cfg = base.old.prior.managed.bounded(compiled, c_parent, c_parent + 15, self.finally_at)
        raw, native_cfg = base.old.prior.managed.bounded(native, PARENT_DESTROY, PARENT_DESTROY + 15, base.FINALLY)
        assert base.sha(raw) == source["baseline_sha256"]
        patches = base.prove_body(code, c_parent, compiled, raw, PARENT_DESTROY, native, {c_context: CONTEXT_DESTROY})
        link = dict(schema=1, native_va=PARENT_DESTROY, compiled_va=c_parent, size=15,
                    compiled_sha256=base.sha(code), native_sha256=base.sha(raw), patches=patches,
                    instruction_sizes=[op.size for op in base.decode(code, c_parent)], compiled_finally_handlers=[])
        assert base.replay_link(code, c_parent, compiled, PARENT_DESTROY, link) == raw
        self.storage[c_parent, PARENT_DESTROY] = dict(
            kind="complete_admitted_stock_base_scene_DestroyHandle", proof=ANCESTOR_PROOF, link=link,
            graph=cfg, native_graph=native_cfg,
        )
        self.storage[c_context, CONTEXT_DESTROY] = dict(
            kind="retained_ContextHandle_DestroyHandle_from_admitted_scene_binding", proof=ANCESTOR_PROOF,
            caller=PARENT_DESTROY, call_offset=10, link=link,
        )
        return c_parent, c_context

    def witness(self, rows, ledger):
        compiled, native = self.images
        r_native = self.relocs[1]
        c_parent, c_context = self.inherited_binding(ledger)
        parser = base.load("_material_texture_state_rtti", base.GLYPH_RTTI)
        vmt = base.old.prior.base.meta.vmts
        accepted = {item["va"]: item for item in ledger["functions"]}
        scene_load, = [f for f in base.read(base.D / SCENE_RECEIPT)["functions"] if f["va"] == 0x4CD0DC]
        assert f"decomp/{SCENE_RECEIPT}" in accepted[0x4CD0DC]["proof_sources"]
        assert accepted[0x4CD0DC]["ranges"] == [[0x4CD0DC, 0x4CD0F3]]
        assert base.sha(base.image_bytes(native, 0x4CD0DC, 23)) == scene_load["native_sha256"]
        prior_layout = scene_load["native_owner"]["sides"][1]

        n_texture, = vmt(native, "TOSWTexture")
        n_material, = vmt(native, "TOSWMaterial")
        n_scene, = vmt(native, "TOSWCustomSceneObject")
        assert (prior_layout["scene"], prior_layout["material"], prior_layout["material_field"]) == (n_scene, n_material, 160)
        native_handle, = vmt(native, "TOSWTextureHandle")
        assert base.parent_identity(native, native_handle, r_native) == "tglcontexthandle"
        c_handle, = vmt(compiled, "TGLTextureHandle")
        assert base.parent_identity(compiled, c_handle, self.relocs[0]) == "tglcontexthandle"

        ctor, = self.native["oswtexture.toswtexture.create"]
        assert ctor == 0x4EB9C0
        prop = parser.properties(native, n_material)["Texture"]
        assert prop["type"] == "TOSWTexture" and prop["get"] == 0x4EF158
        assert r_native.get(prop["address"] + 4) == 3
        getter, get_graph = base.old.prior.managed.bounded(native, prop["get"], prop["get"] + 43, base.FINALLY)
        assert getter[15:21] == bytes.fromhex("837b30007511")
        assert getter[35:41] == bytes.fromhex("8943308b4330")
        pointer, create = [f for f in base.address_fields(base.decode(getter, prop["get"]), prop["get"], native)
                           if f.offset in (26,31)]
        assert create.relative and create.target == ctor
        assert not pointer.relative and r_native.get(pointer.target) == 3
        assert base.old.prior.ptr(native, pointer.target) == n_texture

        handle_init = base.image_bytes(native, ctor + 0x6F, 15)
        assert handle_init[:3] == bytes.fromhex("b201a1") and handle_init[-3:] == bytes.fromhex("894318")
        handle_cell = base.old.prior.ptr(native, ctor + 0x72)
        assert r_native.get(ctor + 0x72) == r_native.get(handle_cell) == 3
        assert base.old.prior.ptr(native, handle_cell) == native_handle
        assert base.image_bytes(native, ctor + 0x68, 7) == bytes.fromhex("c74354ffffffff")
        flags = base.image_bytes(native, ctor + 0x25, 8)
        assert flags[0] == 0xA0 and flags[5:] == bytes.fromhex("884322")
        flag_value = readonly_literal(native, int.from_bytes(flags[1:5], "little"), 1)
        assert flag_value == b"\x03"

        (c_texture,), (c_material,), (c_scene,) = [self.named[row["symbol"]] for row in rows]
        self.entries = dict(zip((TEXTURE_DESTROY, MATERIAL_DESTROY, SCENE_DESTROY), (c_texture, c_material, c_scene)))
        witnesses = []
        dynamic = base.load("_stock_scene_handle_dmt", base.DISPATCH)
        for pe, relocs, side, texture, material, scene, texture_at, material_at, scene_at, context, parent in zip(
            self.images, self.relocs, ("stock", "native"),
            ("TTextureHandleView", "TOSWTexture"), ("TMaterialHandleView", "TOSWMaterial"),
            ("TSceneMaterialHandleView", "TOSWCustomSceneObject"), (c_texture, TEXTURE_DESTROY),
            (c_material, MATERIAL_DESTROY), (c_scene, SCENE_DESTROY), (c_context, CONTEXT_DESTROY),
            (c_parent, PARENT_DESTROY),
        ):
            types = []
            for name, size, predecessor in ((texture,224,"tglupdateableobject"), (material,76,"tglupdateableobject"), (scene,168,"tglbasesceneobject")):
                table, = vmt(pe, name)
                assert base.parent_identity(pe, table, relocs) == predecessor
                assert base.old.scene.class_identity(pe, table)["instance_size"] == size
                types.append(table)
            scene_vmt = types[-1]
            ancestor = base.old.prior.ptr(pe, base.old.prior.ptr(pe, scene_vmt - 36))
            selector = 64
            style = "vmt"
            if pe is compiled:
                style = "dmt"
                selector, = [slot for slot, entry in dynamic.dmt(pe, scene_vmt, relocs).items()
                             if entry["va"] == scene_at]
            assert base.dispatch_target(pe, ancestor, selector, style, relocs) == parent
            assert base.dispatch_target(pe, scene_vmt, selector, style, relocs) == scene_at
            body = base.image_bytes(pe, texture_at, 28)
            assert body[:6] == bytes.fromhex("538bd88b4318")
            assert body[16:26] == bytes.fromhex("884322c74354ffffffff")
            call, literal = base.address_fields(base.decode(body, texture_at), texture_at, pe)
            assert call.relative and call.target == context and not literal.relative
            assert readonly_literal(pe, literal.target, 1) == flag_value
            assert base.image_bytes(pe, material_at, 3) == bytes.fromhex("8b5030")
            assert base.image_bytes(pe, scene_at + 10, 6) == bytes.fromhex("8b83a0000000")
            witnesses.append(dict(side=side, classes=types, scene_slot=selector, dispatch_style=style,
                                  context_helper=context, flags=flag_value.hex()))

        for row, borrowed in zip(rows, ("TTextureHandleView", "TMaterialHandleView", "TSceneMaterialHandleView")):
            code = stock_body(SCENE if row["stock"] == "scene" else STOCK, row["owner"], row["method"])
            assert code == stock_body(VIEW, borrowed, row["method"])
        self.scope = dict(kind="typed_scene_material_and_texture_handle_chain", sides=witnesses,
                          scene_layout=prior_layout, native_texture_constructor=ctor,
                          material_texture_getter=get_graph, flags_offset=34, required_memory_offset=84,
                          context_handle_offset=24, material_texture_offset=48)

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

    boundaries = HandleBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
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
    input_files = [Path(__file__), cases, base.GLYPH_RTTI, base.P / STOCK, base.P / SCENE, base.P / VIEW, base.P / PROBE, base.D / ANCESTOR_PROOF, base.D / SCENE_RECEIPT]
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
