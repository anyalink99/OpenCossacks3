"""Prove stock GLScene buffer clearing on the live native scene buffer."""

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


STOCK = "pascal-glscene-scene/1000714-GLScene/GLScene.pas"
VIEW = "pascal-glscene-clearbuffers-20261122/SceneBufferClear.pas"
PROBE = "pascal-glscene-clearbuffers-20261122/ClearProbe.dpr"
CLEAR = 0x4D1FBC
NATIVE_GL_CLEAR = 0x4AFB1C
NATIVE_RENDER = 0x4D24D8
NATIVE_CLEAR_CALL = 0x4D25F7


def standalone(seed):
    entry = Path(PROBE)
    kept = [source for source in seed["sources"] if not source["path"].lower().endswith(".dpr")]
    new = [dict(path=path, sha256=base.sha((base.P / path).read_bytes())) for path in (VIEW, PROBE)]
    sources = sorted([*kept, *new], key=lambda item: item["path"])
    search = sorted({Path(item["path"]).parent.as_posix() for item in sources})
    return dict(seed, sources=sources, source_directory=entry.parent.as_posix(), entry_point=entry.name,
                output_image=entry.with_suffix(".dll").name, unit_directories=search)


def stock_body(path, owner):
    source = (base.P / path).read_text(encoding="latin1")
    body, = re.findall(rf"(?ims)^procedure\s+{owner}\.ClearBuffers;\s*(.*?)^end;", source)
    return re.sub(r"\s+", "", body).casefold()


def call_target(code, start, offset):
    assert code[offset] == 0xE8
    return start + offset + 5 + int.from_bytes(code[offset + 1:offset + 5], "little", signed=True)


class ClearBoundaries(base.Boundaries):
    def render_witness(self, index):
        compiled, native = self.images
        stock, = self.named["glscene.tglscenebuffer.clearbuffers"]
        bounds = base.code_symbols(self.map_text, compiled, "GLScene", allow_methods=True)
        stock_calls = []
        for at in sorted(self.named["glscene.tglscenebuffer.render"]):
            upper = bounds[at]["upper_bound"]
            code = base.image_bytes(compiled, at, upper - at)
            for offset in range(7, len(code) - 4):
                if code[offset] != 0xE8 or call_target(code, at, offset) != stock:
                    continue
                for receiver in (bytes.fromhex("8bc3"), bytes.fromhex("8bc6"), bytes.fromhex("8b45fc")):
                    n = len(receiver)
                    start_color = offset - n - 5
                    if code[offset - n:offset] != receiver or code[start_color] != 0xE8:
                        continue
                    color = call_target(code, at, start_color)
                    if self.imports[0](color) == (b"opengl32.dll", b"glClearColor"):
                        stock_calls.append(dict(render=at, color=at + start_color, clear=at + offset, receiver=receiver.hex()))
        assert stock_calls

        assert self.native["oswscene.sub_004d24d8"] == {NATIVE_RENDER}
        assert any(q["start"] <= NATIVE_CLEAR_CALL < q["end"] for q in index["ranges"][str(NATIVE_RENDER)]["chunks"])
        native_code = base.image_bytes(native, NATIVE_CLEAR_CALL - 8, 13)
        color_api = call_target(native_code, NATIVE_CLEAR_CALL - 8, 0)
        assert self.imports[1](color_api) == (b"opengl32.dll", b"glClearColor")
        assert native_code[5:8] == bytes.fromhex("8b45fc")
        assert call_target(native_code, NATIVE_CLEAR_CALL - 8, 8) == CLEAR
        frame = base.image_bytes(native, NATIVE_RENDER, 40)
        assert frame.startswith(bytes.fromhex("558bec")) and bytes.fromhex("8945fc") in frame
        return dict(stock_calls=stock_calls, native_render=NATIVE_RENDER, native_call=NATIVE_CLEAR_CALL,
                    native_color=color_api, native_receiver_frame=-4)

    def witness(self, row, index):
        assert stock_body(STOCK, "TGLSceneBuffer") == stock_body(VIEW, "TSceneBufferClearView")
        compiled, native = self.images
        entry, = self.named[row["symbol"]]
        query, = self.named["opengl1x.glclear"]
        expected = (b"opengl32.dll", b"glClear")
        assert all(hook(at) == expected for hook, at in zip(self.imports, (query, NATIVE_GL_CLEAR)))
        self.storage[query, NATIVE_GL_CLEAR] = dict(
            kind="matched_Win32_OpenGL_import", library="opengl32.dll", symbol="glClear", stack_argument_bytes=4,
        )
        parser = base.load("_clear_buffer_context_options", base.GLYPH_RTTI)
        vmt = base.old.prior.base.meta.vmts
        owners = []
        for pe, relocs, name, at in zip(
            self.images, self.relocs, ("TSceneBufferClearView", "TOSWSceneBuffer"), (entry, CLEAR),
        ):
            owner, = vmt(pe, name)
            assert base.old.scene.class_identity(pe, owner)["instance_size"] == 428
            assert base.parent_identity(pe, owner, relocs) == "tglupdateableobject"
            prop = parser.properties(pe, owner)["ContextOptions"]
            assert (prop["kind"], prop["type"], prop["get"]) == (6, "TContextOptions", 0xFF000123)
            body = base.image_bytes(pe, at, 64)
            assert body[15:22] == bytes.fromhex("66238623010000")
            assert body[40:47] == bytes.fromhex("f6862301000002")
            addresses = {f.offset: f for f in base.address_fields(base.decode(body, at), at, pe)}
            for offset, expected in ((11, b"\xc0\0"), (25, b"\0\0")):
                field = addresses[offset]
                assert field.read_width == 2 and readonly_literal(pe, field.target, 2) == expected
            owners.append(dict(vmt=owner, options=prop, context_option_offset=291, set_width=2))

        self.entry = entry
        self.scope = dict(kind="typed_GLScene_buffer_context_and_render_clear", sides=owners,
                          rendering=self.render_witness(index))

    def owner_pair(self, row, at):
        assert row["va"] == CLEAR and at == self.entry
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

    boundaries = ClearBoundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY

    row, = rows
    boundaries.witness(row, index)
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
    input_files = [Path(__file__), cases, base.GLYPH_RTTI, base.P / STOCK, base.P / VIEW, base.P / PROBE]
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
