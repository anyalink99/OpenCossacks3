"""Compile the zlib C core and replay every OMF contribution into a pinned image."""

import argparse
from collections import Counter
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import zipfile
import zlib

from compare_bc50_source import BC50_ARCHIVE_SHA, COMPILER_SHA, adapt, extract_tools
from compare_borland_objects import BORLAND_SOURCE, INDY_COMMIT, INDY_ZIP_SHA, OBJECTS, records
from compare_c_source import prepare_archive
from compare_core import ARCHIVE_SHA, TABLES, upstream_tables
from compare_core_omf import Object
from library_batch import map_entries
from verify import BINARY, DECOMP, EXP, RECOVERED, UNIT, image_bytes, load_pe, named_native
from verify import read, relocation_types, sha, stock, write


FLAGS = ("-3", "-a1", "-pr", "-O2", "-r-", "-k-", "-d")
NATIVE_BASES = {"_TEXT": 0x497D28, "_DATA": 0x8F3F90, "_BSS": 0x9000FC}
NATIVE_BRIDGES = {"_memset": 0x497738, "_memcpy": 0x497750}
EXPECTED_SIZES = {"_TEXT": 35080, "_DATA": 1740, "_BSS": 6532}
CODE_PADDING = (b"", b"\x90", b"\x8b\xc0", b"\x8d\x40\x00")
SMOKE_SIZES = (0, 1, 65537, 262177)


def compile_core(source, compiler):
    for name in OBJECTS:
        # BCC32 5.0 can schedule two instructions in trees.c differently when
        # earlier translation units are compiled by the same process.
        compile_unit(source, compiler, name)


def compile_unit(source, compiler, name):
    call = [str(compiler / "Bin/bcc32.exe"), *FLAGS, "-I" + str(compiler / "Include"), "-c", name + ".c"]
    subprocess.run(call, cwd=source, check=True, timeout=60)


def scheduling_probe(source, compiler):
    call = [str(compiler / "Bin/bcc32.exe"), *FLAGS, "-I" + str(compiler / "Include"), "-c",
            *(name + ".c" for name in OBJECTS)]
    subprocess.run(call, cwd=source, check=True, timeout=60, capture_output=True)
    return Object((source / "trees.obj").read_bytes())


def schedule_difference(batch, separate):
    batch_text, = (s for s in batch.segments[1:] if s.name == "_TEXT")
    separate_text, = (s for s in separate.segments[1:] if s.name == "_TEXT")
    assert batch_text.size == separate_text.size
    assert batch_text.fixups == separate_text.fixups
    offsets = sorted(i for i in batch_text.data if batch_text.data[i] != separate_text.data[i])
    assert offsets == list(range(0x1ba5, 0x1bab))
    first, second = (bytes(s.data[i] for i in offsets) for s in (batch_text, separate_text))
    assert first == second[3:] + second[:3]
    return dict(text_offset=offsets[0], batch=first.hex(), separate=second.hex())


def certify_objects(source, indy_archive):
    modules, evidence = {}, {}
    with zipfile.ZipFile(indy_archive) as bundle:
        assert bundle.comment.decode("ascii") == INDY_COMMIT
        for name in OBJECTS:
            (entry,) = (p for p in bundle.namelist() if p.endswith("/Indy 9/" + name.upper() + ".OBJ"))
            reference = bundle.read(entry)
            candidate = (source / (name + ".obj")).read_bytes()
            kept = [(tag, data) for tag, data in records(candidate) if tag != 0x88]
            assert kept == [(tag, data) for tag, data in records(reference) if tag != 0x88], name
            modules[name] = Object(candidate)
            evidence[name] = dict(indy_sha256=sha(reference), non_comment_payload_sha256=sha(b"".join(
                bytes([tag]) + len(data).to_bytes(2, "little") + data for tag, data in kept
            )), records=len(kept))
    return modules, evidence


def align4(size):
    return (size + 3) & ~3


def layout(modules):
    sizes = dict.fromkeys(EXPECTED_SIZES, 0)
    offsets = {}
    for name in OBJECTS:
        for number, section in enumerate(modules[name].segments[1:], 1):
            assert section.attributes == 0xA9 and set(section.data) == set(range(section.size))
            offset = align4(sizes[section.name])
            offsets[name, number] = offset
            sizes[section.name] = offset + section.size
    assert {name: align4(size) for name, size in sizes.items()} == EXPECTED_SIZES
    return offsets


def section_named(pe, name):
    segment, = (s for s in pe.sections if s.Name.rstrip(b"\0") == name)
    return segment


def carrier_bases(pe, detail_map, names):
    code_base = names["zlib.deflateinit_"]
    data_rva = section_named(pe, b"DATA").VirtualAddress
    data_origin = pe.OPTIONAL_HEADER.ImageBase + data_rva
    values = {"_TEXT": code_base}
    for omf, clazz, pe_name in (("_DATA", "DATA", "data"), ("_BSS", "BSS", "bss")):
        line = rf"^ 0002:([0-9A-F]+) ([0-9A-F]+) C={clazz}\s+S=\.{pe_name}\s+G=DGROUP\s+M=ZLib\s+ACBP=A9$"
        ((offset, size),) = re.findall(line, detail_map, re.M)
        assert int(size, 16) == EXPECTED_SIZES[omf] + 4
        # The Delphi unit contributes four bytes before the C objects.
        values[omf] = data_origin + int(offset, 16) + 4
    return values


def replay(modules, offsets, bases, bridges):
    buffers = {name: bytearray(size) for name, size in EXPECTED_SIZES.items()}
    symbols = dict(bridges)
    fixups = {name: {} for name in EXPECTED_SIZES}
    component_offsets = dict.fromkeys(EXPECTED_SIZES, 0)
    for name, obj in modules.items():
        for symbol, (number, offset) in obj.symbols.items():
            section = obj.segments[number]
            assert symbol not in symbols
            symbols[symbol] = bases[section.name] + offsets[name, number] + offset
    for name, obj in modules.items():
        for number, section in enumerate(obj.segments[1:], 1):
            key = section.name
            pos = offsets[name, number]
            if key == "_TEXT":
                previous = component_offsets[key]
                buffers[key][previous:pos] = CODE_PADDING[pos - previous]
            data = bytearray(section.data[i] for i in range(section.size))
            for field, fix in section.fixups.items():
                assert fix["frame"] == 5 and fix["frame_index"] is None and fix["displacement"] == 0
                if fix["target"] == 0:
                    target = obj.segments[fix["target_index"]]
                    assert 0 <= fix["addend"] < target.size
                    address = bases[target.name] + offsets[name, fix["target_index"]] + fix["addend"]
                else:
                    assert fix["target"] == 2
                    external = obj.external[fix["target_index"]]
                    address = symbols[external] + fix["addend"]
                va = bases[key] + pos + field
                assert va not in fixups[key]
                absolute = fix["segment_relative"]
                fixups[key][va] = (absolute, address)
                value = address if absolute else (address - va - 4) & 0xffffffff
                data[field:field + 4] = value.to_bytes(4, "little")
            buffers[key][pos:pos + section.size] = data
            component_offsets[key] = pos + section.size
    end = component_offsets["_TEXT"]
    buffers["_TEXT"][end:] = CODE_PADDING[EXPECTED_SIZES["_TEXT"] - end]
    return buffers, fixups, symbols


def certify_image(pe, bases, buffers, fixups):
    relocations = relocation_types(pe)
    evidence = {}
    for name, data in buffers.items():
        address = bases[name]
        end = address + len(data)
        expected = {field: 3 for field, (absolute, _) in fixups[name].items() if absolute}
        assert {p: kind for p, kind in relocations.items() if address <= p < end} == expected
        if name == "_BSS":
            physical = section_named(pe, b"BSS")
            rva = address - pe.OPTIONAL_HEADER.ImageBase
            assert not any(data) and physical.SizeOfRawData == 0
            assert physical.VirtualAddress <= rva <= rva + len(data) <= physical.VirtualAddress + physical.Misc_VirtualSize
        else:
            assert image_bytes(pe, address, len(data)) == data, name
        evidence[name] = dict(address=address, size=len(data), sha256=sha(data), relocations=len(expected),
                              relative_external_fixups=sum(not absolute for absolute, _ in fixups[name].values()))
    return evidence


def verify_native_symbols(symbols, map_symbols):
    matched = []
    for address, names in map_symbols.items():
        for name in names:
            if not name.startswith("zlib."):
                continue
            member = name.removeprefix("zlib.")
            hits = [symbol for symbol in symbols if symbol.lstrip("@").lower() == member]
            if hits:
                symbol, = hits
                assert symbols[symbol] == address, name
                matched.append(name)
    assert {"zlib.deflateinit_", "zlib._memset", "zlib._memcpy"} <= set(matched)
    return sorted(matched)


def make_carrier(project, source):
    for entry in (BORLAND_SOURCE, RECOVERED / UNIT / "ZlibProbe.dpr"):
        shutil.copyfile(entry, source / entry.name)
    config = stock.settings(read(RECOVERED / "project.json"))
    config.update(source_directory=source.name, entry_point="ZlibProbe.dpr", output_image="ZlibProbe.dll")
    pe = stock.base.carrier_compile.compile_carrier(project, config)
    map_text = (source / "build/ZlibProbe.map").read_text(encoding="latin1")
    symbols = {q["symbol"].lower(): q["address"] for q in map_entries(map_text, pe) if q["segment"] == 1}
    return pe, map_text, symbols


def run_smoke(project, source, label):
    config = stock.settings(read(RECOVERED / "project.json"))
    config.update(source_directory=source.name, entry_point="ZlibCoreSmoke.dpr", output_image="ZlibCoreSmoke.exe")
    stock.base.carrier_compile.compile_carrier(project, config)
    out = project / label
    out.mkdir()
    exe = source / "build/ZlibCoreSmoke.exe"
    process = subprocess.run([str(exe)], cwd=out, capture_output=True, text=True, timeout=30)
    if process.returncode:
        raise RuntimeError("Delphi stream smoke test failed:\n" + process.stdout + process.stderr)
    streams = {}
    for size in SMOKE_SIZES:
        data = bytes((i // 113) % 17 if i % 113 < 102 else (i * 13 + i // 5) & 0xff for i in range(size))
        for level in range(4):
            encoded = (out / f"stream-{size}-{level}.bin").read_bytes()
            assert zlib.decompress(encoded) == data
            streams[size, level] = encoded
    return streams


def smoke_source_edit(project, source, compiler):
    fixture = EXP / "ZlibCoreSmoke.dpr"
    shutil.copyfile(fixture, source / fixture.name)
    baseline = run_smoke(project, source, "unmodified-streams")
    path = source / "deflate.c"
    original = path.read_bytes()
    sentence = b"if (level == Z_DEFAULT_COMPRESSION) level = 6;"
    assert original.count(sentence) == 1
    path.write_bytes(original.replace(sentence, sentence.replace(b"= 6;", b"= 1;")))
    compile_unit(source, compiler, "deflate")
    edited = run_smoke(project, source, "edited-streams")
    changed = []
    for size in SMOKE_SIZES:
        assert edited[size, 2] == baseline[size, 1]
        assert all(edited[size, level] == baseline[size, level] for level in (0, 1, 3))
        if edited[size, 2] != baseline[size, 2]:
            changed.append(size)
    assert changed
    return dict(fixture_sha256=sha(fixture.read_bytes()), cases_per_variant=len(baseline),
                changed_default_level_streams=changed,
                baseline_streams={f"{size}/{level}": dict(size=len(data), sha256=sha(data))
                                  for (size, level), data in baseline.items()})


def verify(args):
    assert sha(args.zlib_archive.read_bytes()) == ARCHIVE_SHA
    assert sha(args.indy_archive.read_bytes()) == INDY_ZIP_SHA
    raw = (DECOMP / "game/cossacks.exe").read_bytes()
    assert sha(raw) == BINARY
    native = load_pe(raw)
    tables, _ = upstream_tables(args.zlib_archive)
    with tempfile.TemporaryDirectory(prefix="c3-exact-zlib-") as directory:
        project = Path(directory)
        compiler, source = project / "bc50", project / "source"
        source.mkdir()
        extract_tools(args.bc50_archive, compiler)
        prepare_archive(args.zlib_archive, source)
        changed = adapt(source)
        batch_trees = scheduling_probe(source, compiler)
        compile_core(source, compiler)
        modules, object_proof = certify_objects(source, args.indy_archive)
        batch_effect = schedule_difference(batch_trees, modules["trees"])
        offsets = layout(modules)
        carrier, map_text, names = make_carrier(project, source)
        bases = carrier_bases(carrier, map_text, names)
        cb, cf, _ = replay(modules, offsets, bases, {name: names["zlib." + name] for name in NATIVE_BRIDGES})
        carrier_proof = certify_image(carrier, bases, cb, cf)
        stream_proof = smoke_source_edit(project, source, compiler)

    rebuilt, fixups, symbols = replay(modules, offsets, NATIVE_BASES, NATIVE_BRIDGES)
    native_proof = certify_image(native, NATIVE_BASES, rebuilt, fixups)
    matching_symbols = verify_native_symbols(symbols, named_native())
    for name, address in TABLES.items():
        offset = address - NATIVE_BASES["_DATA"]
        assert rebuilt["_DATA"][offset:offset + len(tables[name])] == tables[name]

    # Replay the file-backed ranges over poisoned slots so this check cannot pass
    # merely by reading the original bytes from the EXE.
    image = bytearray(raw)
    for name in ("_TEXT", "_DATA"):
        start = native.get_offset_from_rva(NATIVE_BASES[name] - native.OPTIONAL_HEADER.ImageBase)
        end = start + len(rebuilt[name])
        image[start:end] = b"\xcc" * (end - start)
        assert image[start:end] != raw[start:end]
        image[start:end] = rebuilt[name]
    assert image == raw
    delphi_config = stock.settings(read(RECOVERED / "project.json"))
    return dict(flags=list(FLAGS), zlib_archive_sha256=ARCHIVE_SHA, indy_archive_sha256=INDY_ZIP_SHA,
                bc50_archive_sha256=BC50_ARCHIVE_SHA, compiler_sha256=COMPILER_SHA,
                delphi_compiler_sha256=delphi_config["compiler_sha256"], delphi_zlib_sha256=sha(BORLAND_SOURCE.read_bytes()),
                binary_sha256=BINARY, edited_source_sha256=changed, objects=object_proof,
                carrier=carrier_proof, native=native_proof, native_symbols=matching_symbols, streams=stream_proof,
                trees_batch_schedule=batch_effect,
                source_file_bytes_replayed=EXPECTED_SIZES["_TEXT"] + EXPECTED_SIZES["_DATA"],
                virtual_zero_bytes_verified=EXPECTED_SIZES["_BSS"], source_credit=0), image


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("zlib_archive", type=Path)
    parser.add_argument("bc50_archive", type=Path)
    parser.add_argument("indy_archive", type=Path)
    parser.add_argument("--record", action="store_true")
    parser.add_argument("--output", type=Path, help="Write a new local EXE with the replayed C core")
    args = parser.parse_args()
    report, image = verify(args)
    path = EXP / "exact-c-core-proof.json"
    if args.record:
        write(path, report)
    assert read(path) == report
    if args.output:
        with args.output.open("xb") as out:
            out.write(image)
    print(f"Nine exact OMF payloads, {report['source_file_bytes_replayed']} replayed bytes and "
          f"{report['virtual_zero_bytes_verified']} verified virtual zero bytes")


if __name__ == "__main__":
    main()
