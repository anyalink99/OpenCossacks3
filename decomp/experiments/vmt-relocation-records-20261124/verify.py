"""Rebuild PE HIGHLOW entries for Delphi virtual method pointer fields."""
from pathlib import Path
from hashlib import sha256
import argparse
import json
import struct
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / "decomp/recovered"
METADATA = "decomp/reference/delphi_metadata.json"
ASM = "asm/vmt_relocation_records.asm"
LAYOUT = HERE / "placement.json"
PROOF = HERE / "proof.json"
IMAGE = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
sys.path.insert(0, str(ROOT / "tools"))
from project_manifest import encode, pack


def require(test, message):
    if not test:
        raise ValueError(message)


def digest(blob):
    return sha256(blob).hexdigest()


def discover(native, section, metadata, sections):
    """The reference supplies output placements and verifies independently typed slots."""
    base = metadata["image_base"]
    file_start = section["raw_offset"]
    cursor = file_start
    end = cursor + section["virtual_size"]
    positions = {}
    while cursor < end:
        page, size = struct.unpack_from("<II", native, cursor)
        require(size >= 8 and size % 4 == 0 and cursor + size <= end, "Malformed PE block")
        for place in range(cursor + 8, cursor + size, 2):
            word, = struct.unpack_from("<H", native, place)
            if word:
                require(word >> 12 == 3, "Unexpected relocation type")
                site = base + page + (word & 4095)
                require(site not in positions, "Duplicate relocation")
                positions[site] = place
        cursor += size
    executable = [s for s in sections if s["executable"]]
    runs = []
    owned = set()
    for cls in metadata["classes"]:
        table = cls["vmt"]
        for entry in cls["virtual_methods"]:
            slot = entry["slot"]
            require(entry["offset"] == 4 * slot, "Unexpected VMT layout")
            site = table + slot * 4
            target = entry["address"]
            code = next(s for s in sections if s["va"] <= site < s["va"] + s["raw_size"] - 3)
            offset = code["raw_offset"] + site - code["va"]
            require(struct.unpack_from("<I", native, offset)[0] == target, "Wrong native method target")
            if not any(s["va"] <= target < s["va"] + s["virtual_size"] for s in executable):
                continue
            if site in owned or site not in positions:
                continue
            owned.add(site)
            place = positions[site]
            if runs and runs[-1][1] == table and runs[-1][2] + runs[-1][3] == slot and runs[-1][0] + runs[-1][3]*2 == place:
                runs[-1][3] += 1
            else:
                runs.append([place, table, slot, 1])
    return sorted(runs)


def emit(runs, section, classes):
    names = {c["vmt"]: c["name"] for c in classes}
    lines = ["; PE IMAGE_REL_BASED_HIGHLOW for Delphi 32-bit virtual method pointer slots.",
             "bits 32", "%macro opaque 3", '    incbin "../opaque.bin", %2, %3', "%endmacro", "%macro vmt_slots 3", "  %assign slot %2", "  %rep %3",
             "    dw (3 << 12) | ((%1 + slot * 4) & 0xfff)",
             "    %assign slot slot + 1", "  %endrep", "%endmacro"]
    cursor = section["raw_offset"]
    end = cursor + section["raw_size"]
    for offset, table, slot, count in runs:
        require(cursor <= offset < end and count > 0 and offset + count*2 <= end, "Overlapping output spans")
        if cursor < offset:
            lines.append(f"opaque {cursor-section['raw_offset']:#x}, {cursor:#x}, {offset-cursor:#x}")
        lines.append(f"  vmt_slots 0x{table:x}, {slot}, {count} ; {names[table]}")
        cursor = offset + count * 2
    if cursor < end:
        lines.append(f"opaque {cursor-section['raw_offset']:#x}, {cursor:#x}, {end-cursor:#x}")
    return ("\n".join(lines) + "\n").encode("ascii")


def main(install, discover_only):
    manifest_file = REC / "project.json"
    manifest = json.loads(manifest_file.read_bytes())
    sections = manifest["sections"]
    section, = [s for s in sections if s["name"] == ".reloc"]
    native = (REC / "build/cossacks.exe").read_bytes()
    require(digest(native) == IMAGE, "Pinned baseline required")
    metadata = json.loads((ROOT / METADATA).read_bytes())
    require(metadata["input_sha256"] == IMAGE, "Wrong Delphi metadata")
    runs = discover(native, section, metadata, sections)
    if discover_only:
        ranges = []
        for offset, _, _, count in runs:
            lo = section["va"] + offset - section["raw_offset"]
            hi = lo + count*2
            if ranges and ranges[-1][1] == lo:
                ranges[-1][1] = hi
            else:
                ranges.append([lo, hi])
        batch = dict(targets=[dict(va=ranges[0][0], ranges=ranges)])
        (HERE / "recovery-targets.json").write_bytes(encode(batch))
        print(sum(b-a for a,b in ranges), "physical relocation bytes in", len(ranges), "runs")
        return
    assembly = emit(runs, section, metadata["classes"])
    a = section["raw_offset"]
    b = a + section["raw_size"]
    for chunk in manifest["chunks"]:
        require(chunk["source"] == ASM or chunk["file_offset"] >= b or chunk["file_offset"]+chunk["size"] <= a, "Overlapping manifest chunk")
    for layer in [manifest["pascal"], *manifest["pascal_layers"]]:
        require(all(f["file_offset"] >= b or f["file_offset"]+f["size"] <= a for f in layer["functions"]), "Overlapping installed code")
    poison = bytearray(native)
    for place, _, _, count in runs:
        for i in range(place, place+count*2):
            poison[i] ^= 255
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        (tmp/"asm").mkdir()
        (tmp/"opaque.bin").write_bytes(poison)
        (tmp/ASM).write_bytes(assembly)
        subprocess.run([str(REC/"tools/nasm.exe"), "-f", "bin", Path(ASM).name, "-o", str(tmp/"section.bin")], cwd=tmp/"asm", check=True)
        rebuilt = (tmp/"section.bin").read_bytes()
        require(rebuilt == native[a:b], "Poisoned relocation entries failed independent replay")
    row = dict(source=ASM, va=section["va"], file_offset=a, size=b-a, source_sha256=digest(assembly),
               baseline_sha256=digest(rebuilt), instructions=0, reassembled_instructions=0, reassembled_bytes=0,
               opaque_instruction_bytes=0, fallbacks=[])
    report = dict(native_sha256=IMAGE, metadata_sha256=digest((ROOT/METADATA).read_bytes()),
                  physical_bytes=sum(2*r[3] for r in runs), method_tables=len({r[1] for r in runs}),
                  placement_sha256=digest(encode(runs)), chunk=row)
    if install:
        (REC/ASM).write_bytes(assembly)
        LAYOUT.write_bytes(encode(runs))
        PROOF.write_bytes(encode(report))
        if row not in manifest["chunks"]:
            manifest["chunks"] = [r for r in manifest["chunks"] if r["source"] != ASM] + [row]
            manifest_file.write_bytes(encode(manifest))
            pack(REC)
    else:
        require(row in manifest["chunks"] and (REC/ASM).read_bytes()==assembly and json.loads(LAYOUT.read_bytes())==runs
                and json.loads(PROOF.read_bytes())==report, "Installed proof or source changed")
    import physical
    actual = list(physical.owners(lambda path: (ROOT/path).read_bytes(), manifest, native))
    require(sum(owner["size"] for owner in actual) == report["physical_bytes"], "Physical accounting differs")
    with tempfile.TemporaryDirectory() as temporary:
        stage = Path(temporary)
        (stage/"asm").mkdir()
        (stage/ASM).write_bytes(assembly)
        (stage/"opaque.bin").write_bytes(poison)
        cfg = dict(manifest, pascal=None, pascal_layers=[], chunks=[row], opaque_sha256=digest(poison))
        (stage/"project.json").write_bytes(encode(cfg))
        subprocess.run([sys.executable, str(ROOT/"decomp/decomp.py"), "mixed", "build", "--project", str(stage),
                        "--nasm", str(REC/"tools/nasm.exe"), "--workers", "1"], check=True, capture_output=True)
        require((stage/"build/cossacks.exe").read_bytes() == native, "Normal mixed build failed targeted challenge")
    print(json.dumps(report))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--install", action="store_true")
    parser.add_argument('--discover', action='store_true')
    args = parser.parse_args()
    main(args.install, args.discover)
