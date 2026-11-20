"""Replay the frozen zlib proof on the canonical LF checkout."""

from pathlib import Path
import shutil
import tempfile

import verify


def require(condition, message):
    if not condition:
        raise ValueError(message)


def main():
    expected = verify.read(verify.EXP / "proof.json")
    idr = (verify.ROOT / "derived/cossacks_idr.map").read_bytes()
    idr_sha256 = verify.sha(idr)
    require(idr_sha256 == "916d31f5a8f0ef657992143063315dde6d97c65ee2cbeb6f17c3e5aa67ab4259",
            "Canonical IDR map changed")
    require(verify.sha(idr.replace(b"\n", b"\r\n")) == expected["pins"]["idr_sha256"],
            "Canonical IDR map differs from the frozen Windows input")

    index_path = verify.DECOMP / "reference/native_ranges.json"
    native_bytes = (verify.DECOMP / "game/cossacks.exe").read_bytes()
    require(verify.sha(index_path.read_bytes()) == verify.INDEX
            and verify.sha(native_bytes) == verify.BINARY, "Native EXE or index changed")
    index = verify.read(index_path)["ranges"]
    native = verify.load_pe(native_bytes)
    manifest = verify.read(verify.RECOVERED / "project.json")
    config = verify.stock.settings(manifest)
    config.update(source_directory=verify.UNIT, entry_point=verify.FILES[1], output_image="ZlibProbe.dll")
    with tempfile.TemporaryDirectory(prefix="c3-zlib-", dir=verify.ROOT / ".local") as temporary:
        project = Path(temporary)
        source = project / verify.UNIT
        source.mkdir()
        for name in verify.FILES:
            shutil.copyfile(verify.RECOVERED / verify.UNIT / name, source / name)
        carrier = verify.stock.base.carrier_compile.compile_carrier(project, config)
        map_text = (source / "build/ZlibProbe.map").read_text(encoding="latin-1")
        report = verify.verify(config, carrier, map_text, native, index)

    expected["pins"]["idr_sha256"] = idr_sha256
    require(report == expected, "Fresh zlib report differs from the frozen proof")
    layer = verify.manifest_layer(manifest, report, native, index)
    installed = [item for item in manifest["pascal_layers"] if item.get("module") == verify.MODULE]
    require(installed == [layer], "Installed zlib layer differs from the fresh proof")
    print(f"Verified {len(report['functions'])} installed zlib stream bodies")


if __name__ == "__main__":
    main()
