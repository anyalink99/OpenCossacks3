"""Compare Borland's stock zlib C objects and upstream tables with the game."""

import argparse
import json
from pathlib import Path
import re
import shutil
import struct
import tarfile
import tempfile

from verify import BINARY, DECOMP, EXP, INDEX, RECOVERED, UNIT, named_native, read, stock, write
from address_link import address_fields, decode, has_relocation, image_bytes, load_pe, prove_body, sha
from graph_link import code_symbols
from library_batch import map_entries


ARCHIVE_SHA = "0f1f1d1f16bd076253998cb6b6bf98dae1d19171dd2c42c886bc8f6d6bf437bd"
FUNCTIONS = ("adler32", "inflatereset", "inflateend", "inflate_trees_free",
             "inflate_blocks_new", "inflate_blocks_free",
             "inflate_codes_new", "inflate_codes_free", "inflate_flush")
TABLES = {"cplens": 0x8F40EC, "cplext": 0x8F4168, "cpdist": 0x8F41E4, "cpdext": 0x8F425C}


def upstream_tables(path):
    assert sha(path.read_bytes()) == ARCHIVE_SHA
    with tarfile.open(path) as archive:
        entry = archive.getmember("zlib-1.0.4/inftrees.c")
        assert entry.isfile()
        source = archive.extractfile(entry).read()
    clean = re.sub(rb"/\*.*?\*/", b"", source, flags=re.S)
    result = {}
    for name in TABLES:
        match, = re.findall(rb"\buInt\s+" + name.encode() + rb"\[(\d+)\]\s*=\s*\{([\d,\s]+)\}", clean)
        values = [int(n) for n in re.findall(rb"\d+", match[1])]
        assert len(values) == int(match[0])
        result[name] = struct.pack(f"<{len(values)}I", *values)
    return result, sha(source)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("--record", action="store_true")
    args = parser.parse_args()
    expected_tables, source_hash = upstream_tables(args.archive)
    native_bytes = (DECOMP/"game/cossacks.exe").read_bytes()
    index_path = DECOMP/"reference/native_ranges.json"
    assert sha(native_bytes) == BINARY and sha(index_path.read_bytes()) == INDEX
    native = load_pe(native_bytes)
    index = read(index_path)["ranges"]
    config = stock.settings(read(RECOVERED/"project.json"))
    config.update(source_directory="stock-zlib", entry_point="ZlibProbe.dpr", output_image="ZlibProbe.dll")
    with tempfile.TemporaryDirectory(prefix="c3-zlib-stock-") as temporary:
        project = Path(temporary)
        folder = project/"stock-zlib"
        folder.mkdir()
        shutil.copyfile(RECOVERED/UNIT/"ZlibProbe.dpr", folder/"ZlibProbe.dpr")
        carrier = stock.base.carrier_compile.compile_carrier(project, config)
        text = (folder/"build/ZlibProbe.map").read_text(encoding="latin-1")
    native_names = {name[5:]:va for va,names in named_native().items()
                    for name in names if name.startswith("zlib.")}
    compiled = {r["symbol"][5:].lower():r["address"] for r in map_entries(text,carrier)
                if r["segment"] == 1 and r["symbol"].lower().startswith("zlib.")}
    bounds = code_symbols(text, carrier, "ZLib", allow_methods=True)
    bindings = {at:native_names[name] for name,at in compiled.items() if name in native_names}
    bodies = []
    for name in FUNCTIONS:
        va, at = native_names[name], compiled[name]
        chunk, = index[str(va)]["chunks"]
        assert chunk["start"] == va and at+chunk["end"]-va <= bounds[at]["upper_bound"]
        size = chunk["end"]-va
        cb, nb = image_bytes(carrier,at,size), image_bytes(native,va,size)
        patches = prove_body(cb,at,carrier,nb,va,native,bindings)
        bodies.append(dict(name=name, native_va=va, vendor_va=at, size=size,
                           raw_bytes_equal=cb==nb, compiled_bytes=cb.hex(), native_bytes=nb.hex(),
                           patches=patches, instruction_sizes=[i.size for i in decode(cb,at)]))
    name = "inflate_trees_fixed"
    va, at = native_names[name], compiled[name]
    chunk, = index[str(va)]["chunks"]
    size = chunk["end"]-va
    assert chunk["start"] == va and at+size <= bounds[at]["upper_bound"]
    cb, nb = image_bytes(carrier,at,size), image_bytes(native,va,size)
    ci, ni = decode(cb,at), decode(nb,va)
    cf, nf = address_fields(ci,at,carrier), address_fields(ni,va,native)
    assert [i.size for i in ci] == [i.size for i in ni]
    assert [(f.offset,f.width,f.kind) for f in cf] == [(f.offset,f.width,f.kind) for f in nf]
    tables = []
    for name, native_address in TABLES.items():
        left, right = next((l,r) for l,r in zip(cf,nf) if r.target == native_address)
        assert left.kind == right.kind == "image_immediate"
        expected = expected_tables[name]
        size = len(expected)
        assert not has_relocation(carrier,left.target,size) and not has_relocation(native,right.target,size)
        assert image_bytes(carrier,left.target,size) == image_bytes(native,right.target,size) == expected
        tables.append(dict(name=name, size=size, sha256=sha(expected), native_va=right.target,
                           vendor_va=left.target, native_reference_field=va+right.offset,
                           vendor_reference_field=at+left.offset))
    stock_dcu, = [q for q in config["libraries"] if Path(q["path"]).name.lower()=="zlib.dcu"]
    report = dict(schema=1, source_archive="https://codeload.github.com/madler/zlib/tar.gz/refs/tags/v1.0.4",
                  source_archive_sha256=ARCHIVE_SHA, upstream_inftrees_sha256=source_hash,
                  binary_sha256=BINARY, index_sha256=INDEX, stock_dcu_sha256=stock_dcu["sha256"],
                  compiler_sha256=config["compiler_sha256"], functions=bodies,
                  table_owner="inflate_trees_fixed", table_owner_native_va=va, tables=tables, source_credit=0)
    report_path = EXP/"core-comparison.json"
    if args.record:
        assert not report_path.exists()
        write(report_path,report)
    else:
        assert report == read(report_path)
    print(json.dumps(dict(functions=len(bodies), function_bytes=sum(r["size"] for r in bodies),
                          raw_equal=sum(r["raw_bytes_equal"] for r in bodies),
                          tables=len(tables), table_bytes=sum(r["size"] for r in tables))))


if __name__ == "__main__":
    main()
