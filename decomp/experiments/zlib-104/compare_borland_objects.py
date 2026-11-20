"""Identify and relink the historical zlib objects distributed with Indy 9."""

import argparse
from datetime import date
from pathlib import Path
import re
import shutil
import struct
import tempfile
import zipfile

from verify import BINARY, DECOMP, EXP, INDEX, RECOVERED, UNIT, named_native, read, stock, write
from address_link import image_bytes, load_pe, relocation_types, sha
from compare_core import TABLES
from library_batch import map_entries


INDY_COMMIT = "853621a57783c731c0ec4b5cd8ea8546c3a2f675"
INDY_ZIP_SHA = "459e8b7c6df3adb208c222452e455c63b0f4c2cc0927414f03a4561ef171658d"
OBJECTS = ("deflate", "inflate", "inftrees", "trees", "adler32", "infblock", "infcodes", "infutil", "inffast")
BORLAND_SOURCE = DECOMP / "reference/delphi7/Source/Rtl/Common/ZLib.pas"


def records(obj):
    offset = 0
    while offset < len(obj):
        tag, count = struct.unpack_from("<BH", obj, offset)
        end = offset + 3 + count
        assert count and end <= len(obj)
        yield tag, obj[offset+3:end-1]
        offset = end


def object_metadata(obj, name):
    comments = [body for tag, body in records(obj) if tag == 0x88]
    compiler, = [body[3:].decode("ascii") for body in comments if body[:2] == b"\x00\x00"]
    module, = [body for body in comments if body[:2] == b"\x00\xe8"]
    assert module[4:4+module[3]].decode("ascii") == name + ".c"
    (stamp,) = struct.unpack("<I", module[4+module[3]:])
    modified = date(1980+(stamp >> 25), (stamp >> 21) & 15, (stamp >> 16) & 31)
    externals = []
    for tag, body in records(obj):
        if tag != 0x8C:
            continue
        offset = 0
        while offset < len(body):
            size = body[offset]
            start = offset+1
            end = start+size
            assert end < len(body)
            externals.append(body[start:end].decode("ascii"))
            offset = end + (2 if body[end] & 0x80 else 1)
        assert offset == len(body)
    return dict(module=name+".c", compiler=compiler, source_modified=str(modified),
                external_symbols=sorted(set(externals)), sha256=sha(obj))


def compile_variant(project, name, config, archive=None):
    folder = project/name
    folder.mkdir()
    shutil.copyfile(RECOVERED/UNIT/"ZlibProbe.dpr", folder/"ZlibProbe.dpr")
    objects = []
    if archive:
        shutil.copyfile(BORLAND_SOURCE, folder/"ZLib.pas")
        with zipfile.ZipFile(archive) as bundle:
            assert bundle.comment.decode("ascii") == INDY_COMMIT
            for obj in OBJECTS:
                (entry,) = [n for n in bundle.namelist() if n.endswith("/Indy 9/"+obj.upper()+".OBJ")]
                content = bundle.read(entry)
                objects.append(object_metadata(content, obj))
                (folder/(obj+".obj")).write_bytes(content)
    pe = stock.base.carrier_compile.compile_carrier(project, dict(config, source_directory=name))
    map_text = (folder/"build/ZlibProbe.map").read_text(encoding="latin-1")
    names = {q["symbol"].lower():q["address"] for q in map_entries(map_text, pe) if q["segment"] == 1}
    return pe, names, objects


def targets(pe, lo, hi, expected_bytes):
    refs = {}
    for field, kind in relocation_types(pe).items():
        if kind != 3 or not lo <= field <= hi-4:
            continue
        va = struct.unpack("<I", image_bytes(pe, field, 4))[0]
        section = pe.get_section_by_rva(va-pe.OPTIONAL_HEADER.ImageBase)
        if section and va-pe.OPTIONAL_HEADER.ImageBase+len(expected_bytes) <= section.VirtualAddress+section.SizeOfRawData:
            if image_bytes(pe, va, len(expected_bytes)) == expected_bytes:
                refs.setdefault(va, []).append(field)
    (target, fields), = refs.items()
    return dict(va=target, references=sorted(fields))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("indy_archive", type=Path)
    parser.add_argument("--record", action="store_true")
    args = parser.parse_args()
    assert sha(args.indy_archive.read_bytes()) == INDY_ZIP_SHA
    exe = (DECOMP/"game/cossacks.exe").read_bytes()
    index_path = DECOMP/"reference/native_ranges.json"
    assert sha(exe) == BINARY and sha(index_path.read_bytes()) == INDEX
    native = load_pe(exe)
    config = stock.settings(read(RECOVERED/"project.json"))
    config.update(entry_point="ZlibProbe.dpr", output_image="ZlibProbe.dll")
    with tempfile.TemporaryDirectory(prefix="c3-zlib-omf-") as temp:
        project = Path(temp)
        dc, dc_names, _ = compile_variant(project, "dcu", config)
        linked, names, objects = compile_variant(project, "indy", config, args.indy_archive)
    assert len(objects) == 9 and {q["compiler"] for q in objects} == {"Borland C++ 5.0"}
    native_names = named_native()
    index = read(index_path)["ranges"]
    anchor = 0x497D28
    start = names["zlib.deflateinit_"]
    stock_start = dc_names["zlib.deflateinit_"]
    rows = []
    for va in sorted(native_names):
        if not anchor <= va < 0x4A0630 or str(va) not in index:
            continue
        zlib_names = [n for n in native_names[va] if n.startswith("zlib.")]
        assert zlib_names
        for symbol in zlib_names:
            if symbol in names or symbol in dc_names:
                assert names[symbol]-start == dc_names[symbol]-stock_start == va-anchor, symbol
        for chunk in index[str(va)]["chunks"]:
            lo, hi = chunk["start"], chunk["end"]
            assert anchor <= lo < hi <= 0x4A0630
            rebuilt, vendor = start+lo-anchor, stock_start+lo-anchor
            size = hi-lo
            a, b, c = (image_bytes(pe, address, size) for pe, address in
                       ((linked, rebuilt), (dc, vendor), (native, lo)))
            left_relocations = {r-rebuilt:k for r,k in relocation_types(linked).items() if rebuilt <= r < rebuilt+size}
            right_relocations = {r-vendor:k for r,k in relocation_types(dc).items() if vendor <= r < vendor+size}
            game_relocations = {r-lo:k for r,k in relocation_types(native).items() if lo <= r < hi}
            assert left_relocations == right_relocations == game_relocations
            assert set(game_relocations.values()) <= {3}
            assert all(r+4 <= size for r in game_relocations)
            reloc_bytes = {i for r in game_relocations for i in range(r,r+4)}
            differences = [i for i, (x,y,z) in enumerate(zip(a,b,c)) if i not in reloc_bytes and (x != y or x != z)]
            rows.append(dict(native_va=lo, indy_va=rebuilt, dcu_va=vendor, size=size,
                             labels=sorted(zlib_names), relocation_count=len(game_relocations),
                             non_relocated_bytes_equal=not differences,
                             first_non_relocation_difference=differences[0] if differences else None))
    tables = []
    for name, va in TABLES.items():
        size = 124 if name in ("cplens", "cplext") else 120
        data = image_bytes(native, va, size)
        ref = {}
        for image, symbols, tag in ((linked, names, "indy"), (dc, dc_names, "dcu")):
            lo = symbols["zlib.inflate_trees_fixed"]
            hi = symbols["zlib.inflate_trees_free"]
            ref[tag] = targets(image,lo,hi,data)
        tables.append(dict(name=name, native_va=va, size=size, sha256=sha(data), **ref))
    report = dict(schema=1, indy_commit=INDY_COMMIT, indy_archive_sha256=INDY_ZIP_SHA,
                  delphi_source_sha256=sha(BORLAND_SOURCE.read_bytes()),
                  binary_sha256=BINARY, index_sha256=INDEX, objects=objects, indexed_chunks=rows,
                  tables=tables, source_credit=0)
    path = EXP/"borland-objects-comparison.json"
    if args.record:
        assert not path.exists()
        write(path, report)
    else:
        assert read(path) == report
    exact = [row for row in rows if row["non_relocated_bytes_equal"]]
    print(f"All object producer records: Borland C++ 5.0. Equal chunks: {len(exact)}/{len(rows)}"
          f" ({sum(q['size'] for q in exact)} bytes in compared intervals); equal tables: {len(tables)}.")


if __name__ == "__main__":
    main()
