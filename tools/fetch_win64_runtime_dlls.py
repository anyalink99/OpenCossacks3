#!/usr/bin/env python3
"""Stage and verify 64-bit Windows (AMD64) open-source runtime DLLs for Cossacks 3 Win64.

Pure-Python stdlib tool (zero third-party pip dependencies) that:
  1. Stages verified x86_64-win64 builds of:
       - OpenAL32.dll  (OpenAL Soft 1.25.2 x64, LGPL-2.0+, from official GitHub release)
       - ogg.dll       (Xiph libogg 1.3.x x64, BSD-3-Clause)
       - vorbis.dll    (Xiph libvorbis 1.3.7 x64, BSD-3-Clause)
       - vorbisfile.dll (Xiph libvorbisfile 1.3.7 x64, BSD-3-Clause)
       - (optional) vorbisenc.dll via --include-optional
  2. Verifies SHA-256 checksums on both downloaded archives and extracted DLLs.
  3. Parses PE32+ headers, export tables, and import tables (including delay-load
     imports) to confirm every staged DLL and every resolvable imported DLL is
     native AMD64 (Machine 0x8664 / PE32+ 0x020B) with all required engine exports.
  4. Detects incompatible 32-bit (x86 / 0x014C) DLLs (e.g. retail steamwrap.dll,
     steam_api.dll, steamapp.dll, fmod.dll) in the target directory.

Modes:
  python tools/fetch_win64_runtime_dlls.py --dry-run
  python tools/fetch_win64_runtime_dlls.py --out-dir .local/runtime_win64
  python tools/fetch_win64_runtime_dlls.py --check --out-dir .local/runtime_win64
  python tools/fetch_win64_runtime_dlls.py --inspect-pe path/to/cossacks64.exe
"""

from __future__ import annotations

import argparse
import dataclasses
import hashlib
import io
import json
import os
import shutil
import struct
import sys
import urllib.error
import urllib.request
import zipfile
from pathlib import Path
from typing import Any


ROOT = Path(__file__).resolve().parents[1]
DEFAULT_OUT_DIR = ROOT / ".local" / "runtime_win64"

# PE constants
IMAGE_DOS_SIGNATURE = b"MZ"
IMAGE_NT_SIGNATURE = b"PE\x00\x00"
IMAGE_FILE_MACHINE_I386 = 0x014C
IMAGE_FILE_MACHINE_AMD64 = 0x8664
IMAGE_FILE_MACHINE_ARM64 = 0xAA64
IMAGE_NT_OPTIONAL_HDR32_MAGIC = 0x010B
IMAGE_NT_OPTIONAL_HDR64_MAGIC = 0x020B

MACHINE_NAMES: dict[int, str] = {
    IMAGE_FILE_MACHINE_I386: "I386 (0x014C / 32-bit x86)",
    IMAGE_FILE_MACHINE_AMD64: "AMD64 (0x8664 / 64-bit x64)",
    IMAGE_FILE_MACHINE_ARM64: "ARM64 (0xAA64 / 64-bit ARM)",
}

# Built-in 64-bit Windows OS DLLs (resolved from System32 by the OS loader)
BUILTIN_WIN64_SYSTEM_DLLS = {
    "advapi32.dll",
    "avrt.dll",
    "comctl32.dll",
    "comdlg32.dll",
    "crypt32.dll",
    "d3d9.dll",
    "d3d11.dll",
    "dbghelp.dll",
    "ddraw.dll",
    "dsound.dll",
    "dwmapi.dll",
    "gdi32.dll",
    "glu32.dll",
    "imm32.dll",
    "iphlpapi.dll",
    "kernel32.dll",
    "kernelbase.dll",
    "ksuser.dll",
    "msdmo.dll",
    "msimg32.dll",
    "msvcrt.dll",
    "netapi32.dll",
    "ntdll.dll",
    "ole32.dll",
    "oleaut32.dll",
    "opengl32.dll",
    "powrprof.dll",
    "psapi.dll",
    "quartz.dll",
    "riched20.dll",
    "rpcrt4.dll",
    "secur32.dll",
    "setupapi.dll",
    "shcore.dll",
    "shell32.dll",
    "shlwapi.dll",
    "ucrtbase.dll",
    "user32.dll",
    "userenv.dll",
    "uxtheme.dll",
    "version.dll",
    "wininet.dll",
    "winmm.dll",
    "winspool.drv",
    "ws2_32.dll",
    "wsock32.dll",
}

USER_AGENT = "cossacks-deep-win64-runtime-fetcher/1.0"


@dataclasses.dataclass(frozen=True)
class DllSpec:
    target_name: str
    archive_member: str
    sha256: str
    size: int
    required: bool
    required_exports: tuple[str, ...]
    local_aliases: tuple[str, ...] = ()


@dataclasses.dataclass(frozen=True)
class ArchiveSpec:
    id: str
    description: str
    version: str
    license: str
    url: str
    filename: str
    sha256: str
    size: int
    dlls: tuple[DllSpec, ...]


MANIFEST: tuple[ArchiveSpec, ...] = (
    ArchiveSpec(
        id="openal-soft",
        description="OpenAL Soft 64-bit Windows audio runtime (soft_oal.dll -> OpenAL32.dll)",
        version="1.25.2",
        license="LGPL-2.0-or-later",
        url="https://github.com/kcat/openal-soft/releases/download/1.25.2/openal-soft-1.25.2-bin.zip",
        filename="openal-soft-1.25.2-bin.zip",
        sha256="67a0c4b800bd860c93c04f38caf8cbe4875f9c84700ac430efc451f70e265434",
        size=18574944,
        dlls=(
            DllSpec(
                target_name="OpenAL32.dll",
                archive_member="openal-soft-1.25.2-bin/bin/Win64/soft_oal.dll",
                sha256="3963b06e319180700be0bcc0d027336664bb3a4975876b4a5442f10746fab5b4",
                size=3834368,
                required=True,
                required_exports=(
                    "alEnable",
                    "alDisable",
                    "alGetError",
                    "alIsExtensionPresent",
                    "alGetProcAddress",
                    "alDistanceModel",
                    "alDopplerFactor",
                    "alListenerf",
                    "alListenerfv",
                    "alGenBuffers",
                    "alDeleteBuffers",
                    "alBufferData",
                    "alGenSources",
                    "alDeleteSources",
                    "alSourcei",
                    "alSourcef",
                    "alSourcefv",
                    "alGetSourcei",
                    "alSourcePlay",
                    "alSourcePause",
                    "alSourceStop",
                    "alSourceQueueBuffers",
                    "alSourceUnqueueBuffers",
                    "alcOpenDevice",
                    "alcCloseDevice",
                    "alcCreateContext",
                    "alcMakeContextCurrent",
                    "alcDestroyContext",
                    "alcGetCurrentContext",
                    "alcGetContextsDevice",
                    "alcIsExtensionPresent",
                ),
                local_aliases=("soft_oal.dll", "openal32.dll", "libopenal-1.dll"),
            ),
        ),
    ),
    ArchiveSpec(
        id="oggvorbis-x64",
        description="Xiph Ogg/Vorbis 1.3.7 x64 Windows DLLs (static CRT, zero extra DLL deps)",
        version="1.3.7 (aoTuVb6.03 RareWares x64 build)",
        license="BSD-3-Clause",
        url="https://www.rarewares.org/files/ogg/oggvorbis-dlls-1.3.7-aoTuVb6.03-x64.zip",
        filename="oggvorbis-dlls-1.3.7-aoTuVb6.03-x64.zip",
        sha256="aabab39182522c684738800159277f8c7fee08110335f241cfa6f99ca0d91be1",
        size=843612,
        dlls=(
            DllSpec(
                target_name="ogg.dll",
                archive_member="ogg.dll",
                sha256="c4ca068998e31899ef03d6a9459e53ccae091ef3798281cb7fd7a327cb7dd7fa",
                size=108544,
                required=True,
                required_exports=(
                    "ogg_stream_init",
                    "ogg_stream_clear",
                    "ogg_stream_pagein",
                    "ogg_stream_packetout",
                    "ogg_sync_init",
                    "ogg_sync_clear",
                    "ogg_sync_buffer",
                    "ogg_sync_wrote",
                    "ogg_sync_pageout",
                    "ogg_page_eos",
                    "ogg_page_serialno",
                ),
                local_aliases=("ogg.dll", "libogg-0.dll", "libogg.dll"),
            ),
            DllSpec(
                target_name="vorbis.dll",
                archive_member="vorbis.dll",
                sha256="a177c3bbc4ce8e3245f4534fef8c001c5d27609a497f2b2c9c0e9eddbc1f7e43",
                size=1045504,
                required=True,
                required_exports=(
                    "vorbis_info_init",
                    "vorbis_info_clear",
                    "vorbis_comment_init",
                    "vorbis_comment_clear",
                    "vorbis_block_init",
                    "vorbis_block_clear",
                    "vorbis_dsp_clear",
                    "vorbis_synthesis_headerin",
                    "vorbis_synthesis_init",
                    "vorbis_synthesis",
                    "vorbis_synthesis_blockin",
                    "vorbis_synthesis_pcmout",
                    "vorbis_synthesis_read",
                ),
                local_aliases=("vorbis.dll", "libvorbis-0.dll", "libvorbis.dll"),
            ),
            DllSpec(
                target_name="vorbisfile.dll",
                archive_member="vorbisfile.dll",
                sha256="2cc2f241c0cf7fafc21c5354a0d75eba9d078b410a302b76a849642184c44de5",
                size=512000,
                required=True,
                required_exports=(
                    "ov_clear",
                    "ov_open_callbacks",
                    "ov_test_callbacks",
                    "ov_test_open",
                    "ov_bitrate",
                    "ov_streams",
                    "ov_seekable",
                    "ov_pcm_total",
                    "ov_time_total",
                    "ov_raw_seek",
                    "ov_pcm_seek",
                    "ov_time_seek",
                    "ov_raw_tell",
                    "ov_pcm_tell",
                    "ov_time_tell",
                    "ov_info",
                    "ov_comment",
                    "ov_read",
                ),
                local_aliases=("vorbisfile.dll", "libvorbisfile-3.dll", "libvorbisfile.dll"),
            ),
            DllSpec(
                target_name="vorbisenc.dll",
                archive_member="vorbisenc.dll",
                sha256="c867d3a4f5fdda9edfa3b820b0df8360830754094c624c10ad3bf9cbac8c1963",
                size=993792,
                required=False,
                required_exports=(
                    "vorbis_encode_init",
                    "vorbis_encode_ctl",
                ),
                local_aliases=("vorbisenc.dll", "libvorbisenc-2.dll"),
            ),
        ),
    ),
)


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def parse_pe(data: bytes) -> dict[str, Any]:
    """Parse PE/COFF headers, imports, delay-load imports, and exports using stdlib struct."""
    if len(data) < 64 or data[:2] != IMAGE_DOS_SIGNATURE:
        return {"valid": False, "error": "Missing MZ DOS header"}

    pe_off = struct.unpack_from("<I", data, 0x3C)[0]
    if pe_off < 64 or pe_off + 24 > len(data):
        return {"valid": False, "error": f"Invalid PE offset {pe_off:#x}"}

    if data[pe_off : pe_off + 4] != IMAGE_NT_SIGNATURE:
        return {"valid": False, "error": "Missing PE\\0\\0 signature"}

    machine, num_sections, _ts, _sym_ptr, _num_syms, opt_size, characteristics = (
        struct.unpack_from("<HHIIIHH", data, pe_off + 4)
    )

    opt_off = pe_off + 24
    if opt_off + opt_size > len(data) or opt_size < 2:
        return {"valid": False, "error": "Truncated PE optional header"}

    opt_magic = struct.unpack_from("<H", data, opt_off)[0]
    if opt_magic == IMAGE_NT_OPTIONAL_HDR64_MAGIC:
        pe_format = "PE32+"
        dd_off = opt_off + 112
        num_rva_off = opt_off + 108
    elif opt_magic == IMAGE_NT_OPTIONAL_HDR32_MAGIC:
        pe_format = "PE32"
        dd_off = opt_off + 96
        num_rva_off = opt_off + 92
    else:
        return {"valid": False, "error": f"Unknown optional header magic {opt_magic:#x}"}

    num_data_dirs = (
        struct.unpack_from("<I", data, num_rva_off)[0]
        if num_rva_off + 4 <= opt_off + opt_size
        else 0
    )

    def get_data_dir(index: int) -> tuple[int, int]:
        if index >= num_data_dirs:
            return (0, 0)
        off = dd_off + index * 8
        if off + 8 > opt_off + opt_size:
            return (0, 0)
        return struct.unpack_from("<II", data, off)

    # Parse sections for RVA -> file offset mapping
    sec_off = opt_off + opt_size
    sections: list[tuple[int, int, int]] = []
    for i in range(num_sections):
        s = sec_off + i * 40
        if s + 40 > len(data):
            break
        vsize, vaddr, rsize, rptr = struct.unpack_from("<IIII", data, s + 8)
        sections.append((vaddr, max(vsize, rsize), rptr))

    def rva_to_off(rva: int) -> int | None:
        if rva == 0:
            return None
        for vaddr, span, rptr in sections:
            if vaddr <= rva < vaddr + span:
                off = rptr + (rva - vaddr)
                return off if off < len(data) else None
        return None

    def read_cstr(off: int | None) -> str | None:
        if off is None or off >= len(data):
            return None
        end = data.find(b"\x00", off)
        if end < 0:
            return None
        return data[off:end].decode("ascii", errors="replace")

    # Regular imports (directory index 1)
    imports: list[str] = []
    imp_rva, _imp_sz = get_data_dir(1)
    if imp_rva:
        off = rva_to_off(imp_rva)
        while off is not None and off + 20 <= len(data):
            ilt, ts, fc, name_rva, iat = struct.unpack_from("<IIIII", data, off)
            if ilt == 0 and ts == 0 and fc == 0 and name_rva == 0 and iat == 0:
                break
            dll_name = read_cstr(rva_to_off(name_rva))
            if dll_name:
                imports.append(dll_name)
            off += 20

    # Delay-load imports (directory index 13)
    delay_imports: list[str] = []
    dimp_rva, _dimp_sz = get_data_dir(13)
    if dimp_rva:
        off = rva_to_off(dimp_rva)
        while off is not None and off + 32 <= len(data):
            attrs, name_rva, mod_h, iat_rva, int_rva, biat, uiat, ts = (
                struct.unpack_from("<IIIIIIII", data, off)
            )
            if name_rva == 0 and iat_rva == 0:
                break
            # Attributes bit 0 == 1 means RVA-based (standard on PE32+)
            if (attrs & 1) != 0:
                dll_name = read_cstr(rva_to_off(name_rva))
                if dll_name:
                    delay_imports.append(dll_name)
            off += 32

    # Exports (directory index 0)
    exports: list[str] = []
    exp_rva, _exp_sz = get_data_dir(0)
    if exp_rva:
        eoff = rva_to_off(exp_rva)
        if eoff is not None and eoff + 40 <= len(data):
            (
                _flags,
                _ts,
                _maj,
                _min,
                _name_rva,
                _ord_base,
                _num_funcs,
                num_names,
                _funcs_rva,
                names_rva,
                _ords_rva,
            ) = struct.unpack_from("<IIHHIIIIIII", data, eoff)
            noff = rva_to_off(names_rva)
            if noff is not None:
                for i in range(num_names):
                    if noff + (i + 1) * 4 > len(data):
                        break
                    nrva = struct.unpack_from("<I", data, noff + i * 4)[0]
                    sym = read_cstr(rva_to_off(nrva))
                    if sym:
                        exports.append(sym)

    return {
        "valid": True,
        "machine": machine,
        "machine_hex": f"0x{machine:04X}",
        "machine_name": MACHINE_NAMES.get(machine, f"UNKNOWN (0x{machine:04X})"),
        "is_amd64": machine == IMAGE_FILE_MACHINE_AMD64 and opt_magic == IMAGE_NT_OPTIONAL_HDR64_MAGIC,
        "pe_format": pe_format,
        "characteristics": characteristics,
        "is_dll": bool(characteristics & 0x2000),
        "imports": imports,
        "delay_imports": delay_imports,
        "exports_count": len(exports),
        "exports": exports,
    }


def is_windows_apiset(dll_name: str) -> bool:
    low = dll_name.lower()
    return low.startswith("api-ms-win-") or low.startswith("ext-ms-win-")


def get_system32_dir() -> Path | None:
    if os.name != "nt":
        return None
    sysroot = os.environ.get("SystemRoot", r"C:\Windows")
    # If running under 32-bit Python on 64-bit Windows, Sysnative reaches real 64-bit System32
    sysnative = Path(sysroot) / "Sysnative"
    if sysnative.is_dir():
        return sysnative
    system32 = Path(sysroot) / "System32"
    return system32 if system32.is_dir() else None


def verify_import_targets(
    imports: list[str],
    search_dir: Path,
    system32: Path | None,
) -> tuple[bool, list[dict[str, Any]]]:
    """Verify every imported DLL resolves to a valid AMD64 (0x8664) binary or Windows API set."""
    all_ok = True
    details: list[dict[str, Any]] = []

    for imp in imports:
        low = imp.lower()
        if is_windows_apiset(low):
            details.append({
                "dll": imp,
                "status": "ok",
                "source": "windows-apiset",
                "machine_hex": "0x8664",
            })
            continue

        # 1. Check staged directory first (matches Windows executable directory search order)
        local_candidate = search_dir / imp
        if not local_candidate.is_file():
            # Case-insensitive match inside search_dir
            for entry in search_dir.iterdir() if search_dir.is_dir() else ():
                if entry.is_file() and entry.name.lower() == low:
                    local_candidate = entry
                    break

        if local_candidate.is_file():
            pe = parse_pe(local_candidate.read_bytes())
            ok = bool(pe.get("valid") and pe.get("is_amd64"))
            if not ok:
                all_ok = False
            details.append({
                "dll": imp,
                "status": "ok" if ok else "wrong-arch",
                "source": str(local_candidate),
                "machine_hex": pe.get("machine_hex", "invalid"),
            })
            continue

        # 2. Check 64-bit Windows System32 if available
        if system32 is not None:
            sys_candidate = system32 / imp
            if sys_candidate.is_file():
                try:
                    pe = parse_pe(sys_candidate.read_bytes())
                    ok = bool(pe.get("valid") and pe.get("is_amd64"))
                    if not ok:
                        all_ok = False
                    details.append({
                        "dll": imp,
                        "status": "ok" if ok else "wrong-arch",
                        "source": str(sys_candidate),
                        "machine_hex": pe.get("machine_hex", "invalid"),
                    })
                    continue
                except OSError:
                    pass

        # 3. Fallback recognition for well-known built-in Windows OS DLLs (e.g. on Linux CI)
        if low in BUILTIN_WIN64_SYSTEM_DLLS:
            details.append({
                "dll": imp,
                "status": "ok",
                "source": "builtin-win64-os-dll",
                "machine_hex": "0x8664",
            })
            continue

        all_ok = False
        details.append({
            "dll": imp,
            "status": "missing",
            "source": None,
            "machine_hex": None,
        })

    return all_ok, details


def iter_selected_dlls(include_optional: bool) -> list[tuple[ArchiveSpec, DllSpec]]:
    selected: list[tuple[ArchiveSpec, DllSpec]] = []
    for arc in MANIFEST:
        for dll in arc.dlls:
            if dll.required or include_optional:
                selected.append((arc, dll))
    return selected


def download_archive(arc: ArchiveSpec, cache_dir: Path, force: bool = False) -> bytes:
    cache_dir.mkdir(parents=True, exist_ok=True)
    cached_path = cache_dir / arc.filename

    if cached_path.is_file() and not force:
        data = cached_path.read_bytes()
        actual_sha = sha256_bytes(data)
        if actual_sha == arc.sha256:
            return data
        print(
            f"[cache] SHA-256 mismatch for cached {arc.filename} "
            f"(got {actual_sha[:16]}..., expected {arc.sha256[:16]}...); re-downloading.",
            file=sys.stderr,
        )

    req = urllib.request.Request(arc.url, headers={"User-Agent": USER_AGENT})
    try:
        with urllib.request.urlopen(req, timeout=60) as resp:
            data = resp.read()
    except urllib.error.URLError as exc:
        raise RuntimeError(f"Failed to download {arc.url}: {exc}") from exc

    actual_sha = sha256_bytes(data)
    if actual_sha != arc.sha256:
        raise RuntimeError(
            f"SHA-256 verification FAILED for {arc.url}!\n"
            f"  Expected: {arc.sha256}\n"
            f"  Actual  : {actual_sha}"
        )

    cached_path.write_bytes(data)
    return data


def verify_staged_dll(
    dll_path: Path,
    spec: DllSpec | None,
    out_dir: Path,
    system32: Path | None,
    allow_custom_hash: bool = False,
) -> dict[str, Any]:
    result: dict[str, Any] = {
        "name": spec.target_name if spec else dll_path.name,
        "path": str(dll_path),
        "exists": dll_path.is_file(),
        "ok": False,
        "errors": [],
    }
    if not dll_path.is_file():
        result["errors"].append("File not found")
        return result

    data = dll_path.read_bytes()
    actual_sha = sha256_bytes(data)
    result["size"] = len(data)
    result["sha256"] = actual_sha

    if spec is not None and not allow_custom_hash:
        if actual_sha != spec.sha256:
            result["errors"].append(
                f"SHA-256 mismatch (got {actual_sha}, expected {spec.sha256})"
            )

    pe = parse_pe(data)
    result["pe_valid"] = pe.get("valid", False)
    result["machine_hex"] = pe.get("machine_hex")
    result["machine_name"] = pe.get("machine_name")
    result["pe_format"] = pe.get("pe_format")
    result["is_amd64"] = pe.get("is_amd64", False)

    if not pe.get("valid"):
        result["errors"].append(f"Invalid PE image: {pe.get('error')}")
        return result

    if not pe.get("is_amd64"):
        result["errors"].append(
            f"Wrong PE architecture: {pe.get('machine_name')} / {pe.get('pe_format')} "
            "(expected AMD64 0x8664 / PE32+)"
        )

    all_imports = list(pe.get("imports", [])) + list(pe.get("delay_imports", []))
    imps_ok, imp_details = verify_import_targets(all_imports, out_dir, system32)
    result["imports"] = imp_details
    if not imps_ok:
        bad = [d for d in imp_details if d["status"] != "ok"]
        result["errors"].append(
            "Unresolved or non-AMD64 PE imports: "
            + ", ".join(f"{b['dll']} ({b['status']})" for b in bad)
        )

    if spec is not None:
        exports_set = set(pe.get("exports", []))
        missing_exports = sorted(set(spec.required_exports) - exports_set)
        result["exports_count"] = pe.get("exports_count", 0)
        result["missing_exports"] = missing_exports
        if missing_exports:
            result["errors"].append(
                f"Missing required exports ({len(missing_exports)}): "
                + ", ".join(missing_exports[:8])
            )

    result["ok"] = len(result["errors"]) == 0
    return result


def scan_for_stray_32bit_dlls(out_dir: Path) -> list[dict[str, Any]]:
    """Detect any 32-bit x86 (0x014C) DLLs lurking in out_dir."""
    stray: list[dict[str, Any]] = []
    if not out_dir.is_dir():
        return stray
    for entry in sorted(out_dir.iterdir(), key=lambda p: p.name.lower()):
        if not entry.is_file() or entry.suffix.lower() != ".dll":
            continue
        pe = parse_pe(entry.read_bytes())
        if pe.get("valid") and not pe.get("is_amd64"):
            stray.append({
                "name": entry.name,
                "path": str(entry),
                "machine_hex": pe.get("machine_hex"),
                "machine_name": pe.get("machine_name"),
            })
    return stray


def stage_from_local_dir(
    from_dir: Path,
    out_dir: Path,
    include_optional: bool,
    force: bool,
    dry_run: bool,
) -> list[dict[str, Any]]:
    actions: list[dict[str, Any]] = []
    if not from_dir.is_dir():
        raise FileNotFoundError(f"--from-dir does not exist: {from_dir}")

    available = {p.name.lower(): p for p in from_dir.iterdir() if p.is_file()}
    if not dry_run:
        out_dir.mkdir(parents=True, exist_ok=True)

    for _arc, dll in iter_selected_dlls(include_optional):
        src_path: Path | None = None
        for alias in dll.local_aliases:
            if alias.lower() in available:
                src_path = available[alias.lower()]
                break
        dst_path = out_dir / dll.target_name
        if src_path is None:
            raise FileNotFoundError(
                f"Could not find {dll.target_name} (aliases: {', '.join(dll.local_aliases)}) "
                f"in {from_dir}"
            )
        action = "copy" if (force or not dst_path.is_file()) else "keep-existing"
        actions.append({
            "target": dll.target_name,
            "source": str(src_path),
            "dest": str(dst_path),
            "action": action,
        })
        if not dry_run and action == "copy":
            shutil.copy2(src_path, dst_path)
    return actions


def stage_from_manifest(
    out_dir: Path,
    cache_dir: Path,
    include_optional: bool,
    force: bool,
    dry_run: bool,
) -> list[dict[str, Any]]:
    actions: list[dict[str, Any]] = []
    selected_by_arc: dict[str, list[DllSpec]] = {}
    for arc, dll in iter_selected_dlls(include_optional):
        selected_by_arc.setdefault(arc.id, []).append(dll)

    if not dry_run:
        out_dir.mkdir(parents=True, exist_ok=True)

    for arc in MANIFEST:
        dlls = selected_by_arc.get(arc.id, [])
        if not dlls:
            continue

        need_extract: list[DllSpec] = []
        for dll in dlls:
            dst = out_dir / dll.target_name
            if not force and dst.is_file() and sha256_file(dst) == dll.sha256:
                actions.append({
                    "archive": arc.id,
                    "url": arc.url,
                    "archive_sha256": arc.sha256,
                    "target": dll.target_name,
                    "dest": str(dst),
                    "expected_sha256": dll.sha256,
                    "action": "up-to-date",
                })
            else:
                need_extract.append(dll)
                actions.append({
                    "archive": arc.id,
                    "url": arc.url,
                    "archive_sha256": arc.sha256,
                    "member": dll.archive_member,
                    "target": dll.target_name,
                    "dest": str(dst),
                    "expected_sha256": dll.sha256,
                    "action": "would-download-and-extract" if dry_run else "extract",
                })

        if dry_run or not need_extract:
            continue

        raw_zip = download_archive(arc, cache_dir=cache_dir, force=force)
        with zipfile.ZipFile(io.BytesIO(raw_zip)) as zf:
            for dll in need_extract:
                try:
                    member_bytes = zf.read(dll.archive_member)
                except KeyError as exc:
                    raise RuntimeError(
                        f"Archive {arc.filename} missing expected member {dll.archive_member}"
                    ) from exc

                actual_sha = sha256_bytes(member_bytes)
                if actual_sha != dll.sha256:
                    raise RuntimeError(
                        f"Extracted DLL SHA-256 mismatch for {dll.target_name}!\n"
                        f"  Expected: {dll.sha256}\n"
                        f"  Actual  : {actual_sha}"
                    )

                pe = parse_pe(member_bytes)
                if not pe.get("valid") or not pe.get("is_amd64"):
                    raise RuntimeError(
                        f"Extracted DLL {dll.target_name} is not AMD64 (0x8664): "
                        f"{pe.get('machine_name', pe.get('error'))}"
                    )

                dst = out_dir / dll.target_name
                dst.write_bytes(member_bytes)

    return actions


def write_runtime_manifest(out_dir: Path, checks: list[dict[str, Any]]) -> Path:
    manifest_path = out_dir / "manifest.json"
    payload = {
        "architecture": "x86_64-win64 (AMD64 / 0x8664)",
        "sources": [
            {
                "id": arc.id,
                "version": arc.version,
                "license": arc.license,
                "url": arc.url,
                "archive_sha256": arc.sha256,
            }
            for arc in MANIFEST
        ],
        "dlls": checks,
    }
    manifest_path.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
    return manifest_path


def inspect_single_pe(pe_path: Path, search_dir: Path, as_json: bool) -> int:
    if not pe_path.is_file():
        print(f"ERROR: File not found: {pe_path}", file=sys.stderr)
        return 2
    system32 = get_system32_dir()
    report = verify_staged_dll(
        dll_path=pe_path,
        spec=None,
        out_dir=search_dir,
        system32=system32,
        allow_custom_hash=True,
    )
    if as_json:
        print(json.dumps(report, indent=2))
    else:
        status = "PASS" if report["ok"] else "FAIL"
        print(f"=== PE Inspection: {status} ===")
        print(f"File    : {pe_path}")
        print(f"Arch    : {report.get('machine_name')} | {report.get('pe_format')}")
        print(f"SHA-256 : {report.get('sha256')}")
        print(f"Imports ({len(report.get('imports', []))}):")
        for imp in report.get("imports", []):
            print(f"  [{imp['status']:10s}] {imp['dll']:32s} {imp.get('machine_hex') or '-'} ({imp.get('source')})")
        if report["errors"]:
            print("Errors:")
            for err in report["errors"]:
                print(f"  - {err}")
    return 0 if report["ok"] else 1


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Stage and verify 64-bit Windows open-source runtime DLLs for Cossacks 3 Win64."
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=DEFAULT_OUT_DIR,
        help="Target staging directory (default: .local/runtime_win64).",
    )
    parser.add_argument(
        "--cache-dir",
        type=Path,
        default=None,
        help="Archive download cache directory (default: <out-dir>/.cache).",
    )
    parser.add_argument(
        "--from-dir",
        type=Path,
        default=None,
        help="Stage DLLs from a local directory (e.g. MSYS2 UCRT64 bin) instead of downloading.",
    )
    parser.add_argument(
        "--check",
        action="store_true",
        help="Verify staged DLLs (existence, SHA-256, AMD64 PE headers, PE imports, required exports).",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Print planned downloads/extractions and expected SHA-256 hashes without writing files.",
    )
    parser.add_argument(
        "--force",
        action="store_true",
        help="Re-download and overwrite already staged DLLs.",
    )
    parser.add_argument(
        "--include-optional",
        action="store_true",
        help="Also stage optional vorbisenc.dll (not required by Cossacks 3 playback).",
    )
    parser.add_argument(
        "--allow-custom-hash",
        action="store_true",
        help="In --check mode, allow custom SHA-256 hashes (e.g. MSYS2 or self-built x64 DLLs) while still enforcing AMD64 PE & export checks.",
    )
    parser.add_argument(
        "--inspect-pe",
        type=Path,
        default=None,
        help="Inspect any single PE (.exe/.dll) for AMD64 architecture and import resolution.",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Emit machine-readable JSON summary to stdout.",
    )
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(sys.argv[1:] if argv is None else argv)
    out_dir = (args.out_dir if args.out_dir.is_absolute() else (ROOT / args.out_dir)).resolve()
    cache_dir = (
        (args.cache_dir if args.cache_dir.is_absolute() else (ROOT / args.cache_dir)).resolve()
        if args.cache_dir is not None
        else (out_dir / ".cache")
    )

    if args.inspect_pe is not None:
        pe_path = args.inspect_pe if args.inspect_pe.is_absolute() else (ROOT / args.inspect_pe)
        search_dir = out_dir if out_dir.is_dir() else pe_path.resolve().parent
        return inspect_single_pe(pe_path.resolve(), search_dir, as_json=args.json)

    system32 = get_system32_dir()

    if args.dry_run:
        if args.from_dir is not None:
            actions = stage_from_local_dir(
                args.from_dir.resolve(),
                out_dir=out_dir,
                include_optional=args.include_optional,
                force=args.force,
                dry_run=True,
            )
        else:
            actions = stage_from_manifest(
                out_dir=out_dir,
                cache_dir=cache_dir,
                include_optional=args.include_optional,
                force=args.force,
                dry_run=True,
            )
        if args.json:
            print(json.dumps({"mode": "dry-run", "out_dir": str(out_dir), "actions": actions}, indent=2))
        else:
            print(f"=== Win64 Runtime DLLs (DRY RUN) -> {out_dir} ===")
            for act in actions:
                print(f"  [{act['action']}] {act['target']} -> {act['dest']}")
                if "url" in act:
                    print(f"      URL    : {act['url']}")
                    print(f"      SHA256 : {act['expected_sha256']}")
        return 0

    actions: list[dict[str, Any]] = []
    if not args.check:
        try:
            if args.from_dir is not None:
                actions = stage_from_local_dir(
                    args.from_dir.resolve(),
                    out_dir=out_dir,
                    include_optional=args.include_optional,
                    force=args.force,
                    dry_run=False,
                )
            else:
                actions = stage_from_manifest(
                    out_dir=out_dir,
                    cache_dir=cache_dir,
                    include_optional=args.include_optional,
                    force=args.force,
                    dry_run=False,
                )
        except Exception as exc:
            print(f"ERROR: {exc}", file=sys.stderr)
            return 1

    # Always run verification pass (both in --check mode and right after staging)
    allow_custom = args.allow_custom_hash or (args.from_dir is not None)
    checks: list[dict[str, Any]] = []
    for _arc, dll in iter_selected_dlls(args.include_optional):
        checks.append(
            verify_staged_dll(
                dll_path=out_dir / dll.target_name,
                spec=dll,
                out_dir=out_dir,
                system32=system32,
                allow_custom_hash=allow_custom,
            )
        )

    stray_32bit = scan_for_stray_32bit_dlls(out_dir)
    all_ok = all(c["ok"] for c in checks) and len(stray_32bit) == 0

    manifest_written: str | None = None
    if not args.check and all_ok:
        manifest_written = str(write_runtime_manifest(out_dir, checks))

    summary = {
        "mode": "check" if args.check else "stage",
        "out_dir": str(out_dir),
        "all_ok": all_ok,
        "actions": actions,
        "checks": checks,
        "stray_32bit_dlls": stray_32bit,
        "manifest": manifest_written,
    }

    if args.json:
        print(json.dumps(summary, indent=2))
    else:
        status = "OK" if all_ok else "FAILED"
        print(f"=== Win64 Runtime DLLs ({summary['mode'].upper()}): {status} ===")
        print(f"Directory: {out_dir}")
        for c in checks:
            tag = "OK  " if c["ok"] else "FAIL"
            arch = c.get("machine_hex") or "missing"
            imp_list = ", ".join(i["dll"] for i in c.get("imports", []))
            print(f"  [{tag}] {c['name']:16s} arch={arch:7s} exports={c.get('exports_count', 0):3d} imports=[{imp_list}]")
            for err in c["errors"]:
                print(f"         ERROR: {err}")
        if stray_32bit:
            print("\nWARNING: Incompatible non-AMD64 DLLs detected in staging directory:")
            for s in stray_32bit:
                print(f"  - {s['name']} ({s['machine_name']})")
        if manifest_written:
            print(f"\nManifest : {manifest_written}")

    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
