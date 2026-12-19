#!/usr/bin/env python3
"""Isolated 64-bit Win64 Cossacks 3 Game Sandbox Launcher & Smoke Tester.

Zero-dependency Python 3 (stdlib + Win32 ctypes) launcher that lets developers
and players run `cossacks64.exe` against an owned Cossacks 3 installation with
100% isolation (zero writes to Steam/GOG install files or `Documents\\cossacks`).

Key safety & isolation features:
  1. Read-Only Game Discovery: auto-detects Steam / GOG installs or uses `--game-dir`.
  2. Instant Zero-Copy NTFS Junctions: links read-only `data/` (and `dlcs/`) via
     `cmd /c mklink /J` so 10+ GB of assets require 0 bytes copied.
  3. 64-bit Runtime Staging: stages `cossacks64.exe` + verified AMD64 `OpenAL32.dll`,
     `ogg.dll`, `vorbis.dll`, `vorbisfile.dll` (auto-invoking
     `tools/fetch_win64_runtime_dlls.py` if missing) and rejects any 32-bit DLLs.
  4. Full Config & Save Isolation: writes isolated `cossacks.ini` and `cossacks64.ini`
     (`LogFileEnabled=true`, `LogFileRoot=true`, `HideHelloScreen=true`,
     `[FastBoot] SkipHelloScreen=true`) plus redirects `GameSaveDirectoryPath` into
     the sandbox (`log/`, `profiles/`) so `Documents\\cossacks\\` is untouched.
  5. Junction-Safe Cleanup (`--clean`): unlinks reparse points using ONLY `os.rmdir`
     / `cmd /c rmdir` (NEVER calling `shutil.rmtree` across junctions!), leaving the
     owned Steam/GOG game assets 100% untouchable.

Modes:
  python tools/run_win64_sandbox.py --prepare
  python tools/run_win64_sandbox.py --smoke 4
  python tools/run_win64_sandbox.py --diag-smoke --timeout 15 --screenshot diag.png
  python tools/run_win64_sandbox.py --launch
  python tools/run_win64_sandbox.py --clean
  python tools/run_win64_sandbox.py --status --json
"""

from __future__ import annotations

import argparse
import csv
import ctypes
import ctypes.wintypes as wintypes
import datetime
import hashlib
import io
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import time
import zlib
from pathlib import Path
from typing import Any


ROOT = Path(__file__).resolve().parents[1]
DEFAULT_SANDBOX_DIR = ROOT / ".local" / "sandbox_win64"
DEFAULT_EXE_PATH = ROOT / ".local" / "build_win64" / "exe" / "cossacks64.exe"
DEFAULT_RUNTIME_DIR = ROOT / ".local" / "runtime_win64"
DEFAULT_OC3_MODS_DIR = ROOT / "oc3_mods"
FETCH_DLLS_SCRIPT = ROOT / "tools" / "fetch_win64_runtime_dlls.py"
OC3_MODS_SKIP_DIRS = {".git", "__pycache__"}

REQUIRED_RUNTIME_DLLS: tuple[str, ...] = (
    "OpenAL32.dll",
    "ogg.dll",
    "vorbis.dll",
    "vorbisfile.dll",
)
SANDBOX_MANIFEST_NAME = ".sandbox_win64_manifest.json"

# Win32 constants
INVALID_FILE_ATTRIBUTES = 0xFFFFFFFF
FILE_ATTRIBUTE_DIRECTORY = 0x0010
FILE_ATTRIBUTE_REPARSE_POINT = 0x0400

PROCESS_QUERY_INFORMATION = 0x0400
PROCESS_QUERY_LIMITED_INFORMATION = 0x1000
PROCESS_VM_READ = 0x0010
LIST_MODULES_ALL = 0x03

WM_CLOSE = 0x0010
CSIDL_PERSONAL = 0x0005

SEM_FAILCRITICALERRORS = 0x0001
SEM_NOGPFAULTERRORBOX = 0x0002
SEM_NOOPENFILEERRORBOX = 0x8000

PW_CLIENTONLY = 0x00000001
PW_RENDERFULLCONTENT = 0x00000002
SRCCOPY = 0x00CC0020
CAPTUREBLT = 0x40000000
BI_RGB = 0
DIB_RGB_COLORS = 0

DETACHED_PROCESS = 0x00000008
CREATE_NEW_PROCESS_GROUP = 0x00000200

DEFAULT_ALSOFT_INI = (
    "# OpenAL Soft configuration for Cossacks 3 (Win64)\r\n"
    "[general]\r\n"
    "drivers = dsound,\r\n"
    "period_size = 512\r\n"
    "periods = 4\r\n"
    "stereo-mode = speakers\r\n"
    "stereo-encoding = panpot\r\n"
    "cf_level = 0\r\n"
    "frequency = 22050\r\n"
    "resampler = linear\r\n"
    "sources = 256\r\n"
    "output-limiter = true\r\n"
)

PFD_DOUBLEBUFFER = 0x00000001
PFD_DRAW_TO_WINDOW = 0x00000004
PFD_SUPPORT_OPENGL = 0x00000020
PFD_GENERIC_FORMAT = 0x00000040
PFD_GENERIC_ACCELERATED = 0x00001000

# PE constants
IMAGE_DOS_SIGNATURE = b"MZ"
IMAGE_NT_SIGNATURE = b"PE\x00\x00"
IMAGE_FILE_MACHINE_I386 = 0x014C
IMAGE_FILE_MACHINE_AMD64 = 0x8664
IMAGE_NT_OPTIONAL_HDR64_MAGIC = 0x020B

# Known 64-bit OpenGL ICD & graphics/audio module matchers
OPENGL_ICD_PATTERNS = (
    "opengl32.dll",
    "glu32.dll",
    "nvoglv64.dll",
    "nvoglv32.dll",
    "atio6axx.dll",
    "atig6pxx.dll",
    "atig6txx.dll",
    "amdxc64.dll",
    "ig7icd64.dll",
    "ig8icd64.dll",
    "ig9icd64.dll",
    "ig10icd64.dll",
    "ig11icd64.dll",
    "ig12icd64.dll",
    "igxelpicd64.dll",
    "igxeicd64.dll",
    "opengl32sw.dll",
    "mesa",
    "llvmpipe",
)
AUDIO_MODULE_NAMES = {
    "openal32.dll",
    "soft_oal.dll",
    "ogg.dll",
    "vorbis.dll",
    "vorbisfile.dll",
    "vorbisenc.dll",
    "winmm.dll",
    "dsound.dll",
    "avrt.dll",
}

DEFAULT_GAME_CANDIDATES: tuple[Path, ...] = (
    Path(r"C:\Program Files (x86)\Steam\steamapps\common\Cossacks 3"),
    Path(r"D:\SteamLibrary\steamapps\common\Cossacks 3"),
    Path(r"C:\Program Files\Steam\steamapps\common\Cossacks 3"),
    Path(r"E:\SteamLibrary\steamapps\common\Cossacks 3"),
    Path(r"F:\SteamLibrary\steamapps\common\Cossacks 3"),
    Path(r"C:\SteamLibrary\steamapps\common\Cossacks 3"),
    Path(r"C:\GOG Games\Cossacks 3"),
    Path(r"D:\GOG Games\Cossacks 3"),
)


# ---------------------------------------------------------------------------
# Win32 ctypes structures & helpers
# ---------------------------------------------------------------------------

class RECT(ctypes.Structure):
    _fields_ = [
        ("left", wintypes.LONG),
        ("top", wintypes.LONG),
        ("right", wintypes.LONG),
        ("bottom", wintypes.LONG),
    ]


class PIXELFORMATDESCRIPTOR(ctypes.Structure):
    _fields_ = [
        ("nSize", wintypes.WORD),
        ("nVersion", wintypes.WORD),
        ("dwFlags", wintypes.DWORD),
        ("iPixelType", wintypes.BYTE),
        ("cColorBits", wintypes.BYTE),
        ("cRedBits", wintypes.BYTE),
        ("cRedShift", wintypes.BYTE),
        ("cGreenBits", wintypes.BYTE),
        ("cGreenShift", wintypes.BYTE),
        ("cBlueBits", wintypes.BYTE),
        ("cBlueShift", wintypes.BYTE),
        ("cAlphaBits", wintypes.BYTE),
        ("cAlphaShift", wintypes.BYTE),
        ("cAccumBits", wintypes.BYTE),
        ("cAccumRedBits", wintypes.BYTE),
        ("cAccumGreenBits", wintypes.BYTE),
        ("cAccumBlueBits", wintypes.BYTE),
        ("cAccumAlphaBits", wintypes.BYTE),
        ("cDepthBits", wintypes.BYTE),
        ("cStencilBits", wintypes.BYTE),
        ("cAuxBuffers", wintypes.BYTE),
        ("iLayerType", wintypes.BYTE),
        ("bReserved", wintypes.BYTE),
        ("dwLayerMask", wintypes.DWORD),
        ("dwVisibleMask", wintypes.DWORD),
        ("dwDamageMask", wintypes.DWORD),
    ]


class PROCESS_MEMORY_COUNTERS_EX(ctypes.Structure):
    _fields_ = [
        ("cb", wintypes.DWORD),
        ("PageFaultCount", wintypes.DWORD),
        ("PeakWorkingSetSize", ctypes.c_size_t),
        ("WorkingSetSize", ctypes.c_size_t),
        ("QuotaPeakPagedPoolUsage", ctypes.c_size_t),
        ("QuotaPagedPoolUsage", ctypes.c_size_t),
        ("QuotaPeakNonPagedPoolUsage", ctypes.c_size_t),
        ("QuotaNonPagedPoolUsage", ctypes.c_size_t),
        ("PagefileUsage", ctypes.c_size_t),
        ("PeakPagefileUsage", ctypes.c_size_t),
        ("PrivateUsage", ctypes.c_size_t),
    ]


class BITMAPINFOHEADER(ctypes.Structure):
    _fields_ = [
        ("biSize", wintypes.DWORD),
        ("biWidth", wintypes.LONG),
        ("biHeight", wintypes.LONG),
        ("biPlanes", wintypes.WORD),
        ("biBitCount", wintypes.WORD),
        ("biCompression", wintypes.DWORD),
        ("biSizeImage", wintypes.DWORD),
        ("biXPelsPerMeter", wintypes.LONG),
        ("biYPelsPerMeter", wintypes.LONG),
        ("biClrUsed", wintypes.DWORD),
        ("biClrImportant", wintypes.DWORD),
    ]


class BITMAPINFO(ctypes.Structure):
    _fields_ = [
        ("bmiHeader", BITMAPINFOHEADER),
        ("bmiColors", wintypes.DWORD * 3),
    ]


class _SilentErrorMode:
    """Temporarily set SEM_FAILCRITICALERRORS | SEM_NOGPFAULTERRORBOX | SEM_NOOPENFILEERRORBOX.

    Child processes created via CreateProcess/subprocess.Popen inherit this error mode,
    preventing Windows crash popups, missing-DLL dialogs, and error ding sounds.
    """

    def __init__(self, enabled: bool = True) -> None:
        self.enabled = enabled
        self._prev_mode: int | None = None

    def __enter__(self) -> "_SilentErrorMode":
        if not self.enabled or os.name != "nt":
            return self
        kernel32 = ctypes.windll.kernel32
        kernel32.SetErrorMode.argtypes = [wintypes.UINT]
        kernel32.SetErrorMode.restype = wintypes.UINT
        flags = SEM_FAILCRITICALERRORS | SEM_NOGPFAULTERRORBOX | SEM_NOOPENFILEERRORBOX
        prev = int(kernel32.SetErrorMode(flags))
        self._prev_mode = prev
        kernel32.SetErrorMode(prev | flags)
        return self

    def __exit__(self, _exc_type: Any, _exc_val: Any, _exc_tb: Any) -> None:
        if self._prev_mode is not None and os.name == "nt":
            kernel32 = ctypes.windll.kernel32
            kernel32.SetErrorMode.argtypes = [wintypes.UINT]
            kernel32.SetErrorMode.restype = wintypes.UINT
            kernel32.SetErrorMode(self._prev_mode)


def ensure_windows() -> None:
    if os.name != "nt":
        raise RuntimeError(
            "tools/run_win64_sandbox.py requires Windows (NTFS junctions + Win32 API)."
        )


def get_win32_file_attributes(path: Path) -> int:
    kernel32 = ctypes.windll.kernel32
    kernel32.GetFileAttributesW.argtypes = [wintypes.LPCWSTR]
    kernel32.GetFileAttributesW.restype = wintypes.DWORD
    return int(kernel32.GetFileAttributesW(str(path)))


def is_reparse_point(path: Path) -> bool:
    """True iff `path` is an NTFS junction, directory symlink, or file symlink."""
    attrs = get_win32_file_attributes(path)
    if attrs == INVALID_FILE_ATTRIBUTES:
        return False
    return bool(attrs & FILE_ATTRIBUTE_REPARSE_POINT)


def path_exists_no_follow(path: Path) -> bool:
    """True iff `path` exists as a file, dir, or reparse point (even broken junction)."""
    return get_win32_file_attributes(path) != INVALID_FILE_ATTRIBUTES


def get_documents_dir_like_engine() -> tuple[str | None, str | None, bool]:
    """Query CSIDL_PERSONAL using both ANSI (like OSWCrossPlatform.pas) and Wide API.

    Returns `(docs_ansi_decoded, docs_wide, ansi_is_valid_utf8)`.
    Because FPC/Lazarus LCL `OSWDirectoryExists` interprets `AnsiString` as UTF-8,
    a non-ASCII MBCS path returned by `SHGetSpecialFolderPathA` (such as a localized
    Documents folder name) is NOT valid UTF-8, causing `OSWGetAppSaveDirectoryPath` to fall
    back to `ExtractFilePath(Application.ExeName)` (the sandbox root itself!).
    """
    shell32 = ctypes.windll.shell32
    buf_w = ctypes.create_unicode_buffer(260)
    ok_w = bool(shell32.SHGetSpecialFolderPathW(0, buf_w, CSIDL_PERSONAL, False))
    docs_w = buf_w.value if ok_w and buf_w.value else None

    buf_a = ctypes.create_string_buffer(260)
    ok_a = bool(shell32.SHGetSpecialFolderPathA(0, buf_a, CSIDL_PERSONAL, False))
    docs_a: str | None = None
    ansi_is_utf8 = False
    if ok_a and buf_a.value:
        raw_a = buf_a.value
        try:
            raw_a.decode("utf-8")
            ansi_is_utf8 = True
        except UnicodeDecodeError:
            ansi_is_utf8 = False
        try:
            docs_a = raw_a.decode("mbcs")
        except UnicodeDecodeError:
            docs_a = None
    return docs_a, docs_w, ansi_is_utf8


# ---------------------------------------------------------------------------
# Minimal PE header verification (pure stdlib)
# ---------------------------------------------------------------------------

def inspect_pe_header(path: Path) -> dict[str, Any]:
    """Verify PE/COFF architecture (AMD64 0x8664 / PE32+ vs x86 0x014C)."""
    if not path.is_file():
        return {"exists": False, "valid": False, "error": "File not found"}
    try:
        with path.open("rb") as f:
            data = f.read(4096)
    except OSError as exc:
        return {"exists": True, "valid": False, "error": str(exc)}

    if len(data) < 64 or data[:2] != IMAGE_DOS_SIGNATURE:
        return {"exists": True, "valid": False, "error": "Missing MZ header"}
    pe_off = struct.unpack_from("<I", data, 0x3C)[0]
    if pe_off + 26 > len(data):
        try:
            with path.open("rb") as f:
                f.seek(pe_off)
                hdr = f.read(32)
        except OSError as exc:
            return {"exists": True, "valid": False, "error": str(exc)}
        if len(hdr) < 26 or hdr[:4] != IMAGE_NT_SIGNATURE:
            return {"exists": True, "valid": False, "error": "Missing PE signature"}
        machine = struct.unpack_from("<H", hdr, 4)[0]
        opt_magic = struct.unpack_from("<H", hdr, 24)[0]
    else:
        if data[pe_off : pe_off + 4] != IMAGE_NT_SIGNATURE:
            return {"exists": True, "valid": False, "error": "Missing PE signature"}
        machine = struct.unpack_from("<H", data, pe_off + 4)[0]
        opt_magic = struct.unpack_from("<H", data, pe_off + 24)[0]

    is_amd64 = machine == IMAGE_FILE_MACHINE_AMD64 and opt_magic == IMAGE_NT_OPTIONAL_HDR64_MAGIC
    return {
        "exists": True,
        "valid": True,
        "size_bytes": path.stat().st_size,
        "machine_hex": f"0x{machine:04X}",
        "is_amd64": is_amd64,
        "is_x86": machine == IMAGE_FILE_MACHINE_I386,
        "pe_format": "PE32+" if opt_magic == IMAGE_NT_OPTIONAL_HDR64_MAGIC else "PE32",
    }


def scan_stray_32bit_dlls(directory: Path) -> list[dict[str, Any]]:
    stray: list[dict[str, Any]] = []
    if not directory.is_dir():
        return stray
    for entry in sorted(directory.iterdir(), key=lambda p: p.name.lower()):
        if not entry.is_file() or entry.suffix.lower() != ".dll":
            continue
        pe = inspect_pe_header(entry)
        if pe.get("valid") and not pe.get("is_amd64"):
            stray.append({
                "name": entry.name,
                "machine_hex": pe.get("machine_hex"),
                "pe_format": pe.get("pe_format"),
            })
    return stray


# ---------------------------------------------------------------------------
# Read-Only Game Discovery & Untouched Verification
# ---------------------------------------------------------------------------

def _discover_steam_vdf_libraries() -> list[Path]:
    """Read-only parse of Steam libraryfolders.vdf to locate additional Steam libraries."""
    libraries: list[Path] = []
    vdf_candidates = (
        Path(r"C:\Program Files (x86)\Steam\steamapps\libraryfolders.vdf"),
        Path(r"C:\Program Files\Steam\steamapps\libraryfolders.vdf"),
    )
    path_re = re.compile(r'"path"\s+"([^"]+)"', re.IGNORECASE)
    for vdf in vdf_candidates:
        if not vdf.is_file():
            continue
        try:
            text = vdf.read_text(encoding="utf-8", errors="ignore")
        except OSError:
            continue
        for match in path_re.finditer(text):
            raw_path = match.group(1).replace("\\\\", "\\")
            candidate = Path(raw_path) / "steamapps" / "common" / "Cossacks 3"
            if candidate not in libraries:
                libraries.append(candidate)
    return libraries


def validate_game_dir(game_dir: Path) -> tuple[bool, list[str]]:
    """Read-only validation that `game_dir` looks like a Cossacks 3 installation."""
    issues: list[str] = []
    if not game_dir.is_dir():
        issues.append(f"Game directory does not exist: {game_dir}")
        return False, issues
    data_dir = game_dir / "data"
    if not data_dir.is_dir():
        issues.append(f"Missing required 'data' directory inside: {game_dir}")
        return False, issues
    return True, issues


def discover_game_dir(explicit: Path | None) -> tuple[Path, str, list[str]]:
    """Auto-detect an owned Cossacks 3 installation without modifying anything."""
    checked: list[str] = []

    if explicit is not None:
        resolved = explicit.resolve()
        checked.append(str(resolved))
        ok, issues = validate_game_dir(resolved)
        if not ok:
            raise FileNotFoundError("; ".join(issues))
        return resolved, "cli:--game-dir", checked

    env_dir = os.environ.get("COSSACKS3_GAME_DIR", "").strip()
    if env_dir:
        candidate = Path(env_dir).resolve()
        checked.append(str(candidate))
        ok, _ = validate_game_dir(candidate)
        if ok:
            return candidate, "env:COSSACKS3_GAME_DIR", checked

    candidates: list[Path] = list(DEFAULT_GAME_CANDIDATES)
    for extra in _discover_steam_vdf_libraries():
        if all(str(extra).lower() != str(c).lower() for c in candidates):
            candidates.append(extra)

    for cand in candidates:
        checked.append(str(cand))
        ok, _ = validate_game_dir(cand)
        if ok:
            return cand.resolve(), "auto-detect", checked

    raise FileNotFoundError(
        "Could not auto-detect an owned Cossacks 3 installation. "
        f"Searched: {', '.join(checked)}. Pass --game-dir <path> explicitly."
    )


def snapshot_dir_readonly(path: Path) -> dict[str, Any]:
    """Capture a fast read-only snapshot (entries, sizes, mtimes) for untouched checks."""
    if not path.is_dir():
        return {"exists": False, "path": str(path), "entries": {}}
    entries: dict[str, dict[str, Any]] = {}
    try:
        with os.scandir(path) as it:
            for entry in it:
                try:
                    st = entry.stat(follow_symlinks=False)
                    entries[entry.name] = {
                        "is_dir": entry.is_dir(follow_symlinks=False),
                        "size": st.st_size if not entry.is_dir(follow_symlinks=False) else 0,
                        "mtime_ns": st.st_mtime_ns,
                    }
                except OSError:
                    entries[entry.name] = {"error": "stat-failed"}
    except OSError as exc:
        return {"exists": True, "path": str(path), "error": str(exc), "entries": {}}
    return {"exists": True, "path": str(path), "entry_count": len(entries), "entries": entries}


def compare_snapshots(before: dict[str, Any], after: dict[str, Any]) -> dict[str, Any]:
    if not before.get("exists") and not after.get("exists"):
        return {"untouched": True, "added": [], "removed": [], "modified": []}
    b_entries = before.get("entries", {})
    a_entries = after.get("entries", {})
    added = sorted(set(a_entries) - set(b_entries))
    removed = sorted(set(b_entries) - set(a_entries))
    modified = sorted(
        k for k in (set(a_entries) & set(b_entries)) if a_entries[k] != b_entries[k]
    )
    return {
        "untouched": not (added or removed or modified),
        "added": added,
        "removed": removed,
        "modified": modified,
    }


# ---------------------------------------------------------------------------
# Safe NTFS Junction Creation & Removal (NEVER traverse junctions!)
# ---------------------------------------------------------------------------

def get_junction_target(link_path: Path) -> str | None:
    if not is_reparse_point(link_path):
        return None
    try:
        resolved = os.path.realpath(str(link_path))
        if resolved.lower() != str(link_path.resolve()).lower():
            return resolved
    except OSError:
        pass
    try:
        raw = os.readlink(str(link_path))
        if raw.startswith("\\\\?\\"):
            raw = raw[4:]
        return raw
    except OSError:
        return None


def remove_junction_only(link_path: Path) -> dict[str, Any]:
    """Safely remove an NTFS junction / directory symlink without touching its target.

    CRITICAL SAFETY: Uses ONLY `os.rmdir` (with `cmd /c rmdir` fallback).
    NEVER calls `shutil.rmtree`!
    """
    if not path_exists_no_follow(link_path):
        return {"path": str(link_path), "action": "already-absent"}
    if not is_reparse_point(link_path):
        raise RuntimeError(
            f"Refusing to remove non-junction path via remove_junction_only: {link_path}"
        )

    target_before = get_junction_target(link_path)
    method = "os.rmdir"
    try:
        os.rmdir(link_path)
    except OSError:
        method = "cmd-rmdir"
        proc = subprocess.run(
            ["cmd", "/c", "rmdir", str(link_path)],
            capture_output=True,
            text=True,
            check=False,
        )
        if proc.returncode != 0 or path_exists_no_follow(link_path):
            raise RuntimeError(
                f"Failed to unlink junction {link_path}: "
                f"{(proc.stderr or proc.stdout).strip()}"
            )

    target_still_exists = Path(target_before).is_dir() if target_before else None
    return {
        "path": str(link_path),
        "action": "unlinked-junction",
        "method": method,
        "target": target_before,
        "target_still_exists": target_still_exists,
    }


def create_ntfs_junction(link_path: Path, target_path: Path) -> dict[str, Any]:
    """Create (or verify existing) NTFS directory junction via `cmd /c mklink /J`."""
    target_abs = target_path.resolve()
    if not target_abs.is_dir():
        raise FileNotFoundError(f"Junction target directory does not exist: {target_abs}")

    if path_exists_no_follow(link_path):
        if is_reparse_point(link_path):
            current = get_junction_target(link_path)
            if current and os.path.normcase(os.path.normpath(current)) == os.path.normcase(
                os.path.normpath(str(target_abs))
            ):
                return {
                    "link": str(link_path),
                    "target": str(target_abs),
                    "action": "reused-junction",
                }
            remove_junction_only(link_path)
        else:
            raise RuntimeError(
                f"Refusing to overwrite non-junction path at {link_path}; "
                "run --clean or remove it manually first."
            )

    proc = subprocess.run(
        ["cmd", "/c", "mklink", "/J", str(link_path), str(target_abs)],
        capture_output=True,
        text=True,
        check=False,
    )
    if proc.returncode != 0 or not is_reparse_point(link_path):
        raise RuntimeError(
            f"mklink /J failed for {link_path} -> {target_abs}: "
            f"{(proc.stderr or proc.stdout).strip()}"
        )

    return {
        "link": str(link_path),
        "target": str(target_abs),
        "action": "created-junction",
    }


def _assert_safe_sandbox_target(sandbox_dir: Path, force: bool = False) -> None:
    """Guardrail preventing accidental cleanup of drive roots, Steam dirs, or Documents."""
    resolved = sandbox_dir.resolve()
    if resolved == resolved.parent:
        raise RuntimeError(f"Refusing to clean filesystem root: {resolved}")
    low = str(resolved).lower()
    if "steamapps" in low or low.endswith("\\cossacks 3") or low.endswith("\\cossacks"):
        raise RuntimeError(f"Refusing to clean game/Documents directory: {resolved}")

    docs_a, docs_w, _ = get_documents_dir_like_engine()
    for d in (docs_a, docs_w):
        if d and os.path.normcase(str(resolved)) == os.path.normcase(d):
            raise RuntimeError(f"Refusing to clean user Documents directory: {resolved}")

    manifest = resolved / SANDBOX_MANIFEST_NAME
    is_default = os.path.normcase(str(resolved)) == os.path.normcase(str(DEFAULT_SANDBOX_DIR.resolve()))
    if not force and not manifest.is_file() and not is_default:
        raise RuntimeError(
            f"Refusing to clean {resolved}: missing {SANDBOX_MANIFEST_NAME} marker "
            "(pass --force if you are sure this is a sandbox directory)."
        )


def safe_clean_sandbox(sandbox_dir: Path, force: bool = False) -> dict[str, Any]:
    """Safely unlink all NTFS junctions first, then delete remaining sandbox files.

    NEVER calls `shutil.rmtree()` — walks explicitly without following reparse points,
    unlinks junctions via `os.rmdir`/`cmd /c rmdir`, verifies zero reparse points
    remain, and removes normal files and empty directories bottom-up.
    """
    result: dict[str, Any] = {
        "sandbox_dir": str(sandbox_dir),
        "existed": path_exists_no_follow(sandbox_dir),
        "unlinked_junctions": [],
        "removed_files": 0,
        "removed_dirs": 0,
        "verified_targets": [],
        "ok": True,
    }
    if not result["existed"]:
        result["action"] = "already-clean"
        return result

    _assert_safe_sandbox_target(sandbox_dir, force=force)

    # Read manifest (if present) to verify linked Steam directories remain intact afterwards
    recorded_targets: list[str] = []
    manifest_path = sandbox_dir / SANDBOX_MANIFEST_NAME
    if manifest_path.is_file():
        try:
            manifest_data = json.loads(manifest_path.read_text(encoding="utf-8"))
            for j in manifest_data.get("junctions", []):
                if j.get("target"):
                    recorded_targets.append(str(j["target"]))
            if manifest_data.get("game_dir"):
                result["recorded_game_dir"] = manifest_data["game_dir"]
        except (OSError, json.JSONDecodeError):
            pass

    if is_reparse_point(sandbox_dir):
        info = remove_junction_only(sandbox_dir)
        result["unlinked_junctions"].append(info)
        result["action"] = "unlinked-root-junction"
        return result

    # Pass 1: Non-following scan to discover & unlink ALL reparse points first
    def unlink_all_reparse_points(current: Path) -> None:
        with os.scandir(current) as it:
            entries = list(it)
        for entry in entries:
            p = Path(entry.path)
            if is_reparse_point(p):
                if entry.is_dir(follow_symlinks=False):
                    info = remove_junction_only(p)
                    result["unlinked_junctions"].append(info)
                else:
                    os.unlink(p)
                    result["removed_files"] += 1
            elif entry.is_dir(follow_symlinks=False):
                unlink_all_reparse_points(p)

    unlink_all_reparse_points(sandbox_dir)

    # Pass 2: Verify zero reparse points remain anywhere inside sandbox_dir
    def verify_no_reparse_points(current: Path) -> None:
        with os.scandir(current) as it:
            for entry in it:
                p = Path(entry.path)
                if is_reparse_point(p):
                    raise RuntimeError(f"Safety abort: reparse point still present at {p}")
                if entry.is_dir(follow_symlinks=False):
                    verify_no_reparse_points(p)

    verify_no_reparse_points(sandbox_dir)

    # Pass 3: Remove normal files and empty directories bottom-up (NEVER shutil.rmtree)
    def remove_plain_tree(current: Path) -> None:
        with os.scandir(current) as it:
            entries = list(it)
        for entry in entries:
            p = Path(entry.path)
            if is_reparse_point(p):
                raise RuntimeError(f"Safety abort: unexpected reparse point at {p}")
            if entry.is_dir(follow_symlinks=False):
                remove_plain_tree(p)
                os.rmdir(p)
                result["removed_dirs"] += 1
            else:
                try:
                    os.unlink(p)
                except PermissionError:
                    os.chmod(p, 0o666)
                    os.unlink(p)
                result["removed_files"] += 1

    remove_plain_tree(sandbox_dir)
    os.rmdir(sandbox_dir)
    result["removed_dirs"] += 1
    result["action"] = "cleaned"

    # Verify all linked external game asset folders still exist untouched
    seen_targets: set[str] = set()
    for t in recorded_targets + [
        u["target"] for u in result["unlinked_junctions"] if u.get("target")
    ]:
        norm = os.path.normcase(t)
        if norm in seen_targets:
            continue
        seen_targets.add(norm)
        tp = Path(t)
        exists = tp.is_dir()
        result["verified_targets"].append({
            "target": t,
            "still_exists": exists,
        })
        if not exists:
            result["ok"] = False

    return result


# ---------------------------------------------------------------------------
# Runtime DLL Staging (auto-invokes fetch_win64_runtime_dlls.py if missing)
# ---------------------------------------------------------------------------

def ensure_runtime_dlls(runtime_dir: Path, auto_fetch: bool = True) -> dict[str, Any]:
    """Ensure all 4 required AMD64 audio DLLs exist in `runtime_dir`."""
    def check_present() -> tuple[list[str], list[dict[str, Any]]]:
        missing: list[str] = []
        details: list[dict[str, Any]] = []
        for dll_name in REQUIRED_RUNTIME_DLLS:
            p = runtime_dir / dll_name
            pe = inspect_pe_header(p)
            ok = bool(pe.get("exists") and pe.get("valid") and pe.get("is_amd64"))
            if not ok:
                missing.append(dll_name)
            details.append({
                "name": dll_name,
                "path": str(p),
                "ok": ok,
                "machine_hex": pe.get("machine_hex"),
                "size_bytes": pe.get("size_bytes"),
                "error": pe.get("error"),
            })
        return missing, details

    missing, details = check_present()
    alsoft_path = runtime_dir / "alsoft.ini"
    alsoft_missing = not alsoft_path.is_file()
    fetched = False
    fetch_output: str | None = None

    if (missing or alsoft_missing) and auto_fetch:
        if not FETCH_DLLS_SCRIPT.is_file():
            if missing:
                raise FileNotFoundError(
                    f"Missing runtime DLLs ({', '.join(missing)}) in {runtime_dir} "
                    f"and fetcher script not found at {FETCH_DLLS_SCRIPT}."
                )
        else:
            proc = subprocess.run(
                [sys.executable, str(FETCH_DLLS_SCRIPT), "--out-dir", str(runtime_dir)],
                capture_output=True,
                text=True,
                check=False,
            )
            fetch_output = (proc.stdout + "\n" + proc.stderr).strip()
            if proc.returncode != 0:
                raise RuntimeError(
                    f"fetch_win64_runtime_dlls.py failed (exit {proc.returncode}):\n{fetch_output}"
                )
            fetched = True
            missing, details = check_present()

    if missing:
        raise RuntimeError(
            f"Required 64-bit runtime DLLs missing or non-AMD64 in {runtime_dir}: "
            f"{', '.join(missing)}"
        )

    return {
        "runtime_dir": str(runtime_dir),
        "auto_fetched": fetched,
        "fetch_output": fetch_output,
        "dlls": details,
        "alsoft_ini": {
            "path": str(alsoft_path),
            "exists": alsoft_path.is_file(),
        },
    }


# ---------------------------------------------------------------------------
# Isolated INI Generation & Sandbox Preparation
# ---------------------------------------------------------------------------

def compute_isolated_save_dir_setting(sandbox_dir: Path) -> dict[str, Any]:
    """Compute `GameSaveDirectoryPath` so OSWGetAppSaveDirectoryPath stays inside sandbox.

    `OSWCrossPlatform.pas:OSWGetAppSaveDirectoryPath` does:
      1. SHGetSpecialFolderPathA(0, Result, CSIDL_PERSONAL, False)
      2. If not OSWDirectoryExists(Result): Result := ExtractFilePath(ExeName) (without trailing \\)
      3. Result := Result + '\\' + GameSaveDirectoryPath + '\\'

    In FPC/Lazarus LCL (`cossacks64.exe`), `OSWDirectoryExists` expects UTF-8:
      - If `SHGetSpecialFolderPathA` returns valid UTF-8 (ASCII) and exists on the same
        drive as `sandbox_dir`, `os.path.relpath(sandbox_dir, docs_a)` resolves directly
        to `<sandbox_dir>\\` with ZERO files created anywhere inside `Documents\\`.
      - If `SHGetSpecialFolderPathA` returns non-UTF-8 MBCS bytes (e.g. a localized
        non-ASCII Documents folder name), `OSWDirectoryExists` returns False and
        the engine automatically falls back to `<sandbox_dir>`, so setting
        `GameSaveDirectoryPath = .` resolves directly to `<sandbox_dir>\\`!
    """
    docs_a, docs_w, ansi_is_utf8 = get_documents_dir_like_engine()
    sandbox_abs = sandbox_dir.resolve()

    if docs_a and ansi_is_utf8 and os.path.isdir(docs_a):
        try:
            rel = os.path.relpath(str(sandbox_abs), docs_a)
            return {
                "value": rel,
                "strategy": "relpath-from-documents-to-sandbox",
                "documents_dir": docs_a,
                "resolved_save_dir": str(sandbox_abs),
                "touches_documents": False,
            }
        except ValueError:
            # Cross-drive (e.g. Documents on C:\, repo on D:\): cannot use `..` across drives.
            # Use a dedicated isolated folder name so Documents\cossacks is still untouched.
            isolated_name = "cossacks_win64_sandbox"
            return {
                "value": isolated_name,
                "strategy": "cross-drive-isolated-documents-subdir",
                "documents_dir": docs_a,
                "resolved_save_dir": str(Path(docs_a) / isolated_name),
                "touches_documents": True,
                "touches_documents_cossacks": False,
            }

    # Engine's UTF-8 OSWDirectoryExists returns False for non-UTF-8 MBCS Documents
    # (or missing Documents), so OSWGetAppSaveDirectoryPath falls back to sandbox_abs.
    return {
        "value": ".",
        "strategy": "engine-exe-root-fallback",
        "documents_dir": docs_w or docs_a,
        "resolved_save_dir": str(sandbox_abs),
        "touches_documents": False,
    }


def render_isolated_ini(save_dir_value: str) -> str:
    """Render polyglot `cossacks.ini` / `cossacks64.ini` readable by BOTH:
      - `TOSWParserEx` (`section.begin ... section.end`; ignores `[FastBoot]` lkText inside section)
      - Standard `TIniFile` (`[FastBoot]` -> `SkipHelloScreen=true`)
    """
    return (
        "section.begin\r\n"
        f"   GameSaveDirectoryPath = {save_dir_value}\r\n"
        "   LogFileEnabled = true\r\n"
        "   LogFileRoot = true\r\n"
        "   LogFileName = cos\r\n"
        "   HideHelloScreen = true\r\n"
        "[FastBoot]\r\n"
        "   SkipHelloScreen = true\r\n"
        "section.end\r\n"
    )


def _sha256_file(path: Path) -> str:
    """Compute SHA-256 hex digest of a file in 1 MiB chunks."""
    h = hashlib.sha256()
    with path.open("rb") as f:
        while True:
            chunk = f.read(1024 * 1024)
            if not chunk:
                break
            h.update(chunk)
    return h.hexdigest()


def copy_if_changed(src: Path, dst: Path, locked_hint: str = "") -> str:
    """Copy `src` to `dst` unless `dst` already exists with identical size and SHA-256.

    Returns `'skipped-identical'` or `'copied'`.
    """
    try:
        if dst.is_file():
            if src.stat().st_size == dst.stat().st_size and _sha256_file(src) == _sha256_file(dst):
                return "skipped-identical"
    except OSError:
        pass

    try:
        shutil.copy2(src, dst)
        return "copied"
    except PermissionError as exc:
        hint = locked_hint or f"Is {dst.name} currently in use? Close it and try again."
        raise PermissionError(f"Cannot update {dst} (file is locked). {hint}") from exc


def discover_user_replay_source_dirs() -> list[Path]:
    """Locate read-only user Cossacks 3 `profiles/` directories in Documents / OneDrive."""
    doc_roots: list[Path] = []
    docs_a, docs_w, _ = get_documents_dir_like_engine()
    for raw in (docs_w, docs_a):
        if raw:
            doc_roots.append(Path(raw))

    home = Path.home()
    doc_roots.extend([
        home / "Documents",
        home / "OneDrive" / "Documents",
    ])
    onedrive_dirs: list[Path] = [home / "OneDrive"]
    onedrive_env = os.environ.get("OneDrive", "").strip()
    if onedrive_env:
        od = Path(onedrive_env)
        doc_roots.append(od / "Documents")
        onedrive_dirs.append(od)

    # Also check top-level localized OneDrive folders (e.g. non-English Documents)
    for od_dir in onedrive_dirs:
        try:
            if od_dir.is_dir():
                for child in od_dir.iterdir():
                    if child.is_dir():
                        doc_roots.append(child)
        except OSError:
            pass

    seen: set[str] = set()
    profile_roots: list[Path] = []
    for root in doc_roots:
        cand = root / "cossacks" / "profiles"
        try:
            if not cand.is_dir():
                continue
            resolved = cand.resolve()
        except OSError:
            continue
        key = os.path.normcase(str(resolved))
        if key not in seen:
            seen.add(key)
            profile_roots.append(resolved)
    return profile_roots


def sync_replays_to_sandbox(sandbox_dir: Path, profile_name: str = "Cossack") -> dict[str, Any]:
    """Read-only copy-if-missing of `*.rep` replays from user Documents/OneDrive into sandbox.

    NEVER modifies, renames, or deletes anything in the user's Documents folders.
    """
    sandbox_abs = sandbox_dir.resolve()
    dst_dir = sandbox_abs / "profiles" / profile_name / "replays"
    dst_dir.mkdir(parents=True, exist_ok=True)

    source_roots = discover_user_replay_source_dirs()
    copied: list[str] = []
    skipped_existing = 0
    errors: list[str] = []
    scanned_dirs: list[str] = []

    for profiles_root in source_roots:
        try:
            profile_entries = sorted(profiles_root.iterdir(), key=lambda p: p.name.lower())
        except OSError as exc:
            errors.append(f"{profiles_root}: {exc}")
            continue

        for prof_dir in profile_entries:
            try:
                if not prof_dir.is_dir():
                    continue
                replays_dir = prof_dir / "replays"
                if not replays_dir.is_dir():
                    continue
            except OSError:
                continue

            scanned_dirs.append(str(replays_dir))
            try:
                rep_entries = sorted(replays_dir.iterdir(), key=lambda p: p.name.lower())
            except OSError as exc:
                errors.append(f"{replays_dir}: {exc}")
                continue

            for src_rep in rep_entries:
                try:
                    if not src_rep.is_file() or src_rep.suffix.lower() != ".rep":
                        continue
                    dst_rep = dst_dir / src_rep.name
                    if dst_rep.exists():
                        skipped_existing += 1
                        continue
                    shutil.copy2(src_rep, dst_rep)
                    copied.append(src_rep.name)
                except OSError as exc:
                    errors.append(f"{src_rep}: {exc}")

    return {
        "ok": True,
        "destination_dir": str(dst_dir),
        "scanned_replay_dirs": scanned_dirs,
        "copied_count": len(copied),
        "copied_files": copied,
        "skipped_existing": skipped_existing,
        "errors": errors,
    }


def mirror_oc3_mods_to_sandbox(src_dir: Path, dst_dir: Path) -> dict[str, Any]:
    """Mirror bundled <repo-root>/oc3_mods/ cleanly into <sandbox>/win64/oc3_mods/.

    Never uses shutil.rmtree and never traverses reparse points.
    """
    if not src_dir.is_dir():
        return {
            "staged": False,
            "source_dir": str(src_dir),
            "destination_dir": str(dst_dir),
            "reason": "source-absent",
            "total_files": 0,
            "copied": 0,
            "skipped_identical": 0,
            "removed_files": 0,
            "removed_dirs": 0,
        }

    if path_exists_no_follow(dst_dir) and is_reparse_point(dst_dir):
        raise RuntimeError(f"Safety abort: refusing to mirror oc3_mods into reparse point {dst_dir}")

    src_abs = src_dir.resolve()
    dst_dir.mkdir(parents=True, exist_ok=True)

    expected_dirs: set[str] = set()
    expected_files: set[str] = set()
    copied = 0
    skipped_identical = 0
    total_files = 0

    for dirpath, dirnames, filenames in os.walk(src_abs, topdown=True, followlinks=False):
        dirnames[:] = [d for d in sorted(dirnames) if d not in OC3_MODS_SKIP_DIRS]
        rel_dir = Path(dirpath).relative_to(src_abs)
        if rel_dir != Path("."):
            expected_dirs.add(rel_dir.as_posix().lower())
            target_sub = dst_dir / rel_dir
            if path_exists_no_follow(target_sub) and is_reparse_point(target_sub):
                raise RuntimeError(f"Safety abort: unexpected reparse point at {target_sub}")
            target_sub.mkdir(parents=True, exist_ok=True)
        for fname in sorted(filenames):
            src_file = Path(dirpath) / fname
            if not src_file.is_file() or is_reparse_point(src_file):
                continue
            rel_file = src_file.relative_to(src_abs)
            expected_files.add(rel_file.as_posix().lower())
            dst_file = dst_dir / rel_file
            dst_file.parent.mkdir(parents=True, exist_ok=True)
            act = copy_if_changed(
                src_file,
                dst_file,
                locked_hint="Is cossacks64.exe currently running? Close it and try again.",
            )
            total_files += 1
            if act == "copied":
                copied += 1
            else:
                skipped_identical += 1

    removed_files = 0
    removed_dirs = 0
    for dirpath, dirnames, filenames in os.walk(dst_dir, topdown=False, followlinks=False):
        cur_dir = Path(dirpath)
        if is_reparse_point(cur_dir):
            raise RuntimeError(f"Safety abort: unexpected reparse point at {cur_dir}")
        for fname in filenames:
            dst_file = cur_dir / fname
            if is_reparse_point(dst_file):
                raise RuntimeError(f"Safety abort: unexpected reparse point at {dst_file}")
            rel_key = dst_file.relative_to(dst_dir).as_posix().lower()
            if rel_key not in expected_files:
                try:
                    os.unlink(dst_file)
                except PermissionError:
                    os.chmod(dst_file, 0o666)
                    os.unlink(dst_file)
                removed_files += 1
        for dname in dirnames:
            sub_dir = cur_dir / dname
            if is_reparse_point(sub_dir):
                raise RuntimeError(f"Safety abort: unexpected reparse point at {sub_dir}")
            rel_key = sub_dir.relative_to(dst_dir).as_posix().lower()
            if rel_key not in expected_dirs:
                try:
                    os.rmdir(sub_dir)
                    removed_dirs += 1
                except OSError:
                    pass

    return {
        "staged": True,
        "source_dir": str(src_abs),
        "destination_dir": str(dst_dir),
        "total_files": total_files,
        "copied": copied,
        "skipped_identical": skipped_identical,
        "removed_files": removed_files,
        "removed_dirs": removed_dirs,
    }


def prepare_sandbox(
    game_dir: Path,
    sandbox_dir: Path,
    exe_path: Path,
    runtime_dir: Path,
    link_mods: bool = False,
    auto_fetch_dlls: bool = True,
    seed_video_info: bool = False,
    sync_replays: bool = True,
    oc3_mods_dir: Path = DEFAULT_OC3_MODS_DIR,
) -> dict[str, Any]:
    """Stage the complete isolated 64-bit sandbox directory."""
    exe_abs = exe_path.resolve()
    exe_pe = inspect_pe_header(exe_abs)
    if not exe_pe.get("exists"):
        raise FileNotFoundError(
            f"Compiled Win64 executable not found: {exe_abs}. "
            "Build it first with: python tools/build_win64.py"
        )
    if not exe_pe.get("valid") or not exe_pe.get("is_amd64"):
        raise RuntimeError(
            f"Executable is not a valid AMD64 PE32+ image: {exe_abs} "
            f"(machine={exe_pe.get('machine_hex')}, format={exe_pe.get('pe_format')})"
        )

    runtime_info = ensure_runtime_dlls(runtime_dir.resolve(), auto_fetch=auto_fetch_dlls)

    sandbox_abs = sandbox_dir.resolve()
    sandbox_abs.mkdir(parents=True, exist_ok=True)
    log_dir = sandbox_abs / "log"
    profiles_dir = sandbox_abs / "profiles"
    log_dir.mkdir(parents=True, exist_ok=True)
    profiles_dir.mkdir(parents=True, exist_ok=True)

    # 1. Create NTFS junctions for read-only asset folders (0 bytes copied!)
    junctions: list[dict[str, Any]] = []
    junctions.append(create_ntfs_junction(sandbox_abs / "data", game_dir / "data"))

    dlcs_src = game_dir / "dlcs"
    if dlcs_src.is_dir():
        junctions.append(create_ntfs_junction(sandbox_abs / "dlcs", dlcs_src))

    mods_dst = sandbox_abs / "mods"
    if link_mods and (game_dir / "mods").is_dir():
        junctions.append(create_ntfs_junction(mods_dst, game_dir / "mods"))
    else:
        if is_reparse_point(mods_dst):
            remove_junction_only(mods_dst)
        mods_dst.mkdir(parents=True, exist_ok=True)

    # Hardlink any root *.pak files if present in game_dir (read-only package archives)
    linked_paks: list[str] = []
    for pak in sorted(game_dir.glob("*.pak")):
        dst_pak = sandbox_abs / pak.name
        if not dst_pak.exists():
            try:
                os.link(pak, dst_pak)
            except OSError:
                shutil.copy2(pak, dst_pak)
            linked_paks.append(pak.name)

    # 2. Stage cossacks64.exe (skip copy if identical size & SHA-256)
    staged_exe = sandbox_abs / "cossacks64.exe"
    exe_stage_action = copy_if_changed(
        exe_abs,
        staged_exe,
        locked_hint="Is cossacks64.exe already running? Close it and try again.",
    )

    # 3. Stage verified 64-bit runtime DLLs (skip copy if identical size & SHA-256)
    staged_dlls: list[dict[str, Any]] = []
    for dll_name in REQUIRED_RUNTIME_DLLS:
        src_dll = runtime_dir.resolve() / dll_name
        dst_dll = sandbox_abs / dll_name
        dll_action = copy_if_changed(
            src_dll,
            dst_dll,
            locked_hint="Is cossacks64.exe already running? Close it and try again.",
        )
        pe = inspect_pe_header(dst_dll)
        staged_dlls.append({
            "name": dll_name,
            "action": dll_action,
            "size_bytes": pe.get("size_bytes"),
            "machine_hex": pe.get("machine_hex"),
            "is_amd64": pe.get("is_amd64"),
        })

    # Verify zero 32-bit DLLs lurk inside sandbox root
    stray_32 = scan_stray_32bit_dlls(sandbox_abs)
    if stray_32:
        raise RuntimeError(
            "Incompatible 32-bit DLL(s) detected in sandbox directory: "
            + ", ".join(d["name"] for d in stray_32)
        )

    # 3b. Stage OpenAL Soft configuration (alsoft.ini)
    src_alsoft = runtime_dir.resolve() / "alsoft.ini"
    dst_alsoft = sandbox_abs / "alsoft.ini"
    if src_alsoft.is_file():
        shutil.copy2(src_alsoft, dst_alsoft)
        alsoft_info = {
            "path": str(dst_alsoft),
            "source": str(src_alsoft),
            "action": "copied-from-runtime",
        }
    elif not dst_alsoft.is_file():
        dst_alsoft.write_text(DEFAULT_ALSOFT_INI, encoding="ascii")
        alsoft_info = {
            "path": str(dst_alsoft),
            "source": "default",
            "action": "created-default",
        }
    else:
        alsoft_info = {
            "path": str(dst_alsoft),
            "source": "existing",
            "action": "kept-existing",
        }

    # 3c. Mirror bundled native script mods (oc3_mods/) into <sandbox>/win64/oc3_mods/
    oc3_mods_info = mirror_oc3_mods_to_sandbox(
        oc3_mods_dir,
        sandbox_abs / "win64" / "oc3_mods",
    )

    # 4. Write isolated cossacks.ini AND create cossacks64.ini if absent (preserve user F10/config settings)
    save_isolation = compute_isolated_save_dir_setting(sandbox_abs)
    ini_content = render_isolated_ini(save_isolation["value"])
    ini_paths: list[str] = []
    cossacks_ini = sandbox_abs / "cossacks.ini"
    cossacks_ini.write_text(ini_content, encoding="ascii")
    ini_paths.append(str(cossacks_ini))
    cossacks64_ini = sandbox_abs / "cossacks64.ini"
    if not cossacks64_ini.is_file():
        cossacks64_ini.write_text(ini_content, encoding="ascii")
    ini_paths.append(str(cossacks64_ini))

    # 4b. Auto-sync new user replays read-only into sandbox (copy-if-missing)
    replay_sync: dict[str, Any] | None = None
    if sync_replays:
        replay_sync = sync_replays_to_sandbox(sandbox_abs)

    # Optionally seed video.info inside sandbox so smoke tests skip intro video playback
    video_info_path = Path(save_isolation["resolved_save_dir"]) / "video.info"
    if seed_video_info and not video_info_path.is_file():
        video_info_path.parent.mkdir(parents=True, exist_ok=True)
        video_info_path.write_text(
            "section.begin\r\n   Run = 1\r\nsection.end\r\n", encoding="ascii"
        )

    # 5. Record sandbox manifest for `--status` and safe `--clean`
    manifest = {
        "schema_version": 1,
        "prepared_at_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "sandbox_dir": str(sandbox_abs),
        "game_dir": str(game_dir),
        "source_exe": str(exe_abs),
        "staged_exe": str(staged_exe),
        "exe_stage_action": exe_stage_action,
        "exe_pe": exe_pe,
        "runtime_dir": str(runtime_dir.resolve()),
        "runtime_auto_fetched": runtime_info["auto_fetched"],
        "staged_dlls": staged_dlls,
        "alsoft_ini": alsoft_info,
        "oc3_mods": oc3_mods_info,
        "junctions": junctions,
        "linked_paks": linked_paks,
        "ini_files": ini_paths,
        "save_isolation": save_isolation,
        "replay_sync": replay_sync,
        "writable_dirs": [str(log_dir), str(profiles_dir)],
    }
    (sandbox_abs / SANDBOX_MANIFEST_NAME).write_text(
        json.dumps(manifest, indent=2), encoding="utf-8"
    )
    return manifest


# ---------------------------------------------------------------------------
# Win32 Live Process Telemetry (Windows, OpenGL Context/ICD, RAM, Tasklist)
# ---------------------------------------------------------------------------

def inspect_window_opengl(hwnd: int) -> dict[str, Any]:
    """Inspect a Win32 window's device context pixel format for OpenGL support."""
    user32 = ctypes.windll.user32
    gdi32 = ctypes.windll.gdi32

    user32.GetDC.argtypes = [wintypes.HWND]
    user32.GetDC.restype = wintypes.HDC
    user32.ReleaseDC.argtypes = [wintypes.HWND, wintypes.HDC]
    user32.ReleaseDC.restype = ctypes.c_int

    gdi32.GetPixelFormat.argtypes = [wintypes.HDC]
    gdi32.GetPixelFormat.restype = ctypes.c_int
    gdi32.DescribePixelFormat.argtypes = [
        wintypes.HDC,
        ctypes.c_int,
        wintypes.UINT,
        ctypes.POINTER(PIXELFORMATDESCRIPTOR),
    ]
    gdi32.DescribePixelFormat.restype = ctypes.c_int

    hdc = user32.GetDC(wintypes.HWND(hwnd))
    if not hdc:
        return {"has_dc": False, "pixel_format": 0, "opengl_supported": False}
    try:
        pf = int(gdi32.GetPixelFormat(hdc))
        if pf <= 0:
            return {"has_dc": True, "pixel_format": 0, "opengl_supported": False}
        pfd = PIXELFORMATDESCRIPTOR()
        pfd.nSize = ctypes.sizeof(PIXELFORMATDESCRIPTOR)
        pfd.nVersion = 1
        max_pf = int(
            gdi32.DescribePixelFormat(
                hdc, pf, ctypes.sizeof(PIXELFORMATDESCRIPTOR), ctypes.byref(pfd)
            )
        )
        flags = int(pfd.dwFlags)
        is_gl = bool(flags & PFD_SUPPORT_OPENGL)
        is_generic = bool(flags & PFD_GENERIC_FORMAT)
        is_accel = (not is_generic) or bool(flags & PFD_GENERIC_ACCELERATED)
        return {
            "has_dc": True,
            "pixel_format": pf,
            "max_pixel_formats": max_pf,
            "opengl_supported": is_gl,
            "double_buffered": bool(flags & PFD_DOUBLEBUFFER),
            "draw_to_window": bool(flags & PFD_DRAW_TO_WINDOW),
            "hardware_accelerated": is_gl and is_accel,
            "color_bits": int(pfd.cColorBits),
            "depth_bits": int(pfd.cDepthBits),
            "stencil_bits": int(pfd.cStencilBits),
            "flags_hex": f"0x{flags:08X}",
        }
    finally:
        user32.ReleaseDC(wintypes.HWND(hwnd), hdc)


def _read_dialog_child_texts(hwnd: int) -> list[str]:
    """Read visible child text controls (e.g. MessageBox static text) for #32770 dialogs."""
    user32 = ctypes.windll.user32
    WNDENUMPROC = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, wintypes.LPARAM)
    texts: list[str] = []

    def _child_cb(child_hwnd: int, _lparam: int) -> bool:
        buf = ctypes.create_unicode_buffer(1024)
        n = user32.GetWindowTextW(child_hwnd, buf, 1024)
        if n > 0:
            val = buf.value.strip()
            if val:
                texts.append(val)
        return True

    cb = WNDENUMPROC(_child_cb)
    user32.EnumChildWindows(wintypes.HWND(hwnd), cb, 0)
    return texts


def _enum_child_opengl_windows(parent_hwnd: int) -> list[dict[str, Any]]:
    """Inspect child HWNDs (e.g. OpenGL viewport controls inside TMainForm) for OpenGL PFDs."""
    user32 = ctypes.windll.user32
    WNDENUMPROC = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, wintypes.LPARAM)
    gl_children: list[dict[str, Any]] = []

    def _child_cb(child_hwnd: int, _lparam: int) -> bool:
        gl_info = inspect_window_opengl(child_hwnd)
        if gl_info.get("opengl_supported"):
            cls_buf = ctypes.create_unicode_buffer(256)
            user32.GetClassNameW(child_hwnd, cls_buf, 256)
            wrect = RECT()
            user32.GetWindowRect(child_hwnd, ctypes.byref(wrect))
            gl_children.append({
                "hwnd": f"0x{child_hwnd:X}",
                "class_name": cls_buf.value,
                "visible": bool(user32.IsWindowVisible(child_hwnd)),
                "width": int(wrect.right - wrect.left),
                "height": int(wrect.bottom - wrect.top),
                "opengl": gl_info,
            })
        return True

    cb = WNDENUMPROC(_child_cb)
    user32.EnumChildWindows(wintypes.HWND(parent_hwnd), cb, 0)
    return gl_children


def enum_process_windows(pid: int) -> list[dict[str, Any]]:
    """Enumerate all top-level Win32 windows owned by `pid` (plus child OpenGL viewports)."""
    user32 = ctypes.windll.user32
    WNDENUMPROC = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, wintypes.LPARAM)

    found: list[dict[str, Any]] = []

    def _cb(hwnd: int, _lparam: int) -> bool:
        proc_id = wintypes.DWORD(0)
        user32.GetWindowThreadProcessId(hwnd, ctypes.byref(proc_id))
        if proc_id.value != pid:
            return True

        title_buf = ctypes.create_unicode_buffer(512)
        user32.GetWindowTextW(hwnd, title_buf, 512)

        cls_buf = ctypes.create_unicode_buffer(256)
        user32.GetClassNameW(hwnd, cls_buf, 256)

        visible = bool(user32.IsWindowVisible(hwnd))
        minimized = bool(user32.IsIconic(hwnd))

        wrect = RECT()
        user32.GetWindowRect(hwnd, ctypes.byref(wrect))
        crect = RECT()
        user32.GetClientRect(hwnd, ctypes.byref(crect))

        gl_info = inspect_window_opengl(hwnd)
        child_gl = _enum_child_opengl_windows(hwnd)
        entry: dict[str, Any] = {
            "hwnd": f"0x{hwnd:X}",
            "hwnd_int": int(hwnd),
            "title": title_buf.value,
            "class_name": cls_buf.value,
            "visible": visible,
            "minimized": minimized,
            "width": int(wrect.right - wrect.left),
            "height": int(wrect.bottom - wrect.top),
            "client_width": int(crect.right - crect.left),
            "client_height": int(crect.bottom - crect.top),
            "opengl": gl_info,
            "child_opengl_windows": child_gl,
        }
        if cls_buf.value == "#32770" and visible:
            entry["dialog_texts"] = _read_dialog_child_texts(hwnd)
        found.append(entry)
        return True

    cb_ref = WNDENUMPROC(_cb)
    user32.EnumWindows(cb_ref, 0)
    return found


def get_process_memory_win32(pid: int) -> dict[str, Any] | None:
    """Query process working set and private bytes via Win32 `GetProcessMemoryInfo`."""
    kernel32 = ctypes.windll.kernel32
    psapi = ctypes.windll.psapi

    kernel32.OpenProcess.argtypes = [wintypes.DWORD, wintypes.BOOL, wintypes.DWORD]
    kernel32.OpenProcess.restype = wintypes.HANDLE
    kernel32.CloseHandle.argtypes = [wintypes.HANDLE]

    psapi.GetProcessMemoryInfo.argtypes = [
        wintypes.HANDLE,
        ctypes.POINTER(PROCESS_MEMORY_COUNTERS_EX),
        wintypes.DWORD,
    ]
    psapi.GetProcessMemoryInfo.restype = wintypes.BOOL

    hproc = kernel32.OpenProcess(
        PROCESS_QUERY_LIMITED_INFORMATION | PROCESS_VM_READ, False, pid
    )
    if not hproc:
        hproc = kernel32.OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, False, pid)
    if not hproc:
        return None
    try:
        counters = PROCESS_MEMORY_COUNTERS_EX()
        counters.cb = ctypes.sizeof(PROCESS_MEMORY_COUNTERS_EX)
        ok = bool(
            psapi.GetProcessMemoryInfo(
                hproc, ctypes.byref(counters), ctypes.sizeof(PROCESS_MEMORY_COUNTERS_EX)
            )
        )
        if not ok:
            return None
        return {
            "working_set_bytes": int(counters.WorkingSetSize),
            "working_set_mb": round(counters.WorkingSetSize / (1024 * 1024), 2),
            "peak_working_set_bytes": int(counters.PeakWorkingSetSize),
            "peak_working_set_mb": round(counters.PeakWorkingSetSize / (1024 * 1024), 2),
            "private_bytes": int(counters.PrivateUsage),
            "private_mb": round(counters.PrivateUsage / (1024 * 1024), 2),
            "pagefile_bytes": int(counters.PagefileUsage),
            "page_fault_count": int(counters.PageFaultCount),
        }
    finally:
        kernel32.CloseHandle(hproc)


def get_process_memory_tasklist(pid: int) -> dict[str, Any] | None:
    """Cross-check live process status and memory via `tasklist /FI "PID eq <pid>"`."""
    try:
        proc = subprocess.run(
            ["tasklist", "/FI", f"PID eq {pid}", "/FO", "CSV", "/NH"],
            capture_output=True,
            text=True,
            timeout=5,
            check=False,
        )
    except (OSError, subprocess.SubprocessError):
        return None
    if proc.returncode != 0 or not proc.stdout.strip():
        return None

    for row in csv.reader(io.StringIO(proc.stdout.strip())):
        if len(row) >= 5 and row[1].strip() == str(pid):
            mem_raw = row[4].strip()
            digits = re.sub(r"[^0-9]", "", mem_raw)
            mem_kb = int(digits) if digits else None
            return {
                "image_name": row[0].strip(),
                "pid": pid,
                "session_name": row[2].strip(),
                "mem_usage_raw": mem_raw,
                "mem_usage_kb": mem_kb,
                "mem_usage_mb": round(mem_kb / 1024.0, 2) if mem_kb is not None else None,
            }
    return None


def enum_process_modules(pid: int) -> dict[str, Any]:
    """Enumerate loaded DLLs in the live 64-bit process to inspect OpenGL ICD & audio DLLs."""
    kernel32 = ctypes.windll.kernel32
    psapi = ctypes.windll.psapi

    kernel32.OpenProcess.argtypes = [wintypes.DWORD, wintypes.BOOL, wintypes.DWORD]
    kernel32.OpenProcess.restype = wintypes.HANDLE
    kernel32.CloseHandle.argtypes = [wintypes.HANDLE]

    psapi.EnumProcessModulesEx.argtypes = [
        wintypes.HANDLE,
        ctypes.POINTER(wintypes.HMODULE),
        wintypes.DWORD,
        ctypes.POINTER(wintypes.DWORD),
        wintypes.DWORD,
    ]
    psapi.EnumProcessModulesEx.restype = wintypes.BOOL
    psapi.GetModuleFileNameExW.argtypes = [
        wintypes.HANDLE,
        wintypes.HMODULE,
        wintypes.LPWSTR,
        wintypes.DWORD,
    ]
    psapi.GetModuleFileNameExW.restype = wintypes.DWORD

    hproc = kernel32.OpenProcess(PROCESS_QUERY_INFORMATION | PROCESS_VM_READ, False, pid)
    if not hproc:
        return {"ok": False, "error": "OpenProcess denied", "total_modules": 0}
    try:
        max_mods = 1024
        arr = (wintypes.HMODULE * max_mods)()
        cb_needed = wintypes.DWORD(0)
        ok = bool(
            psapi.EnumProcessModulesEx(
                hproc, arr, ctypes.sizeof(arr), ctypes.byref(cb_needed), LIST_MODULES_ALL
            )
        )
        if not ok:
            return {"ok": False, "error": "EnumProcessModulesEx failed", "total_modules": 0}

        count = min(max_mods, cb_needed.value // ctypes.sizeof(wintypes.HMODULE))
        opengl_modules: list[dict[str, str]] = []
        audio_modules: list[dict[str, str]] = []
        buf = ctypes.create_unicode_buffer(512)

        for i in range(count):
            n = psapi.GetModuleFileNameExW(hproc, arr[i], buf, 512)
            if n <= 0:
                continue
            full_path = buf.value
            base = os.path.basename(full_path).lower()
            if any(pat in base for pat in OPENGL_ICD_PATTERNS):
                opengl_modules.append({"name": os.path.basename(full_path), "path": full_path})
            if base in AUDIO_MODULE_NAMES:
                audio_modules.append({"name": os.path.basename(full_path), "path": full_path})

        return {
            "ok": True,
            "total_modules": int(count),
            "opengl_modules": opengl_modules,
            "audio_modules": audio_modules,
        }
    finally:
        kernel32.CloseHandle(hproc)


def graceful_terminate_process(
    proc: subprocess.Popen[Any], pid: int, grace_s: float = 3.0
) -> dict[str, Any]:
    """Politely ask the game to exit (WM_CLOSE) so logs flush, then terminate if needed."""
    if proc.poll() is not None:
        return {"method": "already-exited", "exit_code": proc.returncode}

    user32 = ctypes.windll.user32
    user32.PostMessageW.argtypes = [wintypes.HWND, wintypes.UINT, wintypes.WPARAM, wintypes.LPARAM]
    user32.PostMessageW.restype = wintypes.BOOL
    windows = enum_process_windows(pid)
    posted_count = 0
    for w in windows:
        if user32.PostMessageW(wintypes.HWND(w["hwnd_int"]), WM_CLOSE, 0, 0):
            posted_count += 1

    if posted_count > 0:
        try:
            rc = proc.wait(timeout=grace_s)
            return {
                "method": "WM_CLOSE",
                "windows_notified": posted_count,
                "exit_code": rc,
            }
        except subprocess.TimeoutExpired:
            pass

    try:
        proc.terminate()
        rc = proc.wait(timeout=3.0)
        return {"method": "terminate", "windows_notified": posted_count, "exit_code": rc}
    except subprocess.TimeoutExpired:
        pass

    try:
        proc.kill()
        rc = proc.wait(timeout=2.0)
        return {"method": "kill", "windows_notified": posted_count, "exit_code": rc}
    except subprocess.TimeoutExpired:
        subprocess.run(
            ["taskkill", "/PID", str(pid), "/T", "/F"],
            capture_output=True,
            text=True,
            check=False,
        )
        rc = proc.poll()
        return {"method": "taskkill", "windows_notified": posted_count, "exit_code": rc}


# ---------------------------------------------------------------------------
# Zero-Dependency OpenGL Window Screenshot Capture (PrintWindow + BitBlt)
# ---------------------------------------------------------------------------

def _png_chunk(chunk_type: bytes, data: bytes) -> bytes:
    crc = zlib.crc32(chunk_type)
    crc = zlib.crc32(data, crc) & 0xFFFFFFFF
    return struct.pack(">I", len(data)) + chunk_type + data + struct.pack(">I", crc)


def _encode_png_rgb(width: int, height: int, rgb: bytes | bytearray) -> bytes:
    """Zero-dependency pure-stdlib 24-bit RGB PNG encoder."""
    stride = width * 3
    mv = memoryview(rgb)
    raw_rows = bytearray((stride + 1) * height)
    dst_off = 0
    for y in range(height):
        raw_rows[dst_off] = 0
        raw_rows[dst_off + 1 : dst_off + 1 + stride] = mv[y * stride : (y + 1) * stride]
        dst_off += stride + 1
    ihdr = struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0)
    idat = zlib.compress(bytes(raw_rows), level=6)
    return (
        b"\x89PNG\r\n\x1a\n"
        + _png_chunk(b"IHDR", ihdr)
        + _png_chunk(b"IDAT", idat)
        + _png_chunk(b"IEND", b"")
    )


def _encode_bmp_bgra(width: int, height: int, bgra: bytes | bytearray) -> bytes:
    """Zero-dependency 32-bit top-down BGRA BMP encoder."""
    pixel_bytes = len(bgra)
    file_size = 14 + 40 + pixel_bytes
    bfh = struct.pack("<2sIHHI", b"BM", file_size, 0, 0, 54)
    bih = struct.pack(
        "<IiiHHIIiiII", 40, width, -height, 1, 32, 0, pixel_bytes, 2835, 2835, 0, 0
    )
    return bfh + bih + bytes(bgra)


def _bgra_to_rgb_and_stats(
    width: int, height: int, bgra: bytes | bytearray
) -> tuple[bytearray, dict[str, Any]]:
    """Convert 32-bit BGRA pixels to 24-bit RGB and compute fast blank/content stats."""
    total_pixels = width * height
    rgb = bytearray(total_pixels * 3)
    rgb[0::3] = bgra[2::4]  # R
    rgb[1::3] = bgra[1::4]  # G
    rgb[2::3] = bgra[0::4]  # B

    is_all_black = not any(rgb)

    step = max(1, total_pixels // 65536)
    sampled = 0
    non_black_sampled = 0
    sum_r = 0
    sum_g = 0
    sum_b = 0
    min_luma = 255.0
    max_luma = 0.0
    sum_luma = 0.0
    unique_colors: set[tuple[int, int, int]] = set()
    cap_unique = 4096

    mv = memoryview(rgb)
    for px in range(0, total_pixels, step):
        off = px * 3
        r = mv[off]
        g = mv[off + 1]
        b = mv[off + 2]
        sampled += 1
        if r or g or b:
            non_black_sampled += 1
        sum_r += r
        sum_g += g
        sum_b += b
        luma = 0.299 * r + 0.587 * g + 0.114 * b
        if luma < min_luma:
            min_luma = luma
        if luma > max_luma:
            max_luma = luma
        sum_luma += luma
        if len(unique_colors) < cap_unique:
            unique_colors.add((r, g, b))

    if sampled == 0:
        min_luma = 0.0
        mean_rgb = [0.0, 0.0, 0.0]
        mean_luma = 0.0
        non_black_ratio = 0.0
    else:
        mean_rgb = [
            round(sum_r / sampled, 2),
            round(sum_g / sampled, 2),
            round(sum_b / sampled, 2),
        ]
        mean_luma = round(sum_luma / sampled, 2)
        non_black_ratio = round(non_black_sampled / sampled, 4)

    is_uniform = len(unique_colors) <= 1
    if is_uniform and not is_all_black and total_pixels > 1:
        first_px = bytes(rgb[0:3])
        if rgb != first_px * total_pixels:
            is_uniform = False

    is_blank = is_all_black or is_uniform
    stats = {
        "width": width,
        "height": height,
        "total_pixels": total_pixels,
        "sampled_pixels": sampled,
        "non_black_sampled": non_black_sampled,
        "non_black_ratio": non_black_ratio,
        "unique_colors_sampled": len(unique_colors),
        "unique_colors_capped": len(unique_colors) >= cap_unique,
        "mean_rgb": mean_rgb,
        "min_luma": round(min_luma, 2),
        "max_luma": round(max_luma, 2),
        "mean_luma": mean_luma,
        "is_all_black": is_all_black,
        "is_uniform": is_uniform,
        "is_blank": is_blank,
    }
    return rgb, stats


def select_main_window(windows: list[dict[str, Any]]) -> dict[str, Any] | None:
    """Pick the primary game window (preferring visible OpenGL non-dialog windows)."""
    candidates = [w for w in windows if w.get("width", 0) > 0 and w.get("height", 0) > 0]
    if not candidates:
        return None

    def _score(w: dict[str, Any]) -> tuple[int, int, int, int]:
        visible = 1 if w.get("visible") and not w.get("minimized") else 0
        has_gl = (
            1
            if w.get("opengl", {}).get("opengl_supported") or w.get("child_opengl_windows")
            else 0
        )
        not_dialog = 0 if w.get("class_name") == "#32770" else 1
        area = int(w.get("width", 0)) * int(w.get("height", 0))
        return (visible, has_gl and not_dialog, not_dialog, area)

    return max(candidates, key=_score)


def _capture_hwnd_dib(
    hwnd: int, method: str
) -> tuple[dict[str, Any], bytes | None, bytearray | None]:
    """Capture a Win32 window into a 32-bit top-down BGRA DIB using `method`."""
    user32 = ctypes.windll.user32
    gdi32 = ctypes.windll.gdi32

    user32.GetWindowRect.argtypes = [wintypes.HWND, ctypes.POINTER(RECT)]
    user32.GetWindowRect.restype = wintypes.BOOL
    user32.GetWindowDC.argtypes = [wintypes.HWND]
    user32.GetWindowDC.restype = wintypes.HDC
    user32.ReleaseDC.argtypes = [wintypes.HWND, wintypes.HDC]
    user32.ReleaseDC.restype = ctypes.c_int
    user32.PrintWindow.argtypes = [wintypes.HWND, wintypes.HDC, wintypes.UINT]
    user32.PrintWindow.restype = wintypes.BOOL

    gdi32.CreateCompatibleDC.argtypes = [wintypes.HDC]
    gdi32.CreateCompatibleDC.restype = wintypes.HDC
    gdi32.DeleteDC.argtypes = [wintypes.HDC]
    gdi32.DeleteDC.restype = wintypes.BOOL
    gdi32.CreateCompatibleBitmap.argtypes = [wintypes.HDC, ctypes.c_int, ctypes.c_int]
    gdi32.CreateCompatibleBitmap.restype = wintypes.HBITMAP
    gdi32.SelectObject.argtypes = [wintypes.HDC, wintypes.HGDIOBJ]
    gdi32.SelectObject.restype = wintypes.HGDIOBJ
    gdi32.DeleteObject.argtypes = [wintypes.HGDIOBJ]
    gdi32.DeleteObject.restype = wintypes.BOOL
    gdi32.BitBlt.argtypes = [
        wintypes.HDC, ctypes.c_int, ctypes.c_int, ctypes.c_int, ctypes.c_int,
        wintypes.HDC, ctypes.c_int, ctypes.c_int, wintypes.DWORD,
    ]
    gdi32.BitBlt.restype = wintypes.BOOL
    gdi32.GetDIBits.argtypes = [
        wintypes.HDC, wintypes.HBITMAP, wintypes.UINT, wintypes.UINT,
        ctypes.c_void_p, ctypes.POINTER(BITMAPINFO), wintypes.UINT,
    ]
    gdi32.GetDIBits.restype = ctypes.c_int
    gdi32.GdiFlush.argtypes = []
    gdi32.GdiFlush.restype = wintypes.BOOL

    rect = RECT()
    if not user32.GetWindowRect(wintypes.HWND(hwnd), ctypes.byref(rect)):
        return {"method": method, "ok": False, "error": "GetWindowRect failed"}, None, None

    width = int(rect.right - rect.left)
    height = int(rect.bottom - rect.top)
    if width <= 0 or height <= 0:
        return {
            "method": method,
            "ok": False,
            "error": f"Invalid window dimensions {width}x{height}",
        }, None, None

    hdc_win = user32.GetWindowDC(wintypes.HWND(hwnd))
    if not hdc_win:
        return {"method": method, "ok": False, "error": "GetWindowDC failed"}, None, None

    hdc_mem = None
    hbmp = None
    old_obj = None
    selected = False
    try:
        hdc_mem = gdi32.CreateCompatibleDC(hdc_win)
        if not hdc_mem:
            return {"method": method, "ok": False, "error": "CreateCompatibleDC failed"}, None, None

        hbmp = gdi32.CreateCompatibleBitmap(hdc_win, width, height)
        if not hbmp:
            return {"method": method, "ok": False, "error": "CreateCompatibleBitmap failed"}, None, None

        old_obj = gdi32.SelectObject(hdc_mem, hbmp)
        if not old_obj:
            return {"method": method, "ok": False, "error": "SelectObject failed"}, None, None
        selected = True

        api_detail = method
        if method == "print_window_full":
            ok = bool(user32.PrintWindow(wintypes.HWND(hwnd), hdc_mem, PW_RENDERFULLCONTENT))
            api_detail = "PrintWindow(PW_RENDERFULLCONTENT=2)"
            if not ok:
                ok = bool(user32.PrintWindow(wintypes.HWND(hwnd), hdc_mem, 0))
                api_detail = "PrintWindow(0)"
        elif method == "bitblt_window_dc":
            ok = bool(
                gdi32.BitBlt(hdc_mem, 0, 0, width, height, hdc_win, 0, 0, SRCCOPY | CAPTUREBLT)
            )
            api_detail = "GetWindowDC+BitBlt(SRCCOPY|CAPTUREBLT)"
            if not ok:
                ok = bool(gdi32.BitBlt(hdc_mem, 0, 0, width, height, hdc_win, 0, 0, SRCCOPY))
                api_detail = "GetWindowDC+BitBlt(SRCCOPY)"
        else:
            return {"method": method, "ok": False, "error": f"Unknown method: {method}"}, None, None

        gdi32.GdiFlush()
        gdi32.SelectObject(hdc_mem, old_obj)
        selected = False

        if not ok:
            return {
                "method": method,
                "api_detail": api_detail,
                "ok": False,
                "error": f"{api_detail} returned FALSE",
            }, None, None

        bmi = BITMAPINFO()
        bmi.bmiHeader.biSize = ctypes.sizeof(BITMAPINFOHEADER)
        bmi.bmiHeader.biWidth = width
        bmi.bmiHeader.biHeight = -height
        bmi.bmiHeader.biPlanes = 1
        bmi.bmiHeader.biBitCount = 32
        bmi.bmiHeader.biCompression = BI_RGB

        buf_size = width * height * 4
        buf = (ctypes.c_ubyte * buf_size)()
        lines = int(
            gdi32.GetDIBits(hdc_mem, hbmp, 0, height, buf, ctypes.byref(bmi), DIB_RGB_COLORS)
        )
        if lines <= 0:
            return {
                "method": method,
                "api_detail": api_detail,
                "ok": False,
                "error": f"GetDIBits returned {lines}",
            }, None, None

        bgra = bytes(buf)
        rgb, stats = _bgra_to_rgb_and_stats(width, height, bgra)
        return (
            {
                "method": method,
                "api_detail": api_detail,
                "ok": True,
                "stats": stats,
            },
            bgra,
            rgb,
        )
    finally:
        if selected and hdc_mem and old_obj:
            gdi32.SelectObject(hdc_mem, old_obj)
        if hbmp:
            gdi32.DeleteObject(hbmp)
        if hdc_mem:
            gdi32.DeleteDC(hdc_mem)
        user32.ReleaseDC(wintypes.HWND(hwnd), hdc_win)


def capture_window_screenshot(
    windows: list[dict[str, Any]], output_path: Path
) -> dict[str, Any]:
    """Capture main window using BOTH PrintWindow(PW_RENDERFULLCONTENT=2) and GetWindowDC+BitBlt.

    Picks whichever capture is non-blank (highest color richness), writes PNG (or BMP),
    and reports pixel stats for both attempts.
    """
    out_abs = output_path.resolve()
    target = select_main_window(windows)
    if target is None:
        return {
            "captured": False,
            "reason": "no-valid-window",
            "output_path": str(out_abs),
            "attempts": {},
        }

    hwnd_int = int(target["hwnd_int"])
    attempts: dict[str, dict[str, Any]] = {}
    candidates: list[tuple[tuple[int, int, float, int], str, dict[str, Any], bytes, bytearray]] = []

    for method in ("print_window_full", "bitblt_window_dc"):
        info, bgra, rgb = _capture_hwnd_dib(hwnd_int, method)
        attempts[method] = info
        if info.get("ok") and bgra is not None and rgb is not None:
            st = info["stats"]
            score = (
                0 if st["is_blank"] else 1,
                int(st["unique_colors_sampled"]),
                float(st["non_black_ratio"]),
                1 if method == "print_window_full" else 0,
            )
            candidates.append((score, method, info, bgra, rgb))

    target_summary = {
        "hwnd": target["hwnd"],
        "class_name": target["class_name"],
        "title": target["title"],
        "visible": target["visible"],
        "width": target["width"],
        "height": target["height"],
    }

    if not candidates:
        return {
            "captured": False,
            "reason": "all-capture-methods-failed",
            "output_path": str(out_abs),
            "target_window": target_summary,
            "attempts": attempts,
        }

    candidates.sort(key=lambda item: item[0], reverse=True)
    _, best_method, best_info, best_bgra, best_rgb = candidates[0]
    best_stats = best_info["stats"]

    out_abs.parent.mkdir(parents=True, exist_ok=True)
    if out_abs.suffix.lower() == ".bmp":
        payload = _encode_bmp_bgra(best_stats["width"], best_stats["height"], best_bgra)
        fmt = "bmp"
    else:
        payload = _encode_png_rgb(best_stats["width"], best_stats["height"], best_rgb)
        fmt = "png"
    out_abs.write_bytes(payload)

    return {
        "captured": True,
        "output_path": str(out_abs),
        "format": fmt,
        "bytes_written": len(payload),
        "target_window": target_summary,
        "selected_method": best_method,
        "selected_api": best_info.get("api_detail", best_method),
        "selected_stats": best_stats,
        "attempts": attempts,
    }


# ---------------------------------------------------------------------------
# Log Inspection & Diagnostic Dumping
# ---------------------------------------------------------------------------

def _read_log_file_record(
    path: Path, since_epoch: float | None = None, max_lines: int = 300
) -> dict[str, Any]:
    st = path.stat()
    raw = path.read_bytes()
    try:
        text = raw.decode("utf-8")
    except UnicodeDecodeError:
        text = raw.decode("cp1251", errors="replace")
    all_lines = text.splitlines()
    truncated = len(all_lines) > max_lines
    if truncated:
        head_n = max_lines // 2
        tail_n = max_lines - head_n
        kept_lines = all_lines[:head_n] + [
            f"... ({len(all_lines) - max_lines} middle line(s) omitted) ..."
        ] + all_lines[-tail_n:]
    else:
        kept_lines = all_lines
    return {
        "name": path.name,
        "path": str(path),
        "size_bytes": st.st_size,
        "mtime": st.st_mtime,
        "from_current_run": (
            since_epoch is None or st.st_mtime >= since_epoch - 1.0
        ),
        "line_count": len(all_lines),
        "truncated": truncated,
        "lines": kept_lines,
    }


def collect_diag_logs(
    sandbox_dir: Path,
    save_dir: Path | None = None,
    since_epoch: float | None = None,
) -> dict[str, Any]:
    """Locate and read newest `log/*.log` plus any `cossacks64_script_vm.log` / crash logs."""
    sandbox_abs = sandbox_dir.resolve()
    log_dir = sandbox_abs / "log"

    newest_engine_log: dict[str, Any] | None = None
    if log_dir.is_dir():
        all_logs = sorted(
            (p for p in log_dir.glob("*.log") if p.is_file()),
            key=lambda p: p.stat().st_mtime,
            reverse=True,
        )
        current_logs = [
            p for p in all_logs
            if since_epoch is None or p.stat().st_mtime >= since_epoch - 1.0
        ]
        chosen = current_logs[0] if current_logs else (all_logs[0] if all_logs else None)
        if chosen is not None:
            newest_engine_log = _read_log_file_record(chosen, since_epoch=since_epoch)

    # Search for cossacks64_script_vm.log and any script_vm/crash logs across sandbox/log/save_dir
    search_dirs: list[Path] = [sandbox_abs, log_dir]
    if save_dir is not None:
        save_abs = save_dir.resolve()
        if all(os.path.normcase(str(save_abs)) != os.path.normcase(str(d)) for d in search_dirs):
            search_dirs.append(save_abs)

    extra_seen: set[str] = set()
    script_vm_logs: list[dict[str, Any]] = []
    priority_names = ("cossacks64_script_vm.log", "cossacks_script_vm.log", "script_vm.log")
    for d in search_dirs:
        if not d.is_dir():
            continue
        candidates: list[Path] = []
        for pname in priority_names:
            cand = d / pname
            if cand.is_file():
                candidates.append(cand)
        for pattern in ("*script_vm*.log", "*crash*.log"):
            for cand in sorted(d.glob(pattern), key=lambda p: p.stat().st_mtime, reverse=True):
                if cand.is_file():
                    candidates.append(cand)
        for cand in candidates:
            key = os.path.normcase(str(cand.resolve()))
            if key in extra_seen:
                continue
            extra_seen.add(key)
            script_vm_logs.append(_read_log_file_record(cand, since_epoch=since_epoch))

    return {
        "newest_engine_log": newest_engine_log,
        "script_vm_and_crash_logs": script_vm_logs,
    }

def summarize_sandbox_logs(log_dir: Path, since_epoch: float | None = None) -> dict[str, Any]:
    """Read and summarize generated `log/*.log` files inside the sandbox."""
    if not log_dir.is_dir():
        return {"log_dir": str(log_dir), "files": [], "total_lines": 0}

    files_info: list[dict[str, Any]] = []
    total_lines = 0
    for log_file in sorted(log_dir.glob("*.log"), key=lambda p: p.stat().st_mtime):
        st = log_file.stat()
        if since_epoch is not None and st.st_mtime < since_epoch - 1.0:
            continue
        raw = log_file.read_bytes()
        # Cossacks 3 logs are ANSI (Windows-1251/UTF-8); decode gracefully
        try:
            text = raw.decode("utf-8")
        except UnicodeDecodeError:
            text = raw.decode("cp1251", errors="replace")
        lines = text.splitlines()
        total_lines += len(lines)

        highlights = [
            ln
            for ln in lines
            if re.search(
                r"(opengl|openal|vendor|renderer|version|error|exception|fatal|crash|audio|sound|steam|window|display|init)",
                ln,
                re.IGNORECASE,
            )
        ][:25]

        files_info.append({
            "name": log_file.name,
            "path": str(log_file),
            "size_bytes": st.st_size,
            "line_count": len(lines),
            "head": lines[:15],
            "tail": lines[-15:] if len(lines) > 15 else [],
            "highlights": highlights,
        })

    return {
        "log_dir": str(log_dir),
        "file_count": len(files_info),
        "total_lines": total_lines,
        "files": files_info,
    }


def format_exit_code(code: int | None) -> str:
    if code is None:
        return "None"
    unsigned = code & 0xFFFFFFFF
    return f"{code} (0x{unsigned:08X})"


# ---------------------------------------------------------------------------
# Mode Drivers: --smoke, --launch, --status
# ---------------------------------------------------------------------------

def run_smoke_test(
    sandbox_dir: Path,
    game_dir: Path,
    duration_s: float,
    windowed: bool = True,
    extra_game_args: list[str] | None = None,
    silent_error_mode: bool = True,
    screenshot_path: Path | None = None,
    save_dir: Path | None = None,
    diag_mode: bool = False,
) -> dict[str, Any]:
    """Launch `cossacks64.exe` in sandbox, gather Win32/GL/RAM/screenshot telemetry, exit cleanly."""
    sandbox_abs = sandbox_dir.resolve()
    exe_path = sandbox_abs / "cossacks64.exe"
    if not exe_path.is_file():
        raise FileNotFoundError(f"Sandbox executable missing: {exe_path}")

    # Capture pre-launch read-only snapshots of Steam install and Documents\cossacks
    steam_before = snapshot_dir_readonly(game_dir)
    steam_data_before = snapshot_dir_readonly(game_dir / "data")
    docs_a, docs_w, _ = get_documents_dir_like_engine()
    docs_root = docs_a or docs_w
    docs_cossacks_path = Path(docs_root) / "cossacks" if docs_root else None
    docs_before = (
        snapshot_dir_readonly(docs_cossacks_path)
        if docs_cossacks_path is not None
        else {"exists": False}
    )

    cmd = [
        str(exe_path),
        "-logfileenabled",
        "1",
        "-logfileroot",
        "1",
        "-hidehello",
        "1",
        "-videorunned",
        "1",
    ]
    if windowed:
        cmd.extend(["-res", "DisplayMode", "dmWindow"])
    if extra_game_args:
        cmd.extend(extra_game_args)

    launch_epoch = time.time()
    t0 = time.perf_counter()
    with _SilentErrorMode(enabled=silent_error_mode):
        proc = subprocess.Popen(
            cmd,
            cwd=str(sandbox_abs),
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
    pid = proc.pid

    boot_to_first_window_s: float | None = None
    boot_to_visible_window_s: float | None = None
    boot_to_opengl_window_s: float | None = None
    peak_working_set_mb = 0.0
    last_windows: list[dict[str, Any]] = []
    last_mem_win32: dict[str, Any] | None = None
    last_mem_tasklist: dict[str, Any] | None = None
    last_modules: dict[str, Any] = {}
    early_exit = False
    early_exit_code: int | None = None
    early_exit_elapsed_s: float | None = None
    tasklist_checked = False
    screenshot_info: dict[str, Any] | None = None

    deadline = t0 + max(0.5, duration_s)
    while True:
        now = time.perf_counter()
        elapsed = now - t0

        rc = proc.poll()
        if rc is not None:
            early_exit = True
            early_exit_code = rc
            early_exit_elapsed_s = round(elapsed, 3)
            break

        windows = enum_process_windows(pid)
        if windows:
            last_windows = windows
            if boot_to_first_window_s is None:
                boot_to_first_window_s = round(elapsed, 3)
            if boot_to_visible_window_s is None:
                for w in windows:
                    if w["visible"] and w["width"] > 0 and w["height"] > 0:
                        boot_to_visible_window_s = round(elapsed, 3)
                        break
            if boot_to_opengl_window_s is None:
                for w in windows:
                    if w["opengl"].get("opengl_supported") or w.get("child_opengl_windows"):
                        boot_to_opengl_window_s = round(elapsed, 3)
                        break

        mem = get_process_memory_win32(pid)
        if mem is not None:
            last_mem_win32 = mem
            peak_working_set_mb = max(peak_working_set_mb, mem["peak_working_set_mb"])

        # Take a tasklist cross-check + module snapshot near the end of the smoke window
        if not tasklist_checked and elapsed >= max(0.5, duration_s * 0.7):
            last_mem_tasklist = get_process_memory_tasklist(pid)
            last_modules = enum_process_modules(pid)
            tasklist_checked = True

        if now >= deadline:
            break
        time.sleep(0.05)

    # Final live snapshot + screenshot right before shutdown if still alive
    alive_at_end = proc.poll() is None
    if alive_at_end:
        last_windows = enum_process_windows(pid)
        mem = get_process_memory_win32(pid)
        if mem is not None:
            last_mem_win32 = mem
            peak_working_set_mb = max(peak_working_set_mb, mem["peak_working_set_mb"])
        if last_mem_tasklist is None:
            last_mem_tasklist = get_process_memory_tasklist(pid)
        last_modules = enum_process_modules(pid)
        if screenshot_path is not None:
            screenshot_info = capture_window_screenshot(last_windows, screenshot_path)
    elif screenshot_path is not None:
        screenshot_info = {
            "captured": False,
            "reason": "process-exited-early",
            "output_path": str(screenshot_path.resolve()),
            "attempts": {},
        }

    termination = graceful_terminate_process(proc, pid, grace_s=3.0)
    total_runtime_s = round(time.perf_counter() - t0, 3)

    # Give filesystem a brief moment to settle flushed logs
    time.sleep(0.15)
    logs = summarize_sandbox_logs(sandbox_abs / "log", since_epoch=launch_epoch)
    diag_logs = collect_diag_logs(sandbox_abs, save_dir=save_dir, since_epoch=launch_epoch)

    # Post-launch untouched verification
    steam_after = snapshot_dir_readonly(game_dir)
    steam_data_after = snapshot_dir_readonly(game_dir / "data")
    docs_after = (
        snapshot_dir_readonly(docs_cossacks_path)
        if docs_cossacks_path is not None
        else {"exists": False}
    )

    steam_diff = compare_snapshots(steam_before, steam_after)
    steam_data_diff = compare_snapshots(steam_data_before, steam_data_after)
    docs_diff = compare_snapshots(docs_before, docs_after)

    opengl_windows = [
        w
        for w in last_windows
        if w["opengl"].get("opengl_supported") or w.get("child_opengl_windows")
    ]
    visible_windows = [w for w in last_windows if w["visible"]]
    error_dialogs = [
        {
            "hwnd": w["hwnd"],
            "title": w["title"],
            "texts": w.get("dialog_texts", []),
        }
        for w in visible_windows
        if w["class_name"] == "#32770" and w.get("dialog_texts")
    ]

    return {
        "ok": alive_at_end and not early_exit,
        "diag_mode": diag_mode,
        "silent_error_mode": silent_error_mode,
        "alive_at_end": alive_at_end,
        "early_exit": early_exit,
        "early_exit_code": early_exit_code,
        "early_exit_code_formatted": format_exit_code(early_exit_code),
        "early_exit_elapsed_s": early_exit_elapsed_s,
        "pid": pid,
        "command": cmd,
        "smoke_target_s": duration_s,
        "total_runtime_s": total_runtime_s,
        "boot_metrics": {
            "boot_to_first_window_s": boot_to_first_window_s,
            "boot_to_visible_window_s": boot_to_visible_window_s,
            "boot_to_opengl_window_s": boot_to_opengl_window_s,
        },
        "windows": {
            "total": len(last_windows),
            "visible_count": len(visible_windows),
            "opengl_count": len(opengl_windows),
            "error_dialogs": error_dialogs,
            "details": [
                {k: v for k, v in w.items() if k != "hwnd_int"} for w in last_windows
            ],
        },
        "opengl_state": {
            "window_has_opengl_pfd": len(opengl_windows) > 0,
            "loaded_opengl_modules": last_modules.get("opengl_modules", []),
            "loaded_audio_modules": last_modules.get("audio_modules", []),
            "total_loaded_modules": last_modules.get("total_modules", 0),
        },
        "memory": {
            "win32_api": last_mem_win32,
            "peak_working_set_mb": round(peak_working_set_mb, 2),
            "tasklist": last_mem_tasklist,
        },
        "screenshot": screenshot_info,
        "termination": termination,
        "logs": logs,
        "diag_logs": diag_logs,
        "isolation_verification": {
            "steam_root_untouched": steam_diff["untouched"],
            "steam_data_untouched": steam_data_diff["untouched"],
            "documents_cossacks_untouched": docs_diff["untouched"],
            "documents_cossacks_path": str(docs_cossacks_path) if docs_cossacks_path else None,
            "steam_root_diff": steam_diff,
            "steam_data_diff": steam_data_diff,
            "documents_cossacks_diff": docs_diff,
        },
    }


def run_interactive_launch(
    sandbox_dir: Path,
    windowed: bool = False,
    extra_game_args: list[str] | None = None,
    detach: bool = False,
    save_dir: Path | None = None,
) -> dict[str, Any]:
    """Launch `cossacks64.exe` interactively inside the isolated sandbox without killing it."""
    sandbox_abs = sandbox_dir.resolve()
    exe_path = sandbox_abs / "cossacks64.exe"
    if not exe_path.is_file():
        raise FileNotFoundError(f"Sandbox executable missing: {exe_path}")

    cmd = [str(exe_path), "-logfileenabled", "1", "-logfileroot", "1", "-hidehello", "1"]
    if windowed:
        cmd.extend(["-res", "DisplayMode", "dmWindow"])
    if extra_game_args:
        cmd.extend(extra_game_args)

    launch_epoch = time.time()
    t0 = time.perf_counter()
    if detach:
        proc = subprocess.Popen(
            cmd,
            cwd=str(sandbox_abs),
            stdin=subprocess.DEVNULL,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            creationflags=DETACHED_PROCESS | CREATE_NEW_PROCESS_GROUP,
            close_fds=True,
        )
        time.sleep(0.25)
        rc = proc.poll()
        elapsed = round(time.perf_counter() - t0, 3)
        if rc is None:
            return {
                "ok": True,
                "detached": True,
                "pid": proc.pid,
                "command": cmd,
                "exit_code": None,
                "exit_code_formatted": "RUNNING",
                "runtime_s": elapsed,
            }
        logs = summarize_sandbox_logs(sandbox_abs / "log", since_epoch=launch_epoch)
        diag_logs = collect_diag_logs(sandbox_abs, save_dir=save_dir, since_epoch=launch_epoch)
        return {
            "ok": rc == 0,
            "detached": True,
            "pid": proc.pid,
            "command": cmd,
            "exit_code": rc,
            "exit_code_formatted": format_exit_code(rc),
            "runtime_s": elapsed,
            "logs": logs,
            "diag_logs": diag_logs,
        }

    proc = subprocess.Popen(cmd, cwd=str(sandbox_abs))
    rc = proc.wait()
    elapsed = round(time.perf_counter() - t0, 3)
    logs = summarize_sandbox_logs(sandbox_abs / "log", since_epoch=launch_epoch)
    diag_logs = collect_diag_logs(sandbox_abs, save_dir=save_dir, since_epoch=launch_epoch)

    return {
        "ok": rc == 0,
        "detached": False,
        "pid": proc.pid,
        "command": cmd,
        "exit_code": rc,
        "exit_code_formatted": format_exit_code(rc),
        "runtime_s": elapsed,
        "logs": logs,
        "diag_logs": diag_logs,
    }


def inspect_sandbox_status(sandbox_dir: Path) -> dict[str, Any]:
    """Read-only inspection of the current sandbox state."""
    sandbox_abs = sandbox_dir.resolve()
    exists = path_exists_no_follow(sandbox_abs)
    if not exists:
        return {"exists": False, "sandbox_dir": str(sandbox_abs)}

    manifest_path = sandbox_abs / SANDBOX_MANIFEST_NAME
    manifest = None
    if manifest_path.is_file():
        try:
            manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            manifest = None

    junctions: list[dict[str, Any]] = []
    with os.scandir(sandbox_abs) as it:
        for entry in it:
            p = Path(entry.path)
            if is_reparse_point(p):
                junctions.append({
                    "name": entry.name,
                    "path": str(p),
                    "target": get_junction_target(p),
                })

    exe_pe = inspect_pe_header(sandbox_abs / "cossacks64.exe")
    dlls = {name: inspect_pe_header(sandbox_abs / name) for name in REQUIRED_RUNTIME_DLLS}
    stray_32 = scan_stray_32bit_dlls(sandbox_abs)
    alsoft_ini_path = sandbox_abs / "alsoft.ini"
    oc3_mods_path = sandbox_abs / "win64" / "oc3_mods"
    oc3_mods_file_count = (
        sum(1 for p in oc3_mods_path.rglob("*") if p.is_file())
        if oc3_mods_path.is_dir()
        else 0
    )
    logs = summarize_sandbox_logs(sandbox_abs / "log")

    return {
        "exists": True,
        "sandbox_dir": str(sandbox_abs),
        "manifest": manifest,
        "junctions": junctions,
        "exe": exe_pe,
        "runtime_dlls": dlls,
        "alsoft_ini": {
            "path": str(alsoft_ini_path),
            "exists": alsoft_ini_path.is_file(),
            "size_bytes": alsoft_ini_path.stat().st_size if alsoft_ini_path.is_file() else 0,
        },
        "oc3_mods": {
            "path": str(oc3_mods_path),
            "exists": oc3_mods_path.is_dir(),
            "file_count": oc3_mods_file_count,
        },
        "stray_32bit_dlls": stray_32,
        "logs": logs,
    }


# ---------------------------------------------------------------------------
# Human-Readable Printing
# ---------------------------------------------------------------------------

def print_prepare_summary(manifest: dict[str, Any]) -> None:
    print("=== Win64 Sandbox Prepared ===")
    print(f"  Sandbox dir : {manifest['sandbox_dir']}")
    print(f"  Game install: {manifest['game_dir']} (read-only)")
    print(
        f"  Executable  : {manifest['staged_exe']} "
        f"({manifest['exe_pe']['pe_format']} / {manifest['exe_pe']['machine_hex']}, "
        f"{manifest['exe_pe']['size_bytes']:,} bytes)"
    )
    print(
        f"  Runtime DLLs: {len(manifest['staged_dlls'])} staged from {manifest['runtime_dir']} "
        f"(auto_fetched={manifest['runtime_auto_fetched']})"
    )
    for d in manifest["staged_dlls"]:
        print(f"    - {d['name']:15s} {d['machine_hex']}  {d['size_bytes']:,} bytes")
    print("  NTFS Junctions (0 bytes copied):")
    for j in manifest["junctions"]:
        print(f"    - {j['link']} -> {j['target']} [{j['action']}]")
    iso = manifest["save_isolation"]
    print(
        f"  Save isolation: {iso['strategy']} -> {iso['resolved_save_dir']} "
        f"(touches_documents={iso['touches_documents']})"
    )
    print(f"  INI files   : {', '.join(Path(p).name for p in manifest['ini_files'])}")
    if manifest.get("alsoft_ini"):
        ai = manifest["alsoft_ini"]
        print(f"  OpenAL cfg  : {Path(ai['path']).name} [{ai['action']}]")
    if manifest.get("oc3_mods"):
        om = manifest["oc3_mods"]
        if om.get("staged"):
            print(
                f"  OC3 Mods    : {om['total_files']} file(s) staged -> {om['destination_dir']} "
                f"({om['copied']} copied, {om['skipped_identical']} unchanged, {om['removed_files']} stale removed)"
            )
        else:
            print(f"  OC3 Mods    : not staged ({om.get('reason', 'absent')})")
    if manifest.get("replay_sync"):
        rs = manifest["replay_sync"]
        print(
            f"  Replays sync: +{rs['copied_count']} copied, "
            f"{rs['skipped_existing']} existing -> {rs['destination_dir']}"
        )


def print_diag_logs(diag_logs: dict[str, Any], max_print_lines: int = 200) -> None:
    print("\n=== Diagnostic Log Dump ===")
    newest = diag_logs.get("newest_engine_log")
    if newest:
        tag = "current run" if newest.get("from_current_run") else "previous run"
        print(
            f"  Newest engine log: {newest['path']} "
            f"({newest['size_bytes']:,} bytes, {newest['line_count']} lines, {tag})"
        )
        lines = newest.get("lines", [])
        for ln in lines[:max_print_lines]:
            print(f"    | {ln}")
        if len(lines) > max_print_lines:
            print(f"    | ... ({len(lines) - max_print_lines} more line(s) truncated)")
    else:
        print("  Newest engine log: (none found)")

    extra_logs = diag_logs.get("script_vm_and_crash_logs", [])
    if not extra_logs:
        print("  Script VM / crash logs: (none found)")
    else:
        print(f"  Script VM / crash logs: {len(extra_logs)} file(s)")
        for rec in extra_logs:
            tag = "current run" if rec.get("from_current_run") else "previous run"
            print(
                f"    - {rec['path']} "
                f"({rec['size_bytes']:,} bytes, {rec['line_count']} lines, {tag})"
            )
            lines = rec.get("lines", [])
            for ln in lines[:max_print_lines]:
                print(f"        | {ln}")
            if len(lines) > max_print_lines:
                print(f"        | ... ({len(lines) - max_print_lines} more line(s) truncated)")


def print_smoke_summary(smoke: dict[str, Any]) -> None:
    status = "PASS (ALIVE)" if smoke["ok"] else "FAIL (EARLY EXIT)"
    title = "Win64 Silent Diagnostic Smoke" if smoke.get("diag_mode") else "Win64 Live Smoke Test"
    print(f"\n=== {title}: {status} ===")
    print(f"  PID           : {smoke['pid']}")
    print(f"  Silent ErrMode: {smoke.get('silent_error_mode', False)}")
    print(f"  Duration      : {smoke['total_runtime_s']}s (target {smoke['smoke_target_s']}s)")
    if smoke["early_exit"]:
        print(
            f"  Early Exit    : code={smoke['early_exit_code_formatted']} "
            f"at {smoke['early_exit_elapsed_s']}s"
        )
    bm = smoke["boot_metrics"]
    def _fmt_sec(v: float | None) -> str:
        return f"{v}s" if v is not None else "None"

    print(
        f"  Boot Metrics  : first_window={_fmt_sec(bm['boot_to_first_window_s'])}, "
        f"visible_window={_fmt_sec(bm['boot_to_visible_window_s'])}, "
        f"opengl_window={_fmt_sec(bm['boot_to_opengl_window_s'])}"
    )
    mem = smoke["memory"]
    if mem["win32_api"]:
        w32 = mem["win32_api"]
        print(
            f"  Memory (Win32): working_set={w32['working_set_mb']} MB, "
            f"peak={w32['peak_working_set_mb']} MB, private={w32['private_mb']} MB"
        )
    if mem["tasklist"]:
        tl = mem["tasklist"]
        print(f"  Memory (CLI)  : tasklist={tl['mem_usage_raw']} ({tl['mem_usage_mb']} MB)")

    win = smoke["windows"]
    print(
        f"  Win32 Windows : total={win['total']}, visible={win['visible_count']}, "
        f"opengl_pfd={win['opengl_count']}"
    )
    for w in win["details"]:
        gl = w["opengl"]
        gl_str = (
            f"GL(pf={gl['pixel_format']}, {gl['color_bits']}c/{gl['depth_bits']}d/"
            f"{gl['stencil_bits']}s, hw={gl['hardware_accelerated']})"
            if gl.get("opengl_supported")
            else "no-GL-pfd"
        )
        print(
            f"    - {w['hwnd']} class={w['class_name']!r} title={w['title']!r} "
            f"vis={w['visible']} {w['width']}x{w['height']} {gl_str}"
        )
        if w.get("dialog_texts"):
            for txt in w["dialog_texts"]:
                for subline in txt.replace("\r\n", "\n").splitlines():
                    print(f"        dialog_text: {subline}")

    gl_state = smoke["opengl_state"]
    gl_names = [m["name"] for m in gl_state["loaded_opengl_modules"]]
    au_names = [m["name"] for m in gl_state["loaded_audio_modules"]]
    print(
        f"  Loaded Modules: total={gl_state['total_loaded_modules']} | "
        f"OpenGL={gl_names} | Audio={au_names}"
    )
    print(
        f"  Shutdown      : method={smoke['termination']['method']} "
        f"exit_code={format_exit_code(smoke['termination']['exit_code'])}"
    )

    iso = smoke["isolation_verification"]
    print(
        f"  Isolation     : steam_root_untouched={iso['steam_root_untouched']}, "
        f"steam_data_untouched={iso['steam_data_untouched']}, "
        f"documents_cossacks_untouched={iso['documents_cossacks_untouched']}"
    )

    shot = smoke.get("screenshot")
    if shot is not None:
        if shot.get("captured"):
            st = shot["selected_stats"]
            tw = shot["target_window"]
            print(
                f"  Screenshot    : SAVED {shot['output_path']} "
                f"({shot['bytes_written']:,} bytes, {shot['format'].upper()}, "
                f"{st['width']}x{st['height']}, method={shot['selected_api']})"
            )
            print(
                f"    Target Win  : {tw['hwnd']} class={tw['class_name']!r} "
                f"title={tw['title']!r} vis={tw['visible']}"
            )
            for m_name, m_info in shot.get("attempts", {}).items():
                if m_info.get("ok"):
                    ms = m_info["stats"]
                    print(
                        f"    [{m_name}] {m_info.get('api_detail', m_name)}: "
                        f"non_black={ms['non_black_ratio']:.2%}, "
                        f"unique_colors={ms['unique_colors_sampled']}"
                        f"{'+' if ms['unique_colors_capped'] else ''}, "
                        f"mean_rgb={ms['mean_rgb']}, mean_luma={ms['mean_luma']}, "
                        f"all_black={ms['is_all_black']}, blank={ms['is_blank']}"
                    )
                else:
                    print(f"    [{m_name}] FAILED: {m_info.get('error')}")
        else:
            print(
                f"  Screenshot    : NOT CAPTURED (reason={shot.get('reason')}, "
                f"target={shot.get('output_path')})"
            )

    if smoke.get("diag_mode") and smoke.get("diag_logs") is not None:
        print_diag_logs(smoke["diag_logs"])
    else:
        logs = smoke["logs"]
        print(f"  Logs Generated: {logs['file_count']} file(s), {logs['total_lines']} line(s)")
        for lf in logs["files"]:
            print(f"    - {lf['name']} ({lf['size_bytes']:,} bytes, {lf['line_count']} lines)")
            for line in lf["head"][:10]:
                print(f"        | {line}")
            if lf["line_count"] > 10 and lf["tail"]:
                print("        | ...")
                for line in lf["tail"][-5:]:
                    print(f"        | {line}")


def print_clean_summary(clean: dict[str, Any]) -> None:
    print("=== Win64 Sandbox Clean ===")
    print(f"  Sandbox dir : {clean['sandbox_dir']} ({clean['action']})")
    print(f"  Junctions   : {len(clean['unlinked_junctions'])} unlinked safely via rmdir")
    for u in clean["unlinked_junctions"]:
        print(
            f"    - {u['path']} -> {u.get('target')} "
            f"(method={u.get('method')}, target_still_exists={u.get('target_still_exists')})"
        )
    print(
        f"  Removed     : {clean['removed_files']} file(s), {clean['removed_dirs']} dir(s)"
    )
    for vt in clean["verified_targets"]:
        print(f"  Verified    : {vt['target']} still_exists={vt['still_exists']}")


# ---------------------------------------------------------------------------
# CLI Entry Point
# ---------------------------------------------------------------------------

def build_arg_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description=(
            "Isolated 64-bit Cossacks 3 game sandbox launcher & smoke tester "
            "(read-only Steam/GOG discovery, zero-copy NTFS junctions, zero Documents writes)."
        )
    )
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument(
        "--prepare",
        action="store_true",
        help="Stage the isolated Win64 sandbox without launching the game.",
    )
    mode.add_argument(
        "--smoke",
        type=float,
        metavar="SECONDS",
        help="Prepare sandbox, launch cossacks64.exe for SECONDS, collect Win32/OpenGL/RAM/log telemetry, and exit cleanly.",
    )
    mode.add_argument(
        "--diag-smoke",
        action="store_true",
        help=(
            "Silent diagnostic smoke run: inherits SetErrorMode(SEM_FAILCRITICALERRORS|SEM_NOGPFAULTERRORBOX) "
            "(no popups/dings), waits --timeout seconds, captures OpenGL screenshot via PrintWindow+BitBlt, "
            "dumps newest log/*.log and cossacks64_script_vm.log, and terminates cleanly."
        ),
    )
    mode.add_argument(
        "--launch",
        action="store_true",
        help="Prepare sandbox and launch cossacks64.exe interactively for live play.",
    )
    mode.add_argument(
        "--clean",
        action="store_true",
        help="Safely unlink NTFS junctions via rmdir (never traversing targets) and remove the sandbox.",
    )
    mode.add_argument(
        "--status",
        action="store_true",
        help="Inspect current sandbox state (read-only).",
    )
    mode.add_argument(
        "--sync-replays",
        action="store_true",
        help="Copy missing *.rep replays read-only from Documents/OneDrive into <sandbox>/profiles/Cossack/replays/.",
    )

    parser.add_argument(
        "--game-dir",
        type=Path,
        default=None,
        help="Path to an owned Cossacks 3 installation (default: auto-detect Steam/GOG).",
    )
    parser.add_argument(
        "--sandbox-dir",
        type=Path,
        default=DEFAULT_SANDBOX_DIR,
        help=f"Sandbox directory (default: {DEFAULT_SANDBOX_DIR}).",
    )
    parser.add_argument(
        "--exe",
        type=Path,
        default=DEFAULT_EXE_PATH,
        help=f"Path to compiled cossacks64.exe (default: {DEFAULT_EXE_PATH}).",
    )
    parser.add_argument(
        "--runtime-dir",
        type=Path,
        default=DEFAULT_RUNTIME_DIR,
        help=f"Directory containing 64-bit audio runtime DLLs (default: {DEFAULT_RUNTIME_DIR}).",
    )
    parser.add_argument(
        "--oc3-mods-dir",
        type=Path,
        default=DEFAULT_OC3_MODS_DIR,
        help=f"Directory containing bundled native script mods (default: {DEFAULT_OC3_MODS_DIR}).",
    )
    parser.add_argument(
        "--link-mods",
        action="store_true",
        help="Also junction the game's mods/ folder (default: off, uses empty local mods/ for isolation).",
    )
    parser.add_argument(
        "--no-auto-fetch",
        action="store_true",
        help="Do not auto-invoke fetch_win64_runtime_dlls.py if 64-bit audio DLLs are missing.",
    )
    parser.add_argument(
        "--timeout",
        type=float,
        default=15.0,
        metavar="SECONDS",
        help="Duration in seconds for --diag-smoke before screenshot & clean exit (default: 15).",
    )
    parser.add_argument(
        "--screenshot",
        type=Path,
        default=None,
        metavar="PATH",
        help="Output PNG/BMP path for window screenshot in --diag-smoke or --smoke (default in --diag-smoke: <sandbox>/diag_screenshot.png).",
    )
    parser.add_argument(
        "--fullscreen",
        action="store_true",
        help="In --smoke/--diag-smoke mode, do not force `-res DisplayMode dmWindow`.",
    )
    parser.add_argument(
        "--windowed",
        action="store_true",
        help="In --launch mode, pass `-res DisplayMode dmWindow`.",
    )
    parser.add_argument(
        "--detach",
        action="store_true",
        help="In --launch mode, return immediately after starting cossacks64.exe instead of waiting for exit.",
    )
    parser.add_argument(
        "--wait",
        action="store_true",
        help="In --launch mode, wait for cossacks64.exe to exit (overrides --detach).",
    )
    parser.add_argument(
        "--game-arg",
        action="append",
        default=[],
        help="Extra CLI argument forwarded to cossacks64.exe (repeatable; you can also pass args after `--`).",
    )
    parser.add_argument(
        "--no-sync-replays",
        action="store_true",
        help="Skip automatic read-only replay sync from Documents/OneDrive during --prepare/--launch.",
    )
    parser.add_argument(
        "--strict",
        action="store_true",
        help="In --smoke mode, fail (exit 1) if any Win32 #32770 error dialog is visible.",
    )
    parser.add_argument(
        "--force",
        action="store_true",
        help="Allow --clean on a custom sandbox directory lacking a manifest marker.",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Emit structured JSON report to stdout.",
    )
    return parser


def main(argv: list[str] | None = None) -> int:
    ensure_windows()
    parser = build_arg_parser()
    raw_argv = list(sys.argv[1:] if argv is None else argv)
    passthrough_args: list[str] = []
    if "--" in raw_argv:
        sep_idx = raw_argv.index("--")
        passthrough_args = raw_argv[sep_idx + 1 :]
        raw_argv = raw_argv[:sep_idx]
    args = parser.parse_args(raw_argv)
    extra_game_args = list(args.game_arg) + passthrough_args

    report: dict[str, Any] = {}
    exit_code = 0

    try:
        if args.clean:
            clean_res = safe_clean_sandbox(args.sandbox_dir, force=args.force)
            report = {"mode": "clean", "ok": clean_res["ok"], "clean": clean_res}
            exit_code = 0 if clean_res["ok"] else 1
            if args.json:
                print(json.dumps(report, indent=2))
            else:
                print_clean_summary(clean_res)
            return exit_code

        if args.status:
            status_res = inspect_sandbox_status(args.sandbox_dir)
            report = {"mode": "status", "ok": True, "status": status_res}
            if args.json:
                print(json.dumps(report, indent=2))
            else:
                print(json.dumps(status_res, indent=2))
            return 0

        if args.sync_replays:
            sync_res = sync_replays_to_sandbox(args.sandbox_dir)
            report = {"mode": "sync-replays", "ok": sync_res["ok"], "sync_replays": sync_res}
            if args.json:
                print(json.dumps(report, indent=2))
            else:
                print("=== Win64 Replay Sync (Read-Only from Documents) ===")
                print(f"  Destination : {sync_res['destination_dir']}")
                print(f"  Copied      : {sync_res['copied_count']} new replay(s)")
                print(f"  Existing    : {sync_res['skipped_existing']} already present")
                for src_d in sync_res["scanned_replay_dirs"]:
                    print(f"  Scanned     : {src_d}")
                for err in sync_res["errors"]:
                    print(f"  Warning     : {err}")
            return 0

        # Modes requiring game discovery + sandbox staging (--prepare, --smoke, --diag-smoke, --launch)
        game_dir, discovery_source, checked = discover_game_dir(args.game_dir)
        is_smoke_mode = (args.smoke is not None) or args.diag_smoke
        manifest = prepare_sandbox(
            game_dir=game_dir,
            sandbox_dir=args.sandbox_dir,
            exe_path=args.exe,
            runtime_dir=args.runtime_dir,
            link_mods=args.link_mods,
            auto_fetch_dlls=not args.no_auto_fetch,
            seed_video_info=is_smoke_mode,
            sync_replays=(not is_smoke_mode) and (not args.no_sync_replays),
            oc3_mods_dir=args.oc3_mods_dir,
        )
        manifest["discovery_source"] = discovery_source
        manifest["discovery_candidates_checked"] = checked
        resolved_save_dir = Path(manifest["save_isolation"]["resolved_save_dir"])

        if args.prepare:
            report = {"mode": "prepare", "ok": True, "prepare": manifest}
            if args.json:
                print(json.dumps(report, indent=2))
            else:
                print_prepare_summary(manifest)
            return 0

        if args.smoke is not None or args.diag_smoke:
            duration_s = args.timeout if args.diag_smoke else float(args.smoke)
            shot_path = args.screenshot
            if args.diag_smoke and shot_path is None:
                shot_path = args.sandbox_dir.resolve() / "diag_screenshot.png"
            smoke_res = run_smoke_test(
                sandbox_dir=args.sandbox_dir,
                game_dir=game_dir,
                duration_s=duration_s,
                windowed=not args.fullscreen,
                extra_game_args=extra_game_args,
                silent_error_mode=True,
                screenshot_path=shot_path,
                save_dir=resolved_save_dir,
                diag_mode=args.diag_smoke,
            )
            smoke_ok = smoke_res["ok"] and (
                not args.strict or len(smoke_res["windows"]["error_dialogs"]) == 0
            )
            smoke_res["strict_ok"] = smoke_ok
            report = {
                "mode": "diag-smoke" if args.diag_smoke else "smoke",
                "ok": smoke_ok,
                "prepare": manifest,
                "smoke": smoke_res,
            }
            exit_code = 0 if smoke_ok else 1
            if args.json:
                print(json.dumps(report, indent=2))
            else:
                print_prepare_summary(manifest)
                print_smoke_summary(smoke_res)
            return exit_code

        if args.launch:
            if not args.json:
                print_prepare_summary(manifest)
                print("\nLaunching cossacks64.exe interactively in isolated sandbox...")
            launch_res = run_interactive_launch(
                sandbox_dir=args.sandbox_dir,
                windowed=args.windowed,
                extra_game_args=extra_game_args,
                detach=args.detach and not args.wait,
                save_dir=resolved_save_dir,
            )
            report = {
                "mode": "launch",
                "ok": launch_res["ok"],
                "prepare": manifest,
                "launch": launch_res,
            }
            exit_code = 0 if launch_res["ok"] else 1
            if args.json:
                print(json.dumps(report, indent=2))
            else:
                if launch_res.get("detached") and launch_res.get("exit_code") is None:
                    print(
                        f"Started cossacks64.exe (PID {launch_res['pid']}) in "
                        f"{manifest['sandbox_dir']}."
                    )
                else:
                    print(
                        f"Exited after {launch_res['runtime_s']}s with code "
                        f"{launch_res['exit_code_formatted']}."
                    )
                    if not launch_res["ok"] and launch_res.get("diag_logs") is not None:
                        print_diag_logs(launch_res["diag_logs"], max_print_lines=80)
            return exit_code

    except Exception as exc:
        err_report = {"ok": False, "error": str(exc), "error_type": type(exc).__name__}
        if args.json:
            print(json.dumps(err_report, indent=2))
        else:
            print(f"[ERROR] {type(exc).__name__}: {exc}", file=sys.stderr)
        return 2

    return exit_code


if __name__ == "__main__":
    sys.exit(main())
