"""Prove and exercise the ordinary build's 37 source-compiled RegExpr strings."""
import argparse
from pathlib import Path
import sys
import tempfile

import pefile


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
CODE = EXP / "regex-error-dispatch-20261122"
OPAQUE = EXP / "opaque-source-audit-20261122"
sys.path.insert(0, str(CODE))

from verify import REC, SOURCE_DIR, ensure, encode, load, measure, read, require
from address_link import ansi_literal, sha


CHUNK = "asm/00_004a1002_pascal_strings.asm"
MODULE = HERE.name


def collect(manifest, native, stage):
    settings, consumer, pins = measure(manifest, stage)
    require(consumer == read(CODE / "proof.json") and pins == read(CODE / "inputs-sha256.json"),
            "Changed installed ErrorMsg proof")
    installed, = [row for row in manifest["pascal_layers"] if row.get("module") == CODE.name]
    require(installed == settings, "ErrorMsg is not installed with the reviewed MAP/CFG")
    compiled = pefile.PE(data=(stage / SOURCE_DIR / "build/RegexProbe.dll").read_bytes())
    source = (REC / SOURCE_DIR / "RegExpr.pas").read_bytes()
    objects = {}
    for patch in consumer["functions"][0]["patches"]:
        if not patch["evidence"].startswith("immortal_ansi_string_"):
            continue
        cp, np = patch["compiled_target"], patch["native_target"]
        obj = ansi_literal(compiled, cp)
        require(obj and obj == ansi_literal(native, np), "Different Pascal AnsiString representation")
        payload = obj[8:-1]
        require(b"'" + payload.replace(b"'", b"''") + b"'" in source, "Literal has no matching Pascal text")
        va = np - 8
        offset = native.get_offset_from_rva(va - manifest["image_base"])
        identity = dict(va=va, offset=offset, size=len(obj), sha256=sha(obj), text=payload.decode("ascii"),
                        compiled_pointer=cp)
        row = objects.setdefault(va, dict(identity, operands=[]))
        require({key: row[key] for key in identity} == identity, "Conflicting owners of one object")
        row["operands"].append(patch["offset"])
    output = [objects[key] for key in sorted(objects)]
    cases = read(HERE / "cases.json")
    require([dict(va=item["va"], size=item["size"]) for item in output] == cases["targets"],
            "Fresh Pascal refers to a different guarded literal set")
    require(len(output) == 37 and sum(obj["size"] for obj in output) == 1846,
            "RegExpr literal extent changed")
    return output


def source_fields(chunk, rows):
    base = chunk["file_offset"]
    result = [dict(offset=row["offset"] - base, size=row["size"], type="AnsiString",
                   text=row["text"]) for row in rows]
    end = 0
    for row in result:
        start = row["offset"]
        require(end <= start < start + row["size"] <= chunk["size"], "Overlapping or external string interval")
        end = start + row["size"]
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--install", action="store_true")
    args = parser.parse_args()
    ensure(REC)
    manifest_path = REC / "project.json"
    manifest = read(manifest_path)
    native_path = ROOT / "decomp/game/cossacks.exe"
    native = pefile.PE(str(native_path))
    with tempfile.TemporaryDirectory(prefix="re-s-", dir=ROOT / ".local") as folder:
        rows = collect(manifest, native, Path(folder))
    chunk, = [row for row in manifest["chunks"] if row["source"] == CHUNK]
    fields = source_fields(chunk, rows)
    frozen = read(OPAQUE / "proof.json")
    prior = source_fields(chunk, [row for row in frozen["rows"]
                                 if row["producer"] == CHUNK and row["kind"] == "pascal_ansistring"])
    require(bool(prior), "Missing prior string producers")
    combined = sorted(prior + fields, key=lambda row: row["offset"])
    require(all(left["offset"] + left["size"] <= right["offset"]
                for left, right in zip(combined, combined[1:])), "Overlapping old and new string producers")
    if args.install:
        require(chunk["source_strings"] == prior and "source_string_proof" not in chunk,
                "Different prior source-string owners")
        chunk["source_strings"] = combined
        chunk["source_string_proof"] = MODULE
    else:
        require(chunk["source_strings"] == combined and chunk["source_string_proof"] == MODULE,
                "Installed strings differ from the Pascal data proof")

    sys.path.insert(0, str(OPAQUE))
    poison = load("_regexpr_opaque_substitution", OPAQUE / "verify.py")
    test_chunks = [dict(row, source_strings=fields) if row is chunk else row for row in manifest["chunks"]]
    test_manifest = dict(manifest, chunks=test_chunks)
    count = poison.poison(test_manifest, {}, [dict(row, producer=CHUNK) for row in rows], native_path.read_bytes())
    require(count == 1, "Expected one ordinary assembler chunk for the substitution test")
    relevant = (Path(__file__), HERE / "cases.json", HERE / "physical.py", CODE / "proof.json",
                CODE / "inputs-sha256.json", REC / SOURCE_DIR / "RegExpr.pas", REC / CHUNK,
                OPAQUE / "verify.py", OPAQUE / "storage.py", OPAQUE / "proof.json",
                EXP / "fixed-map-bindings-127/mixed_data_image.py")
    proof = dict(
        module=MODULE, functions=[], image_sha256=sha(native.__data__), producer=CHUNK,
        source=f"decomp/recovered/{SOURCE_DIR}/RegExpr.pas",
        consumer="RegExpr.TRegExpr.ErrorMsg", native_consumer=0x4AAD88,
        physical_bytes=1846, objects=rows, source_fields=fields, previous_source_fields=prior,
        substitution=dict(mode="invert persisted template bytes", complete_image_match=True,
                          candidate_bytes=1846, assembled_chunks=count, source_edit_guard=True),
        inputs={path.relative_to(ROOT).as_posix(): sha(path.read_bytes()) for path in relevant},
    )
    out = HERE / "proof.json"
    if args.install:
        require(not out.exists(), "Data proof already exists")
        manifest_path.write_bytes(encode(manifest))
        out.write_bytes(encode(proof))
    else:
        require(read(out) == proof, "Frozen RegExpr source-data proof differs")
    print("37 source-compiled TRegExpr string objects. All 1,846 inverted bytes were re-emitted.")


if __name__ == "__main__":
    main()
