"""Compile the zlib 1.0.4 deflateInit_ wrapper and compare OMF before linking."""

import argparse
from pathlib import Path
import subprocess
import tempfile
import zipfile

from capstone import CS_ARCH_X86, CS_MODE_32, Cs

from compare_bc50_source import BC50_ARCHIVE_SHA, COMPILER_SHA, FLAGS, extract_tools
from compare_borland_objects import INDY_COMMIT, INDY_ZIP_SHA, records
from compare_core import ARCHIVE_SHA
from compare_c_source import prepare_archive
from verify import EXP, read, sha, write


INTEL_SHA = "ebf9ae43bcfe368f06ea183521aec8af2d5f888c00f98b9629aac866720cf8b0"
PROFILES = (
    ("bcc32", COMPILER_SHA, FLAGS),
    ("bcc32i", INTEL_SHA, FLAGS),
    ("bcc32", COMPILER_SHA, tuple("-Od" if flag == "-O" else flag for flag in FLAGS)),
    ("bcc32", COMPILER_SHA, ("-4", *FLAGS[1:])),
)


def index(data, cursor):
    first = data[cursor]
    if first & 0x80:
        return ((first & 0x7f) << 8) | data[cursor + 1], cursor + 2
    return first, cursor + 1


def publics(obj):
    symbols = {}
    for tag, data in obj:
        if tag not in (0x90, 0x91):
            continue
        _, cursor = index(data, 0)
        segment, cursor = index(data, cursor)
        if segment == 0:
            cursor += 2
        width = 4 if tag == 0x91 else 2
        while cursor < len(data):
            end = cursor + 1 + data[cursor]
            name = data[cursor + 1:end].decode("ascii")
            offset = int.from_bytes(data[end:end + width], "little")
            _, cursor = index(data, end + width)
            assert name not in symbols
            symbols[name] = (segment, offset)
    return symbols


def fixup_locations(tag, data):
    cursor = 0
    while cursor < len(data):
        kind = data[cursor]
        cursor += 1
        if not kind & 0x80:
            method = (kind >> 2) & 7
            if not kind & 0x40 or method < 3:
                _, cursor = index(data, cursor)
            else:
                assert method in (4, 5, 6)
            continue
        yield ((kind & 3) << 8) | data[cursor]
        fixdat = data[cursor + 1]
        cursor += 2
        if not fixdat & 0x80:
            method = (fixdat >> 4) & 7
            if method < 3:
                _, cursor = index(data, cursor)
            else:
                assert method in (4, 5, 6)
        if not fixdat & 8:
            _, cursor = index(data, cursor)
        if not fixdat & 4:
            cursor += 4 if tag == 0x9d else 2
    assert cursor == len(data)


def wrapper(content):
    obj = list(records(content))
    (producer,) = (data[2:] for tag, data in obj if tag == 0x88 and data[:2] == b"\0\0")
    if producer[0] == len(producer) - 1:
        producer = producer[1:]
    symbols = publics(obj)
    segment, start = symbols["@deflateInit_"]
    next_segment, limit = symbols["@deflateInit2_"]
    assert next_segment == segment and start < limit

    window = []
    for number, (tag, data) in enumerate(obj):
        if tag not in (0xa0, 0xa1):
            continue
        data_segment, cursor = index(data, 0)
        width = 4 if tag == 0xa1 else 2
        offset = int.from_bytes(data[cursor:cursor + width], "little")
        raw = data[cursor + width:]
        if data_segment == segment and offset <= start < limit <= offset + len(raw):
            window.append((number, offset, raw[start - offset:limit - offset]))
    ((number, offset, block),) = window

    instructions = []
    end = start
    returned = False
    for insn in Cs(CS_ARCH_X86, CS_MODE_32).disasm(block, start):
        assert insn.address == end
        end += insn.size
        instructions.append(f"{insn.address - start:02x}  {insn.mnemonic} {insn.op_str}".rstrip())
        if insn.mnemonic == "ret":
            returned = True
            break
    assert returned

    relocations = []
    for tag, data in obj[number + 1:]:
        if tag in (0xa0, 0xa1, 0xa2, 0xa3, 0x8a, 0x8b):
            break
        if tag in (0x9c, 0x9d):
            relocations.extend(offset + loc - start for loc in fixup_locations(tag, data)
                               if start <= offset + loc < end)
    size = end - start
    return dict(producer=producer.decode("ascii"), segment=segment, start=start,
                next_symbol_offset=limit, body_size=size, body=block[:size].hex(),
                trailing_bytes=block[size:].hex(), instructions=instructions,
                fixup_offsets=sorted(relocations))


def compile_profile(root, compiler, archive, name, compiler_hash, flags, number):
    source = root / f"source-{number}"
    source.mkdir()
    prepare_archive(archive, source)
    program = compiler / "Bin" / (name + ".exe")
    assert sha(program.read_bytes()) == compiler_hash
    command = [str(program), *flags, "-I" + str(compiler / "Include"), "-c", "deflate.c"]
    subprocess.run(command, cwd=source, check=True, timeout=60)
    return wrapper((source / "deflate.obj").read_bytes())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("zlib_archive", type=Path)
    parser.add_argument("bc50_archive", type=Path)
    parser.add_argument("indy_archive", type=Path)
    parser.add_argument("--record", action="store_true")
    args = parser.parse_args()

    assert sha(args.zlib_archive.read_bytes()) == ARCHIVE_SHA
    assert sha(args.indy_archive.read_bytes()) == INDY_ZIP_SHA
    with zipfile.ZipFile(args.indy_archive) as bundle:
        assert bundle.comment.decode("ascii") == INDY_COMMIT
        (entry,) = (name for name in bundle.namelist() if name.endswith("/Indy 9/DEFLATE.OBJ"))
        reference = bundle.read(entry)
    expected = wrapper(reference)
    expected_bytes = bytes.fromhex(expected["body"])
    assert not expected["fixup_offsets"]

    results = []
    with tempfile.TemporaryDirectory(prefix="c3-zlib-omf-") as temp:
        root = Path(temp)
        compiler = root / "bc50"
        extract_tools(args.bc50_archive, compiler)
        for number, (name, compiler_hash, flags) in enumerate(PROFILES):
            observed = compile_profile(root, compiler, args.zlib_archive, name, compiler_hash, flags, number)
            actual = bytes.fromhex(observed["body"])
            first_difference = next((i for i, (a, b) in enumerate(zip(actual, expected_bytes)) if a != b),
                                    min(len(actual), len(expected_bytes)) if actual != expected_bytes else None)
            results.append(dict(compiler=name, compiler_sha256=compiler_hash, flags=list(flags),
                                first_difference=first_difference, wrapper=observed,
                                exact_match=actual == expected_bytes and not observed["fixup_offsets"]
                                and observed["next_symbol_offset"] - observed["start"]
                                == expected["next_symbol_offset"] - expected["start"]))

    report = dict(schema=1, symbol="@deflateInit_", zlib_source_sha256=ARCHIVE_SHA,
                  bc50_archive_sha256=BC50_ARCHIVE_SHA, indy_archive_sha256=INDY_ZIP_SHA,
                  reference_sha256=sha(reference), reference=expected, profiles=results)
    report_path = EXP / "init-omf-comparison.json"
    if args.record:
        write(report_path, report)
    assert read(report_path) == report
    for result in results:
        print(result["compiler"], " ".join(result["flags"]), result["exact_match"],
              result["first_difference"], result["wrapper"]["fixup_offsets"])


if __name__ == "__main__":
    main()
