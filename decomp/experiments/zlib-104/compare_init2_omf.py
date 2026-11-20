"""Compare the two zlib 1.0.4 initializers in BCC32 and Indy OMF objects."""

import argparse
from pathlib import Path
import subprocess
import tempfile
import zipfile

from capstone import CS_ARCH_X86, CS_MODE_32, Cs
from capstone.x86 import X86_GRP_CALL, X86_GRP_JUMP, X86_OP_IMM

from compare_bc50_source import BC50_ARCHIVE_SHA, COMPILER_SHA, FLAGS, adapt, extract_tools
from compare_borland_objects import INDY_COMMIT, INDY_ZIP_SHA, object_metadata, records
from compare_c_source import prepare_archive
from compare_core import ARCHIVE_SHA
from compare_init_omf import index, publics, wrapper
from verify import EXP, read, sha, write


ROUTINES = {
    "deflate": ("@deflateInit2_", "@deflateSetDictionary"),
    "inflate": ("@inflateInit2_", "@inflateInit_"),
}


def externals(obj):
    names = [None]  # OMF indices are one-based.
    for tag, data in obj:
        if tag != 0x8c:
            continue
        cursor = 0
        while cursor < len(data):
            end = cursor + 1 + data[cursor]
            names.append(data[cursor + 1:end].decode("ascii"))
            _, cursor = index(data, end)
    return names


def fixups(tag, data):
    cursor = 0
    while cursor < len(data):
        kind, low, fixdat = data[cursor:cursor + 3]
        # These BCC32 objects use explicit frame/target methods, without threads.
        assert kind & 0x80 and not fixdat & 0x88
        cursor += 3
        frame = (fixdat >> 4) & 7
        frame_index = None
        if frame < 3:
            frame_index, cursor = index(data, cursor)
        else:
            assert frame in (4, 5, 6)
        target = fixdat & 3
        assert target in (0, 1, 2)
        target_index, cursor = index(data, cursor)
        displacement = 0
        if not fixdat & 4:
            width = 4 if tag == 0x9d else 2
            displacement = int.from_bytes(data[cursor:cursor + width], "little", signed=True)
            cursor += width
        yield dict(offset=((kind & 3) << 8) | low, location=(kind >> 2) & 15,
                   segment_relative=bool(kind & 0x40), frame=frame, frame_index=frame_index,
                   target=target, target_index=target_index, displacement=displacement)
    assert cursor == len(data)


def object_code(content, module):
    obj = list(records(content))
    symbols = publics(obj)
    symbol, successor = ROUTINES[module]
    segment, start = symbols[symbol]
    assert symbols[successor][0] == segment
    end = symbols[successor][1]
    assert start < end and not any(s == segment and start < off < end for s, off in symbols.values())
    segments = {}
    relocations = {}
    names = externals(obj)
    for tag, data in obj:
        if tag in (0xa0, 0xa1):
            data_segment, cursor = index(data, 0)
            width = 4 if tag == 0xa1 else 2
            offset = int.from_bytes(data[cursor:cursor + width], "little")
            chunk = data[cursor + width:]
            storage = segments.setdefault(data_segment, {})
            assert not any(offset + i in storage for i in range(len(chunk)))
            storage.update(enumerate(chunk, offset))
        elif tag in (0xa2, 0xa3, 0xc2, 0xc3):
            raise ValueError(f"Unsupported data record {tag:#x}")
        elif tag in (0x9c, 0x9d) and data_segment == segment and offset < end and offset + len(chunk) > start:
            for fix in fixups(tag, data):
                field = fix["offset"] + offset
                if start <= field < end:
                    assert fix["location"] == 9 and field + 4 <= end and field not in relocations
                    addend = int.from_bytes(chunk[fix["offset"]:fix["offset"] + 4], "little", signed=True)
                    fix.update(offset=field - start, field_addend=addend)
                    if fix["target"] == 2:
                        fix["symbol"] = names[fix["target_index"]]
                    relocations[field] = fix

    for fix in relocations.values():
        if fix["target"] == 0:
            storage = segments[fix["target_index"]]
            target = fix["field_addend"] + fix["displacement"]
            literal = bytearray()
            while storage[target]:
                literal.append(storage[target])
                target += 1
            fix["literal"] = literal.decode("ascii")

    raw = bytes(segments[segment][i] for i in range(start, end))
    decoder = Cs(CS_ARCH_X86, CS_MODE_32)
    decoder.detail = True
    instructions = list(decoder.disasm(raw, start))
    assert sum(i.size for i in instructions) == len(raw)
    while instructions[-1].mnemonic == "nop":
        instructions.pop()
    assert instructions[-1].mnemonic == "ret"
    body_end = instructions[-1].address + instructions[-1].size
    boundaries = {insn.address for insn in instructions}
    code_symbols = {off: name for name, (s, off) in symbols.items() if s == segment}
    listing = []
    local_calls = []
    for insn in instructions:
        rel = insn.address - start
        annotation = ""
        fix = next((relocations[i] for i in range(insn.address, insn.address + insn.size) if i in relocations), None)
        if fix:
            assert insn.address + insn.size >= start + fix["offset"] + 4
            annotation = fix["symbol"] if "symbol" in fix else repr(fix["literal"])
        elif (insn.group(X86_GRP_CALL) or insn.group(X86_GRP_JUMP)) and insn.operands[0].type == X86_OP_IMM:
            target = insn.operands[0].imm
            if start <= target < body_end:
                assert target in boundaries
                annotation = f"+{target - start:03x}"
            else:
                annotation = code_symbols[target]
                assert insn.group(X86_GRP_CALL) and insn.imm_size == 4
                local_calls.append(dict(offset=rel + insn.imm_offset, symbol=annotation))
        listing.append(f"{rel:03x} {insn.bytes.hex():16} {insn.mnemonic} {insn.op_str}"
                       .rstrip() + (f"  -> {annotation}" if annotation else ""))
    body = raw[:body_end - start]
    assert all(field + 4 <= body_end for field in relocations)
    return dict(section=segment, start=start, end=body_end, successor=end,
                size=len(body), sha256=sha(body), padding=raw[len(body):].hex(),
                fixups=list(relocations.values()), local_calls=local_calls, instructions=listing)


def comparison(reference, actual):
    if reference["size"] != actual["size"]:
        return dict(size_difference=actual["size"] - reference["size"], named_target_match=False)
    expected = bytes.fromhex(" ".join(line.split()[1] for line in reference["instructions"]))
    observed = bytes.fromhex(" ".join(line.split()[1] for line in actual["instructions"]))
    changed = [i for i, (a, b) in enumerate(zip(expected, observed)) if a != b]
    # Address fields can be compared by identity only when both locations and
    # resolved destinations agree. Internal branches remain raw byte checks.
    left = {fix["offset"]: fix for fix in reference["fixups"]}
    right = {fix["offset"]: fix for fix in actual["fixups"]}
    same_fixups = left.keys() == right.keys()
    address_bytes = set()
    if same_fixups:
        for offset, fix in left.items():
            other = right[offset]
            ignored = {"target_index"}
            if "literal" in fix and "literal" in other:
                ignored.update(("field_addend", "displacement"))
            if {k: v for k, v in fix.items() if k not in ignored} != {
                k: v for k, v in other.items() if k not in ignored
            }:
                same_fixups = False
                break
            address_bytes.update(range(offset, offset + 4))
    same_calls = reference["local_calls"] == actual["local_calls"]
    if same_calls:
        for call in reference["local_calls"]:
            offset = call["offset"]
            address_bytes.update(range(offset, offset + 4))
    other_changes = [i for i in changed if i not in address_bytes]
    return dict(changed_bytes=len(changed), changed_outside_address_fields=len(other_changes),
                named_target_match=same_fixups and same_calls and not other_changes)


def build(root, compiler, archive, label, flags):
    folder = root / label
    folder.mkdir()
    prepare_archive(archive, folder)
    changed = adapt(folder) if label != "upstream" else {}
    for module in ROUTINES:
        command = [str(compiler / "Bin/bcc32.exe"), *flags, "-I" + str(compiler / "Include"), "-c", module + ".c"]
        subprocess.run(command, cwd=folder, check=True, timeout=60)
    return dict(flags=list(flags), edited_source_sha256=changed,
                deflate_wrapper_size=wrapper((folder / "deflate.obj").read_bytes())["body_size"],
                routines={name: object_code((folder / (name + ".obj")).read_bytes(), name) for name in ROUTINES})


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("zlib_archive", type=Path)
    parser.add_argument("bc50_archive", type=Path)
    parser.add_argument("indy_archive", type=Path)
    parser.add_argument("--record", action="store_true")
    args = parser.parse_args()
    assert sha(args.zlib_archive.read_bytes()) == ARCHIVE_SHA
    assert sha(args.indy_archive.read_bytes()) == INDY_ZIP_SHA

    reference = {}
    with zipfile.ZipFile(args.indy_archive) as bundle:
        assert bundle.comment.decode("ascii") == INDY_COMMIT
        for name in ROUTINES:
            (entry,) = (p for p in bundle.namelist() if p.endswith("/Indy 9/" + name.upper() + ".OBJ"))
            content = bundle.read(entry)
            reference[name] = dict(object=object_metadata(content, name), routine=object_code(content, name))

    with tempfile.TemporaryDirectory(prefix="c3-zlib-init2-") as temp:
        root = Path(temp)
        compiler = root / "bc50"
        extract_tools(args.bc50_archive, compiler)
        upstream = build(root, compiler, args.zlib_archive, "upstream", FLAGS)
        adapted = build(root, compiler, args.zlib_archive, "adapted", FLAGS)
        packed_flags = tuple("-a1" if flag == "-a4" else flag for flag in FLAGS)
        packed = build(root, compiler, args.zlib_archive, "packed", packed_flags)
        scheduled = build(root, compiler, args.zlib_archive, "scheduled", (*FLAGS, "-OS"))
        packed_scheduled = build(root, compiler, args.zlib_archive, "packed-scheduled", (*packed_flags, "-OS"))

    builds = dict(upstream=upstream, adapted=adapted, packed=packed, scheduled=scheduled,
                  packed_scheduled=packed_scheduled)
    for build_report in builds.values():
        build_report["comparison"] = {
            name: comparison(reference[name]["routine"], routine)
            for name, routine in build_report["routines"].items()
        }
    report = dict(zlib_archive_sha256=ARCHIVE_SHA, bc50_archive_sha256=BC50_ARCHIVE_SHA,
                  indy_archive_sha256=INDY_ZIP_SHA, compiler_sha256=COMPILER_SHA,
                  reference=reference, builds=builds)
    path = EXP / "init2-omf-comparison.json"
    if args.record:
        write(path, report)
    assert read(path) == report
    for name in ROUTINES:
        print(ROUTINES[name][0], "Indy/upstream/adapted byte counts:", reference[name]["routine"]["size"],
              upstream["routines"][name]["size"], adapted["routines"][name]["size"])


if __name__ == "__main__":
    main()
