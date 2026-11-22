"""Replay complete GLScene constructors with the admitted GLMisc parent."""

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
PARENT_REPORT = EXPERIMENTS / "glscene-data-01" / "proof.json"
PARENT_LAYER = ROOT / "decomp/recovered/project-manifest/layers/0036-pascal-glscene-data-01_svn-2003-12-31-GLScene.json"
PARENT_VA = 0x890780
PARENT_SYMBOL = "GLMisc.TGLUpdateAbleObject.Create"
COLOR_REPORT = EXPERIMENTS / "glscene-lifecycle-20261025/pass06/report.json"
INITIALIZER_REPORT = EXPERIMENTS / "fast-lens-137/proof.json"
COLOR_VA = 0x4E9988
COLOR_INITIALIZER_VA = 0x4E9A58
COLOR_SYMBOL = "GLTexture.TGLColor.Create"
INITIALIZER_SYMBOL = "GLTexture.TGLColor.Initialize"

spec = importlib.util.spec_from_file_location("_glscene_ownership_verifier", REFERENCE)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)


def parent_binding(boundaries, ledger, index):
    compiled, native = boundaries.images
    accepted, = [item for item in ledger["functions"] if item["va"] == PARENT_VA]
    frozen, = [row for row in base.read(PARENT_REPORT)["functions"] if row["va"] == PARENT_VA]
    installed, = [row for row in base.read(PARENT_LAYER)["functions"] if row["va"] == PARENT_VA]
    size = frozen["size"]
    assert frozen["symbol"] == PARENT_SYMBOL and frozen["status"] == "address_resolved_exact"
    assert accepted["ranges"] == [[PARENT_VA, PARENT_VA + size]]
    assert PARENT_REPORT.relative_to(ROOT).as_posix() in accepted["proof_sources"]
    assert index["ranges"][str(PARENT_VA)]["chunks"] == [
        {"start": PARENT_VA, "end": PARENT_VA + size}
    ]
    assert installed["size"] == size

    address, = boundaries.named[PARENT_SYMBOL.lower()]
    limits = base.code_symbols(boundaries.map_text, compiled, "GLMisc", allow_methods=True)
    lines = base.old.scene.line_table(boundaries.map_text, compiled, "GLMisc")
    compiled_terms, native_terms = boundaries.constructor()
    code, graph = base.old.ctor.constructor_body(
        compiled, address, limits[address]["upper_bound"], compiled_terms
    )
    raw, native_graph = base.old.ctor.constructor_body(native, PARENT_VA, PARENT_VA + size, native_terms)
    assert len(code) == len(raw) == size
    assert native_graph == frozen["constructor_ownership"]["native"]
    assert base.sha(raw) == frozen["baseline_sha256"] == installed["baseline_sha256"]

    source_owner = base.source_ownership(
        boundaries.parent_source, PARENT_SYMBOL, [line for pc, line in lines if address <= pc < address + size]
    )
    assert source_owner["signature"] == frozen["source_definition"]["prototype"]
    object_constructor, = boundaries.named["system.tobject.create"]
    native_constructor, = boundaries.native["system.tobject.create"]
    pairs = {object_constructor: native_constructor, **dict(zip(compiled_terms, native_terms))}
    patches = base.prove_body(code, address, compiled, raw, PARENT_VA, native, pairs)
    assert [(p["offset"], p["native_target"]) for p in patches] == [
        (p["offset"], p["native_target"]) for p in installed["link_proof"]["patches"]
    ]
    link = dict(
        schema=1, native_va=PARENT_VA, compiled_va=address, size=size,
        compiled_sha256=base.sha(code), native_sha256=base.sha(raw),
        instruction_sizes=[ins.size for ins in base.decode(code, address)], patches=patches,
        compiled_finally_handlers=[],
    )
    assert base.replay_link(code, address, compiled, PARENT_VA, link) == raw
    boundaries.storage[address, PARENT_VA] = dict(
        kind="complete_admitted_GLMisc_parent_in_fresh_carrier",
        proof=PARENT_REPORT.relative_to(ROOT).as_posix(),
        symbol=PARENT_SYMBOL, source=source_owner, graph=graph, native_graph=native_graph, link=link,
    )


def color_binding(boundaries, entries, sources, ledger, index):
    compiled, native = boundaries.images
    report, = [row for row in base.read(COLOR_REPORT)["functions"] if row["va"] == COLOR_VA]
    initializer_proof = base.read(INITIALIZER_REPORT)
    context, = [row for row in initializer_proof["native_boundaries"] if row.get("symbol") == INITIALIZER_SYMBOL]
    assert initializer_proof["pins"]["binary_sha256"] == base.sha(native.__data__)
    assert report["symbol"] == COLOR_SYMBOL and report["status"] == "address_resolved_exact"
    assert context["kind"] == "accepted_Pascal_original_method_ABI"
    assert context["va"] == COLOR_INITIALIZER_VA and context["source_credit"] == 0
    size = report["size"]
    by_va = {row["va"]: row for row in ledger["functions"]}
    tracked = by_va[COLOR_VA]
    assert tracked["ranges"] == [[COLOR_VA, COLOR_VA + size]]
    assert COLOR_REPORT.relative_to(ROOT).as_posix() in tracked["proof_sources"]
    assert by_va[COLOR_INITIALIZER_VA]["ranges"] == [[COLOR_INITIALIZER_VA, COLOR_INITIALIZER_VA + context["size"]]]
    assert base.sha(base.image_bytes(native, COLOR_INITIALIZER_VA, context["size"])) == context["native_sha256"]
    assert index["ranges"][str(COLOR_VA)]["chunks"] == [
        {"start": COLOR_VA, "end": COLOR_VA + size}
    ]
    color_source, = [source for source in sources if Path(source["path"]).name.lower() == "gltexture.pas"]
    assert color_source["sha256"] == initializer_proof["sources"][color_source["path"]]

    address, = boundaries.named[COLOR_SYMBOL.lower()]
    initializer, = boundaries.named[INITIALIZER_SYMBOL.lower()]
    assert initializer == context["compiled_va"]
    bounds = base.code_symbols(boundaries.map_text, compiled, "GLTexture", allow_methods=True)
    lines = base.old.scene.line_table(boundaries.map_text, compiled, "GLTexture")
    source_owner = base.source_ownership(
        color_source["path"], COLOR_SYMBOL, [line for pc, line in lines if address <= pc < address + size]
    )
    assert source_owner["signature"] == report["source_definition"]["prototype"]
    compiled_terms, native_terms = boundaries.constructor()
    code, graph = base.old.ctor.constructor_body(compiled, address, bounds[address]["upper_bound"], compiled_terms)
    raw, native_graph = base.old.ctor.constructor_body(native, COLOR_VA, COLOR_VA + size, native_terms)
    assert len(code) == len(raw) == size
    assert native_graph == report["constructor_ownership"]["native"]
    assert base.sha(raw) == report["baseline_sha256"]

    default, = [row for row in report["boundaries"] if row.get("symbol") == "GLTexture.clrBlack"]
    assert default["kind"] == "typed_global" and default["type"] == "TColorVector" and default["size"] == 16
    color, = [entry["address"] for entry in entries if entry["segment"] == 2 and entry["symbol"] == default["symbol"]]
    native_color = default["native_va"]
    for pe, at in ((compiled, color), (native, native_color)):
        assert base.sha(base.image_bytes(pe, at, default["size"])) == default["initial_sha256"]
    spans = [dict(rebuilt=color, native=native_color, size=default["size"])]
    parent, = boundaries.named[PARENT_SYMBOL.lower()]
    assert boundaries.storage[parent, PARENT_VA]["symbol"] == PARENT_SYMBOL
    pairs = {parent: PARENT_VA, initializer: COLOR_INITIALIZER_VA, **dict(zip(compiled_terms, native_terms))}
    patches = base.prove_body(code, address, compiled, raw, COLOR_VA, native, pairs, spans=spans)
    assert [(patch["offset"], patch["native_target"]) for patch in patches] == [
        (patch["offset"], patch["native_target"]) for patch in report["patches"]
    ]
    link = dict(
        schema=1, native_va=COLOR_VA, compiled_va=address, size=size,
        compiled_sha256=base.sha(code), native_sha256=base.sha(raw),
        instruction_sizes=[ins.size for ins in base.decode(code, address)], patches=patches,
        compiled_finally_handlers=[],
    )
    assert base.replay_link(code, address, compiled, COLOR_VA, link) == raw
    boundaries.storage[address, COLOR_VA] = dict(
        kind="complete_admitted_GLTexture_color_constructor_in_fresh_carrier",
        proof=COLOR_REPORT.relative_to(ROOT).as_posix(),
        initializer_proof=INITIALIZER_REPORT.relative_to(ROOT).as_posix(),
        initializer=context, typed_default=default, spans=spans,
        symbol=COLOR_SYMBOL, source=source_owner, graph=graph, native_graph=native_graph, link=link,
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
        base.native_dispatch_owner(native, row, metadata, relocations)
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
    entries = base.map_entries(text, compiled)
    for entry in entries:
        if entry["segment"] == 1:
            symbol = entry["symbol"]
            named[symbol.lower()].add(entry["address"])
            spelling[entry["address"], symbol.lower()] = symbol

    boundaries = base.Boundaries(compiled, native, named, base.identity_inventory(native, catalog), text)
    boundaries.gl_aliases = True
    boundaries.dispatch_enabled = True
    boundaries.nested_enabled = False
    boundaries.finally_at, = named["system.@handlefinally"]
    assert boundaries.runtime.get(boundaries.finally_at, base.FINALLY) == base.FINALLY
    boundaries.parent_source, = [
        source["path"] for source in seed["sources"] if Path(source["path"]).name.lower() == "glmisc.pas"
    ]
    parent_binding(boundaries, ledger, index)
    color_binding(boundaries, entries, seed["sources"], ledger, index)

    layer = dict(seed, module=f"{MODULE}-{carrier[0]}", origin="recovered_pascal", functions=[])
    proofs = []
    for row in rows:
        address, = named[row["symbol"].lower()]
        unit = row["symbol"].partition(".")[0]
        bounds = base.code_symbols(text, compiled, unit, allow_methods=True)
        lines = base.old.scene.line_table(text, compiled, unit)
        proof = base.variant(native, compiled, index, dict(row, symbol=spelling[address, row["symbol"].lower()]),
                             address, bounds, lines, boundaries, {})
        assert any(binding.get("symbol") == PARENT_SYMBOL for binding in proof["bindings"].values())
        assert any(binding.get("symbol") == COLOR_SYMBOL for binding in proof["bindings"].values())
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
    input_files = [
        Path(__file__), cases, PARENT_REPORT, PARENT_LAYER, COLOR_REPORT, INITIALIZER_REPORT,
        Path(base.old.ctor.__file__),
    ]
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
