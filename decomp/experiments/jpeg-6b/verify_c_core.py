"""Compile the Delphi 7 IJG C sources and replay their OMF contributions."""

import argparse
from collections import Counter
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile


EXPERIMENT = Path(__file__).resolve().parent
sys.path.insert(0, str(EXPERIMENT.parent / "zlib-104"))
from compare_borland_objects import records
from compare_core_omf import Object
from library_batch import map_entries
from verify import BINARY, DECOMP, RECOVERED, image_bytes, load_pe, named_native, read
from verify import relocation_types, sha, stock, write
from verify_exact_c_core import CODE_PADDING, align4


REFERENCE = RECOVERED / "pascal-fast-script-98aa"
FLAGS = ("-3", "-a4", "-pr", "-O2", "-k-", "-d")
NATIVE_CODE = 0x4D440C
NATIVE_DATA = 0x8F4EB0
SIZES = {"_TEXT": 72916, "_DATA": 2172}
PROBE = "ScriptProbe98aa"


def require_hash(path, expected):
    actual = sha(path.read_bytes())
    if actual != expected:
        raise ValueError(f"SHA-256 mismatch for {path}: {actual}")


def compile_unit(compiler, headers, source, unit):
    args = [str(compiler), *FLAGS, "-I" + str(headers), "-c", unit + ".c"]
    result = subprocess.run(args, cwd=source, capture_output=True, text=True, errors="replace", timeout=60)
    if result.returncode:
        raise RuntimeError(f"BCC32 failed for {unit}:\n{result.stdout}{result.stderr}")


def compile_and_compare(compiler, headers, source, inputs):
    units = re.findall(r"(?i)\{\$L (\w+)\.obj\}", (REFERENCE / "jpeg.pas").read_text(encoding="latin1"))
    assert len(units) == len(set(units)) == 43
    manifest = read(REFERENCE / "upstream.json")["sources"]
    modules, evidence = {}, {}
    for unit in units:
        compile_unit(compiler, headers, source, unit)
        name = unit + ".obj"
        ref = REFERENCE / name
        require_hash(ref, manifest[name]["sha256"])
        ref_records = list(records(ref.read_bytes()))
        object_data = (source / name).read_bytes()
        built_records = list(records(object_data))
        for entries in (ref_records, built_records):
            assert [part for tag, part in entries if tag == 0x88 and part[:2] == b"\0\0"] == [
                b"\0\0\x0fBorland C++ 5.6"
            ]
        kept = [(tag, payload) for tag, payload in built_records if tag != 0x88]
        assert kept == [(tag, payload) for tag, payload in ref_records if tag != 0x88], name
        module = Object(object_data)
        modules[unit] = module
        evidence[unit] = dict(source_sha256=inputs[unit + ".c"], reference_sha256=manifest[name]["sha256"],
                              non_comment_records=len(kept),
                              text_bytes=next(s.size for s in module.segments[1:] if s.name == "_TEXT"))
    return modules, evidence


def layout(modules):
    tails = dict.fromkeys(SIZES, 0)
    contributions, publics = [], {}
    positions = {}
    for unit, obj in modules.items():
        for number, section in enumerate(obj.segments[1:], 1):
            assert section.attributes == 0xA9 and set(section.data) == set(range(section.size))
            if section.name == "_BSS":
                assert not section.size and not section.fixups
                continue
            kind = section.name
            at = align4(tails[kind])
            positions[unit, number] = (kind, at)
            contributions.append((obj, unit, number, at))
            tails[kind] = at + section.size
        for name, (number, offset) in obj.symbols.items():
            kind, at = positions[unit, number]
            assert name not in publics
            publics[name] = (kind, at + offset)
    assert {name: align4(tail) for name, tail in tails.items()} == SIZES
    return contributions, positions, publics


def bridge_names(contributions, publics):
    names = set()
    for obj, _, number, _ in contributions:
        for fix in obj.segments[number].fixups.values():
            if fix["target"] == 2:
                name = obj.external[fix["target_index"]]
                if name not in publics:
                    names.add(name)
    assert names == {"__ftol", "_fflush", "_fread", "_free", "_fwrite", "_malloc", "_memcpy", "_memset"}
    return names


def data_base(pe, code_base, contributions, positions):
    values = Counter()
    for obj, unit, number, start in contributions:
        section = obj.segments[number]
        assert section.name == "_TEXT" or not section.fixups
        for field, fix in section.fixups.items():
            if fix["target"] != 0:
                continue
            kind, offset = positions[unit, fix["target_index"]]
            if kind == "_DATA":
                assert fix["segment_relative"] and fix["displacement"] == 0
                raw = image_bytes(pe, code_base + start + field, 4)
                values[int.from_bytes(raw, "little") - offset - fix["addend"]] += 1
    (start,) = values.keys()
    return start, values[start]


def replay(pe, bases, bridges, contributions, positions, publics):
    buffers = {name: bytearray(size) for name, size in SIZES.items()}
    tails = dict.fromkeys(SIZES, 0)
    counts = Counter()
    absolute_fields = {}
    symbols = {name: bases[section] + offset for name, (section, offset) in publics.items()} | bridges
    for obj, unit, number, start in contributions:
        section = obj.segments[number]
        kind = section.name
        if kind == "_TEXT":
            buffers[kind][tails[kind]:start] = CODE_PADDING[start - tails[kind]]
        data = bytearray(section.data[i] for i in range(section.size))
        for field, fix in section.fixups.items():
            assert fix["frame"] == 5 and fix["frame_index"] is None and fix["displacement"] == 0
            if fix["target"] == 0:
                assert 0 <= fix["addend"] < obj.segments[fix["target_index"]].size
                target_kind, offset = positions[unit, fix["target_index"]]
                target = bases[target_kind] + offset + fix["addend"]
            else:
                assert fix["target"] == 2
                target = symbols[obj.external[fix["target_index"]]] + fix["addend"]
            address = bases[kind] + start + field
            if fix["segment_relative"]:
                assert address not in absolute_fields
                absolute_fields[address] = 3
                value = target
                counts["absolute"] += 1
            else:
                assert kind == "_TEXT" and fix["target"] == 2 and data[field - 1] == 0xe8
                value = (target - address - 4) & 0xffffffff
                counts["relative"] += 1
            data[field:field + 4] = value.to_bytes(4, "little")
        buffers[kind][start:start + section.size] = data
        tails[kind] = start + section.size
    buffers["_TEXT"][tails["_TEXT"]:] = CODE_PADDING[SIZES["_TEXT"] - tails["_TEXT"]]

    relocs = relocation_types(pe)
    assert {address: kind for address, kind in relocs.items()
            if any(bases[name] <= address < bases[name] + SIZES[name] for name in SIZES)} == absolute_fields
    result = {}
    for name, data in buffers.items():
        expected = image_bytes(pe, bases[name], len(data))
        if data != expected:
            first = next(i for i, (x, y) in enumerate(zip(data, expected)) if x != y)
            raise ValueError(f"JPEG {name} replay differs at {bases[name] + first:#x}")
        result[name] = dict(address=bases[name], size=len(data), sha256=sha(data))
    return buffers, dict(layout=result, relocations=dict(counts)), symbols


def carrier_config(entry, output):
    config = stock.settings(read(RECOVERED / "project.json"))
    config.update(source_directory="source", entry_point=entry, output_image=output)
    return config


def carrier(project, source, contributions, positions, publics, bridge_symbols):
    pinned = read(REFERENCE / "upstream.json")["sources"]
    for name in ("jpeg.pas", "JConsts.pas", PROBE + ".dpr"):
        if name in pinned:
            require_hash(REFERENCE / name, pinned[name]["sha256"])
        shutil.copyfile(REFERENCE / name, source / name)
    config = carrier_config(PROBE + ".dpr", PROBE + ".dll")
    pe = stock.base.carrier_compile.compile_carrier(project, config)
    detail = (source / "build" / (PROBE + ".map")).read_text(encoding="latin1")
    names = {q["symbol"].lower(): q["address"] for q in map_entries(detail, pe)}
    code = names["jpeg.jpeg_createdecompress"]
    data, witnesses = data_base(pe, code, contributions, positions)
    bridges = {name: names["jpeg." + name] for name in bridge_symbols}
    _, proof, _ = replay(pe, {"_TEXT": code, "_DATA": data}, bridges, contributions, positions, publics)
    proof.update(data_anchor_fixups=witnesses, compiler_sha256=config["compiler_sha256"], bridges=bridges)
    return proof


def native_replay(raw, contributions, positions, publics, bridge_symbols):
    pe = load_pe(raw)
    native = {name[5:].lstrip("@"): va for va, names in named_native().items()
              for name in names if name.startswith("jpeg.")}
    assert native["jpeg_createdecompress"] == NATIVE_CODE
    assert native["finalization"] == NATIVE_CODE + SIZES["_TEXT"]
    data, witnesses = data_base(pe, NATIVE_CODE, contributions, positions)
    assert data == NATIVE_DATA
    bridges = {name: native[name] for name in bridge_symbols}
    bases = {"_TEXT": NATIVE_CODE, "_DATA": NATIVE_DATA}
    payloads, proof, symbols = replay(pe, bases, bridges, contributions, positions, publics)
    public_matches = []
    for name, address in symbols.items():
        key = name.lstrip("@").lower()
        if key in native:
            assert native[key] == address, key
            public_matches.append(key)
    proof.update(data_anchor_fixups=witnesses, named_symbol_matches=sorted(public_matches), bridges=bridges)

    image = bytearray(raw)
    for name, payload in payloads.items():
        offset = pe.get_offset_from_rva(bases[name] - pe.OPTIONAL_HEADER.ImageBase)
        end = offset + len(payload)
        image[offset:end] = b"\xcc" * len(payload)
        assert image[offset:end] != raw[offset:end]
        image[offset:end] = payload
    assert image == raw
    return image, proof


def frame_header(data):
    assert data.startswith(b"\xff\xd8") and data.endswith(b"\xff\xd9")
    cursor = 2
    while cursor < len(data):
        assert data[cursor] == 0xff
        marker = data[cursor + 1]
        length = int.from_bytes(data[cursor + 2:cursor + 4], "big")
        assert 2 <= length <= len(data) - cursor - 2
        if marker in (0xc0, 0xc2):
            fields = data[cursor + 4:cursor + 2 + length]
            assert len(fields) >= 6 and fields[0] == 8
            return (marker, int.from_bytes(fields[3:5], "big"), int.from_bytes(fields[1:3], "big"), fields[5])
        cursor += 2 + length
    raise ValueError("Generated JPEG has no SOF marker")


def run_smoke(project, source, label):
    fixture = "JpegCoreSmoke"
    config = carrier_config(fixture + ".dpr", fixture + ".exe")
    stock.base.carrier_compile.compile_carrier(project, config)
    out = project / label
    out.mkdir()
    exe = source / "build" / (fixture + ".exe")
    process = subprocess.run([str(exe)], cwd=out, capture_output=True, text=True, timeout=30)
    if process.returncode:
        raise RuntimeError(f"Delphi JPEG smoke test failed:\n{process.stdout}{process.stderr}")
    images = {}
    for mode in range(3):
        for quality in (25, 85):
            data = (out / f"image-{mode}-{quality}.jpg").read_bytes()
            assert frame_header(data) == (0xc2 if mode == 1 else 0xc0, 97, 65, 1 if mode == 2 else 3)
            images[mode, quality] = data
    return images


def prove_source_edit(project, source, compiler, headers):
    fixture = EXPERIMENT / "JpegCoreSmoke.dpr"
    shutil.copyfile(fixture, source / fixture.name)
    original = run_smoke(project, source, "baseline-jpeg")
    path = source / "jcparam.c"
    data = path.read_bytes()
    a = b"quality = jpeg_quality_scaling(quality);"
    b = b"quality = jpeg_quality_scaling(quality == 25 ? 85 : quality);"
    assert data.count(a) == 1
    path.write_bytes(data.replace(a, b))
    compile_unit(compiler, headers, source, "jcparam")
    edited = run_smoke(project, source, "edited-jpeg")
    for mode in range(3):
        assert original[mode, 25] != original[mode, 85]
        assert edited[mode, 25] == edited[mode, 85] == original[mode, 85]
    return dict(fixture_sha256=sha(fixture.read_bytes()), cases_per_build=len(original),
                edited_modes=["baseline_color", "progressive_color", "baseline_grayscale"],
                baseline_results={f"{mode}/{quality}": dict(size=len(data), sha256=sha(data))
                                  for (mode, quality), data in original.items()})


def verify(args):
    inputs = read(EXPERIMENT / "source-inputs.json")
    compiler = args.toolchain.resolve() / "Bin/bcc32.exe"
    headers = args.toolchain.resolve() / "Include"
    require_hash(compiler, inputs["bcc32_sha256"])
    for name, digest in inputs["headers"].items():
        require_hash(headers / name, digest)
    raw = (DECOMP / "game/cossacks.exe").read_bytes()
    assert sha(raw) == BINARY
    with tempfile.TemporaryDirectory(prefix="c3-exact-jpeg-") as directory:
        project = Path(directory)
        source = project / "source"
        source.mkdir()
        for name, digest in inputs["jpeg_sources"].items():
            path = args.jpeg_sources / name
            require_hash(path, digest)
            shutil.copyfile(path, source / name)
        modules, objects = compile_and_compare(compiler, headers, source, inputs["jpeg_sources"])
        contributions, positions, publics = layout(modules)
        bridge_symbols = bridge_names(contributions, publics)
        linked = carrier(project, source, contributions, positions, publics, bridge_symbols)
        image, native = native_replay(raw, contributions, positions, publics, bridge_symbols)
        smoke = prove_source_edit(project, source, compiler, headers)
    return dict(flags=list(FLAGS), inputs_sha256=sha((EXPERIMENT / "source-inputs.json").read_bytes()),
                native_sha256=BINARY, objects=objects, carrier=linked, native=native, smoke=smoke,
                source_bytes_replayed=sum(SIZES.values()), source_credit=0), image


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("jpeg_sources", type=Path)
    parser.add_argument("toolchain", type=Path)
    parser.add_argument("--record", action="store_true")
    parser.add_argument("--output", type=Path, help="Write a local EXE containing the replayed IJG core")
    args = parser.parse_args()
    proof, image = verify(args)
    path = EXPERIMENT / "proof.json"
    if args.record:
        write(path, proof)
    assert read(path) == proof
    if args.output:
        with args.output.open("xb") as out:
            out.write(image)
    print(f"43 exact OMF payloads; {proof['source_bytes_replayed']} bytes replayed into the pinned EXE")


if __name__ == "__main__":
    main()
