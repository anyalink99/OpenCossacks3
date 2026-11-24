"""Generate HIGHLOW words from typed absolute fields in accepted Pascal link proofs."""
from collections import Counter
from hashlib import sha256
import argparse
import json
from pathlib import Path
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
IMAGE = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
KINDS = {"image_immediate", "image_memory", "d7_case_target", "d7_except_case_target",
         "d7_catch_entry", "d7_catch_class", "typed_exception_class", "typed_catch_target"}


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def sha(blob):
    return sha256(blob).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":")) + "\n").encode()


def fields(manifest, ledger):
    """Accepted producer output is the authority for field offset, width and address role."""
    accepted = {row["va"]: row for row in ledger["functions"]}
    result = {}
    for layer in [manifest["pascal"], *manifest["pascal_layers"]]:
        if layer.get("origin") != "recovered_pascal":
            continue
        for function in layer["functions"]:
            owner = function["va"]
            if owner not in accepted:
                continue
            proof = function.get("link_proof", {})
            if not proof.get("patches"):
                continue
            require(proof["native_va"] == owner and proof["size"] == function["size"] and
                    proof["native_sha256"] == function["baseline_sha256"], "Conflicting installed proof")
            for patch in proof["patches"]:
                if patch.get("width") != 4 or patch.get("relative") is not False or patch.get("kind") not in KINDS:
                    continue
                delta = patch["offset"]
                address = owner + delta
                if not any(a <= address and address + 4 <= b for a,b in accepted[owner]["ranges"]):
                    continue
                require(0 <= delta <= function["size"] - 4 and address not in result, "Duplicate or invalid field")
                result[address] = (owner, delta, patch, function)
    return result


def catalog(native, section, base):
    pos = section["raw_offset"]
    end = pos + section["virtual_size"]
    lookup = {}
    while pos < end:
        page, size = struct.unpack_from("<II", native, pos)
        require(page % 4096 == 0 and size >= 8 and size % 4 == 0 and pos+size <= end, "Malformed relocation block")
        for at in range(pos+8,pos+size,2):
            word, = struct.unpack_from("<H", native, at)
            if word == 0:
                continue
            site = base + page + (word & 4095)
            require(word >> 12 == 3 and site not in lookup, "Invalid or duplicate HIGHLOW")
            lookup[site] = at
        pos += size
    return lookup


def body_pin(row):
    return [row["va"], row["file_offset"], row.get("map_symbol", row["name"]), row["size"], row["baseline_sha256"],
            row["link_proof"]["compiled_sha256"]]


def generate(manifest, ledger, native):
    require(sha(native) == IMAGE == ledger["binary_sha256"], "Wrong image")
    section, = [s for s in manifest["sections"] if s["name"] == ".reloc"]
    placements = catalog(native, section, manifest["image_base"])
    rows = []
    for site,(owner,delta,patch,function) in fields(manifest,ledger).items():
        if site not in placements:
            continue
        offset = function["file_offset"] + delta
        raw = native[offset:offset+4]
        require(int.from_bytes(raw,"little") == patch["native_target"] and raw.hex() == patch["native_field_hex"],
                "Native field differs from accepted source binding")
        rows.append([placements[site], owner, delta])
    return sorted(rows)


def source_fields(manifest, ledger, rows):
    """Consume frozen physical placements only after independently resolving each source expression."""
    values = fields(manifest, ledger)
    pins = sha256()
    functions = {}
    previous = -2
    kinds = Counter()
    for output,owner,delta in rows:
        require(output >= previous+2, "Overlapping PE entries")
        previous = output
        owner0, delta0, patch, function = values[owner+delta]
        require(owner == owner0 and delta == delta0, "Changed field owner")
        kinds[patch["kind"]] += 1
        pins.update(encoded([owner, delta, patch]))
        functions[owner] = function
    for owner in sorted(functions):
        pins.update(encoded(body_pin(functions[owner])))
    return {"fields_sha256":pins.hexdigest(), "functions":len(functions), "field_kinds":dict(kinds),
            "physical_bytes":len(rows)*2, "selection_sha256":sha(encoded(rows)), "native_sha256":IMAGE}


def derive(manifest, ledger, native):
    rows = read(HERE/"selection.json")
    require(source_fields(manifest,ledger,rows) == read(HERE/"proof.json"), "Changed source-field expression or proof")
    actual = set(map(tuple, generate(manifest,ledger,native)))
    require(all(tuple(row) in actual for row in rows), "Relocation placement differs")
    return [tuple(row) for row in rows]


def entries(root):
    """Pure emitter for the composing builder; no baseline or PE relocation enumeration."""
    root = Path(root)
    rows = read(HERE/"selection.json")
    manifest = read(root/"decomp/recovered/project.json")
    ledger = read(root/"recovery/accepted.json")
    require(source_fields(manifest,ledger,rows) == read(HERE/"proof.json"), "Source-field proof mismatch")
    for output,owner,delta in rows:
        yield output, f"(3 << 12) | ((0x{owner:x} + {delta}) & 0xfff)", 0x3000 | ((owner+delta) & 4095)


def target_ranges(manifest, rows):
    section, = [s for s in manifest["sections"] if s["name"] == ".reloc"]
    spans = []
    for offset,_,_ in rows:
        va = section["va"] + offset - section["raw_offset"]
        if spans and spans[-1][1] == va:
            spans[-1][1] += 2
        else:
            spans.append([va,va+2])
    return {"targets":[{"va":spans[0][0],"ranges":spans}]}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--discover", action="store_true")
    parser.add_argument("--freeze", action="store_true")
    args = parser.parse_args()
    manifest = read(ROOT/"decomp/recovered/project.json")
    ledger = read(ROOT/"recovery/accepted.json")
    native = (ROOT/"decomp/game/cossacks.exe").read_bytes()
    if args.discover:
        rows = generate(manifest,ledger,native)
        (HERE/"recovery-targets.json").write_bytes(encoded(target_ranges(manifest,rows)))
        print(len(rows), "absolute fields")
        return
    if args.freeze:
        rows = generate(manifest,ledger,native)
        for path, value in (("selection.json",rows),("proof.json",source_fields(manifest,ledger,rows))):
            with (HERE/path).open("xb") as out:
                out.write(encoded(value))
    rows = derive(manifest,ledger,native)
    require(target_ranges(manifest,rows) == read(HERE/"recovery-targets.json"), "Reservation differs")
    output = bytearray(native)
    for offset,_,_ in rows:
        output[offset:offset+2] = bytes(x ^ 255 for x in output[offset:offset+2])
    for offset,_,word in entries(ROOT):
        struct.pack_into("<H",output,offset,word)
    require(bytes(output) == native, "Source replay failed")
    print(read(HERE/"proof.json"))


if __name__ == "__main__":
    main()

