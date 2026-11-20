"""Compile upstream zlib 1.0.4 with Borland and compare it to the pinned game."""

import argparse
import os
from pathlib import Path
import re
import subprocess
import tarfile
import tempfile

from verify import BINARY, DECOMP, EXP, INDEX, named_native, read, write
from compare_core import ARCHIVE_SHA, TABLES, upstream_tables
from address_link import LinkFailure, address_fields, decode, has_relocation
from address_link import image_bytes, load_pe, prove_body, sha


BORLAND_ARCHIVE_SHA = "433b44741f07f2ad673eb936511d498c5a6b7f260f98c4d9a6da70c41a56d855"
COMPILER_SHA = "e7f7853e8c71b120839fab6505516799ec0d4bd9ae0797dcf00a1a6656ab1e5b"
LINKER_SHA = "ba9f744ed5328a7e76f54f2bbf0064cae72103da157e66cf1b4751c9c1f8d5b0"
UNITS = ("adler32", "compress", "crc32", "deflate", "gzio", "infblock",
         "infcodes", "inffast", "inflate", "inftrees", "infutil", "trees", "uncompr", "zutil")
PROFILES = {"unoptimized": ("-Od",), "esp_frame": ("-O", "-r-")}
REQUIRED = ("deflateinit_", "deflate", "deflateend", "inflateinit_", "inflate", "inflateend", "inflatereset")


def prepare_archive(archive, branch):
    with tarfile.open(archive) as source:
        for member in source.getmembers():
            name = Path(member.name)
            if member.isfile() and name.parent.as_posix() == "zlib-1.0.4" and name.suffix in (".c", ".h"):
                (branch/name.name).write_bytes(source.extractfile(member).read())
    sample = (branch/"example.c").read_bytes()
    assert sample.count(b"int  main ") == sample.count(b"int main(") == 1
    # Borland's console startup calls main with cdecl. The core uses register ABI.
    sample = sample.replace(b"int  main ", b"int __cdecl main ").replace(b"int main(", b"int __cdecl main(")
    (branch/"probe_example.c").write_bytes(sample)


def build(branch, bcc, options):
    env = os.environ.copy()
    env["PATH"] = str(bcc/"Bin") + os.pathsep + env["PATH"]
    flags = ("-3", "-a4", "-pr", *options, "-k-", "-d", "-M")
    command = [str(bcc/"Bin/bcc32.exe"), *flags, "-etarget.exe",
               "-I"+str(bcc/"Include"), "-L"+str(bcc/"Lib"),
               *(name+".c" for name in UNITS), "probe_example.c"]
    result = subprocess.run(command, cwd=branch, env=env, capture_output=True, text=True, timeout=60)
    print(result.stdout + result.stderr, end="", flush=True)
    result.check_returncode()
    test = subprocess.run([str(branch/"target.exe")], cwd=branch, check=True,
                          capture_output=True, text=True, timeout=15)
    pe = load_pe((branch/"target.exe").read_bytes())
    assert pe.FILE_HEADER.Machine == 0x14C
    (segment,) = (s for s in pe.sections if s.Characteristics & 0x20)
    code_base = pe.OPTIONAL_HEADER.ImageBase + segment.VirtualAddress
    text = (branch/"target.map").read_text(encoding="ascii")
    assert re.search(r"^ 0001:%08X [0-9A-F]+H _TEXT\s+CODE$" % code_base, text, re.M)
    names = {}
    for offset, name in set(re.findall(r"^ 0001:([0-9A-F]+)\s+(\S+)\s*$", text, re.M)):
        key = name.lower()
        va = code_base + int(offset, 16)
        assert key not in names or names[key] == va
        names[key] = va
    return pe, names, flags, test.stdout.splitlines()


def compare_bodies(pe, names, native, natives, index):
    bindings = {names[name]: va for name, va in natives.items() if name in names}
    map_roots = sorted(set(names.values()))
    rows = []
    for name, va in sorted(natives.items(), key=lambda row: row[1]):
        if name not in names:
            continue
        at = names[name]
        chunk_rows = index.get(str(va), {}).get("chunks", [])
        if not chunk_rows or chunk_rows[0]["start"] != va:
            continue
        size = chunk_rows[0]["end"] - va
        upper = next(address for address in map_roots if address > at)
        # The next MAP public caps the comparison, even when the native body is larger.
        cb = image_bytes(pe, at, min(size, upper-at))
        nb = image_bytes(native, va, size)
        row = dict(name=name, native_va=va, compiled_va=at, native_size=size, compiled_map_upper=upper,
                   native_sha256=sha(nb), compared_compiled_sha256=sha(cb), compared_size=len(cb),
                   first_raw_difference=next((i for i, (a, b) in enumerate(zip(cb, nb)) if a != b), None),
                   raw_bytes_equal=cb == nb)
        if len(chunk_rows) == 1:
            try:
                row["patches"] = prove_body(cb, at, pe, nb, va, native, bindings)
                row["result"] = "exact"
            except LinkFailure as failure:
                row["result"] = failure.reason
                row["detail"] = str(failure)
        else:
            row["result"] = "native_discontiguous_extent"
            row["native_chunks"] = chunk_rows
        row["compiled_prefix"] = cb[:32].hex()
        row["native_prefix"] = nb[:32].hex()
        rows.append(row)
    assert set(REQUIRED).issubset(r["name"] for r in rows)
    return rows


def compare_tables(pe, names, native, expected):
    at = names["inflate_trees_fixed"]
    upper = min(address for address in names.values() if address > at)
    # Read only instruction-backed relocation fields in the named MAP interval.
    refs = {f.target: at+f.offset for f in
            address_fields(decode(image_bytes(pe, at, upper-at), at), at, pe) if not f.relative}
    rows = []
    for name, lo in TABLES.items():
        value = expected[name]
        matches = []
        for target in refs:
            section = pe.get_section_by_rva(target-pe.OPTIONAL_HEADER.ImageBase)
            if section and section.SizeOfRawData and (
                    target-pe.OPTIONAL_HEADER.ImageBase+len(value) <= section.VirtualAddress+section.SizeOfRawData):
                if image_bytes(pe, target, len(value)) == value:
                    matches.append(target)
        addr, = matches
        assert not has_relocation(pe, addr, len(value)) and not has_relocation(native, lo, len(value))
        assert image_bytes(native, lo, len(value)) == value
        rows.append(dict(name=name, compiled_va=addr, compiled_reference_field=refs[addr],
                         native_va=lo, size=len(value), sha256=sha(value)))
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("zlib_archive", type=Path)
    parser.add_argument("borland_archive", type=Path)
    parser.add_argument("--seven-zip", type=Path, default=Path("C:/Program Files/7-Zip/7z.exe"))
    parser.add_argument("--record", action="store_true")
    args = parser.parse_args()
    assert sha(args.borland_archive.read_bytes()) == BORLAND_ARCHIVE_SHA
    expected, source_hash = upstream_tables(args.zlib_archive)
    native_bytes = (DECOMP/"game/cossacks.exe").read_bytes()
    index_path = DECOMP/"reference/native_ranges.json"
    assert sha(native_bytes) == BINARY and sha(index_path.read_bytes()) == INDEX
    native = load_pe(native_bytes)
    index = read(index_path)["ranges"]
    natives = {symbol[5:]:va for va, symbols in named_native().items() for symbol in symbols
               if symbol.startswith("zlib.") and 0x497D28 <= va < 0x4A0630}
    reports = {}
    with tempfile.TemporaryDirectory(prefix="c3-zlib-c-") as temp:
        root = Path(temp)
        bcc = root/"bcc55"
        subprocess.run([str(args.seven_zip), "x", "-y", f"-o{bcc}", str(args.borland_archive.resolve())],
                       check=True, capture_output=True, timeout=30)
        assert sha((bcc/"Bin/bcc32.exe").read_bytes()) == COMPILER_SHA
        assert sha((bcc/"Bin/ilink32.exe").read_bytes()) == LINKER_SHA
        for profile, options in PROFILES.items():
            branch = root/profile
            branch.mkdir()
            prepare_archive(args.zlib_archive, branch)
            pe, names, flags, test = build(branch, bcc, options)
            bodies = compare_bodies(pe, names, native, natives, index)
            tables = compare_tables(pe, names, native, expected)
            reports[profile] = dict(flags=flags, upstream_example=test, functions=bodies, tables=tables,
                                    required_api_exact=all(r["result"]=="exact" for r in bodies if r["name"] in REQUIRED))
            matches = [r for r in bodies if r["result"] == "exact"]
            print(f"{profile}: {len(matches)}/{len(bodies)} exact functions, {len(tables)} equal tables", flush=True)
    report = dict(schema=1, source_archive_sha256=ARCHIVE_SHA, upstream_inftrees_sha256=source_hash,
                  borland_archive_sha256=BORLAND_ARCHIVE_SHA, compiler_sha256=COMPILER_SHA,
                  linker_sha256=LINKER_SHA, binary_sha256=BINARY, index_sha256=INDEX,
                  profiles=reports, source_credit=0)
    # Tuples serialize as arrays. Normalize before comparing the recorded evidence.
    for profile in reports.values():
        profile["flags"] = list(profile["flags"])
    path = EXP/"c-source-comparison.json"
    if args.record:
        assert not path.exists()
        write(path, report)
    else:
        assert read(path) == report


if __name__ == "__main__":
    main()
