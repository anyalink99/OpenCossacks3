#!/usr/bin/env python3
"""1-click Win32 standalone builder and PE verifier for src/engine.dpr (Delphi 7.1).

Compiles src/engine.dpr with the pinned Delphi 7.1 compiler
(decomp/recovered/tools/Delphi71/bin/DCC32.EXE) into
.local/build_win32/cossacks.exe, keeping all .dcu intermediates under
.local/build_win32/dcu.

Usage:
    python tools/build_standalone.py --verify-pe
    python tools/build_standalone.py --map --verify-pe --json
    python tools/build_standalone.py --quiet --verify-pe
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import struct
import subprocess
import sys
import time
from pathlib import Path
from typing import Any


ROOT = Path(__file__).resolve().parents[1]
DEFAULT_DCC32 = ROOT / "decomp" / "recovered" / "tools" / "Delphi71" / "bin" / "DCC32.EXE"
DEFAULT_DELPHI_LIB = ROOT / "decomp" / "recovered" / "tools" / "Delphi71" / "lib"
DEFAULT_DPR = ROOT / "src" / "engine.dpr"
DEFAULT_OUT_DIR = ROOT / ".local" / "build_win32"
DEFAULT_REFERENCE_EXE = ROOT / "decomp" / "game-g" / "cossacks.exe"

REQUIRED_EXPORTS = (
    "AmdPowerXpressRequestHighPerformance",
    "NvOptimusEnablement",
)

IMAGE_FILE_MACHINE_I386 = 0x014C
IMAGE_FILE_EXECUTABLE_IMAGE = 0x0002
IMAGE_FILE_LARGE_ADDRESS_AWARE = 0x0020
IMAGE_FILE_32BIT_MACHINE = 0x0100
IMAGE_NT_OPTIONAL_HDR32_MAGIC = 0x010B
IMAGE_SUBSYSTEM_WINDOWS_GUI = 2


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def find_delphi7_graphics_pas(root: Path) -> Path | None:
    """Locate stock Delphi 7 Graphics.pas for the GSC TBitmap.ReadDIB VCL patch."""
    candidates = (
        root / "decomp" / "reference" / "delphi7" / "Source" / "Vcl" / "Graphics.pas",
        root / ".local" / "reference" / "d7-official-20261115" / "extracted" / "Install"
        / "program files" / "Borland" / "Delphi7" / "Source" / "Vcl" / "Graphics.pas",
    )
    for cand in candidates:
        if cand.is_file():
            return cand
    local_ref = root / ".local" / "reference"
    if local_ref.is_dir():
        for match in local_ref.rglob("Graphics.pas"):
            if match.parent.name.lower() == "vcl" and match.is_file():
                return match
    return None


def prepare_patched_graphics_vcl(
    root: Path,
    out_dir: Path,
    dcc32: Path,
    delphi_lib: Path,
    *,
    incremental: bool = False,
) -> dict[str, Any]:
    """Compile GSC's 1-line TBitmap.ReadDIB VCL patch into <out_dir>/vcl/Graphics.dcu.

    Retail Cossacks 3 ships ~237 uncompressed BI_RGB BMPs (including cursors and fonts)
    whose header biSizeImage includes 2 trailing padding bytes beyond the page-aligned
    CreateDIBSection buffer (e.g. 4098 vs 4096, 262146 vs 262144). Stock Delphi 7.1
    Graphics.dcu checks `if biSizeImage = 0 then` and passes the oversized count to
    Stream.ReadBuffer -> Win32 ReadFile hits the unmapped guard page (ERROR_NOACCESS)
    -> EReadError('Stream read error'). Retail cossacks.exe patches Graphics.pas:5911
    to `if bmiHeader.biCompression = BI_RGB then`, always recomputing biSizeImage.
    """
    src_pas = find_delphi7_graphics_pas(root)
    vcl_dir = out_dir / "vcl"
    vcl_src_dir = out_dir / "vcl_src"
    patched_dcu = vcl_dir / "Graphics.dcu"
    patched_pas = vcl_src_dir / "Graphics.pas"

    if src_pas is None:
        return {
            "patched": False,
            "vcl_dir": None,
            "source": None,
            "reason": "Stock Delphi 7 Graphics.pas not found (relying on OSWGraphicsFormats BMP guard)",
        }

    raw = src_pas.read_text(encoding="latin1")
    target_lf = (
        "        // biSizeImage can be zero. If zero, compute the size.\n"
        "        if biSizeImage = 0 then            // top-down DIBs have negative height"
    )
    replacement_lf = (
        "        // Recompute the image size for uncompressed bitmap data (GSC VCL patch).\n"
        "        if bmiHeader.biCompression = BI_RGB then"
    )
    target_crlf = target_lf.replace("\n", "\r\n")
    replacement_crlf = replacement_lf.replace("\n", "\r\n")

    if target_crlf in raw:
        patched_text = raw.replace(target_crlf, replacement_crlf, 1)
    elif target_lf in raw:
        patched_text = raw.replace(target_lf, replacement_lf, 1)
    else:
        raise RuntimeError(f"Expected TBitmap.ReadDIB pattern not found in {src_pas}")

    vcl_dir.mkdir(parents=True, exist_ok=True)
    vcl_src_dir.mkdir(parents=True, exist_ok=True)

    need_compile = not (incremental and patched_dcu.is_file() and patched_pas.is_file())
    if patched_pas.is_file():
        if patched_pas.read_text(encoding="latin1") != patched_text:
            patched_pas.write_text(patched_text, encoding="latin1")
            need_compile = True
    else:
        patched_pas.write_text(patched_text, encoding="latin1")
        need_compile = True

    if need_compile:
        if patched_dcu.exists():
            patched_dcu.unlink()
        cmd = [
            str(dcc32),
            "-Q",
            "-B",
            "-$O+",
            "-$R-",
            "-$Q-",
            "-$B-",
            "-$C-",
            f"-U{delphi_lib}",
            f"-I{delphi_lib}",
            f"-R{delphi_lib}",
            f"-N{vcl_dir}",
            str(patched_pas),
        ]
        proc = subprocess.run(
            cmd,
            cwd=str(vcl_src_dir),
            capture_output=True,
            text=True,
            encoding="latin1",
            errors="replace",
        )
        if proc.returncode != 0 or not patched_dcu.is_file():
            out = (proc.stdout + "\n" + proc.stderr).strip()
            raise RuntimeError(f"Failed to compile patched Graphics.pas (exit={proc.returncode}):\n{out}")

    return {
        "patched": True,
        "vcl_dir": vcl_dir,
        "source": str(src_pas),
        "dcu": str(patched_dcu),
        "recompiled": need_compile,
    }


def collect_search_paths(
    root: Path,
    delphi_lib: Path,
    *,
    vcl_override_dir: Path | None = None,
) -> list[Path]:
    """Return ordered DCC32 search paths:
    [patched VCL dir], Delphi71/lib, src/resources, src/vendor/*, src, src/framework, src/game.
    """
    src_dir = root / "src"
    vendor_dir = src_dir / "vendor"
    paths: list[Path] = []
    if vcl_override_dir is not None and vcl_override_dir.is_dir():
        paths.append(vcl_override_dir)
    paths.extend([
        delphi_lib,
        src_dir / "resources",
    ])
    if vendor_dir.is_dir():
        for entry in sorted(vendor_dir.iterdir(), key=lambda p: p.name.lower()):
            if entry.is_dir():
                paths.append(entry)
    paths.extend([
        src_dir,
        src_dir / "framework",
        src_dir / "game",
    ])
    return [p for p in paths if p.is_dir()]


def build_dcc32_command(
    dcc32: Path,
    dpr: Path,
    out_dir: Path,
    dcu_dir: Path,
    search_paths: list[Path],
    *,
    incremental: bool = False,
    generate_map: bool = False,
) -> list[str]:
    joined_paths = ";".join(str(p) for p in search_paths)
    cmd = [
        str(dcc32),
        "-Q",
        "-M" if incremental else "-B",
        "-$O+",
        "-$R-",
        "-$Q-",
        "-$B-",
        "-$C-",
        f"-U{joined_paths}",
        f"-I{joined_paths}",
        f"-R{joined_paths}",
        f"-O{joined_paths}",
        f"-N{dcu_dir}",
        f"-E{out_dir}",
    ]
    if generate_map:
        cmd.append("-GD")
    cmd.append(str(dpr))
    return cmd


def _read_cstr(data: bytes, offset: int, max_len: int = 512) -> str:
    if offset < 0 or offset >= len(data):
        return ""
    end = data.find(b"\x00", offset, min(len(data), offset + max_len))
    if end == -1:
        end = min(len(data), offset + max_len)
    return data[offset:end].decode("latin1", errors="replace")


def _rva_to_offset(rva: int, sections: list[dict[str, Any]]) -> int | None:
    if rva == 0:
        return None
    for sec in sections:
        va = sec["virtual_address"]
        size = max(sec["virtual_size"], sec["raw_size"])
        if va <= rva < va + size:
            delta = rva - va
            if delta < sec["raw_size"]:
                return sec["raw_offset"] + delta
            return None
    return None


def parse_pe(path: Path) -> dict[str, Any]:
    """Parse key Win32 PE32 structures without external dependencies."""
    data = path.read_bytes()
    if len(data) < 0x40 or data[:2] != b"MZ":
        raise ValueError(f"{path}: missing MZ DOS signature")

    pe_off = struct.unpack_from("<I", data, 0x3C)[0]
    if pe_off + 24 > len(data) or data[pe_off : pe_off + 4] != b"PE\x00\x00":
        raise ValueError(f"{path}: missing PE\\0\\0 signature at 0x{pe_off:X}")

    (
        machine,
        num_sections,
        timestamp,
        _sym_ptr,
        _num_syms,
        opt_size,
        characteristics,
    ) = struct.unpack_from("<HHIIIHH", data, pe_off + 4)

    opt_off = pe_off + 24
    if opt_off + opt_size > len(data) or opt_size < 96:
        raise ValueError(f"{path}: truncated optional header (size={opt_size})")

    magic = struct.unpack_from("<H", data, opt_off)[0]
    if magic != IMAGE_NT_OPTIONAL_HDR32_MAGIC:
        raise ValueError(f"{path}: expected PE32 magic 0x10B, got 0x{magic:X}")

    (
        _major_link,
        _minor_link,
        size_of_code,
        size_of_init_data,
        size_of_uninit_data,
        entry_point_rva,
        base_of_code,
        base_of_data,
        image_base,
        section_alignment,
        file_alignment,
    ) = struct.unpack_from("<BBIIIIIIIII", data, opt_off + 2)

    size_of_image, size_of_headers, checksum = struct.unpack_from("<III", data, opt_off + 56)
    subsystem, dll_characteristics = struct.unpack_from("<HH", data, opt_off + 68)
    (
        stack_reserve,
        stack_commit,
        heap_reserve,
        heap_commit,
        _loader_flags,
        num_rva_and_sizes,
    ) = struct.unpack_from("<IIIIII", data, opt_off + 72)

    data_dirs: list[tuple[int, int]] = []
    dd_off = opt_off + 96
    max_dirs = min(num_rva_and_sizes, max(0, (opt_size - 96) // 8))
    for i in range(max_dirs):
        rva, size = struct.unpack_from("<II", data, dd_off + i * 8)
        data_dirs.append((rva, size))

    sections: list[dict[str, Any]] = []
    sec_off = opt_off + opt_size
    for i in range(num_sections):
        off = sec_off + i * 40
        if off + 40 > len(data):
            raise ValueError(f"{path}: truncated section header #{i}")
        (
            raw_name,
            vsize,
            vaddr,
            rsize,
            rptr,
            _reloc_ptr,
            _line_ptr,
            _num_relocs,
            _num_lines,
            schars,
        ) = struct.unpack_from("<8sIIIIIIHHI", data, off)
        sections.append(
            {
                "name": raw_name.rstrip(b"\x00").decode("latin1", errors="replace"),
                "virtual_address": vaddr,
                "virtual_size": vsize,
                "raw_offset": rptr,
                "raw_size": rsize,
                "characteristics": schars,
            }
        )

    # Exports (data directory index 0)
    exports: list[dict[str, Any]] = []
    export_module_name = ""
    if len(data_dirs) > 0 and data_dirs[0][0] != 0 and data_dirs[0][1] > 0:
        exp_off = _rva_to_offset(data_dirs[0][0], sections)
        if exp_off is not None and exp_off + 40 <= len(data):
            (
                _exp_chars,
                _exp_ts,
                _exp_maj,
                _exp_min,
                name_rva,
                ordinal_base,
                num_funcs,
                num_names,
                addr_funcs_rva,
                addr_names_rva,
                addr_ords_rva,
            ) = struct.unpack_from("<IIHHIIIIIII", data, exp_off)
            name_off = _rva_to_offset(name_rva, sections)
            if name_off is not None:
                export_module_name = _read_cstr(data, name_off)
            funcs_off = _rva_to_offset(addr_funcs_rva, sections)
            names_off = _rva_to_offset(addr_names_rva, sections)
            ords_off = _rva_to_offset(addr_ords_rva, sections)
            if funcs_off is not None and names_off is not None and ords_off is not None:
                for i in range(num_names):
                    n_rva = struct.unpack_from("<I", data, names_off + i * 4)[0]
                    ord_idx = struct.unpack_from("<H", data, ords_off + i * 2)[0]
                    n_off = _rva_to_offset(n_rva, sections)
                    func_rva = 0
                    if ord_idx < num_funcs:
                        func_rva = struct.unpack_from("<I", data, funcs_off + ord_idx * 4)[0]
                    exports.append(
                        {
                            "name": _read_cstr(data, n_off) if n_off is not None else "",
                            "ordinal": ordinal_base + ord_idx,
                            "rva": func_rva,
                        }
                    )

    # Imports (data directory index 1)
    imports: list[dict[str, Any]] = []
    if len(data_dirs) > 1 and data_dirs[1][0] != 0 and data_dirs[1][1] > 0:
        imp_off = _rva_to_offset(data_dirs[1][0], sections)
        if imp_off is not None:
            idx = 0
            while imp_off + (idx + 1) * 20 <= len(data):
                orig_ft, _ts, _fwd, dll_name_rva, ft = struct.unpack_from(
                    "<IIIII", data, imp_off + idx * 20
                )
                if orig_ft == 0 and dll_name_rva == 0 and ft == 0:
                    break
                dll_off = _rva_to_offset(dll_name_rva, sections)
                dll_name = _read_cstr(data, dll_off) if dll_off is not None else ""
                thunk_rva = orig_ft if orig_ft != 0 else ft
                thunk_off = _rva_to_offset(thunk_rva, sections)
                funcs: list[str] = []
                if thunk_off is not None:
                    t_idx = 0
                    while thunk_off + (t_idx + 1) * 4 <= len(data):
                        entry = struct.unpack_from("<I", data, thunk_off + t_idx * 4)[0]
                        if entry == 0:
                            break
                        if entry & 0x80000000:
                            funcs.append(f"#{entry & 0xFFFF}")
                        else:
                            hint_off = _rva_to_offset(entry, sections)
                            if hint_off is not None and hint_off + 2 < len(data):
                                funcs.append(_read_cstr(data, hint_off + 2))
                            else:
                                funcs.append(f"<rva:0x{entry:X}>")
                        t_idx += 1
                imports.append(
                    {
                        "dll": dll_name,
                        "count": len(funcs),
                        "functions": funcs,
                    }
                )
                idx += 1

    # Aggregate unique DLLs (Delphi emits multiple import descriptors for the same DLL)
    dll_agg: dict[str, dict[str, Any]] = {}
    for item in imports:
        key = item["dll"].lower()
        if key not in dll_agg:
            dll_agg[key] = {"dll": item["dll"], "descriptors": 0, "count": 0}
        dll_agg[key]["descriptors"] += 1
        dll_agg[key]["count"] += item["count"]
    unique_import_dlls = sorted(dll_agg.values(), key=lambda x: x["dll"].lower())

    return {
        "file_size": len(data),
        "machine": machine,
        "pe_magic": magic,
        "timestamp": timestamp,
        "characteristics": characteristics,
        "executable_image": bool(characteristics & IMAGE_FILE_EXECUTABLE_IMAGE),
        "is_32bit": bool(characteristics & IMAGE_FILE_32BIT_MACHINE),
        "large_address_aware": bool(characteristics & IMAGE_FILE_LARGE_ADDRESS_AWARE),
        "entry_point_rva": entry_point_rva,
        "base_of_code": base_of_code,
        "base_of_data": base_of_data,
        "image_base": image_base,
        "section_alignment": section_alignment,
        "file_alignment": file_alignment,
        "size_of_code": size_of_code,
        "size_of_init_data": size_of_init_data,
        "size_of_uninit_data": size_of_uninit_data,
        "size_of_image": size_of_image,
        "size_of_headers": size_of_headers,
        "checksum": checksum,
        "subsystem": subsystem,
        "dll_characteristics": dll_characteristics,
        "stack_reserve": stack_reserve,
        "stack_commit": stack_commit,
        "heap_reserve": heap_reserve,
        "heap_commit": heap_commit,
        "sections": sections,
        "export_module_name": export_module_name,
        "exports": exports,
        "imports": imports,
        "unique_import_dlls": unique_import_dlls,
        "total_import_descriptors": len(imports),
        "total_import_dlls": len(unique_import_dlls),
        "total_import_functions": sum(item["count"] for item in imports),
    }


def verify_pe_image(built_path: Path, reference_path: Path | None) -> dict[str, Any]:
    built = parse_pe(built_path)
    checks: list[dict[str, Any]] = []
    errors: list[str] = []
    warnings: list[str] = []

    def record(name: str, passed: bool, detail: str, *, warn_only: bool = False) -> None:
        checks.append({"name": name, "passed": passed, "detail": detail})
        if not passed:
            if warn_only:
                warnings.append(f"{name}: {detail}")
            else:
                errors.append(f"{name}: {detail}")

    record(
        "pe32_i386",
        built["machine"] == IMAGE_FILE_MACHINE_I386
        and built["pe_magic"] == IMAGE_NT_OPTIONAL_HDR32_MAGIC
        and built["executable_image"],
        f"machine=0x{built['machine']:04X}, magic=0x{built['pe_magic']:04X}, chars=0x{built['characteristics']:04X}",
    )
    record(
        "subsystem_gui",
        built["subsystem"] == IMAGE_SUBSYSTEM_WINDOWS_GUI,
        f"subsystem={built['subsystem']} (expected {IMAGE_SUBSYSTEM_WINDOWS_GUI})",
    )
    record(
        "image_base",
        built["image_base"] == 0x00400000,
        f"image_base=0x{built['image_base']:08X} (expected 0x00400000)",
    )
    record(
        "large_address_aware",
        built["large_address_aware"],
        f"characteristics=0x{built['characteristics']:04X} (flag 0x0020={'set' if built['large_address_aware'] else 'MISSING'})",
    )
    record(
        "stack_sizes",
        built["stack_reserve"] == 0x01000000 and built["stack_commit"] == 0x00F00000,
        f"reserve=0x{built['stack_reserve']:X}, commit=0x{built['stack_commit']:X} (expected 0x1000000 / 0xF00000)",
    )

    built_exports_by_name = {e["name"]: e for e in built["exports"]}
    missing_exports = [name for name in REQUIRED_EXPORTS if name not in built_exports_by_name]
    export_summary = ", ".join(
        f"{e['name']}@{e['ordinal']}(0x{e['rva']:X})" for e in built["exports"]
    )
    record(
        "gpu_exports",
        len(missing_exports) == 0,
        f"exports=[{export_summary}]"
        + (f", missing={missing_exports}" if missing_exports else ""),
    )

    sec_names = [s["name"] for s in built["sections"]]
    required_secs = ["CODE", "DATA", "BSS", ".idata", ".edata", ".rsrc"]
    missing_secs = [s for s in required_secs if s not in sec_names]
    record(
        "sections_present",
        len(missing_secs) == 0,
        f"sections={sec_names}" + (f", missing={missing_secs}" if missing_secs else ""),
    )

    record(
        "imports_present",
        built["total_import_dlls"] > 0 and built["total_import_functions"] > 0,
        f"{built['total_import_dlls']} unique DLLs ({built['total_import_descriptors']} descriptors), {built['total_import_functions']} functions",
    )

    built_bytes = built_path.read_bytes()
    has_gsc_readdib_patch = b"\x8b\x45\xc4\x83\x78\x10\x00" in built_bytes
    record(
        "vcl_readdib_bi_rgb_patch",
        has_gsc_readdib_patch,
        "TBitmap.ReadDIB checks biCompression = BI_RGB (GSC VCL patch present)"
        if has_gsc_readdib_patch
        else "TBitmap.ReadDIB uses stock Delphi 7.1 biSizeImage = 0 check (Graphics.pas not available)",
        warn_only=True,
    )

    comparison: dict[str, Any] | None = None
    if reference_path is not None and reference_path.is_file():
        ref = parse_pe(reference_path)
        ref_sec_names = [s["name"] for s in ref["sections"]]
        ref_sec_map = {s["name"]: s for s in ref["sections"]}
        built_sec_map = {s["name"]: s for s in built["sections"]}

        sec_deltas: list[dict[str, Any]] = []
        for sname in dict.fromkeys(sec_names + ref_sec_names):
            b_sec = built_sec_map.get(sname)
            r_sec = ref_sec_map.get(sname)
            sec_deltas.append(
                {
                    "name": sname,
                    "built_vsize": b_sec["virtual_size"] if b_sec else None,
                    "ref_vsize": r_sec["virtual_size"] if r_sec else None,
                    "built_rsize": b_sec["raw_size"] if b_sec else None,
                    "ref_rsize": r_sec["raw_size"] if r_sec else None,
                    "delta_rsize": (
                        (b_sec["raw_size"] - r_sec["raw_size"])
                        if (b_sec and r_sec)
                        else None
                    ),
                }
            )

        built_dlls = {item["dll"].lower(): item["dll"] for item in built["imports"]}
        ref_dlls = {item["dll"].lower(): item["dll"] for item in ref["imports"]}
        added_dlls = sorted(built_dlls[k] for k in built_dlls.keys() - ref_dlls.keys())
        removed_dlls = sorted(ref_dlls[k] for k in ref_dlls.keys() - built_dlls.keys())
        common_dlls = sorted(built_dlls[k] for k in built_dlls.keys() & ref_dlls.keys())

        ref_export_pairs = [(e["name"], e["ordinal"]) for e in ref["exports"]]
        built_export_pairs = [(e["name"], e["ordinal"]) for e in built["exports"]]

        record(
            "ref_headers_match",
            built["machine"] == ref["machine"]
            and built["subsystem"] == ref["subsystem"]
            and built["image_base"] == ref["image_base"]
            and built["large_address_aware"] == ref["large_address_aware"]
            and built["stack_reserve"] == ref["stack_reserve"]
            and built["stack_commit"] == ref["stack_commit"],
            f"matches reference {reference_path.name} core PE headers",
        )
        record(
            "ref_exports_match",
            built_export_pairs == ref_export_pairs,
            f"built={built_export_pairs}, ref={ref_export_pairs}",
        )
        record(
            "ref_section_names_match",
            sec_names == ref_sec_names,
            f"built={sec_names}, ref={ref_sec_names}",
            warn_only=True,
        )

        comparison = {
            "reference_path": str(reference_path),
            "reference_size": ref["file_size"],
            "size_delta": built["file_size"] - ref["file_size"],
            "reference_sections": ref_sec_names,
            "section_deltas": sec_deltas,
            "reference_exports": ref["exports"],
            "reference_import_dlls": ref["total_import_dlls"],
            "reference_import_functions": ref["total_import_functions"],
            "common_import_dlls": common_dlls,
            "added_import_dlls": added_dlls,
            "removed_import_dlls": removed_dlls,
        }
    elif reference_path is not None:
        warnings.append(f"Reference PE not found: {reference_path}")

    return {
        "ok": len(errors) == 0,
        "checks": checks,
        "errors": errors,
        "warnings": warnings,
        "pe": {
            "machine": f"0x{built['machine']:04X}",
            "pe_magic": f"0x{built['pe_magic']:04X}",
            "characteristics": f"0x{built['characteristics']:04X}",
            "large_address_aware": built["large_address_aware"],
            "subsystem": built["subsystem"],
            "image_base": f"0x{built['image_base']:08X}",
            "entry_point_rva": f"0x{built['entry_point_rva']:08X}",
            "size_of_image": built["size_of_image"],
            "stack_reserve": f"0x{built['stack_reserve']:X}",
            "stack_commit": f"0x{built['stack_commit']:X}",
            "sections": built["sections"],
            "exports": built["exports"],
            "import_dlls": built["unique_import_dlls"],
            "total_import_descriptors": built["total_import_descriptors"],
            "total_import_dlls": built["total_import_dlls"],
            "total_import_functions": built["total_import_functions"],
        },
        "comparison": comparison,
    }


def print_summary(result: dict[str, Any]) -> None:
    status = "PASS" if result["ok"] else "FAIL"
    print(f"[build_standalone] {status}")
    print(f"  Output   : {result['output_exe']}")
    if result.get("map_file"):
        print(f"  MAP      : {result['map_file']}")
    print(f"  Time     : {result['build_seconds']:.2f}s")
    if result.get("compiler_summary"):
        print(f"  Compiler : {result['compiler_summary']}")
    print(
        f"  Diags    : {result['compiler_warnings']} warnings, {result['compiler_hints']} hints"
    )
    print(f"  Size     : {result['size_bytes']:,} bytes")
    print(f"  SHA-256  : {result['sha256']}")
    print(f"  DCUs     : {result['dcu_count']} files in {result['dcu_dir']}")
    vcl_patch = result.get("graphics_vcl_patch")
    if vcl_patch:
        if vcl_patch.get("patched"):
            print(f"  VCL Patch: Graphics.dcu patched (TBitmap.ReadDIB BI_RGB) -> {vcl_patch['dcu']}")
        else:
            print(f"  VCL Patch: skipped ({vcl_patch.get('reason', 'not found')})")

    pe_res = result.get("pe_verification")
    if pe_res:
        pe_info = pe_res["pe"]
        print("  PE Checks:")
        for chk in pe_res["checks"]:
            mark = "OK" if chk["passed"] else "FAIL"
            print(f"    [{mark}] {chk['name']}: {chk['detail']}")
        print(
            f"  Imports  : {pe_info['total_import_dlls']} unique DLLs "
            f"({pe_info['total_import_descriptors']} descriptors) / "
            f"{pe_info['total_import_functions']} functions"
        )
        comp = pe_res.get("comparison")
        if comp:
            delta = comp["size_delta"]
            sign = "+" if delta >= 0 else ""
            print(
                f"  Ref Diff : {comp['reference_size']:,} bytes -> "
                f"{result['size_bytes']:,} bytes ({sign}{delta:,} bytes vs {Path(comp['reference_path']).name})"
            )
            if comp["added_import_dlls"] or comp["removed_import_dlls"]:
                print(
                    f"  DLL Diff : +{comp['added_import_dlls']} -{comp['removed_import_dlls']}"
                )
            else:
                print(
                    f"  DLL Diff : exact DLL set match ({len(comp['common_import_dlls'])} DLLs)"
                )
        for warn in pe_res.get("warnings", []):
            print(f"  [WARN] {warn}")
        for err in pe_res.get("errors", []):
            print(f"  [ERROR] {err}")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Build standalone Win32 cossacks.exe from src/engine.dpr using Delphi 7.1 DCC32."
    )
    parser.add_argument(
        "--quiet",
        "-q",
        action="store_true",
        help="Suppress compiler output unless compilation fails.",
    )
    parser.add_argument(
        "--verbose",
        "-v",
        action="store_true",
        help="Print full DCC32 compiler hints and warnings.",
    )
    parser.add_argument(
        "--map",
        action="store_true",
        help="Generate detailed .map file (-GD) alongside cossacks.exe.",
    )
    parser.add_argument(
        "--verify-pe",
        action="store_true",
        help="Validate PE headers, exports, LAA flag, sections, imports, and compare with decomp/game-g/cossacks.exe.",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Print build and verification summary as JSON.",
    )
    parser.add_argument(
        "--incremental",
        action="store_true",
        help="Use -M (make modified units) instead of -B (build all units).",
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=DEFAULT_OUT_DIR,
        help=f"Output directory (default: {DEFAULT_OUT_DIR}).",
    )
    parser.add_argument(
        "--reference",
        type=Path,
        default=DEFAULT_REFERENCE_EXE,
        help=f"Reference PE for comparison during --verify-pe (default: {DEFAULT_REFERENCE_EXE}).",
    )
    args = parser.parse_args(argv)

    dcc32 = DEFAULT_DCC32
    delphi_lib = DEFAULT_DELPHI_LIB
    dpr = DEFAULT_DPR

    for label, path in (("DCC32", dcc32), ("Delphi71 lib", delphi_lib), ("DPR", dpr)):
        if not path.exists():
            print(f"ERROR: missing {label}: {path}", file=sys.stderr)
            return 2

    out_dir = args.output_dir.resolve()
    dcu_dir = out_dir / "dcu"
    out_dir.mkdir(parents=True, exist_ok=True)
    dcu_dir.mkdir(parents=True, exist_ok=True)

    # Remove stale outputs before building so a failed compile cannot be mistaken for success.
    raw_exe = out_dir / "engine.exe"
    target_exe = out_dir / "cossacks.exe"
    raw_map = out_dir / "engine.map"
    target_map = out_dir / "cossacks.map"
    for stale in (raw_exe, raw_map):
        if stale.exists():
            stale.unlink()

    vcl_patch = prepare_patched_graphics_vcl(
        ROOT,
        out_dir,
        dcc32,
        delphi_lib,
        incremental=args.incremental,
    )
    search_paths = collect_search_paths(
        ROOT,
        delphi_lib,
        vcl_override_dir=vcl_patch["vcl_dir"],
    )
    cmd = build_dcc32_command(
        dcc32=dcc32,
        dpr=dpr,
        out_dir=out_dir,
        dcu_dir=dcu_dir,
        search_paths=search_paths,
        incremental=args.incremental,
        generate_map=args.map,
    )

    t0 = time.perf_counter()
    proc = subprocess.run(
        cmd,
        cwd=str(dpr.parent),
        capture_output=True,
        text=True,
        encoding="latin1",
        errors="replace",
    )
    build_seconds = time.perf_counter() - t0

    compiler_output = (proc.stdout + "\n" + proc.stderr).strip()
    output_lines = [line.strip() for line in compiler_output.splitlines() if line.strip()]
    compiler_warnings = sum(1 for line in output_lines if ") Warning:" in line)
    compiler_hints = sum(1 for line in output_lines if ") Hint:" in line)
    compiler_summary = next(
        (line for line in reversed(output_lines) if "lines," in line and "bytes code" in line),
        "",
    )

    if proc.returncode != 0 or not raw_exe.is_file():
        if args.json:
            payload = {
                "ok": False,
                "returncode": proc.returncode,
                "build_seconds": round(build_seconds, 3),
                "command": cmd,
                "compiler_output": compiler_output,
            }
            print(json.dumps(payload, indent=2))
        else:
            print(
                f"ERROR: DCC32 failed (exit={proc.returncode}) after {build_seconds:.2f}s",
                file=sys.stderr,
            )
            if compiler_output:
                print(compiler_output, file=sys.stderr)
        return proc.returncode if proc.returncode != 0 else 1

    if args.verbose and not args.quiet and not args.json and compiler_output:
        print(compiler_output)

    os.replace(raw_exe, target_exe)
    map_file_str: str | None = None
    if args.map and raw_map.is_file():
        os.replace(raw_map, target_map)
        map_file_str = str(target_map)

    size_bytes = target_exe.stat().st_size
    digest = sha256_file(target_exe)
    dcu_count = sum(1 for _ in dcu_dir.glob("*.dcu"))

    pe_verification: dict[str, Any] | None = None
    overall_ok = True
    if args.verify_pe:
        pe_verification = verify_pe_image(target_exe, args.reference)
        overall_ok = pe_verification["ok"]

    result: dict[str, Any] = {
        "ok": overall_ok,
        "build_seconds": round(build_seconds, 3),
        "compiler_summary": compiler_summary,
        "compiler_warnings": compiler_warnings,
        "compiler_hints": compiler_hints,
        "output_exe": str(target_exe),
        "map_file": map_file_str,
        "dcu_dir": str(dcu_dir),
        "dcu_count": dcu_count,
        "graphics_vcl_patch": {
            "patched": vcl_patch["patched"],
            "source": vcl_patch.get("source"),
            "dcu": vcl_patch.get("dcu"),
            "reason": vcl_patch.get("reason"),
        },
        "size_bytes": size_bytes,
        "sha256": digest,
        "pe_verification": pe_verification,
    }

    if args.json:
        print(json.dumps(result, indent=2))
    elif not args.quiet:
        print_summary(result)
    else:
        print(
            f"{'PASS' if overall_ok else 'FAIL'} {target_exe} "
            f"({size_bytes} bytes, {build_seconds:.2f}s, sha256={digest})"
        )

    return 0 if overall_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
