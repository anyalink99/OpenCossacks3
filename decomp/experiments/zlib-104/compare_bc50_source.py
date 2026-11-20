"""Test upstream and Delphi-adapted zlib 1.0.4 using archived Borland C++ 5.0."""

import argparse
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import zipfile

from verify import BINARY, DECOMP, EXP, INDEX, RECOVERED, UNIT, named_native, read, stock, write
from address_link import load_pe, sha
from compare_borland_objects import BORLAND_SOURCE, OBJECTS
from compare_c_source import UNITS, compare_bodies, compare_tables, prepare_archive
from compare_core import ARCHIVE_SHA, upstream_tables
from library_batch import map_entries


BC50_COMMIT = "68856aab0269a3f2ccc314c2b54380ed3979bf12"
BC50_ARCHIVE_SHA = "4b11deed8d1266c26744fc38047d68a00a1b6607549a92285deea336e70b7745"
COMPILER_SHA = "30740914bef525244166b5920cb404f27b3f7ef875c091f1088d8b47ac491ee5"
LINKER_SHA = "811f05efdf6e7c3b3a18f3783f1690dca56c6351b698491bac809fbbb354c616"
FLAGS = ("-3", "-a4", "-pr", "-O", "-r-", "-k-", "-d")


def extract_tools(archive, out):
    assert sha(archive.read_bytes()) == BC50_ARCHIVE_SHA
    with zipfile.ZipFile(archive) as bundle:
        assert bundle.comment.decode("ascii") == BC50_COMMIT
        for entry in bundle.infolist():
            parts = Path(entry.filename).parts
            if entry.is_dir() or len(parts) < 3 or parts[1].lower() not in ("bin", "include", "lib"):
                continue
            assert all(p not in ("..", ".", "\\", "/") for p in parts)
            path = out.joinpath(*parts[1:])
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(bundle.read(entry))
    assert sha((out/"Bin/bcc32.exe").read_bytes()) == COMPILER_SHA
    assert sha((out/"Bin/tlink32.exe").read_bytes()) == LINKER_SHA


def bcc_compile(folder, bcc, args):
    env = os.environ.copy()
    env["PATH"] = str(bcc/"Bin") + os.pathsep + env["PATH"]
    command = [str(bcc/"Bin/bcc32.exe"), *FLAGS, "-I"+str(bcc/"Include"),
               "-L"+str(bcc/"Lib"), *args]
    result = subprocess.run(command, cwd=folder, env=env, capture_output=True, text=True, timeout=60)
    print(result.stdout + result.stderr, end="", flush=True)
    result.check_returncode()


def upstream(folder, bcc):
    bcc_compile(folder, bcc, ["-M", "-etarget.exe", *(n+".c" for n in UNITS), "probe_example.c"])
    test = subprocess.run([str(folder/"target.exe")], cwd=folder, check=True,
                          capture_output=True, text=True, timeout=15)
    pe = load_pe((folder/"target.exe").read_bytes())
    (section,) = (s for s in pe.sections if s.Characteristics & 0x20)
    base = pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress
    text = (folder/"target.map").read_text(encoding="ascii")
    assert re.search(r"^ 0001:00000000 [0-9A-F]+H _TEXT\s+CODE$", text, re.M)
    names = {}
    for offset, name in re.findall(r"^ 0001:([0-9A-F]+)\s+(\S+)\s*$", text, re.M):
        key, va = name.removeprefix("@").lower(), base+int(offset, 16)
        assert names.setdefault(key, va) == va
    return pe, names, test.stdout.splitlines()


def adapt(folder):
    # The linked Delphi objects use callbacks supplied by the Pascal wrappers.
    # The native deflateInit2_ rejects missing callbacks with Z_MEM_ERROR.
    changes = (
        ("deflate.c",
         r"if \(strm->zalloc == Z_NULL\) \{.*?if \(strm->zfree == Z_NULL\) strm->zfree = zcfree;",
         "if (strm->zalloc == Z_NULL || strm->zfree == Z_NULL) return Z_MEM_ERROR;"),
        ("inflate.c",
         r"if \(z->zalloc == Z_NULL\)\s*\{.*?if \(z->zfree == Z_NULL\) z->zfree = zcfree;\s*",
         ""),
        # Delphi's deflate object points each error message reference at one
        # literal space, and has no external z_errmsg reference.
        ("zutil.h", r"#define ERR_MSG\(err\) z_errmsg\[Z_NEED_DICT-\(err\)\]",
         '#define ERR_MSG(err) " "'),
    )
    hashes = {}
    for filename, pattern, replacement in changes:
        path = folder/filename
        data, count = re.subn(pattern.encode(), replacement.encode(), path.read_bytes(), flags=re.S)
        assert count == 1
        path.write_bytes(data)
        hashes[filename] = sha(data)
    return hashes


def delphi_candidate(project, folder, bcc):
    bcc_compile(folder, bcc, ["-c", *(n+".c" for n in OBJECTS)])
    shutil.copyfile(BORLAND_SOURCE, folder/"ZLib.pas")
    shutil.copyfile(RECOVERED/UNIT/"ZlibProbe.dpr", folder/"ZlibProbe.dpr")
    config = stock.settings(read(RECOVERED/"project.json"))
    config.update(source_directory=folder.name, entry_point="ZlibProbe.dpr", output_image="ZlibProbe.dll")
    pe = stock.base.carrier_compile.compile_carrier(project, config)
    text = (folder/"build/ZlibProbe.map").read_text(encoding="latin-1")
    names = {q["symbol"][5:].lower():q["address"] for q in map_entries(text, pe)
             if q["segment"] == 1 and q["symbol"].lower().startswith("zlib.")}
    return pe, names


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("zlib_archive", type=Path)
    parser.add_argument("bc50_archive", type=Path)
    parser.add_argument("--record", action="store_true")
    args = parser.parse_args()
    expected, source_hash = upstream_tables(args.zlib_archive)
    native_bytes = (DECOMP/"game/cossacks.exe").read_bytes()
    index_path = DECOMP/"reference/native_ranges.json"
    assert sha(native_bytes) == BINARY and sha(index_path.read_bytes()) == INDEX
    native = load_pe(native_bytes)
    index = read(index_path)["ranges"]
    natives = {symbol[5:]:va for va, symbols in named_native().items() for symbol in symbols
               if symbol.startswith("zlib.") and 0x497D28 <= va < 0x4A0630}
    with tempfile.TemporaryDirectory(prefix="c3-bc50-") as temp:
        root = Path(temp)
        compiler = root/"bc50"
        extract_tools(args.bc50_archive, compiler)
        folder = root/"upstream"
        folder.mkdir()
        prepare_archive(args.zlib_archive, folder)
        pe, names, test = upstream(folder, compiler)
        plain = dict(functions=compare_bodies(pe, names, native, natives, index),
                     tables=compare_tables(pe, names, native, expected), upstream_example=test)
        folder = root/"adapted"
        folder.mkdir()
        prepare_archive(args.zlib_archive, folder)
        changed = adapt(folder)
        pe, names = delphi_candidate(root, folder, compiler)
        adapted = dict(functions=compare_bodies(pe, names, native, natives, index),
                       tables=compare_tables(pe, names, native, expected), modified_source_sha256=changed)
    report = dict(schema=1, flags=list(FLAGS), zlib_source_sha256=ARCHIVE_SHA, upstream_inftrees_sha256=source_hash,
                  bc50_commit=BC50_COMMIT, bc50_archive_sha256=BC50_ARCHIVE_SHA, compiler_sha256=COMPILER_SHA,
                  linker_sha256=LINKER_SHA, binary_sha256=BINARY, index_sha256=INDEX,
                  upstream=plain, reconstructed_delphi_adaptation=adapted, source_credit=0)
    path = EXP/"bc50-source-comparison.json"
    if args.record:
        assert not path.exists()
        write(path, report)
    else:
        assert report == read(path)
    for label, rows in (("upstream", plain), ("adapted", adapted)):
        exact = [r for r in rows["functions"] if r["result"] == "exact"]
        print(f"{label}: {len(exact)}/{len(rows['functions'])} exact, {sum(r['native_size'] for r in exact)} bytes.")


if __name__ == "__main__":
    main()
