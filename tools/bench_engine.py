#!/usr/bin/env python3
"""Automated 64-bit vs 32-bit Engine Benchmark Suite for Cossacks 3 (Act 2).

Pure Python stdlib benchmark harness that auto-discovers benchmarkable modules
in src/engine_ext/, compiles isolated Pascal console harnesses under:
  - FPC 3.2.2 Win64 (-O3, x86_64-win64)
  - Delphi 7.1 Win32 (-$O+, i386-win32)
executes real native performance benchmarks & self-tests, and prints a clean
ASCII / Markdown / JSON benchmark report.

All temporary build & runtime artifacts live strictly under .local/bench_tmp/
and are automatically removed in a finally block.

Usage:
    python tools/bench_engine.py --win64 --quick
    python tools/bench_engine.py --both
    python tools/bench_engine.py --both --markdown docs/benchmark.md
    python tools/bench_engine.py --win64 --json
"""

from __future__ import annotations

import argparse
import ctypes
import datetime
import json
import os
import platform
import re
import shutil
import subprocess
import sys
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any


ROOT = Path(__file__).resolve().parents[1]
SRC_DIR = ROOT / "src"
ENGINE_EXT_DIR = SRC_DIR / "engine_ext"
BENCH_TMP_DIR = ROOT / ".local" / "bench_tmp"

DEFAULT_DCC32 = ROOT / "decomp" / "recovered" / "tools" / "Delphi71" / "bin" / "DCC32.EXE"
DEFAULT_DELPHI_LIB = ROOT / "decomp" / "recovered" / "tools" / "Delphi71" / "lib"

# Source directory ordering matching tools/build_win64.py
FPC_PRIORITY_SRC_DIRS = ("resources", "compat", "win64", "fpc")
FPC_POST_VENDOR_SRC_DIRS = ("", "framework", "game")
LCL_UNIT_SUBDIRS = (
    Path("lcl/units/x86_64-win64"),
    Path("lcl/units/x86_64-win64/win32"),
    Path("components/lazutils/lib/x86_64-win64"),
    Path("components/freetype/lib/x86_64-win64"),
    Path("packager/units/x86_64-win64"),
    Path("components/lazcontrols/lib/x86_64-win64"),
)

# Preferred display order for known core and upcoming engine_ext modules.
# Any additional .pas units discovered in src/engine_ext/ are appended sorted.
MODULE_PRIORITY_ORDER = (
    "XPathfindMT",
    "XAssetCache",
    "XScriptHandleTable",
    "XPerfProfiler",
    "XScriptWin64FFI",
    "XDisplayModern",
    "XCameraModern",
    "XDesyncInspector",
    "XAudioModern",
    "XInputModern",
    "XModManager",
    "XCrashGuard",
    "XModBridgeAPI",
    # Anticipated newly added engine_ext modules (auto-discovered when present)
    "XReplayScrubber",
    "XFastBoot",
    "XHardwareScaler",
    "XBatchRenderer",
    "XFastFowTerrain",
    "XSpatialGridFast",
    "XScriptBytecodeVM",
)

# Core baseline modules (must pass for default exit=0).
CORE_BASELINE_MODULES = frozenset({
    "XPathfindMT",
    "XAssetCache",
    "XScriptHandleTable",
    "XPerfProfiler",
    "XScriptWin64FFI",
    "XDisplayModern",
    "XCameraModern",
    "XDesyncInspector",
    "XAudioModern",
    "XInputModern",
    "XModManager",
    "XCrashGuard",
    "XModBridgeAPI",
})

# Modules with dedicated structured benchmark/self-test harnesses (auto-detected when present).
HAND_TUNED_MODULES = CORE_BASELINE_MODULES | frozenset({
    "XFastBoot",
    "XBatchRenderer",
    "XFastFowTerrain",
    "XSpatialGridFast",
    "XScriptBytecodeVM",
})


# ---------------------------------------------------------------------------
# Color & ASCII Table Helpers
# ---------------------------------------------------------------------------


class Colorizer:
    """Minimal ANSI color helper that degrades cleanly on non-TTY or Windows."""

    def __init__(self, enabled: bool) -> None:
        self.enabled = enabled

    def wrap(self, text: str, code: str) -> str:
        if not self.enabled:
            return text
        return f"\033[{code}m{text}\033[0m"

    def bold(self, text: str) -> str:
        return self.wrap(text, "1")

    def dim(self, text: str) -> str:
        return self.wrap(text, "2")

    def green(self, text: str) -> str:
        return self.wrap(text, "32")

    def red(self, text: str) -> str:
        return self.wrap(text, "31")

    def yellow(self, text: str) -> str:
        return self.wrap(text, "33")

    def cyan(self, text: str) -> str:
        return self.wrap(text, "36")

    def magenta(self, text: str) -> str:
        return self.wrap(text, "35")


def detect_color_support(no_color: bool, json_mode: bool) -> bool:
    if no_color or json_mode or os.environ.get("NO_COLOR"):
        return False
    if not sys.stdout.isatty():
        return False
    if os.name == "nt":
        try:
            kernel32 = ctypes.windll.kernel32
            handle = kernel32.GetStdHandle(-11)  # STD_OUTPUT_HANDLE
            mode = ctypes.c_uint32()
            if kernel32.GetConsoleMode(handle, ctypes.byref(mode)):
                kernel32.SetConsoleMode(handle, mode.value | 0x0004)
                return True
        except Exception:
            return False
    return True


_ANSI_RE = re.compile(r"\033\[[0-9;]*m")


def format_ascii_table(
    headers: list[str],
    rows: list[list[str]],
    align_right: set[int] | None = None,
) -> str:
    align_right = align_right or set()

    def vis_len(s: str) -> int:
        return len(_ANSI_RE.sub("", s))

    def pad(s: str, width: int, right: bool) -> str:
        delta = max(0, width - vis_len(s))
        return (" " * delta + s) if right else (s + " " * delta)

    widths = [vis_len(h) for h in headers]
    for row in rows:
        for i, cell in enumerate(row):
            if i < len(widths):
                widths[i] = max(widths[i], vis_len(cell))

    sep = "+-" + "-+-".join("-" * w for w in widths) + "-+"
    lines = [sep]
    lines.append(
        "| "
        + " | ".join(pad(h, widths[i], i in align_right) for i, h in enumerate(headers))
        + " |"
    )
    lines.append(sep)
    for row in rows:
        lines.append(
            "| "
            + " | ".join(
                pad(row[i] if i < len(row) else "", widths[i], i in align_right)
                for i in range(len(headers))
            )
            + " |"
        )
    lines.append(sep)
    return "\n".join(lines)


def format_md_table(
    headers: list[str],
    rows: list[list[str]],
    align_right: set[int] | None = None,
) -> str:
    align_right = align_right or set()

    def esc(s: str) -> str:
        return _ANSI_RE.sub("", s).replace("|", "\\|").replace("\n", " ")

    lines = [
        "| " + " | ".join(esc(h) for h in headers) + " |",
        "| "
        + " | ".join(
            "---:" if i in align_right else "---" for i in range(len(headers))
        )
        + " |",
    ]
    for row in rows:
        cells = [esc(row[i] if i < len(row) else "") for i in range(len(headers))]
        lines.append("| " + " | ".join(cells) + " |")
    return "\n".join(lines)


def safe_float(val: Any, default: float | None = None) -> float | None:
    if val is None:
        return default
    if isinstance(val, (int, float)):
        return float(val)
    try:
        return float(str(val).strip().replace(",", "."))
    except ValueError:
        return default


def safe_int(val: Any, default: int | None = None) -> int | None:
    if val is None:
        return default
    if isinstance(val, bool):
        return int(val)
    if isinstance(val, int):
        return val
    try:
        return int(float(str(val).strip().replace(",", ".")))
    except ValueError:
        return default


def fmt_ms(ms: float | None) -> str:
    if ms is None:
        return "-"
    if ms >= 1000.0:
        return f"{ms / 1000.0:.2f} s"
    if ms >= 10.0:
        return f"{ms:.2f} ms"
    if ms >= 0.1:
        return f"{ms:.3f} ms"
    return f"{ms * 1000.0:.1f} us"


def fmt_speedup(ratio: float | None) -> str:
    if ratio is None or ratio <= 0.0:
        return "-"
    return f"{ratio:.2f}x"


# ---------------------------------------------------------------------------
# System Hardware & OS Spec Detection (Pure Python Stdlib)
# ---------------------------------------------------------------------------


class _MemoryStatusEx(ctypes.Structure):
    _fields_ = [
        ("dwLength", ctypes.c_uint32),
        ("dwMemoryLoad", ctypes.c_uint32),
        ("ullTotalPhys", ctypes.c_uint64),
        ("ullAvailPhys", ctypes.c_uint64),
        ("ullTotalPageFile", ctypes.c_uint64),
        ("ullAvailPageFile", ctypes.c_uint64),
        ("ullTotalVirtual", ctypes.c_uint64),
        ("ullAvailVirtual", ctypes.c_uint64),
        ("ullAvailExtendedVirtual", ctypes.c_uint64),
    ]


def collect_system_specs() -> dict[str, Any]:
    cpu_name = platform.processor() or "Unknown CPU"
    if os.name == "nt":
        try:
            import winreg  # stdlib on Windows

            with winreg.OpenKey(
                winreg.HKEY_LOCAL_MACHINE,
                r"HARDWARE\DESCRIPTION\System\CentralProcessor\0",
            ) as key:
                reg_name, _ = winreg.QueryValueEx(key, "ProcessorNameString")
                if reg_name and str(reg_name).strip():
                    cpu_name = " ".join(str(reg_name).strip().split())
        except Exception:
            pass

    total_ram_gb: float | None = None
    avail_ram_gb: float | None = None
    mem_load_pct: int | None = None
    if os.name == "nt":
        try:
            stat = _MemoryStatusEx()
            stat.dwLength = ctypes.sizeof(_MemoryStatusEx)
            if ctypes.windll.kernel32.GlobalMemoryStatusEx(ctypes.byref(stat)):
                total_ram_gb = round(stat.ullTotalPhys / (1024.0 ** 3), 2)
                avail_ram_gb = round(stat.ullAvailPhys / (1024.0 ** 3), 2)
                mem_load_pct = int(stat.dwMemoryLoad)
        except Exception:
            pass

    return {
        "timestamp_utc": datetime.datetime.now(datetime.timezone.utc).strftime(
            "%Y-%m-%dT%H:%M:%SZ"
        ),
        "os": platform.platform(),
        "machine": platform.machine(),
        "cpu_model": cpu_name,
        "logical_cpus": os.cpu_count() or 1,
        "total_ram_gib": total_ram_gb,
        "avail_ram_gib": avail_ram_gb,
        "memory_load_pct": mem_load_pct,
        "python_version": platform.python_version(),
    }


# ---------------------------------------------------------------------------
# Compiler Toolchain Discovery
# ---------------------------------------------------------------------------


@dataclass
class ToolchainInfo:
    target: str  # "win64" or "win32"
    available: bool
    compiler_path: Path | None = None
    root_path: Path | None = None
    version: str = "unavailable"
    flags_summary: str = ""
    error: str | None = None


def discover_fpc_win64() -> ToolchainInfo:
    candidates = (ROOT / ".local" / "fpc64", ROOT / ".local" / "lazarus64")
    for root in candidates:
        for rel in (
            Path("fpc/3.2.2/bin/x86_64-win64/ppcx64.exe"),
            Path("bin/x86_64-win64/ppcx64.exe"),
        ):
            ppcx64 = root / rel
            if ppcx64.is_file():
                proc = subprocess.run(
                    [str(ppcx64), "-iV", "-iTP", "-iTO"],
                    capture_output=True,
                    text=True,
                    check=False,
                )
                parts = proc.stdout.strip().split()
                ver = parts[0] if parts else "3.2.2"
                cpu = parts[1] if len(parts) > 1 else "x86_64"
                os_name = parts[2] if len(parts) > 2 else "win64"
                return ToolchainInfo(
                    target="win64",
                    available=True,
                    compiler_path=ppcx64,
                    root_path=root,
                    version=f"FPC {ver} ({cpu}-{os_name})",
                    flags_summary="-Px86_64 -Twin64 -Mdelphi -O3",
                )
    return ToolchainInfo(
        target="win64",
        available=False,
        error="Local FPC 3.2.2 ppcx64.exe not found under .local/fpc64 or .local/lazarus64",
    )


def discover_dcc32_win32() -> ToolchainInfo:
    if DEFAULT_DCC32.is_file():
        proc = subprocess.run(
            [str(DEFAULT_DCC32), "--version"],
            capture_output=True,
            text=True,
            encoding="latin1",
            errors="replace",
            check=False,
        )
        raw = (proc.stdout + "\n" + proc.stderr).strip()
        ver = "Delphi 7.1 (i386-win32)"
        for line in raw.splitlines():
            if "Borland Delphi" in line:
                ver = f"{line.strip()} (i386-win32)"
                break
        return ToolchainInfo(
            target="win32",
            available=True,
            compiler_path=DEFAULT_DCC32,
            root_path=DEFAULT_DCC32.parents[1],
            version=ver,
            flags_summary="-CC -$O+ -$R- -$Q- -$B- -$C-",
        )
    return ToolchainInfo(
        target="win32",
        available=False,
        error=f"Delphi 7.1 DCC32.EXE not found at {DEFAULT_DCC32}",
    )


def collect_fpc_search_dirs(toolchain_root: Path) -> tuple[list[Path], list[Path]]:
    ordered: list[Path] = []
    seen: set[Path] = set()

    for rel in FPC_PRIORITY_SRC_DIRS:
        p = (SRC_DIR / rel).resolve() if rel else SRC_DIR.resolve()
        if p.is_dir() and p not in seen:
            ordered.append(p)
            seen.add(p)

    post_paths = {
        ((SRC_DIR / rel).resolve() if rel else SRC_DIR.resolve())
        for rel in FPC_POST_VENDOR_SRC_DIRS
    }

    extras: list[Path] = []
    for dirpath, dirnames, _ in os.walk(SRC_DIR):
        dirnames[:] = sorted(
            d for d in dirnames if not d.startswith(".") and d != "__pycache__"
        )
        p = Path(dirpath).resolve()
        if p not in seen and p not in post_paths:
            extras.append(p)
            seen.add(p)

    ordered.extend(sorted(extras, key=lambda x: str(x).lower()))

    for rel in FPC_POST_VENDOR_SRC_DIRS:
        p = (SRC_DIR / rel).resolve() if rel else SRC_DIR.resolve()
        if p.is_dir() and p not in seen:
            ordered.append(p)
            seen.add(p)

    lcl_dirs: list[Path] = []
    for rel in LCL_UNIT_SUBDIRS:
        p = (toolchain_root / rel).resolve()
        if p.is_dir():
            lcl_dirs.append(p)

    return ordered, lcl_dirs


def collect_dcc32_search_dirs() -> list[Path]:
    """Match tools/test_engine_suite.py Win32 search order (excluding FPC-only src/compat)."""
    vendor_dir = SRC_DIR / "vendor"
    paths: list[Path] = [
        DEFAULT_DELPHI_LIB,
        SRC_DIR / "resources",
    ]
    if vendor_dir.is_dir():
        for entry in sorted(vendor_dir.iterdir(), key=lambda p: p.name.lower()):
            if entry.is_dir():
                paths.append(entry)
    paths.extend([
        ENGINE_EXT_DIR,
        SRC_DIR,
        SRC_DIR / "framework",
        SRC_DIR / "game",
    ])
    return [p for p in paths if p.is_dir()]


# ---------------------------------------------------------------------------
# Dynamic Module Discovery & Interface Inspection
# ---------------------------------------------------------------------------


@dataclass
class DiscoveredCall:
    func_name: str
    call_kind: str  # "no_args", "out_string", "out_ansistring", "compile_only"
    return_type: str = "Boolean"


@dataclass
class ModuleSpec:
    unit_name: str
    path: Path
    kind: str  # "hand_tuned" or "auto_discovered"
    category: str  # "benchmark" or "selftest"
    description: str
    is_core: bool = False
    auto_call: DiscoveredCall | None = None


_PASCAL_COMMENT_RE = re.compile(
    r"\{[^$][^}]*\}|\{\}|\(\*.*?\*\)|//[^\r\n]*",
    re.DOTALL,
)
_UNIT_NAME_RE = re.compile(r"^\s*unit\s+([A-Za-z_][A-Za-z0-9_]*)\s*;", re.IGNORECASE | re.MULTILINE)
_FUNC_DECL_RE = re.compile(
    r"\bfunction\s+(?P<name>[A-Za-z_][A-Za-z0-9_]*)\s*"
    r"(?:\((?P<params>[^)]*)\))?\s*:\s*(?P<ret>[A-Za-z_][A-Za-z0-9_]*)\s*;",
    re.IGNORECASE | re.DOTALL,
)


def _strip_pascal_comments(text: str) -> str:
    return _PASCAL_COMMENT_RE.sub(" ", text)


def _extract_interface_top_level(source: str) -> str:
    """Return the interface section with class/record/interface type bodies stripped."""
    cleaned = _strip_pascal_comments(source)
    m_iface = re.search(r"\binterface\b", cleaned, re.IGNORECASE)
    if not m_iface:
        return ""
    rest = cleaned[m_iface.end():]
    m_impl = re.search(r"\bimplementation\b", rest, re.IGNORECASE)
    iface = rest[: m_impl.start()] if m_impl else rest

    # Filter out lines inside class(...) / record / object type declarations so we only
    # match top-level standalone functions (not class methods).
    out_lines: list[str] = []
    block_depth = 0
    for raw_line in iface.splitlines():
        line = raw_line.strip()
        low = line.lower()
        # Detect start of a record/class/object/interface type block (excluding forward refs like `= class;` or `= class of ...`)
        if re.search(r"=\s*(?:packed\s+)?(?:record|object)\b", low):
            if not re.search(r"\bend\s*;", low):
                block_depth += 1
            continue
        if re.search(r"=\s*class\b", low) and not re.search(r"=\s*class\s*(?:;|of\b)", low):
            if not re.search(r"\bend\s*;", low):
                block_depth += 1
            continue
        if block_depth > 0:
            # Handle nested record/case inside records
            if re.search(r"\b(?:record|case)\b", low) and not re.search(r"\bend\s*;", low):
                if re.search(r"=\s*(?:packed\s+)?record\b", low):
                    block_depth += 1
            if re.match(r"^end\s*;", low) or re.search(r"\bend\s*;", low):
                block_depth = max(0, block_depth - 1)
            continue
        out_lines.append(raw_line)
    return "\n".join(out_lines)


def _classify_selftest_params(params_raw: str | None) -> str | None:
    """Classify if a Boolean-returning function can be invoked as (), (out S: string), or (out S: AnsiString)."""
    if not params_raw or not params_raw.strip():
        return "no_args"

    parts = [p.strip() for p in params_raw.split(";") if p.strip()]
    if not parts:
        return "no_args"

    # Check if all parameters have defaults -> can be called with no args
    if all("=" in p for p in parts):
        return "no_args"

    # Check if first param is `out X: string` or `out X: AnsiString` (or `var X: ...`)
    # and all remaining parameters have default values `=...`
    first = parts[0]
    rest = parts[1:]
    if all("=" in p for p in rest):
        m = re.match(
            r"^(?:out|var)\s+[A-Za-z_][A-Za-z0-9_]*\s*:\s*(?P<typ>[A-Za-z_][A-Za-z0-9_]*)$",
            first,
            re.IGNORECASE,
        )
        if m:
            typ = m.group("typ").lower()
            if typ == "ansistring":
                return "out_ansistring"
            if typ == "string":
                return "out_string"

    return None


def inspect_dynamic_unit(path: Path) -> ModuleSpec:
    source = path.read_text(encoding="utf-8", errors="replace")
    m_unit = _UNIT_NAME_RE.search(source)
    unit_name = m_unit.group(1) if m_unit else path.stem
    iface_top = _extract_interface_top_level(source)

    candidates: list[tuple[int, DiscoveredCall]] = []
    for m in _FUNC_DECL_RE.finditer(iface_top):
        fname = m.group("name")
        params = m.group("params")
        ret = m.group("ret")
        low_name = fname.lower()
        low_ret = ret.lower()

        is_bench = "benchmark" in low_name or "bench" in low_name
        is_selftest = "selftest" in low_name or "self_test" in low_name
        if not (is_bench or is_selftest):
            continue

        if low_ret != "boolean":
            continue

        call_kind = _classify_selftest_params(params)
        if call_kind is None:
            continue

        # Score candidates: prefer out_ansistring / out_string over no_args (gives us report metrics),
        # and prefer *SelfTest* (which usually includes built-in micro-benchmarks + assertions).
        score = 0
        if is_selftest:
            score += 20
        if is_bench:
            score += 15
        if call_kind in ("out_string", "out_ansistring"):
            score += 10
        if "verbose" in low_name:
            score += 3
        candidates.append((score, DiscoveredCall(func_name=fname, call_kind=call_kind, return_type=ret)))

    if candidates:
        candidates.sort(key=lambda x: (-x[0], x[1].func_name.lower()))
        best = candidates[0][1]
        is_bench_cat = "bench" in best.func_name.lower()
        return ModuleSpec(
            unit_name=unit_name,
            path=path,
            kind="auto_discovered",
            category="benchmark" if is_bench_cat else "selftest",
            description=f"Auto-discovered {best.func_name} ({best.call_kind})",
            auto_call=best,
        )

    return ModuleSpec(
        unit_name=unit_name,
        path=path,
        kind="auto_discovered",
        category="selftest",
        description="Auto-discovered unit (compile probe)",
        auto_call=DiscoveredCall(func_name="", call_kind="compile_only", return_type=""),
    )


_HAND_TUNED_META: dict[str, tuple[str, str]] = {
    "XPathfindMT": ("benchmark", "Multi-core JPS & A* pathfinding (1T vs NT + determinism)"),
    "XAssetCache": ("benchmark", "Zero-copy LRU asset cache (1T & 4T concurrent throughput)"),
    "XScriptHandleTable": ("benchmark", "100k O(1) script handle table (register/lookup/stale ns/op)"),
    "XPerfProfiler": ("benchmark", "QPC zone instrumentation overhead (ns/pair) + Chrome Trace"),
    "XScriptWin64FFI": ("benchmark", "x64/Win32 stdcall ABI trampoline FFI dispatch (ns/call)"),
    "XDisplayModern": ("benchmark", "Ultrawide Hor+ FOV / DPI viewport math throughput (ns/op)"),
    "XCameraModern": ("selftest", "Modern RTS camera smoothing, bounds & zoom self-test"),
    "XDesyncInspector": ("selftest", "Deterministic lockstep state hashing & diff self-test"),
    "XAudioModern": ("selftest", "Modern WASAPI/XAudio mixer & 3D spatial audio self-test"),
    "XInputModern": ("selftest", "Modern raw input, hotkey & RTS selection self-test"),
    "XModManager": ("selftest", "Mod manifest, load-order DAG & VFS overlay self-test"),
    "XCrashGuard": ("selftest", "64-bit memory telemetry, SEH/VEH & minidump self-test"),
    "XModBridgeAPI": ("selftest", "C-ABI plugin layout & named-pipe JSON-RPC self-test"),
    "XFastBoot": ("benchmark", "50k manifest cache + 500-file parallel PAK preload benchmark"),
    "XBatchRenderer": ("benchmark", "20k-unit battle instancing, frustum cull & draw-call reduction"),
    "XFastFowTerrain": ("benchmark", "Dirty-tile Fog of War & terrain chunk upload benchmark"),
    "XSpatialGridFast": ("benchmark", "20k-unit uniform spatial hash grid rebuild & nearest-enemy queries"),
    "XScriptBytecodeVM": ("benchmark", "Register/stack script bytecode VM throughput (MOps/s)"),
}


def discover_modules(filter_substr: str | None = None) -> list[ModuleSpec]:
    if not ENGINE_EXT_DIR.is_dir():
        return []

    by_lower: dict[str, Path] = {}
    for pas in ENGINE_EXT_DIR.glob("*.pas"):
        by_lower[pas.stem.lower()] = pas

    priority_index = {name.lower(): idx for idx, name in enumerate(MODULE_PRIORITY_ORDER)}
    ordered_paths = sorted(
        by_lower.values(),
        key=lambda p: (priority_index.get(p.stem.lower(), 10_000), p.stem.lower()),
    )

    specs: list[ModuleSpec] = []
    for pas in ordered_paths:
        if filter_substr and filter_substr.lower() not in pas.stem.lower():
            continue
        is_core = pas.stem in CORE_BASELINE_MODULES
        if pas.stem in HAND_TUNED_MODULES:
            cat, desc = _HAND_TUNED_META[pas.stem]
            specs.append(
                ModuleSpec(
                    unit_name=pas.stem,
                    path=pas,
                    kind="hand_tuned",
                    category=cat,
                    description=desc,
                    is_core=is_core,
                )
            )
        else:
            spec = inspect_dynamic_unit(pas)
            spec.is_core = is_core
            specs.append(spec)
    return specs


# ---------------------------------------------------------------------------
# Pascal Benchmark Harness Code Generators
# ---------------------------------------------------------------------------


def _pas_escape(s: str) -> str:
    return "'" + s.replace("'", "''") + "'"


_HARNESS_PREAMBLE = """program {prog_name};

{{$APPTYPE CONSOLE}}
{{$IFDEF FPC}}
  {{$MODE DELPHI}}
{{$ENDIF}}
{{$H+}}

uses
  Windows,
  SysUtils,
  {extra_uses};

function QpcNow: Int64;
begin
  Result := 0;
  QueryPerformanceCounter(Result);
end;

function QpcFreq: Int64;
begin
  Result := 1;
  QueryPerformanceFrequency(Result);
  if Result <= 0 then
    Result := 1;
end;

function TicksToMs(DeltaTicks, Freq: Int64): Double;
begin
  Result := (DeltaTicks * 1000.0) / (Freq * 1.0);
end;

function FmtF(V: Double; Decimals: Integer): string;
var
  S: ShortString;
begin
  Str(V:0:Decimals, S);
  Result := string(S);
end;

procedure EmitKV(const K, V: string);
begin
  WriteLn('BENCH_KV|' + K + '=' + V);
end;

procedure EmitArchMeta;
begin
  {{$IFDEF CPUX86_64}}
  EmitKV('arch', 'x86_64-win64');
  {{$ELSE}}
  EmitKV('arch', 'i386-win32');
  {{$ENDIF}}
  EmitKV('ptr_bytes', IntToStr(SizeOf(Pointer)));
end;

procedure EmitReport(const Rep: AnsiString);
begin
  WriteLn('BENCH_REPORT_BEGIN');
  WriteLn(Rep);
  WriteLn('BENCH_REPORT_END');
end;
"""


def generate_harness_source(spec: ModuleSpec, quick: bool, work_dir: Path) -> tuple[str, str]:
    """Return (program_name, pascal_source) for the given module."""
    prog_name = f"bench_{spec.unit_name}"
    u = spec.unit_name

    if u == "XPathfindMT":
        grid_size = 256 if quick else 512
        path_count = 250 if quick else 1000
        body = f"""
var
  Freq, T0, T1: Int64;
  FailReason: string;
  SelfOk: Boolean;
  JpsStats, AStarStats: TPathBenchmarkStats;
  AllOk: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  AllOk := False;
  try
    T0 := QpcNow;
    SelfOk := RunPathfindMTSelfTest(FailReason);
    JpsStats := RunPathfindMTBenchmark(0, paJPS, {grid_size}, {path_count}, $C055AC33);
    AStarStats := RunPathfindMTBenchmark(0, paAStar, {grid_size}, {path_count}, $C055AC33);
    T1 := QpcNow;

    AllOk := SelfOk and JpsStats.SelfTestPassed and JpsStats.DeterministicMatch and
             AStarStats.SelfTestPassed and AStarStats.DeterministicMatch;

    EmitKV('selftest_ok', IntToStr(Ord(SelfOk)));
    if FailReason <> '' then
      EmitKV('selftest_error', FailReason);
    EmitKV('grid_size', IntToStr({grid_size}));
    EmitKV('path_count', IntToStr({path_count}));
    EmitKV('logical_cpus', IntToStr(JpsStats.LogicalCPUs));
    EmitKV('worker_threads', IntToStr(JpsStats.WorkerThreads));

    EmitKV('jps_1t_ms', FmtF(JpsStats.SingleThreadMs, 3));
    EmitKV('jps_nt_ms', FmtF(JpsStats.MultiThreadMs, 3));
    EmitKV('jps_speedup', FmtF(JpsStats.Speedup, 3));
    EmitKV('jps_1t_pps', FmtF(JpsStats.SinglePathsPerSec, 2));
    EmitKV('jps_nt_pps', FmtF(JpsStats.MultiPathsPerSec, 2));
    EmitKV('jps_found', IntToStr(JpsStats.FoundCount));
    EmitKV('jps_nodes', IntToStr(JpsStats.TotalNodesExpanded));
    EmitKV('jps_det', IntToStr(Ord(JpsStats.DeterministicMatch)));

    EmitKV('astar_1t_ms', FmtF(AStarStats.SingleThreadMs, 3));
    EmitKV('astar_nt_ms', FmtF(AStarStats.MultiThreadMs, 3));
    EmitKV('astar_speedup', FmtF(AStarStats.Speedup, 3));
    EmitKV('astar_1t_pps', FmtF(AStarStats.SinglePathsPerSec, 2));
    EmitKV('astar_nt_pps', FmtF(AStarStats.MultiPathsPerSec, 2));
    EmitKV('astar_found', IntToStr(AStarStats.FoundCount));
    EmitKV('astar_nodes', IntToStr(AStarStats.TotalNodesExpanded));
    EmitKV('astar_det', IntToStr(Ord(AStarStats.DeterministicMatch)));

    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(AllOk)));
    if not AllOk then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XAssetCache":
        body = """
var
  Freq, T0, T1: Int64;
  Rep: AnsiString;
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    T0 := QpcNow;
    Ok := RunAssetCacheSelfTest(Rep);
    T1 := QpcNow;
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    EmitReport(Rep);
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XScriptHandleTable":
        body = """
var
  Freq, T0, T1: Int64;
  Rep: string;
  Bench: TScriptHandleBenchmarkResult;
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    T0 := QpcNow;
    Ok := RunScriptHandleTableSelfTest(Rep, Bench);
    T1 := QpcNow;
    EmitKV('item_count', IntToStr(Bench.ItemCount));
    EmitKV('register_ms', FmtF(Bench.RegisterTotalMs, 3));
    EmitKV('register_ns', FmtF(Bench.RegisterNsPerOp, 2));
    EmitKV('reverse_lookup_ms', FmtF(Bench.ReverseLookupTotalMs, 3));
    EmitKV('reverse_lookup_ns', FmtF(Bench.ReverseLookupNsPerOp, 2));
    EmitKV('forward_small_ns', FmtF(Bench.ForwardLookupSmallNsPerOp, 2));
    EmitKV('forward_large_ns', FmtF(Bench.ForwardLookupLargeNsPerOp, 2));
    EmitKV('forward_ms', FmtF(Bench.ForwardLookupTotalMs, 3));
    EmitKV('unregister_ms', FmtF(Bench.UnregisterTotalMs, 3));
    EmitKV('unregister_ns', FmtF(Bench.UnregisterNsPerOp, 2));
    EmitKV('stale_reject_ms', FmtF(Bench.StaleRejectTotalMs, 3));
    EmitKV('stale_reject_ns', FmtF(Bench.StaleRejectNsPerOp, 2));
    EmitKV('uses_srwlock', IntToStr(Ord(Bench.UsesSRWLock)));
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    EmitReport(AnsiString(Rep));
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XPerfProfiler":
        trace_path = str((work_dir / "perf_selftest_trace.json").resolve())
        body = f"""
var
  Freq, T0, T1: Int64;
  Rep: string;
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    T0 := QpcNow;
    Ok := RunPerfProfilerSelfTest({_pas_escape(trace_path)}, Rep);
    T1 := QpcNow;
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    EmitReport(AnsiString(Rep));
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XScriptWin64FFI":
        iters = 50000 if quick else 250000
        body = f"""
function CbAddInt32(A, B, C, D: Integer): Integer; stdcall;
begin
  Result := (A * 3) + (B * 5) - C + D;
end;

function CbMixFloatInt(A: Integer; X: Double; B: Integer; Y: Double): Double; stdcall;
begin
  Result := (A + B) * 1.5 + X * 2.0 - Y;
end;

function CbSum8(A1, A2, A3, A4, A5, A6, A7, A8: Integer): Integer; stdcall;
begin
  Result := A1 + A2 + A3 + A4 + A5 + A6 + A7 + A8;
end;

function CbTag(const Prefix: AnsiString; Code: Integer): AnsiString; stdcall;
begin
  Result := Prefix + '_' + AnsiString(IntToStr(Code));
end;

var
  Freq, T0, T1, B0, B1: Int64;
  Ok: Boolean;
  RInt, RSum8: Integer;
  RDbl: Double;
  RStr: AnsiString;
  I: Integer;
  Args4: array[0..3] of TFFIArg;
  Slots4: array[0..3] of TFFISlot;
  OutInt: TFFISlot;
  Acc: Int64;
  TypedMs, RawMs, TypedNs, RawNs: Double;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  Ok := True;
  try
    T0 := QpcNow;

    RInt := InvokeWin64HostInt32(@CbAddInt32, [
      FFIArgInt32(10), FFIArgInt32(20), FFIArgInt32(7), FFIArgInt32(3)
    ]);
    if RInt <> 126 then Ok := False;

    RDbl := InvokeWin64HostDouble(@CbMixFloatInt, [
      FFIArgInt32(4), FFIArgDouble(2.5), FFIArgInt32(6), FFIArgDouble(1.0)
    ]);
    if Abs(RDbl - 19.0) > 1e-6 then Ok := False;

    RSum8 := InvokeWin64HostInt32(@CbSum8, [
      FFIArgInt32(1), FFIArgInt32(2), FFIArgInt32(3), FFIArgInt32(4),
      FFIArgInt32(5), FFIArgInt32(6), FFIArgInt32(7), FFIArgInt32(8)
    ]);
    if RSum8 <> 36 then Ok := False;

    RStr := InvokeWin64HostAnsiString(@CbTag, [
      FFIArgAnsiString('C3FFI'), FFIArgInt32(64)
    ]);
    if RStr <> 'C3FFI_64' then Ok := False;

    Args4[0] := FFIArgInt32(10);
    Args4[1] := FFIArgInt32(20);
    Args4[2] := FFIArgInt32(7);
    Args4[3] := FFIArgInt32(3);

    Acc := 0;
    B0 := QpcNow;
    for I := 1 to {iters} do
      Acc := Acc + InvokeWin64HostInt32(@CbAddInt32, Args4);
    B1 := QpcNow;
    TypedMs := TicksToMs(B1 - B0, Freq);
    if TypedMs <= 0.0 then TypedMs := 0.0001;
    TypedNs := (TypedMs * 1000000.0) / {iters}.0;
    if Acc <> Int64(126) * {iters} then Ok := False;

    Slots4[0] := 10;
    Slots4[1] := 20;
    Slots4[2] := 7;
    Slots4[3] := 3;
    Acc := 0;
    B0 := QpcNow;
    for I := 1 to {iters} do
    begin
      OutInt := 0;
      InvokeWin64HostCallbackRaw(@CbAddInt32, @Slots4[0], 4, 0, @OutInt, nil);
      Acc := Acc + Integer(OutInt and $FFFFFFFF);
    end;
    B1 := QpcNow;
    RawMs := TicksToMs(B1 - B0, Freq);
    if RawMs <= 0.0 then RawMs := 0.0001;
    RawNs := (RawMs * 1000000.0) / {iters}.0;
    if Acc <> Int64(126) * {iters} then Ok := False;

    T1 := QpcNow;

    EmitKV('iters', IntToStr({iters}));
    EmitKV('typed_ms', FmtF(TypedMs, 3));
    EmitKV('typed_ns_per_call', FmtF(TypedNs, 2));
    EmitKV('raw_ms', FmtF(RawMs, 3));
    EmitKV('raw_ns_per_call', FmtF(RawNs, 2));
    EmitKV('raw_mcalls_per_sec', FmtF(({iters}.0 / (RawMs / 1000.0)) / 1000000.0, 2));
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XDisplayModern":
        iters = 50000 if quick else 250000
        body = f"""
var
  Freq, T0, T1, B0, B1: Int64;
  Ok: Boolean;
  M169, M219, M329, M4K, MLoop: TViewportMetrics;
  Mons: TDisplayMonitorArray;
  I: Integer;
  AccFov: Double;
  BenchMs, NsPerOp, MOpsPerSec: Double;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  Ok := True;
  try
    T0 := QpcNow;

    M169 := ComputeViewportMetrics(1920, 1080, 96, 45.0);
    M219 := ComputeViewportMetrics(3440, 1440, 96, 45.0);
    M329 := ComputeViewportMetrics(5120, 1440, 96, 45.0);
    M4K  := ComputeViewportMetrics(3840, 2160, 192, 45.0);

    if M169.IsUltrawide then Ok := False;
    if not M219.IsUltrawide then Ok := False;
    if not M329.IsUltrawide then Ok := False;
    if Abs(M4K.DpiScale - 2.0) > 0.01 then Ok := False;
    if M219.HorizontalFovDeg <= M169.HorizontalFovDeg then Ok := False;
    if QueryPerfFrequency <= 0 then Ok := False;

    Mons := EnumDisplayMonitorsInfo;

    AccFov := 0.0;
    B0 := QpcNow;
    for I := 1 to {iters} do
    begin
      MLoop := ComputeViewportMetrics(1920 + (I and 255) * 4, 1080, 96, 45.0);
      AccFov := AccFov + MLoop.HorizontalFovDeg;
    end;
    B1 := QpcNow;
    BenchMs := TicksToMs(B1 - B0, Freq);
    if BenchMs <= 0.0 then BenchMs := 0.0001;
    NsPerOp := (BenchMs * 1000000.0) / {iters}.0;
    MOpsPerSec := ({iters}.0 / (BenchMs / 1000.0)) / 1000000.0;
    if AccFov <= 0.0 then Ok := False;

    T1 := QpcNow;

    EmitKV('iters', IntToStr({iters}));
    EmitKV('monitors', IntToStr(Length(Mons)));
    EmitKV('bench_ms', FmtF(BenchMs, 3));
    EmitKV('ns_per_op', FmtF(NsPerOp, 2));
    EmitKV('mops_per_sec', FmtF(MOpsPerSec, 2));
    EmitKV('fov_16_9', FmtF(M169.HorizontalFovDeg, 2));
    EmitKV('fov_21_9', FmtF(M219.HorizontalFovDeg, 2));
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XCrashGuard":
        crash_dir = str((work_dir / "crash_logs").resolve())
        body = f"""
var
  Freq, T0, T1: Int64;
  Rep: string;
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    ForceDirectories({_pas_escape(crash_dir)});
    T0 := QpcNow;
    Ok := RunCrashGuardSelfTest(Rep, {_pas_escape(crash_dir)});
    T1 := QpcNow;
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    EmitReport(AnsiString(Rep));
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XFastBoot":
        fb_dir = str((work_dir / "fastboot_work").resolve())
        body = f"""
var
  Freq, T0, T1: Int64;
  Rep: TFastBootSelfTestReport;
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    ForceDirectories({_pas_escape(fb_dir)});
    T0 := QpcNow;
    Ok := RunFastBootSelfTest(AnsiString({_pas_escape(fb_dir)}), Rep);
    T1 := QpcNow;
    EmitKV('tests_passed', IntToStr(Rep.TestsPassed));
    EmitKV('tests_failed', IntToStr(Rep.TestsFailed));
    EmitKV('entry_count_50k', IntToStr(Rep.EntryCount50k));
    EmitKV('cache_save_ms', FmtF(Rep.Cache50kSaveMs, 3));
    EmitKV('cache_load_ms', FmtF(Rep.Cache50kLoadMs, 3));
    EmitKV('bench_files', IntToStr(Rep.BenchFileCount));
    EmitKV('bench_threads', IntToStr(Rep.BenchThreads));
    EmitKV('seq_ms', FmtF(Rep.BenchSequentialMs, 3));
    EmitKV('par_ms', FmtF(Rep.BenchParallelMs, 3));
    EmitKV('speedup', FmtF(Rep.BenchSpeedup, 3));
    EmitKV('seq_mbps', FmtF(Rep.BenchSequentialMBps, 2));
    EmitKV('par_mbps', FmtF(Rep.BenchParallelMBps, 2));
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok and Rep.Passed)));
    if Rep.FailureMessage <> '' then
      EmitKV('error', string(Rep.FailureMessage));
    EmitReport(Rep.SummaryText);
    if not (Ok and Rep.Passed) then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XBatchRenderer":
        body = """
var
  Freq, T0, T1: Int64;
  Res: TBatchSelfTestResult;
  Rep: string;
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    T0 := QpcNow;
    Ok := RunBatchRendererSelfTest(Res, Rep);
    T1 := QpcNow;
    EmitKV('total_checks', IntToStr(Res.TotalChecks));
    EmitKV('failed_checks', IntToStr(Res.FailedChecks));
    EmitKV('unit_count', IntToStr(Res.BenchmarkUnitCount));
    EmitKV('batch_count', IntToStr(Res.BenchmarkBatchCount));
    EmitKV('draw_reduction', FmtF(Res.BenchmarkDrawCallReduction, 2));
    EmitKV('avg_frame_ms', FmtF(Res.BenchmarkAvgFrameMs, 3));
    EmitKV('units_per_sec', FmtF(Res.BenchmarkUnitsPerSec, 1));
    EmitKV('stress_30k_ms', FmtF(Res.Stress30kAvgFrameMs, 3));
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok and Res.Passed)));
    EmitReport(AnsiString(Rep));
    if not (Ok and Res.Passed) then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XFastFowTerrain":
        body = """
var
  Freq, T0, T1: Int64;
  Rep: TFastFowTerrainSelfTestReport;
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    T0 := QpcNow;
    Ok := RunFastFowTerrainSelfTest(Rep);
    T1 := QpcNow;
    EmitKV('map_size', IntToStr(Rep.BenchMapSize));
    EmitKV('unit_count', IntToStr(Rep.BenchUnitCount));
    EmitKV('frames', IntToStr(Rep.BenchFrames));
    EmitKV('avg_frame_ms', FmtF(Rep.BenchAvgFrameMs, 3));
    EmitKV('min_frame_ms', FmtF(Rep.BenchMinFrameMs, 3));
    EmitKV('max_frame_ms', FmtF(Rep.BenchMaxFrameMs, 3));
    EmitKV('avg_dirty_pct', FmtF(Rep.BenchAvgDirtyPercent, 2));
    EmitKV('passed_target', IntToStr(Ord(Rep.BenchPassedTargetMs)));
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XSpatialGridFast":
        units_n = 5000 if quick else 20000
        nearest_n = 1000 if quick else 5000
        radius_n = 250 if quick else 1000
        body = f"""
var
  Freq, T0, T1: Int64;
  Rep: string;
  Bench: TSpatialBenchmarkStats;
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    T0 := QpcNow;
    Ok := RunSpatialGridFastSelfTest(Rep);
    Bench := RunSpatialGridFastBenchmark({units_n}, {nearest_n}, {radius_n});
    T1 := QpcNow;
    EmitKV('unit_count', IntToStr(Bench.UnitCount));
    EmitKV('avg_rebuild_ms', FmtF(Bench.AvgRebuildMs, 3));
    EmitKV('nearest_avg_us', FmtF(Bench.NearestAvgUs, 3));
    EmitKV('radius_avg_us', FmtF(Bench.RadiusAvgUs, 3));
    EmitKV('combined_tick_ms', FmtF(Bench.CombinedTickMs, 3));
    EmitKV('speedup_vs_bf', FmtF(Bench.SpeedupVsBruteForce, 2));
    EmitKV('heap_reallocs', IntToStr(Bench.HeapReallocsDuringBench));
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    EmitReport(AnsiString(Rep));
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    if u == "XScriptBytecodeVM":
        body = """
var
  Freq, T0, T1: Int64;
  Rep: AnsiString;
  Bench: TXScriptVMBenchmarkResult;
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    T0 := QpcNow;
    Ok := RunScriptBytecodeVMSelfTest(Rep, Bench);
    T1 := QpcNow;
    EmitKV('loop_ops', IntToStr(Bench.LoopOpcodes));
    EmitKV('loop_ms', FmtF(Bench.LoopElapsedMs, 3));
    EmitKV('loop_mops_s', FmtF(Bench.LoopMOpsPerSec, 2));
    EmitKV('fib_n', IntToStr(Bench.FibN));
    EmitKV('fib_ms', FmtF(Bench.FibElapsedMs, 3));
    EmitKV('fib_mops_s', FmtF(Bench.FibMOpsPerSec, 2));
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    EmitReport(Rep);
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
        src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
        return prog_name, src

    # Standard hand-tuned self-test wrappers
    selftest_calls: dict[str, tuple[str, str]] = {
        "XCameraModern": ("no_args", "RunModernCameraSelfTest"),
        "XDesyncInspector": ("out_string", "RunDesyncInspectorSelfTest"),
        "XAudioModern": ("out_ansistring", "RunModernAudioSelfTestVerbose"),
        "XInputModern": ("out_ansistring", "RunModernInputSelfTest"),
        "XModManager": ("out_ansistring", "RunModManagerSelfTest"),
        "XModBridgeAPI": ("out_ansistring", "C3BridgeRunSelfTest"),
    }

    if u in selftest_calls:
        call_kind, fn_name = selftest_calls[u]
    elif spec.auto_call is not None:
        call_kind = spec.auto_call.call_kind
        fn_name = spec.auto_call.func_name
    else:
        call_kind = "compile_only"
        fn_name = ""

    if call_kind == "no_args":
        body = f"""
var
  Freq, T0, T1: Int64;
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    T0 := QpcNow;
    Ok := {fn_name};
    T1 := QpcNow;
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
    elif call_kind in ("out_string", "out_ansistring"):
        rep_type = "AnsiString" if call_kind == "out_ansistring" else "string"
        body = f"""
var
  Freq, T0, T1: Int64;
  Rep: {rep_type};
  Ok: Boolean;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  try
    T0 := QpcNow;
    Ok := {fn_name}(Rep);
    T1 := QpcNow;
    EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
    EmitKV('passed', IntToStr(Ord(Ok)));
    EmitReport(AnsiString(Rep));
    if not Ok then
      ExitCode := 1;
  except
    on E: Exception do
    begin
      EmitKV('passed', '0');
      EmitKV('error', E.ClassName + ': ' + E.Message);
      ExitCode := 2;
    end;
  end;
end.
"""
    else:
        # Compile-only probe for auto-discovered unit without a standard self-test function
        body = """
var
  Freq, T0, T1: Int64;
begin
  EmitArchMeta;
  Freq := QpcFreq;
  T0 := QpcNow;
  T1 := QpcNow;
  EmitKV('compile_only', '1');
  EmitKV('exec_ms', FmtF(TicksToMs(T1 - T0, Freq), 3));
  EmitKV('passed', '1');
end.
"""

    src = _HARNESS_PREAMBLE.format(prog_name=prog_name, extra_uses=u) + body
    return prog_name, src


# ---------------------------------------------------------------------------
# Compilation & Execution Drivers
# ---------------------------------------------------------------------------


def compile_win64_harness(
    tc: ToolchainInfo,
    dpr_path: Path,
    exe_dir: Path,
    unit_dir: Path,
    src_dirs: list[Path],
    lcl_dirs: list[Path],
) -> dict[str, Any]:
    assert tc.compiler_path is not None
    exe_dir.mkdir(parents=True, exist_ok=True)
    unit_dir.mkdir(parents=True, exist_ok=True)
    out_exe = exe_dir / f"{dpr_path.stem}.exe"

    cmd: list[str] = [
        str(tc.compiler_path),
        "-Px86_64",
        "-Twin64",
        "-Mdelphi",
        "-O3",
        "-dLCL",
        "-dLCLwin32",
        "-vbq",
        "-Se5",
        f"-FE{exe_dir}",
        f"-FU{unit_dir}",
        f"-o{out_exe}",
    ]
    for d in src_dirs:
        cmd.append(f"-Fu{d}")
        cmd.append(f"-Fi{d}")
    for d in lcl_dirs:
        cmd.append(f"-Fu{d}")
    cmd.append(str(dpr_path))

    t0 = time.perf_counter()
    proc = subprocess.run(
        cmd,
        cwd=str(ROOT),
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        check=False,
    )
    elapsed_ms = (time.perf_counter() - t0) * 1000.0
    raw = (proc.stdout + "\n" + proc.stderr).strip()

    first_err = None
    if proc.returncode != 0 or not out_exe.is_file():
        for line in raw.splitlines():
            if "Error:" in line or "Fatal:" in line:
                first_err = line.strip()
                break
        if not first_err and raw:
            first_err = raw.splitlines()[-1].strip()

    return {
        "ok": proc.returncode == 0 and out_exe.is_file(),
        "exit_code": proc.returncode,
        "compile_ms": round(elapsed_ms, 2),
        "exe_path": out_exe if out_exe.is_file() else None,
        "error": first_err,
    }


def compile_win32_harness(
    tc: ToolchainInfo,
    dpr_path: Path,
    exe_dir: Path,
    dcu_dir: Path,
    search_dirs: list[Path],
) -> dict[str, Any]:
    assert tc.compiler_path is not None
    exe_dir.mkdir(parents=True, exist_ok=True)
    dcu_dir.mkdir(parents=True, exist_ok=True)
    out_exe = exe_dir / f"{dpr_path.stem}.exe"

    joined = ";".join(str(p) for p in search_dirs)
    cmd = [
        str(tc.compiler_path),
        "-Q",
        "-CC",
        "-$O+",
        "-$R-",
        "-$Q-",
        "-$B-",
        "-$C-",
        f"-U{joined}",
        f"-I{joined}",
        f"-R{joined}",
        f"-O{joined}",
        f"-N{dcu_dir}",
        f"-E{exe_dir}",
        str(dpr_path),
    ]

    t0 = time.perf_counter()
    proc = subprocess.run(
        cmd,
        cwd=str(SRC_DIR),
        capture_output=True,
        text=True,
        encoding="latin1",
        errors="replace",
        check=False,
    )
    elapsed_ms = (time.perf_counter() - t0) * 1000.0
    raw = (proc.stdout + "\n" + proc.stderr).strip()

    first_err = None
    if proc.returncode != 0 or not out_exe.is_file():
        for line in raw.splitlines():
            if "Error:" in line or "Fatal:" in line:
                first_err = line.strip()
                break
        if not first_err and raw:
            first_err = raw.splitlines()[-1].strip()

    return {
        "ok": proc.returncode == 0 and out_exe.is_file(),
        "exit_code": proc.returncode,
        "compile_ms": round(elapsed_ms, 2),
        "exe_path": out_exe if out_exe.is_file() else None,
        "error": first_err,
    }


def execute_harness(exe_path: Path, work_dir: Path, timeout_sec: float = 180.0) -> dict[str, Any]:
    work_dir.mkdir(parents=True, exist_ok=True)
    t0 = time.perf_counter()
    try:
        proc = subprocess.run(
            [str(exe_path)],
            cwd=str(work_dir),
            capture_output=True,
            text=True,
            encoding="utf-8",
            errors="replace",
            timeout=timeout_sec,
            check=False,
        )
    except subprocess.TimeoutExpired:
        return {
            "ok": False,
            "exit_code": -1,
            "wall_ms": round((time.perf_counter() - t0) * 1000.0, 2),
            "kv": {},
            "report_text": "",
            "error": f"Timed out after {timeout_sec:.0f}s",
        }
    wall_ms = (time.perf_counter() - t0) * 1000.0

    kv: dict[str, str] = {}
    report_lines: list[str] = []
    in_report = False
    for line in proc.stdout.splitlines():
        if line == "BENCH_REPORT_BEGIN":
            in_report = True
            continue
        if line == "BENCH_REPORT_END":
            in_report = False
            continue
        if in_report:
            report_lines.append(line)
        elif line.startswith("BENCH_KV|"):
            payload = line[len("BENCH_KV|"):]
            if "=" in payload:
                k, v = payload.split("=", 1)
                kv[k.strip()] = v.strip()

    passed_flag = kv.get("passed") == "1"
    ok = (proc.returncode == 0) and passed_flag
    err = kv.get("error")
    if not ok and not err:
        if proc.stderr.strip():
            err = proc.stderr.strip().splitlines()[-1]
        elif proc.returncode != 0:
            err = f"exit={proc.returncode}"
        else:
            err = "self-test returned False"

    return {
        "ok": ok,
        "exit_code": proc.returncode,
        "wall_ms": round(wall_ms, 2),
        "kv": kv,
        "report_text": "\n".join(report_lines).strip(),
        "error": err,
    }


# ---------------------------------------------------------------------------
# Metric Extraction from Benchmark Outputs
# ---------------------------------------------------------------------------


_ASSET_INSERT_RE = re.compile(
    r"Insert\s+\d+\s+x\s+\d+\s+KiB[^:]*:\s*([0-9.,]+)\s*ms\s*\(([0-9.,]+)\s*MiB/s\)",
    re.IGNORECASE,
)
_ASSET_1T_RE = re.compile(
    r"Single-thread\s+Zero-Copy\s+OpenReadView[^:]*:\s*([0-9.,]+)\s*ms\s*\|\s*([0-9.,]+)\s*k\s*ops/s\s*\|\s*([0-9.,]+)\s*ns/op",
    re.IGNORECASE,
)
_ASSET_MT_RE = re.compile(
    r"(\d+)-Thread\s+Concurrent\s+OpenReadView[^:]*:\s*([0-9.,]+)\s*ms\s*\|\s*([0-9.,]+)\s*k\s*ops/s",
    re.IGNORECASE,
)
_PERF_QPC_RE = re.compile(
    r"([0-9.,]+)\s*ns/pair(?:\s*\(QPC=([0-9]+)\s*Hz\))?",
    re.IGNORECASE,
)
_GENERIC_METRIC_RE = re.compile(
    r"([0-9]+(?:[.,][0-9]+)?)\s*(ns/op|ns/call|ns/pair|us/op|k\s*ops/s|M\s*ops/s|ops/s|paths/s|MiB/s|MB/s|GB/s|FPS)",
    re.IGNORECASE,
)
_PASS_COUNT_RE = re.compile(
    r"(?:ALL\s+(\d+)\s+CHECKS?\s+PASSED|(\d+)\s+passed,\s*0\s+failed|(\d+)/(\d+)\s+(?:checks?\s+)?passed)",
    re.IGNORECASE,
)


def extract_module_metrics(spec: ModuleSpec, run_res: dict[str, Any]) -> tuple[dict[str, Any], str]:
    """Parse structured metrics and build a concise 1-line summary for a module run."""
    kv = run_res.get("kv", {})
    rep = run_res.get("report_text", "")
    u = spec.unit_name
    metrics: dict[str, Any] = {}

    exec_ms = safe_float(kv.get("exec_ms"))
    if exec_ms is not None:
        metrics["exec_ms"] = round(exec_ms, 3)

    if kv.get("compile_only") == "1":
        metrics["compile_only"] = True
        return metrics, "compile probe OK (no callable SelfTest/Benchmark)"

    if u == "XPathfindMT":
        grid_sz = safe_int(kv.get("grid_size"), 512)
        pcount = safe_int(kv.get("path_count"), 1000)
        threads = safe_int(kv.get("worker_threads"), 1)
        jps_1t = safe_float(kv.get("jps_1t_ms"))
        jps_nt = safe_float(kv.get("jps_nt_ms"))
        jps_sp = safe_float(kv.get("jps_speedup"))
        jps_nt_pps = safe_float(kv.get("jps_nt_pps"))
        ast_1t = safe_float(kv.get("astar_1t_ms"))
        ast_nt = safe_float(kv.get("astar_nt_ms"))
        ast_sp = safe_float(kv.get("astar_speedup"))
        ast_nt_pps = safe_float(kv.get("astar_nt_pps"))
        metrics.update({
            "grid_size": grid_sz,
            "path_count": pcount,
            "logical_cpus": safe_int(kv.get("logical_cpus")),
            "worker_threads": threads,
            "jps_1t_ms": jps_1t,
            "jps_nt_ms": jps_nt,
            "jps_speedup": jps_sp,
            "jps_1t_pps": safe_float(kv.get("jps_1t_pps")),
            "jps_nt_pps": jps_nt_pps,
            "jps_det": kv.get("jps_det") == "1",
            "astar_1t_ms": ast_1t,
            "astar_nt_ms": ast_nt,
            "astar_speedup": ast_sp,
            "astar_1t_pps": safe_float(kv.get("astar_1t_pps")),
            "astar_nt_pps": ast_nt_pps,
            "astar_det": kv.get("astar_det") == "1",
        })
        summary = (
            f"{grid_sz}x{grid_sz} {pcount}p ({threads}T): "
            f"JPS {fmt_ms(jps_1t)}->{fmt_ms(jps_nt)} ({fmt_speedup(jps_sp)}), "
            f"A* {fmt_ms(ast_1t)}->{fmt_ms(ast_nt)} ({fmt_speedup(ast_sp)})"
        )
        return metrics, summary

    if u == "XAssetCache":
        m_ins = _ASSET_INSERT_RE.search(rep)
        m_1t = _ASSET_1T_RE.search(rep)
        m_mt = _ASSET_MT_RE.search(rep)
        if m_ins:
            metrics["insert_ms"] = safe_float(m_ins.group(1))
            metrics["insert_mib_s"] = safe_float(m_ins.group(2))
        if m_1t:
            metrics["read_1t_ms"] = safe_float(m_1t.group(1))
            metrics["read_1t_kops_s"] = safe_float(m_1t.group(2))
            metrics["read_1t_ns_op"] = safe_float(m_1t.group(3))
        if m_mt:
            metrics["read_mt_threads"] = safe_int(m_mt.group(1))
            metrics["read_mt_ms"] = safe_float(m_mt.group(2))
            metrics["read_mt_kops_s"] = safe_float(m_mt.group(3))
        if metrics.get("read_1t_kops_s") and metrics.get("read_mt_kops_s"):
            metrics["mt_scaling"] = round(
                metrics["read_mt_kops_s"] / metrics["read_1t_kops_s"], 2
            )
        parts = []
        if metrics.get("read_1t_kops_s") is not None:
            parts.append(
                f"1T {metrics['read_1t_kops_s']:.0f}k ops/s ({metrics.get('read_1t_ns_op', 0):.0f} ns/op)"
            )
        if metrics.get("read_mt_kops_s") is not None:
            t_n = metrics.get("read_mt_threads", 4)
            parts.append(f"{t_n}T {metrics['read_mt_kops_s']:.0f}k ops/s")
        if metrics.get("insert_mib_s") is not None:
            parts.append(f"ins {metrics['insert_mib_s']:.0f} MiB/s")
        return metrics, ", ".join(parts) if parts else "self-test OK"

    if u == "XScriptHandleTable":
        n_items = safe_int(kv.get("item_count"), 100000)
        reg_ns = safe_float(kv.get("register_ns"))
        rev_ns = safe_float(kv.get("reverse_lookup_ns"))
        fwd_ns = safe_float(kv.get("forward_large_ns"))
        unreg_ns = safe_float(kv.get("unregister_ns"))
        stale_ns = safe_float(kv.get("stale_reject_ns"))
        srw = kv.get("uses_srwlock") == "1"
        metrics.update({
            "item_count": n_items,
            "register_ns": reg_ns,
            "reverse_lookup_ns": rev_ns,
            "forward_small_ns": safe_float(kv.get("forward_small_ns")),
            "forward_large_ns": fwd_ns,
            "unregister_ns": unreg_ns,
            "stale_reject_ns": stale_ns,
            "uses_srwlock": srw,
        })
        lock_tag = "SRW" if srw else "CS"
        summary = (
            f"{n_items // 1000}k ({lock_tag}): "
            f"rev={rev_ns:.1f} ns, fwd={fwd_ns:.1f} ns, reg={reg_ns:.1f} ns/op"
            if rev_ns is not None and fwd_ns is not None and reg_ns is not None
            else "self-test OK"
        )
        return metrics, summary

    if u == "XPerfProfiler":
        m_qpc = _PERF_QPC_RE.search(rep)
        if m_qpc:
            metrics["qpc_ns_per_pair"] = safe_float(m_qpc.group(1))
            if m_qpc.group(2):
                metrics["qpc_hz"] = safe_int(m_qpc.group(2))
        if metrics.get("qpc_ns_per_pair") is not None:
            hz = metrics.get("qpc_hz")
            hz_str = f" @ {hz / 1_000_000.0:.2f} MHz" if hz else ""
            return metrics, f"QPC Begin/EndZone: {metrics['qpc_ns_per_pair']:.1f} ns/pair{hz_str}"
        return metrics, "self-test + Chrome Trace OK"

    if u == "XScriptWin64FFI":
        raw_ns = safe_float(kv.get("raw_ns_per_call"))
        typed_ns = safe_float(kv.get("typed_ns_per_call"))
        mcalls = safe_float(kv.get("raw_mcalls_per_sec"))
        metrics.update({
            "iters": safe_int(kv.get("iters")),
            "raw_ns_per_call": raw_ns,
            "typed_ns_per_call": typed_ns,
            "raw_mcalls_per_sec": mcalls,
        })
        if raw_ns is not None and typed_ns is not None:
            return (
                metrics,
                f"raw {raw_ns:.1f} ns/call ({mcalls:.1f}M/s), typed {typed_ns:.1f} ns/call",
            )
        return metrics, "FFI ABI dispatch OK"

    if u == "XDisplayModern":
        ns_op = safe_float(kv.get("ns_per_op"))
        mops = safe_float(kv.get("mops_per_sec"))
        mons = safe_int(kv.get("monitors"))
        metrics.update({
            "iters": safe_int(kv.get("iters")),
            "ns_per_op": ns_op,
            "mops_per_sec": mops,
            "monitors": mons,
            "fov_16_9": safe_float(kv.get("fov_16_9")),
            "fov_21_9": safe_float(kv.get("fov_21_9")),
        })
        if ns_op is not None and mops is not None:
            return metrics, f"ViewportMetrics {ns_op:.1f} ns/op ({mops:.1f}M/s), {mons} monitor(s)"
        return metrics, "viewport & DPI math OK"

    if u == "XFastBoot":
        seq_ms = safe_float(kv.get("seq_ms"))
        par_ms = safe_float(kv.get("par_ms"))
        sp = safe_float(kv.get("speedup"))
        par_mbps = safe_float(kv.get("par_mbps"))
        seq_mbps = safe_float(kv.get("seq_mbps"))
        load_ms = safe_float(kv.get("cache_load_ms"))
        save_ms = safe_float(kv.get("cache_save_ms"))
        threads = safe_int(kv.get("bench_threads"))
        metrics.update({
            "tests_passed": safe_int(kv.get("tests_passed")),
            "entry_count_50k": safe_int(kv.get("entry_count_50k")),
            "cache_save_ms": save_ms,
            "cache_load_ms": load_ms,
            "bench_files": safe_int(kv.get("bench_files")),
            "bench_threads": threads,
            "seq_ms": seq_ms,
            "par_ms": par_ms,
            "speedup": sp,
            "seq_mbps": seq_mbps,
            "par_mbps": par_mbps,
        })
        if par_mbps is not None and sp is not None:
            return (
                metrics,
                f"50k cache load {fmt_ms(load_ms)}, {threads}T preload {par_mbps:.0f} MB/s ({sp:.2f}x)",
            )
        return metrics, "fast boot self-test OK"

    if u == "XBatchRenderer":
        ucnt = safe_int(kv.get("unit_count"), 20000)
        bcnt = safe_int(kv.get("batch_count"))
        red = safe_float(kv.get("draw_reduction"))
        avg_ms = safe_float(kv.get("avg_frame_ms"))
        ups = safe_float(kv.get("units_per_sec"))
        metrics.update({
            "total_checks": safe_int(kv.get("total_checks")),
            "unit_count": ucnt,
            "batch_count": bcnt,
            "draw_reduction": red,
            "avg_frame_ms": avg_ms,
            "units_per_sec": ups,
            "stress_30k_ms": safe_float(kv.get("stress_30k_ms")),
        })
        if avg_ms is not None and red is not None:
            return (
                metrics,
                f"{ucnt // 1000}k units: {fmt_ms(avg_ms)}/frame, {bcnt} batches ({red:.0f}x draw reduction)",
            )
        return metrics, "batch renderer self-test OK"

    if u == "XFastFowTerrain":
        msz = safe_int(kv.get("map_size"))
        ucnt = safe_int(kv.get("unit_count"))
        avg_ms = safe_float(kv.get("avg_frame_ms"))
        dirty = safe_float(kv.get("avg_dirty_pct"))
        metrics.update({
            "map_size": msz,
            "unit_count": ucnt,
            "frames": safe_int(kv.get("frames")),
            "avg_frame_ms": avg_ms,
            "min_frame_ms": safe_float(kv.get("min_frame_ms")),
            "max_frame_ms": safe_float(kv.get("max_frame_ms")),
            "avg_dirty_pct": dirty,
        })
        if avg_ms is not None:
            return (
                metrics,
                f"{msz}x{msz} ({ucnt}u): {fmt_ms(avg_ms)}/frame, {dirty:.1f}% dirty tiles",
            )
        return metrics, "FOW/terrain self-test OK"

    if u == "XSpatialGridFast":
        ucnt = safe_int(kv.get("unit_count"), 20000)
        reb_ms = safe_float(kv.get("avg_rebuild_ms"))
        near_us = safe_float(kv.get("nearest_avg_us"))
        rad_us = safe_float(kv.get("radius_avg_us"))
        sp_bf = safe_float(kv.get("speedup_vs_bf"))
        metrics.update({
            "unit_count": ucnt,
            "avg_rebuild_ms": reb_ms,
            "nearest_avg_us": near_us,
            "radius_avg_us": rad_us,
            "combined_tick_ms": safe_float(kv.get("combined_tick_ms")),
            "speedup_vs_bf": sp_bf,
            "heap_reallocs": safe_int(kv.get("heap_reallocs")),
        })
        if reb_ms is not None and near_us is not None:
            return (
                metrics,
                f"{ucnt // 1000}k u: rebuild {fmt_ms(reb_ms)}, nearest {near_us:.2f} us ({sp_bf:.0f}x vs BF)",
            )
        return metrics, "spatial grid self-test OK"

    if u == "XScriptBytecodeVM":
        loop_mops = safe_float(kv.get("loop_mops_s"))
        fib_mops = safe_float(kv.get("fib_mops_s"))
        metrics.update({
            "loop_ops": safe_int(kv.get("loop_ops")),
            "loop_ms": safe_float(kv.get("loop_ms")),
            "loop_mops_s": loop_mops,
            "fib_n": safe_int(kv.get("fib_n")),
            "fib_ms": safe_float(kv.get("fib_ms")),
            "fib_mops_s": fib_mops,
        })
        if loop_mops is not None and fib_mops is not None:
            return metrics, f"loop {loop_mops:.1f} MOps/s, fib {fib_mops:.1f} MOps/s"
        return metrics, "bytecode VM self-test OK"

    # Generic self-test / auto-discovered module extraction
    found_metrics: list[str] = []
    seen_metrics: set[str] = set()
    for m in _GENERIC_METRIC_RE.finditer(rep):
        num_val = safe_float(m.group(1), 0.0)
        if num_val is None or num_val <= 0.0:
            continue
        item = f"{m.group(1)} {m.group(2)}"
        if item not in seen_metrics:
            seen_metrics.add(item)
            found_metrics.append(item)
        if len(found_metrics) >= 2:
            break
    if found_metrics:
        metrics["extracted_metrics"] = found_metrics

    m_pass = _PASS_COUNT_RE.search(rep)
    checks_note = ""
    if m_pass:
        cnt = m_pass.group(1) or m_pass.group(2) or m_pass.group(3)
        if cnt:
            metrics["checks_passed"] = int(cnt)
            checks_note = f"{cnt} checks passed"

    if found_metrics and checks_note:
        return metrics, f"{checks_note} ({', '.join(found_metrics)})"
    if found_metrics:
        return metrics, ", ".join(found_metrics)
    if checks_note:
        return metrics, checks_note
    return metrics, "self-test OK"


# ---------------------------------------------------------------------------
# Benchmark Execution Orchestrator
# ---------------------------------------------------------------------------


def run_target_suite(
    target: str,
    tc: ToolchainInfo,
    modules: list[ModuleSpec],
    quick: bool,
    strict: bool = False,
) -> dict[str, Any]:
    t_suite_0 = time.perf_counter()
    if not tc.available:
        return {
            "target": target,
            "available": False,
            "version": tc.version,
            "flags": tc.flags_summary,
            "error": tc.error,
            "ok": False,
            "passed": 0,
            "total": len(modules),
            "core_passed": 0,
            "core_total": sum(1 for m in modules if m.is_core),
            "extra_passed": 0,
            "extra_total": sum(1 for m in modules if not m.is_core),
            "failed_extra": [],
            "wall_seconds": 0.0,
            "modules": {},
        }

    target_root = BENCH_TMP_DIR / target
    src_out_dir = target_root / "harnesses"
    exe_dir = target_root / "bin"
    unit_dir = target_root / "units"
    work_root = target_root / "work"
    src_out_dir.mkdir(parents=True, exist_ok=True)

    fpc_src_dirs: list[Path] = []
    fpc_lcl_dirs: list[Path] = []
    dcc_search_dirs: list[Path] = []
    if target == "win64":
        assert tc.root_path is not None
        fpc_src_dirs, fpc_lcl_dirs = collect_fpc_search_dirs(tc.root_path)
    else:
        dcc_search_dirs = collect_dcc32_search_dirs()

    results_by_unit: dict[str, dict[str, Any]] = {}
    passed_count = 0
    core_passed = 0
    core_total = 0
    extra_passed = 0
    extra_total = 0
    failed_extra: list[str] = []

    for spec in modules:
        if spec.is_core:
            core_total += 1
        else:
            extra_total += 1

        work_dir = work_root / spec.unit_name
        work_dir.mkdir(parents=True, exist_ok=True)
        prog_name, pas_src = generate_harness_source(spec, quick=quick, work_dir=work_dir)
        dpr_path = src_out_dir / f"{prog_name}.dpr"
        dpr_path.write_text(pas_src, encoding="utf-8")

        if target == "win64":
            comp = compile_win64_harness(tc, dpr_path, exe_dir, unit_dir, fpc_src_dirs, fpc_lcl_dirs)
        else:
            comp = compile_win32_harness(tc, dpr_path, exe_dir, unit_dir, dcc_search_dirs)

        if not comp["ok"] or comp["exe_path"] is None:
            if not spec.is_core:
                failed_extra.append(spec.unit_name)
            results_by_unit[spec.unit_name] = {
                "unit": spec.unit_name,
                "kind": spec.kind,
                "is_core": spec.is_core,
                "category": spec.category,
                "status": "COMPILE_FAIL",
                "ok": False,
                "compile_ms": comp["compile_ms"],
                "exec_ms": None,
                "wall_ms": None,
                "arch": None,
                "ptr_bytes": None,
                "metrics": {},
                "summary": f"compile failed: {comp['error'] or 'unknown error'}",
                "error": comp["error"],
            }
            continue

        run_res = execute_harness(comp["exe_path"], work_dir=work_dir)
        metrics, summary = extract_module_metrics(spec, run_res)
        ok = bool(run_res["ok"])
        if ok:
            passed_count += 1
            if spec.is_core:
                core_passed += 1
            else:
                extra_passed += 1
        elif not spec.is_core:
            failed_extra.append(spec.unit_name)

        status = (
            "COMPILE_ONLY"
            if ok and metrics.get("compile_only")
            else ("PASS" if ok else "FAIL")
        )
        if not ok:
            summary = f"FAIL: {run_res['error'] or 'self-test failed'}"

        results_by_unit[spec.unit_name] = {
            "unit": spec.unit_name,
            "kind": spec.kind,
            "is_core": spec.is_core,
            "category": spec.category,
            "status": status,
            "ok": ok,
            "compile_ms": comp["compile_ms"],
            "exec_ms": metrics.get("exec_ms", run_res["wall_ms"]),
            "wall_ms": run_res["wall_ms"],
            "arch": run_res["kv"].get("arch"),
            "ptr_bytes": safe_int(run_res["kv"].get("ptr_bytes")),
            "metrics": metrics,
            "summary": summary,
            "error": run_res["error"] if not ok else None,
        }

    wall_seconds = round(time.perf_counter() - t_suite_0, 3)
    if strict or core_total == 0:
        suite_ok = passed_count == len(modules)
    else:
        suite_ok = core_passed == core_total
    return {
        "target": target,
        "available": True,
        "version": tc.version,
        "flags": tc.flags_summary,
        "error": None,
        "ok": suite_ok,
        "passed": passed_count,
        "total": len(modules),
        "core_passed": core_passed,
        "core_total": core_total,
        "extra_passed": extra_passed,
        "extra_total": extra_total,
        "failed_extra": failed_extra,
        "wall_seconds": wall_seconds,
        "modules": results_by_unit,
    }


# ---------------------------------------------------------------------------
# Comparative Core Benchmark Rows Builder
# ---------------------------------------------------------------------------


@dataclass
class CoreBenchRow:
    module: str
    benchmark: str
    metric_unit: str
    lower_is_better: bool
    win64_val: float | None = None
    win64_text: str = "-"
    win32_val: float | None = None
    win32_text: str = "-"
    notes: str = ""

    def win64_vs_win32_ratio(self) -> float | None:
        if self.win64_val is None or self.win32_val is None:
            return None
        if self.win64_val <= 0.0 or self.win32_val <= 0.0:
            return None
        if self.lower_is_better:
            return self.win32_val / self.win64_val
        return self.win64_val / self.win32_val


def build_core_benchmark_rows(report: dict[str, Any]) -> list[CoreBenchRow]:
    targets = report["targets"]
    w64_mods = targets.get("win64", {}).get("modules", {})
    w32_mods = targets.get("win32", {}).get("modules", {})

    def get_m(mods: dict[str, Any], unit: str, key: str) -> Any:
        entry = mods.get(unit)
        if not entry or not entry.get("ok"):
            return None
        return entry.get("metrics", {}).get(key)

    rows: list[CoreBenchRow] = []

    # 1. XPathfindMT (JPS 1T, JPS NT, A* 1T, A* NT)
    if "XPathfindMT" in w64_mods or "XPathfindMT" in w32_mods:
        grid = get_m(w64_mods, "XPathfindMT", "grid_size") or get_m(w32_mods, "XPathfindMT", "grid_size") or 512
        pcnt = get_m(w64_mods, "XPathfindMT", "path_count") or get_m(w32_mods, "XPathfindMT", "path_count") or 1000
        thr = get_m(w64_mods, "XPathfindMT", "worker_threads") or get_m(w32_mods, "XPathfindMT", "worker_threads") or 0
        t_lbl = f"{thr}T" if thr else "NT"

        def add_pf(label: str, key_ms: str, key_pps: str, key_sp: str | None = None) -> None:
            v64 = get_m(w64_mods, "XPathfindMT", key_ms)
            v32 = get_m(w32_mods, "XPathfindMT", key_ms)
            p64 = get_m(w64_mods, "XPathfindMT", key_pps)
            p32 = get_m(w32_mods, "XPathfindMT", key_pps)
            sp64 = get_m(w64_mods, "XPathfindMT", key_sp) if key_sp else None
            sp32 = get_m(w32_mods, "XPathfindMT", key_sp) if key_sp else None
            note_bits: list[str] = []
            if sp64 is not None:
                note_bits.append(f"w64 MT {sp64:.2f}x")
            if sp32 is not None:
                note_bits.append(f"w32 MT {sp32:.2f}x")
            if p64 is not None:
                note_bits.append(f"{p64:,.0f} p/s")
            elif p32 is not None:
                note_bits.append(f"{p32:,.0f} p/s")
            rows.append(
                CoreBenchRow(
                    module="XPathfindMT",
                    benchmark=f"{label} ({grid}x{grid}, {pcnt} paths)",
                    metric_unit="ms",
                    lower_is_better=True,
                    win64_val=v64,
                    win64_text=fmt_ms(v64),
                    win32_val=v32,
                    win32_text=fmt_ms(v32),
                    notes=", ".join(note_bits),
                )
            )

        add_pf("JPS 1-Thread", "jps_1t_ms", "jps_1t_pps")
        add_pf(f"JPS {t_lbl} Multi-Thread", "jps_nt_ms", "jps_nt_pps", "jps_speedup")
        add_pf("A* 1-Thread", "astar_1t_ms", "astar_1t_pps")
        add_pf(f"A* {t_lbl} Multi-Thread", "astar_nt_ms", "astar_nt_pps", "astar_speedup")

    # 2. XAssetCache (Insert, 1T read, 4T concurrent read)
    if "XAssetCache" in w64_mods or "XAssetCache" in w32_mods:
        v64_ins = get_m(w64_mods, "XAssetCache", "insert_mib_s")
        v32_ins = get_m(w32_mods, "XAssetCache", "insert_mib_s")
        rows.append(
            CoreBenchRow(
                module="XAssetCache",
                benchmark="Insert 2048 x 4 KiB (8 MiB)",
                metric_unit="MiB/s",
                lower_is_better=False,
                win64_val=v64_ins,
                win64_text=f"{v64_ins:,.1f} MiB/s" if v64_ins is not None else "-",
                win32_val=v32_ins,
                win32_text=f"{v32_ins:,.1f} MiB/s" if v32_ins is not None else "-",
                notes="higher is better",
            )
        )
        v64_1t = get_m(w64_mods, "XAssetCache", "read_1t_kops_s")
        v32_1t = get_m(w32_mods, "XAssetCache", "read_1t_kops_s")
        ns64 = get_m(w64_mods, "XAssetCache", "read_1t_ns_op")
        rows.append(
            CoreBenchRow(
                module="XAssetCache",
                benchmark="1T Zero-Copy OpenReadView (100k)",
                metric_unit="k ops/s",
                lower_is_better=False,
                win64_val=v64_1t,
                win64_text=f"{v64_1t:,.1f}k ops/s" if v64_1t is not None else "-",
                win32_val=v32_1t,
                win32_text=f"{v32_1t:,.1f}k ops/s" if v32_1t is not None else "-",
                notes=f"{ns64:.0f} ns/op (w64)" if ns64 is not None else "higher is better",
            )
        )
        v64_mt = get_m(w64_mods, "XAssetCache", "read_mt_kops_s")
        v32_mt = get_m(w32_mods, "XAssetCache", "read_mt_kops_s")
        sc64 = get_m(w64_mods, "XAssetCache", "mt_scaling")
        sc32 = get_m(w32_mods, "XAssetCache", "mt_scaling")
        sc_notes = []
        if sc64 is not None:
            sc_notes.append(f"w64 4T/1T {sc64:.2f}x")
        if sc32 is not None:
            sc_notes.append(f"w32 4T/1T {sc32:.2f}x")
        rows.append(
            CoreBenchRow(
                module="XAssetCache",
                benchmark="4T Concurrent OpenReadView (100k)",
                metric_unit="k ops/s",
                lower_is_better=False,
                win64_val=v64_mt,
                win64_text=f"{v64_mt:,.1f}k ops/s" if v64_mt is not None else "-",
                win32_val=v32_mt,
                win32_text=f"{v32_mt:,.1f}k ops/s" if v32_mt is not None else "-",
                notes=", ".join(sc_notes) or "higher is better",
            )
        )

    # 3. XScriptHandleTable (100k Reverse / Forward / Register ns/op)
    if "XScriptHandleTable" in w64_mods or "XScriptHandleTable" in w32_mods:
        for label, key in (
            ("100k Handle->Ptr Lookup", "reverse_lookup_ns"),
            ("100k Ptr->Handle Lookup", "forward_large_ns"),
            ("100k Handle Register", "register_ns"),
        ):
            v64 = get_m(w64_mods, "XScriptHandleTable", key)
            v32 = get_m(w32_mods, "XScriptHandleTable", key)
            rows.append(
                CoreBenchRow(
                    module="XScriptHandleTable",
                    benchmark=label,
                    metric_unit="ns/op",
                    lower_is_better=True,
                    win64_val=v64,
                    win64_text=f"{v64:.1f} ns/op" if v64 is not None else "-",
                    win32_val=v32,
                    win32_text=f"{v32:.1f} ns/op" if v32 is not None else "-",
                    notes="O(1) SRWLock table",
                )
            )

    # 4. XPerfProfiler (QPC Begin/EndZone overhead)
    if "XPerfProfiler" in w64_mods or "XPerfProfiler" in w32_mods:
        v64 = get_m(w64_mods, "XPerfProfiler", "qpc_ns_per_pair")
        v32 = get_m(w32_mods, "XPerfProfiler", "qpc_ns_per_pair")
        hz = get_m(w64_mods, "XPerfProfiler", "qpc_hz") or get_m(w32_mods, "XPerfProfiler", "qpc_hz")
        rows.append(
            CoreBenchRow(
                module="XPerfProfiler",
                benchmark="QPC BeginZone/EndZone (25k pairs)",
                metric_unit="ns/pair",
                lower_is_better=True,
                win64_val=v64,
                win64_text=f"{v64:.1f} ns/pair" if v64 is not None else "-",
                win32_val=v32,
                win32_text=f"{v32:.1f} ns/pair" if v32 is not None else "-",
                notes=f"QPC={hz / 1_000_000.0:.2f} MHz" if hz else "live hardware QPC",
            )
        )

    # 5. XScriptWin64FFI (Raw trampoline & Typed FFI dispatch)
    if "XScriptWin64FFI" in w64_mods or "XScriptWin64FFI" in w32_mods:
        iters = get_m(w64_mods, "XScriptWin64FFI", "iters") or get_m(w32_mods, "XScriptWin64FFI", "iters") or 50000
        for label, key in (
            (f"Raw ABI Trampoline ({iters // 1000}k calls)", "raw_ns_per_call"),
            (f"Typed FFI Marshal ({iters // 1000}k calls)", "typed_ns_per_call"),
        ):
            v64 = get_m(w64_mods, "XScriptWin64FFI", key)
            v32 = get_m(w32_mods, "XScriptWin64FFI", key)
            rows.append(
                CoreBenchRow(
                    module="XScriptWin64FFI",
                    benchmark=label,
                    metric_unit="ns/call",
                    lower_is_better=True,
                    win64_val=v64,
                    win64_text=f"{v64:.1f} ns/call" if v64 is not None else "-",
                    win32_val=v32,
                    win32_text=f"{v32:.1f} ns/call" if v32 is not None else "-",
                    notes="x64 ABI vs Win32 stdcall",
                )
            )

    # 6. XDisplayModern (Viewport metrics math throughput)
    if "XDisplayModern" in w64_mods or "XDisplayModern" in w32_mods:
        iters = get_m(w64_mods, "XDisplayModern", "iters") or get_m(w32_mods, "XDisplayModern", "iters") or 50000
        v64 = get_m(w64_mods, "XDisplayModern", "ns_per_op")
        v32 = get_m(w32_mods, "XDisplayModern", "ns_per_op")
        rows.append(
            CoreBenchRow(
                module="XDisplayModern",
                benchmark=f"Hor+ ViewportMetrics ({iters // 1000}k ops)",
                metric_unit="ns/op",
                lower_is_better=True,
                win64_val=v64,
                win64_text=f"{v64:.1f} ns/op" if v64 is not None else "-",
                win32_val=v32,
                win32_text=f"{v32:.1f} ns/op" if v32 is not None else "-",
                notes="ultrawide FOV & DPI scaling",
            )
        )

    # 7. Newly added extension benchmarks (shown automatically when present & passing)
    if "XFastBoot" in w64_mods or "XFastBoot" in w32_mods:
        v64 = get_m(w64_mods, "XFastBoot", "par_mbps")
        v32 = get_m(w32_mods, "XFastBoot", "par_mbps")
        if v64 is not None or v32 is not None:
            sp64 = get_m(w64_mods, "XFastBoot", "speedup")
            load64 = get_m(w64_mods, "XFastBoot", "cache_load_ms")
            note = f"MT {sp64:.2f}x, 50k load {fmt_ms(load64)}" if sp64 is not None else "parallel PAK preload"
            rows.append(
                CoreBenchRow(
                    module="XFastBoot",
                    benchmark="Parallel PAK Asset Preload (500 files)",
                    metric_unit="MB/s",
                    lower_is_better=False,
                    win64_val=v64,
                    win64_text=f"{v64:,.1f} MB/s" if v64 is not None else "-",
                    win32_val=v32,
                    win32_text=f"{v32:,.1f} MB/s" if v32 is not None else "-",
                    notes=note,
                )
            )

    if "XBatchRenderer" in w64_mods or "XBatchRenderer" in w32_mods:
        v64 = get_m(w64_mods, "XBatchRenderer", "avg_frame_ms")
        v32 = get_m(w32_mods, "XBatchRenderer", "avg_frame_ms")
        if v64 is not None or v32 is not None:
            ucnt = get_m(w64_mods, "XBatchRenderer", "unit_count") or get_m(w32_mods, "XBatchRenderer", "unit_count") or 20000
            red = get_m(w64_mods, "XBatchRenderer", "draw_reduction") or get_m(w32_mods, "XBatchRenderer", "draw_reduction")
            rows.append(
                CoreBenchRow(
                    module="XBatchRenderer",
                    benchmark=f"Instanced Batching ({ucnt // 1000}k units/frame)",
                    metric_unit="ms",
                    lower_is_better=True,
                    win64_val=v64,
                    win64_text=fmt_ms(v64),
                    win32_val=v32,
                    win32_text=fmt_ms(v32),
                    notes=f"{red:.0f}x draw-call reduction" if red else "cull + sort + upload",
                )
            )

    if "XFastFowTerrain" in w64_mods or "XFastFowTerrain" in w32_mods:
        v64 = get_m(w64_mods, "XFastFowTerrain", "avg_frame_ms")
        v32 = get_m(w32_mods, "XFastFowTerrain", "avg_frame_ms")
        if v64 is not None or v32 is not None:
            msz = get_m(w64_mods, "XFastFowTerrain", "map_size") or get_m(w32_mods, "XFastFowTerrain", "map_size") or 512
            dirty = get_m(w64_mods, "XFastFowTerrain", "avg_dirty_pct") or get_m(w32_mods, "XFastFowTerrain", "avg_dirty_pct")
            rows.append(
                CoreBenchRow(
                    module="XFastFowTerrain",
                    benchmark=f"Dirty-Tile FOW + Terrain ({msz}x{msz})",
                    metric_unit="ms",
                    lower_is_better=True,
                    win64_val=v64,
                    win64_text=fmt_ms(v64),
                    win32_val=v32,
                    win32_text=fmt_ms(v32),
                    notes=f"{dirty:.1f}% dirty tiles/frame" if dirty is not None else "chunked upload",
                )
            )

    if "XSpatialGridFast" in w64_mods or "XSpatialGridFast" in w32_mods:
        v64 = get_m(w64_mods, "XSpatialGridFast", "nearest_avg_us")
        v32 = get_m(w32_mods, "XSpatialGridFast", "nearest_avg_us")
        if v64 is not None or v32 is not None:
            ucnt = get_m(w64_mods, "XSpatialGridFast", "unit_count") or get_m(w32_mods, "XSpatialGridFast", "unit_count") or 20000
            sp = get_m(w64_mods, "XSpatialGridFast", "speedup_vs_bf") or get_m(w32_mods, "XSpatialGridFast", "speedup_vs_bf")
            rows.append(
                CoreBenchRow(
                    module="XSpatialGridFast",
                    benchmark=f"Nearest-Enemy Query ({ucnt // 1000}k units)",
                    metric_unit="us",
                    lower_is_better=True,
                    win64_val=v64,
                    win64_text=f"{v64:.2f} us" if v64 is not None else "-",
                    win32_val=v32,
                    win32_text=f"{v32:.2f} us" if v32 is not None else "-",
                    notes=f"{sp:.0f}x vs brute-force" if sp else "uniform grid hash",
                )
            )

    if "XScriptBytecodeVM" in w64_mods or "XScriptBytecodeVM" in w32_mods:
        v64 = get_m(w64_mods, "XScriptBytecodeVM", "loop_mops_s")
        v32 = get_m(w32_mods, "XScriptBytecodeVM", "loop_mops_s")
        if v64 is not None or v32 is not None:
            fib64 = get_m(w64_mods, "XScriptBytecodeVM", "fib_mops_s")
            rows.append(
                CoreBenchRow(
                    module="XScriptBytecodeVM",
                    benchmark="Bytecode VM Tight Loop Throughput",
                    metric_unit="MOps/s",
                    lower_is_better=False,
                    win64_val=v64,
                    win64_text=f"{v64:.1f} MOps/s" if v64 is not None else "-",
                    win32_val=v32,
                    win32_text=f"{v32:.1f} MOps/s" if v32 is not None else "-",
                    notes=f"fib {fib64:.1f} MOps/s (w64)" if fib64 is not None else "higher is better",
                )
            )

    return rows


# ---------------------------------------------------------------------------
# ASCII & Markdown Report Renderers
# ---------------------------------------------------------------------------


def print_ascii_report(report: dict[str, Any], col: Colorizer) -> None:
    sys_info = report["system"]
    selected = report["selected_targets"]
    both = ("win64" in selected) and ("win32" in selected)
    mode_tag = "QUICK" if report["quick"] else "FULL"

    print(col.bold("=" * 78))
    print(col.bold(f"  COSSACKS 3 (ACT 2) ENGINE BENCHMARK SUITE  [{mode_tag} MODE]"))
    print(col.bold("=" * 78))

    ram_str = (
        f"{sys_info['total_ram_gib']:.1f} GiB total "
        f"({sys_info['avail_ram_gib']:.1f} GiB free, {sys_info['memory_load_pct']}% used)"
        if sys_info.get("total_ram_gib") is not None
        else "unknown"
    )
    print(f"  CPU      : {sys_info['cpu_model']} ({sys_info['logical_cpus']} logical threads)")
    print(f"  RAM      : {ram_str}")
    print(f"  OS       : {sys_info['os']} ({sys_info['machine']}) | Python {sys_info['python_version']}")
    for t in selected:
        tdata = report["targets"][t]
        tag = "Win64" if t == "win64" else "Win32"
        if tdata["available"]:
            print(f"  {tag:<8} : {tdata['version']}  [{tdata['flags']}]")
        else:
            print(col.red(f"  {tag:<8} : UNAVAILABLE ({tdata['error']})"))
    print()

    # Section 1: Core Performance Benchmarks
    core_rows = build_core_benchmark_rows(report)
    if core_rows:
        print(col.bold("1. Core Engine Performance Benchmarks"))
        if both:
            headers = ["Module", "Benchmark", "Win64 (-O3)", "Win32 (-$O+)", "Win64/Win32", "Notes"]
            tbl_rows: list[list[str]] = []
            for r in core_rows:
                ratio = r.win64_vs_win32_ratio()
                if ratio is None:
                    sp_str = "-"
                elif ratio >= 1.05:
                    sp_str = col.green(f"{ratio:.2f}x")
                elif ratio <= 0.95:
                    sp_str = col.yellow(f"{ratio:.2f}x")
                else:
                    sp_str = f"{ratio:.2f}x"
                tbl_rows.append([r.module, r.benchmark, r.win64_text, r.win32_text, sp_str, r.notes])
            print(format_ascii_table(headers, tbl_rows, align_right={2, 3, 4}))
        else:
            t = selected[0]
            col_hdr = "Win64 (-O3)" if t == "win64" else "Win32 (-$O+)"
            headers = ["Module", "Benchmark", col_hdr, "Notes"]
            tbl_rows = []
            for r in core_rows:
                val_txt = r.win64_text if t == "win64" else r.win32_text
                tbl_rows.append([r.module, r.benchmark, val_txt, r.notes])
            print(format_ascii_table(headers, tbl_rows, align_right={2}))
        print()

    # Section 2: All Discovered Engine Extension Modules Matrix
    print(col.bold(f"2. Engine Extension Modules Matrix ({len(report['discovered_modules'])} units discovered)"))

    def badge(status: str) -> str:
        if status == "PASS":
            return col.green("PASS")
        if status == "COMPILE_ONLY":
            return col.cyan("COMP")
        if status == "COMPILE_FAIL":
            return col.red("CERR")
        return col.red("FAIL")

    mod_rows: list[list[str]] = []
    if both:
        headers = ["Module", "Win64 (-O3)", "Win32 (-$O+)", "Speedup", "Key Metric / Summary"]
        w64_mods = report["targets"]["win64"].get("modules", {})
        w32_mods = report["targets"]["win32"].get("modules", {})
        for unit in report["discovered_modules"]:
            e64 = w64_mods.get(unit)
            e32 = w32_mods.get(unit)
            s64 = f"{badge(e64['status'])} {fmt_ms(e64['exec_ms'])}" if e64 else col.dim("N/A")
            s32 = f"{badge(e32['status'])} {fmt_ms(e32['exec_ms'])}" if e32 else col.dim("N/A")
            sp = "-"
            if (
                e64 and e32 and e64.get("ok") and e32.get("ok")
                and e64.get("exec_ms") and e32.get("exec_ms")
                and e64["exec_ms"] > 0.0
            ):
                ratio = e32["exec_ms"] / e64["exec_ms"]
                sp = col.green(f"{ratio:.2f}x") if ratio >= 1.05 else (
                    col.yellow(f"{ratio:.2f}x") if ratio <= 0.95 else f"{ratio:.2f}x"
                )
            summary = (e64["summary"] if e64 else "") or (e32["summary"] if e32 else "")
            if len(summary) > 64:
                summary = summary[:61] + "..."
            mod_rows.append([unit, s64, s32, sp, summary])
        print(format_ascii_table(headers, mod_rows, align_right={3}))
    else:
        t = selected[0]
        mods = report["targets"][t].get("modules", {})
        headers = ["Module", "Status", "Compile", "Run Time", "Key Metric / Summary"]
        for unit in report["discovered_modules"]:
            e = mods.get(unit)
            if not e:
                mod_rows.append([unit, col.dim("N/A"), "-", "-", "not executed"])
                continue
            summary = e["summary"]
            if len(summary) > 68:
                summary = summary[:65] + "..."
            mod_rows.append([
                unit,
                badge(e["status"]),
                fmt_ms(e["compile_ms"]),
                fmt_ms(e["exec_ms"]),
                summary,
            ])
        print(format_ascii_table(headers, mod_rows, align_right={2, 3}))
    print()

    # Section 3: Summary Table
    sum_rows: list[list[str]] = []
    for t in selected:
        td = report["targets"][t]
        lbl = "Win64 (FPC -O3)" if t == "win64" else "Win32 (Delphi -$O+)"
        st = col.green("PASS") if td["ok"] else col.red("FAIL")
        det = td["version"] if td["available"] else (td["error"] or "unavailable")
        if td["available"] and td.get("failed_extra"):
            det = f"core {td['core_passed']}/{td['core_total']} OK; extra fail: {', '.join(td['failed_extra'])}"
        elif td["available"] and td.get("extra_total", 0) > 0:
            det = f"core {td['core_passed']}/{td['core_total']}, extra {td['extra_passed']}/{td['extra_total']} OK"
        sum_rows.append([
            lbl,
            st,
            f"{td['passed']}/{td['total']}",
            f"{td['wall_seconds']:.2f}s",
            det,
        ])
    overall = col.green("ALL PASS") if report["ok"] else col.red("FAILED")
    cleanup_note = (
        "temp cleaned (.local/bench_tmp removed)"
        if report["temp_cleaned"]
        else "temp cleanup incomplete"
    )
    sum_rows.append([
        col.bold("TOTAL"),
        col.bold(overall),
        f"{len(report['discovered_modules'])} units",
        col.bold(f"{report['total_seconds']:.2f}s"),
        cleanup_note,
    ])
    print(col.bold("Summary:"))
    print(format_ascii_table(["Target", "Status", "Passed", "Wall Time", "Details"], sum_rows, align_right={2, 3}))


def render_markdown_report(report: dict[str, Any]) -> str:
    sys_info = report["system"]
    selected = report["selected_targets"]
    both = ("win64" in selected) and ("win32" in selected)
    mode_tag = "Quick" if report["quick"] else "Full"

    ram_str = (
        f"{sys_info['total_ram_gib']:.1f} GiB total ({sys_info['avail_ram_gib']:.1f} GiB free)"
        if sys_info.get("total_ram_gib") is not None
        else "unknown"
    )

    lines: list[str] = [
        f"# Cossacks 3 (Act 2) Engine Benchmark Report ({mode_tag} Mode)",
        "",
        f"- **Generated (UTC):** `{sys_info['timestamp_utc']}`",
        f"- **CPU:** {sys_info['cpu_model']} ({sys_info['logical_cpus']} logical threads)",
        f"- **RAM:** {ram_str}",
        f"- **OS:** {sys_info['os']} (`{sys_info['machine']}`)",
        f"- **Python:** {sys_info['python_version']}",
    ]
    for t in selected:
        td = report["targets"][t]
        lbl = "Win64 Toolchain" if t == "win64" else "Win32 Toolchain"
        if td["available"]:
            lines.append(f"- **{lbl}:** {td['version']} (`{td['flags']}`)")
        else:
            lines.append(f"- **{lbl}:** Unavailable ({td['error']})")
    lines.append("")

    core_rows = build_core_benchmark_rows(report)
    if core_rows:
        lines.append("## Core Performance Benchmarks")
        lines.append("")
        if both:
            headers = ["Module", "Benchmark", "Win64 (`-O3`)", "Win32 (`-$O+`)", "Win64 vs Win32", "Notes"]
            rows = []
            for r in core_rows:
                ratio = r.win64_vs_win32_ratio()
                rows.append([
                    f"`{r.module}`",
                    r.benchmark,
                    r.win64_text,
                    r.win32_text,
                    fmt_speedup(ratio),
                    r.notes,
                ])
            lines.append(format_md_table(headers, rows, align_right={2, 3, 4}))
        else:
            t = selected[0]
            col_hdr = "Win64 (`-O3`)" if t == "win64" else "Win32 (`-$O+`)"
            headers = ["Module", "Benchmark", col_hdr, "Notes"]
            rows = [
                [f"`{r.module}`", r.benchmark, r.win64_text if t == "win64" else r.win32_text, r.notes]
                for r in core_rows
            ]
            lines.append(format_md_table(headers, rows, align_right={2}))
        lines.append("")

    lines.append(f"## All Engine Extension Modules ({len(report['discovered_modules'])} units)")
    lines.append("")
    if both:
        headers = ["Module", "Win64 (`-O3`)", "Win32 (`-$O+`)", "Speedup", "Key Metric / Summary"]
        w64_mods = report["targets"]["win64"].get("modules", {})
        w32_mods = report["targets"]["win32"].get("modules", {})
        rows = []
        for unit in report["discovered_modules"]:
            e64 = w64_mods.get(unit)
            e32 = w32_mods.get(unit)
            s64 = f"{e64['status']} ({fmt_ms(e64['exec_ms'])})" if e64 else "N/A"
            s32 = f"{e32['status']} ({fmt_ms(e32['exec_ms'])})" if e32 else "N/A"
            ratio = None
            if (
                e64 and e32 and e64.get("ok") and e32.get("ok")
                and e64.get("exec_ms") and e32.get("exec_ms")
                and e64["exec_ms"] > 0.0
            ):
                ratio = e32["exec_ms"] / e64["exec_ms"]
            summary = (e64["summary"] if e64 else "") or (e32["summary"] if e32 else "")
            rows.append([f"`{unit}`", s64, s32, fmt_speedup(ratio), summary])
        lines.append(format_md_table(headers, rows, align_right={3}))
    else:
        t = selected[0]
        mods = report["targets"][t].get("modules", {})
        headers = ["Module", "Status", "Compile", "Run Time", "Key Metric / Summary"]
        rows = []
        for unit in report["discovered_modules"]:
            e = mods.get(unit)
            if not e:
                rows.append([f"`{unit}`", "N/A", "-", "-", "not executed"])
            else:
                rows.append([
                    f"`{unit}`",
                    e["status"],
                    fmt_ms(e["compile_ms"]),
                    fmt_ms(e["exec_ms"]),
                    e["summary"],
                ])
        lines.append(format_md_table(headers, rows, align_right={2, 3}))

    lines.append("")
    lines.append(
        f"**Overall:** `{'PASS' if report['ok'] else 'FAIL'}` | "
        f"**Total Wall Time:** `{report['total_seconds']:.2f}s`"
    )
    lines.append("")
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# Safe Temp Cleanup & CLI Entrypoint
# ---------------------------------------------------------------------------


def cleanup_bench_tmp() -> bool:
    """Remove .local/bench_tmp/ cleanly with brief retry on Windows handle release."""
    if not BENCH_TMP_DIR.exists():
        return True
    for attempt in range(5):
        shutil.rmtree(BENCH_TMP_DIR, ignore_errors=True)
        if not BENCH_TMP_DIR.exists():
            return True
        time.sleep(0.1 * (attempt + 1))
    return not BENCH_TMP_DIR.exists()


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Automated 64-bit (FPC 3.2.2 -O3) vs 32-bit (Delphi 7.1 -$O+) "
            "Engine Benchmark Suite for src/engine_ext/."
        )
    )
    parser.add_argument(
        "--win64",
        action="store_true",
        help="Run FPC 3.2.2 Win64 (-O3) benchmarks (default if no target flag given).",
    )
    parser.add_argument(
        "--win32",
        action="store_true",
        help="Run Delphi 7.1 Win32 (-$O+) benchmarks.",
    )
    parser.add_argument(
        "--both",
        action="store_true",
        help="Run both Win64 (-O3) and Win32 (-$O+) benchmarks and compare speedups.",
    )
    parser.add_argument(
        "--quick",
        action="store_true",
        help="Run fast benchmark parameters (256x256 / 250 paths, 50k micro-bench iters).",
    )
    parser.add_argument(
        "--markdown",
        type=Path,
        default=None,
        metavar="PATH",
        help="Write the full Markdown benchmark report to PATH.",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Emit structured JSON benchmark report to stdout.",
    )
    parser.add_argument(
        "--filter",
        type=str,
        default=None,
        metavar="SUBSTR",
        help="Optional case-insensitive unit name substring filter.",
    )
    parser.add_argument(
        "--strict",
        action="store_true",
        help="Require every auto-discovered experimental/extra unit (not just core baseline) to pass.",
    )
    parser.add_argument(
        "--no-color",
        action="store_true",
        help="Disable ANSI colors in terminal output.",
    )
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(argv)

    selected: list[str] = []
    if args.both or (args.win64 and args.win32):
        selected = ["win64", "win32"]
    elif args.win32:
        selected = ["win32"]
    else:
        selected = ["win64"]

    sys_specs = collect_system_specs()
    modules = discover_modules(filter_substr=args.filter)

    t_all_0 = time.perf_counter()
    targets_report: dict[str, Any] = {}
    temp_cleaned = True

    try:
        # Start from a clean temp workspace
        cleanup_bench_tmp()
        BENCH_TMP_DIR.mkdir(parents=True, exist_ok=True)

        if "win64" in selected:
            tc64 = discover_fpc_win64()
            targets_report["win64"] = run_target_suite(
                "win64", tc64, modules, quick=args.quick, strict=args.strict
            )
        if "win32" in selected:
            tc32 = discover_dcc32_win32()
            targets_report["win32"] = run_target_suite(
                "win32", tc32, modules, quick=args.quick, strict=args.strict
            )
    finally:
        temp_cleaned = cleanup_bench_tmp()

    total_seconds = round(time.perf_counter() - t_all_0, 3)
    overall_ok = bool(modules) and all(targets_report[t]["ok"] for t in selected)
    exit_code = 0 if overall_ok else 1

    report: dict[str, Any] = {
        "ok": overall_ok,
        "exit_code": exit_code,
        "quick": bool(args.quick),
        "selected_targets": selected,
        "total_seconds": total_seconds,
        "temp_cleaned": temp_cleaned,
        "discovered_modules": [m.unit_name for m in modules],
        "system": sys_specs,
        "targets": targets_report,
    }

    if args.markdown is not None:
        md_text = render_markdown_report(report)
        args.markdown.parent.mkdir(parents=True, exist_ok=True)
        args.markdown.write_text(md_text, encoding="utf-8")

    if args.json:
        print(json.dumps(report, indent=2))
    else:
        col = Colorizer(detect_color_support(args.no_color, args.json))
        print_ascii_report(report, col)

    return exit_code


if __name__ == "__main__":
    raise SystemExit(main())
