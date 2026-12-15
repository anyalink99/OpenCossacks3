#!/usr/bin/env python3
"""Automated Act 2 Engine Test Suite for Cossacks 3 (Win32 Delphi 7.1 + Win64 FPC 3.2.2).

Zero-external-dependency Python test runner covering:
  1. --static : Win64 static hygiene (unprotected bare `asm` under CPUX86_64) + .RES integrity
  2. --win32  : Standalone Win32 build & 11/11 PE verification via tools/build_standalone.py
  3. --win64  : Win64 core milestones, all src/compat/*.pas, and src/engine.dpr probe via tools/build_win64.py
  4. --ext    : Dual-compiler (ppcx64 Win64 + DCC32 Win32) verification for all src/engine_ext/*.pas units

Usage:
    python tools/test_engine_suite.py --all
    python tools/test_engine_suite.py --static --win32
    python tools/test_engine_suite.py --win64 --json
    python tools/test_engine_suite.py --ext
"""

from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import time
from pathlib import Path
from typing import Any


ROOT = Path(__file__).resolve().parents[1]
LOCAL_DIR = ROOT / ".local"

BUILD_STANDALONE_PY = ROOT / "tools" / "build_standalone.py"
BUILD_WIN64_PY = ROOT / "tools" / "build_win64.py"
DEFAULT_DCC32 = ROOT / "decomp" / "recovered" / "tools" / "Delphi71" / "bin" / "DCC32.EXE"
DEFAULT_DELPHI_LIB = ROOT / "decomp" / "recovered" / "tools" / "Delphi71" / "lib"

TEMP_DIR_WIN64 = LOCAL_DIR / "test_suite_win64"
TEMP_DIR_WIN64_ENGINE = LOCAL_DIR / "test_suite_win64_engine"
TEMP_DIR_EXT = LOCAL_DIR / "test_suite_ext"

REQUIRED_RES_FILES = (
    ROOT / "src" / "engine.res",
    ROOT / "src" / "resources" / "SPIN.RES",
)

STATIC_SCAN_ROOTS = (
    ROOT / "src" / "framework",
    ROOT / "src" / "game",
    ROOT / "src" / "vendor",
)
STATIC_EXCLUDE_DIRS = frozenset({"fastmm4", "fastcode"})

WIN64_MILESTONE_TARGETS: tuple[tuple[str, Path], ...] = (
    ("OSWGeometry.pas", ROOT / "src" / "framework" / "OSWGeometry.pas"),
    ("XHardwareUtils.pas", ROOT / "src" / "game" / "XHardwareUtils.pas"),
    ("OSWRegExpr.pas", ROOT / "src" / "vendor" / "tregexpr" / "OSWRegExpr.pas"),
    ("Direct3D9.pas", ROOT / "src" / "vendor" / "clootie-directx9" / "Direct3D9.pas"),
    ("SynEdit.pas", ROOT / "src" / "vendor" / "synedit" / "SynEdit.pas"),
    ("TntControls.pas", ROOT / "src" / "vendor" / "tntunicode" / "TntControls.pas"),
)

WIN64_ENGINE_TARGET = ROOT / "src" / "engine.dpr"
ENGINE_EXT_DIR = ROOT / "src" / "engine_ext"

# Standard Win32 32-byte empty resource header signature
WIN32_RES_NULL_HEADER = (
    b"\x00\x00\x00\x00"  # DataSize = 0
    b"\x20\x00\x00\x00"  # HeaderSize = 32
    b"\xff\xff\x00\x00"  # Type = ordinal 0
    b"\xff\xff\x00\x00"  # Name = ordinal 0
    b"\x00\x00\x00\x00"  # DataVersion = 0
    b"\x00\x00"          # MemoryFlags = 0
    b"\x00\x00"          # LanguageId = 0
    b"\x00\x00\x00\x00"  # Version = 0
    b"\x00\x00\x00\x00"  # Characteristics = 0
)

# Predefined FPC x86_64-win64 Delphi-mode symbols for static conditional evaluation
FPC_WIN64_PREDEFINES = frozenset({
    "FPC",
    "CPUX86_64",
    "CPUX64",
    "CPU64",
    "WIN64",
    "MSWINDOWS",
    "WINDOWS",
    "LCL",
    "LCLWIN32",
    "FPC_DELPHI",
    "ENDIAN_LITTLE",
    "FPC_LITTLE_ENDIAN",
    "VER3",
    "VER3_2",
    "VER3_2_2",
})


# ---------------------------------------------------------------------------
# Color & Formatting Helpers
# ---------------------------------------------------------------------------


class Colorizer:
    """Minimal ANSI color helper that cleanly degrades when non-TTY or disabled."""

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

    def badge(self, status: str) -> str:
        s = status.upper()
        if s == "PASS":
            return self.green(f"[{s:^4}]")
        if s == "FAIL":
            return self.red(f"[{s:^4}]")
        if s in ("WIP", "WARN"):
            return self.yellow(f"[{s:^4}]")
        return self.cyan(f"[{s:^4}]")


def detect_color_support(no_color: bool, json_mode: bool) -> bool:
    if no_color or json_mode or os.environ.get("NO_COLOR"):
        return False
    if not sys.stdout.isatty():
        return False
    if os.name == "nt":
        # Enable VT100 processing on modern Windows terminals if available
        try:
            import ctypes
            kernel32 = ctypes.windll.kernel32
            handle = kernel32.GetStdHandle(-11)  # STD_OUTPUT_HANDLE
            mode = ctypes.c_uint32()
            if kernel32.GetConsoleMode(handle, ctypes.byref(mode)):
                kernel32.SetConsoleMode(handle, mode.value | 0x0004)
                return True
        except Exception:
            return False
    return True


def relpath_str(path: Path) -> str:
    try:
        return path.resolve().relative_to(ROOT).as_posix()
    except Exception:
        return str(path).replace("\\", "/")


def format_table(headers: list[str], rows: list[list[str]], align_right: set[int] | None = None) -> str:
    align_right = align_right or set()
    ansi_re = re.compile(r"\033\[[0-9;]*m")

    def vis_len(s: str) -> int:
        return len(ansi_re.sub("", s))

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
    header_line = "| " + " | ".join(
        pad(h, widths[i], i in align_right) for i, h in enumerate(headers)
    ) + " |"
    lines.append(header_line)
    lines.append(sep)
    for row in rows:
        row_line = "| " + " | ".join(
            pad(row[i] if i < len(row) else "", widths[i], i in align_right)
            for i in range(len(headers))
        ) + " |"
        lines.append(row_line)
    lines.append(sep)
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# 1. Static Win64 Hygiene Check (--static)
# ---------------------------------------------------------------------------


_EXPR_TOKEN_RE = re.compile(
    r"\s*(?:"
    r"(?P<op><=|>=|<>|=|<|>|\(|\))"
    r"|(?P<hex>\$[0-9A-Fa-f]+)"
    r"|(?P<num>\d+(?:\.\d+)?)"
    r"|(?P<ident>[A-Za-z_][A-Za-z0-9_]*)"
    r"|(?P<other>.)"
    r")"
)


class _IfExprParser:
    """Small recursive-descent evaluator for Pascal {$IF ...} / {$ELSEIF ...} expressions."""

    def __init__(self, expr: str, defines: set[str]) -> None:
        self.defines = defines
        self.tokens: list[tuple[str, str]] = []
        for m in _EXPR_TOKEN_RE.finditer(expr):
            kind = m.lastgroup
            if kind and kind != "other":
                self.tokens.append((kind, m.group(kind)))
        self.pos = 0

    def peek(self) -> tuple[str, str] | None:
        return self.tokens[self.pos] if self.pos < len(self.tokens) else None

    def consume(self) -> tuple[str, str]:
        tok = self.tokens[self.pos]
        self.pos += 1
        return tok

    def evaluate(self) -> bool:
        try:
            val = self._parse_or()
            return bool(val)
        except Exception:
            # Conservative fallback: treat unknown complex {$IF} as active so regressions are not missed
            return True

    def _parse_or(self) -> Any:
        left = self._parse_and()
        while (tok := self.peek()) and tok[0] == "ident" and tok[1].upper() in ("OR", "XOR"):
            op = self.consume()[1].upper()
            right = self._parse_and()
            if op == "OR":
                left = bool(left) or bool(right)
            else:
                left = bool(left) ^ bool(right)
        return left

    def _parse_and(self) -> Any:
        left = self._parse_not()
        while (tok := self.peek()) and tok[0] == "ident" and tok[1].upper() == "AND":
            self.consume()
            right = self._parse_not()
            left = bool(left) and bool(right)
        return left

    def _parse_not(self) -> Any:
        tok = self.peek()
        if tok and tok[0] == "ident" and tok[1].upper() == "NOT":
            self.consume()
            return not bool(self._parse_not())
        return self._parse_cmp()

    def _parse_cmp(self) -> Any:
        left = self._parse_primary()
        tok = self.peek()
        if tok and tok[0] == "op" and tok[1] in ("=", "<>", "<", ">", "<=", ">="):
            op = self.consume()[1]
            right = self._parse_primary()
            if op == "=":
                return left == right
            if op == "<>":
                return left != right
            if op == "<":
                return left < right
            if op == ">":
                return left > right
            if op == "<=":
                return left <= right
            if op == ">=":
                return left >= right
        return left

    def _parse_primary(self) -> Any:
        tok = self.peek()
        if tok is None:
            return False
        kind, val = tok
        if kind == "op" and val == "(":
            self.consume()
            res = self._parse_or()
            if self.peek() == ("op", ")"):
                self.consume()
            return res
        if kind == "hex":
            self.consume()
            return int(val[1:], 16)
        if kind == "num":
            self.consume()
            return float(val) if "." in val else int(val)
        if kind == "ident":
            self.consume()
            up = val.upper()
            if up == "TRUE":
                return True
            if up == "FALSE":
                return False
            if up in ("DEFINED", "DECLARED"):
                if self.peek() == ("op", "("):
                    self.consume()
                    sym = self.consume()[1].upper() if self.peek() else ""
                    if self.peek() == ("op", ")"):
                        self.consume()
                    return (sym in self.defines) if up == "DEFINED" else True
                return False
            if up == "SIZEOF":
                if self.peek() == ("op", "("):
                    self.consume()
                    tname = self.consume()[1].upper() if self.peek() else ""
                    if self.peek() == ("op", ")"):
                        self.consume()
                    sizes = {
                        "POINTER": 8,
                        "NATIVEINT": 8,
                        "NATIVEUINT": 8,
                        "PTRINT": 8,
                        "PTRUINT": 8,
                        "INT64": 8,
                        "UINT64": 8,
                        "INTEGER": 4,
                        "LONGINT": 4,
                        "CARDINAL": 4,
                        "DWORD": 4,
                        "WORD": 2,
                        "BYTE": 1,
                        "CHAR": 1,
                        "WIDECHAR": 2,
                    }
                    return sizes.get(tname, 8)
                return 8
            if up == "COMPILERVERSION":
                return 15.0  # FPC Delphi 7 compat level
            if up == "FPC_FULLVERSION":
                return 30202
            if up == "RTLVERSION":
                return 15.0
            return up in self.defines
        self.consume()
        return False


def _build_include_index(src_root: Path) -> dict[str, Path]:
    index: dict[str, Path] = {}
    for p in src_root.rglob("*.inc"):
        key = p.name.lower()
        if key not in index:
            index[key] = p
    return index


def _scan_pascal_source_for_active_asm(
    path: Path,
    defines: set[str],
    include_index: dict[str, Path],
    include_stack: set[Path],
    findings: list[dict[str, Any]],
) -> None:
    """Tokenize Pascal source with active Win64 conditional tracking and detect bare `asm`."""
    resolved = path.resolve()
    if resolved in include_stack:
        return
    include_stack.add(resolved)
    try:
        text = path.read_text(encoding="latin1", errors="replace")
    finally:
        # Removed at end of function via finally below? Keep active during nested includes.
        pass

    try:
        lines = text.splitlines()
        n = len(text)
        i = 0
        line_no = 1
        # Stack of [parent_active, any_branch_taken, currently_active]
        cond_stack: list[list[bool]] = []
        prev_sig_char = ""

        def is_active() -> bool:
            return cond_stack[-1][2] if cond_stack else True

        def handle_directive(raw_dir: str) -> None:
            # raw_dir starts right after '$'
            stripped = raw_dir.strip()
            if not stripped:
                return
            parts = stripped.split(None, 1)
            cmd = parts[0].upper()
            arg = parts[1].strip() if len(parts) > 1 else ""

            if cmd == "IFDEF":
                parent = is_active()
                cond = parent and (arg.upper() in defines)
                cond_stack.append([parent, cond, cond])
            elif cmd == "IFNDEF":
                parent = is_active()
                cond = parent and (arg.upper() not in defines)
                cond_stack.append([parent, cond, cond])
            elif cmd == "IF":
                parent = is_active()
                cond = parent and _IfExprParser(arg, defines).evaluate()
                cond_stack.append([parent, cond, cond])
            elif cmd == "IFOPT":
                parent = is_active()
                # Treat compiler option checks conservatively as active unless obviously negated
                cond = parent
                cond_stack.append([parent, cond, cond])
            elif cmd == "ELSEIF":
                if cond_stack:
                    parent, taken, _ = cond_stack[-1]
                    cond = parent and (not taken) and _IfExprParser(arg, defines).evaluate()
                    cond_stack[-1][1] = taken or cond
                    cond_stack[-1][2] = cond
            elif cmd == "ELSE":
                if cond_stack:
                    parent, taken, _ = cond_stack[-1]
                    cond = parent and (not taken)
                    cond_stack[-1][1] = True
                    cond_stack[-1][2] = cond
            elif cmd in ("ENDIF", "IFEND"):
                if cond_stack:
                    cond_stack.pop()
            elif cmd == "DEFINE":
                if is_active() and arg:
                    sym = re.split(r"[\s:=]", arg, maxsplit=1)[0].upper()
                    if sym:
                        defines.add(sym)
            elif cmd == "UNDEF":
                if is_active() and arg:
                    sym = arg.split()[0].upper()
                    defines.discard(sym)
            elif cmd in ("I", "INCLUDE"):
                # Skip IO-check toggles ({$I+}, {$I-}) and compiler macro includes ({$I %DATE%})
                if not is_active() or not arg:
                    return
                if arg[0] in ("+", "-", "%"):
                    return
                inc_name = arg.strip().strip("'\"")
                if not inc_name or inc_name.startswith("%"):
                    return
                cand = path.parent / inc_name
                if not cand.is_file() and not inc_name.lower().endswith(".inc"):
                    cand_inc = path.parent / f"{inc_name}.inc"
                    if cand_inc.is_file():
                        cand = cand_inc
                if not cand.is_file():
                    lookup = Path(inc_name).name.lower()
                    cand = include_index.get(lookup) or include_index.get(f"{lookup}.inc")
                if cand and cand.is_file():
                    _scan_pascal_source_for_active_asm(
                        cand, defines, include_index, include_stack, findings
                    )

        while i < n:
            ch = text[i]
            if ch == "\n":
                line_no += 1
                i += 1
                continue
            if ch in " \t\r":
                i += 1
                continue

            # Line comment //
            if ch == "/" and i + 1 < n and text[i + 1] == "/":
                nl = text.find("\n", i + 2)
                if nl == -1:
                    break
                i = nl
                continue

            # Brace comment or directive { ... } / {$ ... }
            if ch == "{":
                is_dir = (i + 1 < n and text[i + 1] == "$")
                end = text.find("}", i + 1)
                if end == -1:
                    break
                body = text[i + 1 : end]
                line_no += body.count("\n")
                if is_dir:
                    handle_directive(body[1:])
                i = end + 1
                continue

            # Paren-star comment or directive (* ... *) / (*$ ... *)
            if ch == "(" and i + 1 < n and text[i + 1] == "*":
                is_dir = (i + 2 < n and text[i + 2] == "$")
                end = text.find("*)", i + 2)
                if end == -1:
                    break
                body = text[i + 2 : end]
                line_no += body.count("\n")
                if is_dir:
                    handle_directive(body[1:])
                i = end + 2
                continue

            # Single-quoted Pascal string literal
            if ch == "'":
                i += 1
                while i < n:
                    c2 = text[i]
                    if c2 == "\n":
                        line_no += 1
                        i += 1
                        break
                    if c2 == "'":
                        if i + 1 < n and text[i + 1] == "'":
                            i += 2
                            continue
                        i += 1
                        break
                    i += 1
                prev_sig_char = "'"
                continue

            # Identifier / keyword
            if ch.isalpha() or ch == "_":
                start = i
                i += 1
                while i < n and (text[i].isalnum() or text[i] == "_"):
                    i += 1
                ident = text[start:i]
                if is_active() and ident.lower() == "asm" and prev_sig_char not in (".", "&"):
                    snippet = lines[line_no - 1].strip() if 0 <= line_no - 1 < len(lines) else ""
                    findings.append({
                        "file": relpath_str(path),
                        "line": line_no,
                        "snippet": snippet,
                    })
                prev_sig_char = ident[-1]
                continue

            prev_sig_char = ch
            i += 1
    finally:
        include_stack.discard(resolved)


def validate_win32_res(path: Path) -> dict[str, Any]:
    """Validate that a .RES file exists and has a valid 32-bit Windows resource structure."""
    rel = relpath_str(path)
    if not path.is_file():
        return {"file": rel, "ok": False, "size_bytes": 0, "entries": 0, "detail": "file missing"}

    data = path.read_bytes()
    size = len(data)
    if size < 32:
        return {
            "file": rel,
            "ok": False,
            "size_bytes": size,
            "entries": 0,
            "detail": f"truncated RES file ({size} bytes < 32)",
        }

    if data[:32] != WIN32_RES_NULL_HEADER:
        return {
            "file": rel,
            "ok": False,
            "size_bytes": size,
            "entries": 0,
            "detail": "invalid Win32 32-byte RES header signature",
        }

    offset = 32
    entries = 0
    while offset < size:
        if offset + 8 > size:
            return {
                "file": rel,
                "ok": False,
                "size_bytes": size,
                "entries": entries,
                "detail": f"truncated record header at offset 0x{offset:X}",
            }
        data_size, header_size = struct.unpack_from("<II", data, offset)
        if header_size < 32:
            return {
                "file": rel,
                "ok": False,
                "size_bytes": size,
                "entries": entries,
                "detail": f"invalid header_size={header_size} at offset 0x{offset:X}",
            }
        end_rec = offset + header_size + data_size
        if end_rec > size:
            return {
                "file": rel,
                "ok": False,
                "size_bytes": size,
                "entries": entries,
                "detail": f"record overflows EOF at offset 0x{offset:X} (need {end_rec}, have {size})",
            }
        entries += 1
        # Next resource record is DWORD-aligned
        aligned_end = (end_rec + 3) & ~3
        offset = aligned_end

    if entries == 0:
        return {
            "file": rel,
            "ok": False,
            "size_bytes": size,
            "entries": 0,
            "detail": "RES contains no resource entries",
        }

    return {
        "file": rel,
        "ok": True,
        "size_bytes": size,
        "entries": entries,
        "detail": f"valid Win32 RES ({size:,} bytes, {entries} resource entr{'y' if entries == 1 else 'ies'})",
    }


def run_static_check() -> dict[str, Any]:
    """Run static Win64 hygiene checks: bare asm under CPUX86_64 + required .RES files."""
    t0 = time.perf_counter()
    src_root = ROOT / "src"
    include_index = _build_include_index(src_root)

    scanned_files = 0
    asm_regressions: list[dict[str, Any]] = []

    for scan_dir in STATIC_SCAN_ROOTS:
        if not scan_dir.is_dir():
            continue
        for pas_file in sorted(scan_dir.rglob("*.pas"), key=lambda p: str(p).lower()):
            rel_parts = {part.lower() for part in pas_file.relative_to(src_root).parts}
            if rel_parts & STATIC_EXCLUDE_DIRS:
                continue
            scanned_files += 1
            file_defines = set(FPC_WIN64_PREDEFINES)
            _scan_pascal_source_for_active_asm(
                pas_file, file_defines, include_index, set(), asm_regressions
            )

    res_results = [validate_win32_res(res_path) for res_path in REQUIRED_RES_FILES]
    res_ok = all(r["ok"] for r in res_results)
    asm_ok = len(asm_regressions) == 0
    overall_ok = asm_ok and res_ok
    elapsed = time.perf_counter() - t0

    return {
        "name": "static",
        "title": "Static Win64 Hygiene",
        "ok": overall_ok,
        "status": "PASS" if overall_ok else "FAIL",
        "seconds": round(elapsed, 3),
        "asm_check": {
            "ok": asm_ok,
            "files_scanned": scanned_files,
            "excluded_dirs": sorted(STATIC_EXCLUDE_DIRS),
            "regression_count": len(asm_regressions),
            "regressions": asm_regressions,
        },
        "res_check": {
            "ok": res_ok,
            "files": res_results,
        },
    }


# ---------------------------------------------------------------------------
# 2. Win32 Standalone Build & PE Verification (--win32)
# ---------------------------------------------------------------------------


def run_win32_check() -> dict[str, Any]:
    """Run tools/build_standalone.py --quiet --verify-pe --json and assert 11/11 PE checks."""
    t0 = time.perf_counter()
    cmd = [
        sys.executable,
        str(BUILD_STANDALONE_PY),
        "--quiet",
        "--verify-pe",
        "--json",
    ]
    proc = subprocess.run(
        cmd,
        cwd=str(ROOT),
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        check=False,
    )
    elapsed = time.perf_counter() - t0

    payload: dict[str, Any] | None = None
    parse_error: str | None = None
    try:
        payload = json.loads(proc.stdout)
    except Exception as exc:
        parse_error = f"Failed to parse build_standalone JSON output: {exc}"

    pe_checks: list[dict[str, Any]] = []
    pe_passed = 0
    pe_total = 0
    failed_checks: list[str] = []

    if payload and isinstance(payload.get("pe_verification"), dict):
        pe_checks = payload["pe_verification"].get("checks", [])
        pe_total = len(pe_checks)
        pe_passed = sum(1 for c in pe_checks if c.get("passed"))
        failed_checks = [c["name"] for c in pe_checks if not c.get("passed")]

    ok = (
        proc.returncode == 0
        and payload is not None
        and bool(payload.get("ok"))
        and pe_total >= 11
        and pe_passed == pe_total
    )

    detail = (
        f"PE {pe_passed}/{pe_total} passed, "
        f"{payload.get('size_bytes', 0):,} B, "
        f"{payload.get('dcu_count', 0)} DCUs"
        if payload and ok
        else (
            parse_error
            or f"exit={proc.returncode}, PE {pe_passed}/{pe_total}, failed={failed_checks}"
        )
    )

    return {
        "name": "win32",
        "title": "Win32 Standalone + PE",
        "ok": ok,
        "status": "PASS" if ok else "FAIL",
        "seconds": round(elapsed, 3),
        "exit_code": proc.returncode,
        "pe_passed": pe_passed,
        "pe_total": pe_total,
        "failed_checks": failed_checks,
        "size_bytes": payload.get("size_bytes") if payload else None,
        "sha256": payload.get("sha256") if payload else None,
        "dcu_count": payload.get("dcu_count") if payload else None,
        "build_seconds": payload.get("build_seconds") if payload else None,
        "compiler_summary": payload.get("compiler_summary") if payload else None,
        "detail": detail,
        "error": parse_error or (proc.stderr.strip() if proc.returncode != 0 else None),
    }


# ---------------------------------------------------------------------------
# 3. Win64 Core & Compat Compile Matrix (--win64)
# ---------------------------------------------------------------------------


def _run_build_win64(target: Path, out_dir: Path, *, clean: bool = False) -> dict[str, Any]:
    """Invoke tools/build_win64.py --out-dir <out_dir> --json <target>."""
    cmd = [
        sys.executable,
        str(BUILD_WIN64_PY),
        "--out-dir",
        str(out_dir),
        "--json",
    ]
    if clean:
        cmd.append("--clean")
    cmd.append(str(target))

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
    elapsed = time.perf_counter() - t0

    report: dict[str, Any] | None = None
    parse_error: str | None = None
    try:
        report = json.loads(proc.stdout)
    except Exception as exc:
        parse_error = f"JSON parse error: {exc}"

    diag = report.get("diagnostics", {}) if report else {}
    counts = diag.get("counts", {}) if diag else {}
    first_failure = diag.get("first_failure") if diag else None

    first_fail_msg = None
    if isinstance(first_failure, dict):
        loc = first_failure.get("file") or "<global>"
        if first_failure.get("line") is not None:
            loc = f"{loc}({first_failure['line']})"
        first_fail_msg = f"{loc}: {first_failure.get('message', '')}"
    elif parse_error:
        first_fail_msg = parse_error
    elif proc.returncode != 0 and proc.stderr.strip():
        first_fail_msg = proc.stderr.strip().splitlines()[-1]

    return {
        "target": relpath_str(target),
        "ok": proc.returncode == 0,
        "exit_code": proc.returncode,
        "seconds": round(elapsed, 3),
        "units_touched": counts.get("units_touched", 0),
        "errors": counts.get("errors", 0),
        "fatals": counts.get("fatals", 0),
        "warnings": counts.get("warnings", 0),
        "first_failing_unit": diag.get("first_failing_unit"),
        "first_failure": first_fail_msg,
    }


def run_win64_check(*, strict_engine: bool = False) -> dict[str, Any]:
    """Compile Win64 milestone units, all src/compat/*.pas, and probe src/engine.dpr."""
    t0 = time.perf_counter()

    # Build ordered list: milestones + all src/compat/*.pas
    targets: list[tuple[str, str, Path]] = []
    for label, path in WIN64_MILESTONE_TARGETS:
        targets.append(("milestone", label, path))

    compat_dir = ROOT / "src" / "compat"
    if compat_dir.is_dir():
        for pas in sorted(compat_dir.glob("*.pas"), key=lambda p: p.name.lower()):
            targets.append(("compat", f"compat/{pas.name}", pas))

    # Wipe fresh temp dir before matrix run so results are reproducible
    if TEMP_DIR_WIN64.exists():
        shutil.rmtree(TEMP_DIR_WIN64, ignore_errors=True)
    if TEMP_DIR_WIN64_ENGINE.exists():
        shutil.rmtree(TEMP_DIR_WIN64_ENGINE, ignore_errors=True)

    matrix_results: list[dict[str, Any]] = []
    for group, label, path in targets:
        if not path.is_file():
            matrix_results.append({
                "group": group,
                "label": label,
                "target": relpath_str(path),
                "ok": False,
                "exit_code": 2,
                "seconds": 0.0,
                "units_touched": 0,
                "errors": 1,
                "fatals": 1,
                "warnings": 0,
                "first_failing_unit": relpath_str(path),
                "first_failure": "source file missing",
            })
            continue
        res = _run_build_win64(path, TEMP_DIR_WIN64)
        res["group"] = group
        res["label"] = label
        matrix_results.append(res)

    # Probe full engine.dpr in a clean isolated dir so units_touched reflects full graph
    engine_probe = _run_build_win64(WIN64_ENGINE_TARGET, TEMP_DIR_WIN64_ENGINE, clean=True)
    engine_probe["group"] = "engine"
    engine_probe["label"] = "src/engine.dpr"

    passed_matrix = sum(1 for r in matrix_results if r["ok"])
    total_matrix = len(matrix_results)
    matrix_ok = passed_matrix == total_matrix
    overall_ok = matrix_ok and (engine_probe["ok"] if strict_engine else True)
    elapsed = time.perf_counter() - t0

    return {
        "name": "win64",
        "title": "Win64 Core + Compat",
        "ok": overall_ok,
        "status": "PASS" if overall_ok else "FAIL",
        "seconds": round(elapsed, 3),
        "matrix_passed": passed_matrix,
        "matrix_total": total_matrix,
        "strict_engine": strict_engine,
        "matrix": matrix_results,
        "engine_probe": engine_probe,
    }


# ---------------------------------------------------------------------------
# 4. Modern Engine Extensions (--ext)
# ---------------------------------------------------------------------------


def _collect_dcc32_ext_paths() -> list[Path]:
    """Match build_standalone.py search order + src/engine_ext (without FPC-only src/compat)."""
    src_dir = ROOT / "src"
    vendor_dir = src_dir / "vendor"
    paths: list[Path] = [
        DEFAULT_DELPHI_LIB,
        src_dir / "resources",
    ]
    if vendor_dir.is_dir():
        for entry in sorted(vendor_dir.iterdir(), key=lambda p: p.name.lower()):
            if entry.is_dir():
                paths.append(entry)
    paths.extend([
        ENGINE_EXT_DIR,
        src_dir,
        src_dir / "framework",
        src_dir / "game",
    ])
    return [p for p in paths if p.is_dir()]


def _compile_unit_dcc32(unit_path: Path, dcu_dir: Path, search_paths: list[Path]) -> dict[str, Any]:
    """Compile a single .pas unit with Delphi 7.1 DCC32.EXE."""
    if not DEFAULT_DCC32.is_file():
        return {
            "ok": False,
            "exit_code": 2,
            "seconds": 0.0,
            "error": f"DCC32 not found: {DEFAULT_DCC32}",
        }

    dcu_dir.mkdir(parents=True, exist_ok=True)
    joined = ";".join(str(p) for p in search_paths)
    cmd = [
        str(DEFAULT_DCC32),
        "-Q",
        "-M",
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
        str(unit_path),
    ]
    t0 = time.perf_counter()
    proc = subprocess.run(
        cmd,
        cwd=str(ROOT / "src"),
        capture_output=True,
        text=True,
        encoding="latin1",
        errors="replace",
        check=False,
    )
    elapsed = time.perf_counter() - t0

    raw = (proc.stdout + "\n" + proc.stderr).strip()
    first_err = None
    if proc.returncode != 0:
        for line in raw.splitlines():
            if "Error:" in line or "Fatal:" in line:
                first_err = line.strip()
                break
        if not first_err and raw:
            first_err = raw.splitlines()[-1].strip()

    return {
        "ok": proc.returncode == 0,
        "exit_code": proc.returncode,
        "seconds": round(elapsed, 3),
        "error": first_err,
    }


def run_ext_check() -> dict[str, Any]:
    """Auto-discover src/engine_ext/*.pas and compile each under Win64 ppcx64 AND Win32 DCC32."""
    t0 = time.perf_counter()
    units = (
        sorted(ENGINE_EXT_DIR.glob("*.pas"), key=lambda p: p.name.lower())
        if ENGINE_EXT_DIR.is_dir()
        else []
    )

    if not units:
        elapsed = time.perf_counter() - t0
        return {
            "name": "ext",
            "title": "Engine Extensions",
            "ok": True,
            "status": "SKIP",
            "seconds": round(elapsed, 3),
            "unit_count": 0,
            "win64_passed": 0,
            "win32_passed": 0,
            "units": [],
            "detail": "no .pas units found in src/engine_ext/",
        }

    if TEMP_DIR_EXT.exists():
        shutil.rmtree(TEMP_DIR_EXT, ignore_errors=True)
    win64_out = TEMP_DIR_EXT / "win64"
    win32_dcu = TEMP_DIR_EXT / "win32" / "dcu"
    dcc32_paths = _collect_dcc32_ext_paths()

    unit_results: list[dict[str, Any]] = []
    for unit_path in units:
        w64 = _run_build_win64(unit_path, win64_out)
        w32 = _compile_unit_dcc32(unit_path, win32_dcu, dcc32_paths)
        unit_results.append({
            "unit": unit_path.name,
            "path": relpath_str(unit_path),
            "ok": w64["ok"] and w32["ok"],
            "win64": {
                "ok": w64["ok"],
                "exit_code": w64["exit_code"],
                "seconds": w64["seconds"],
                "error": w64["first_failure"],
            },
            "win32": w32,
        })

    w64_passed = sum(1 for u in unit_results if u["win64"]["ok"])
    w32_passed = sum(1 for u in unit_results if u["win32"]["ok"])
    overall_ok = all(u["ok"] for u in unit_results)
    elapsed = time.perf_counter() - t0

    return {
        "name": "ext",
        "title": "Engine Extensions",
        "ok": overall_ok,
        "status": "PASS" if overall_ok else "FAIL",
        "seconds": round(elapsed, 3),
        "unit_count": len(unit_results),
        "win64_passed": w64_passed,
        "win32_passed": w32_passed,
        "units": unit_results,
    }


# ---------------------------------------------------------------------------
# Human-Readable Report Printer
# ---------------------------------------------------------------------------


def print_human_report(report: dict[str, Any], col: Colorizer) -> None:
    print(col.bold("=== Cossacks 3 Act 2 Engine Test Suite ==="))
    print()

    suites = report["suites"]

    # 1. Static Win64 Hygiene
    if "static" in suites:
        st = suites["static"]
        asm_c = st["asm_check"]
        res_c = st["res_check"]
        print(f"{col.badge(st['status'])} {col.bold('1. Static Win64 Hygiene')} ({st['seconds']:.2f}s)")
        print(
            f"  ASM scan : {asm_c['files_scanned']} units scanned "
            f"(excluded: {', '.join(asm_c['excluded_dirs'])}) -> "
            f"{asm_c['regression_count']} active CPUX86_64 bare asm block(s)"
        )
        for reg in asm_c["regressions"][:15]:
            print(col.red(f"    ! {reg['file']}:{reg['line']}  {reg['snippet']}"))
        if len(asm_c["regressions"]) > 15:
            print(col.red(f"    ... and {len(asm_c['regressions']) - 15} more"))
        for rf in res_c["files"]:
            mark = col.green("OK") if rf["ok"] else col.red("FAIL")
            print(f"  RES file : [{mark}] {rf['file']} - {rf['detail']}")
        print()

    # 2. Win32 Standalone Build & PE Verification
    if "win32" in suites:
        w32 = suites["win32"]
        print(f"{col.badge(w32['status'])} {col.bold('2. Win32 Standalone Build & PE Verification')} ({w32['seconds']:.2f}s)")
        print(f"  Result   : exit={w32['exit_code']} | PE checks={w32['pe_passed']}/{w32['pe_total']}")
        if w32.get("size_bytes") is not None:
            print(
                f"  Binary   : {w32['size_bytes']:,} bytes | {w32.get('dcu_count', 0)} DCUs | "
                f"sha256={str(w32.get('sha256') or '')[:16]}..."
            )
        if w32.get("compiler_summary"):
            print(f"  Compiler : {w32['compiler_summary']}")
        if w32.get("failed_checks"):
            print(col.red(f"  Failed   : {', '.join(w32['failed_checks'])}"))
        if w32.get("error"):
            print(col.red(f"  Error    : {w32['error']}"))
        print()

    # 3. Win64 Core & Compat Compile Matrix
    if "win64" in suites:
        w64 = suites["win64"]
        print(
            f"{col.badge(w64['status'])} {col.bold('3. Win64 Core & Compat Compile Matrix')} "
            f"({w64['matrix_passed']}/{w64['matrix_total']} passed, {w64['seconds']:.2f}s)"
        )
        rows: list[list[str]] = []
        for item in w64["matrix"]:
            badge = col.green("PASS") if item["ok"] else col.red("FAIL")
            unit_word = "unit" if item["units_touched"] == 1 else "units"
            detail = (
                f"{item['units_touched']} {unit_word}"
                if item["ok"]
                else (item["first_failure"] or f"exit={item['exit_code']}")
            )
            if len(detail) > 68:
                detail = detail[:65] + "..."
            rows.append([item["label"], badge, f"{item['seconds']:.2f}s", detail])

        ep = w64["engine_probe"]
        ep_badge = col.green("PASS") if ep["ok"] else (col.red("FAIL") if w64["strict_engine"] else col.yellow("WIP"))
        ep_detail = (
            f"exit={ep['exit_code']}, units_touched={ep['units_touched']}"
            + (f", errors={ep['errors']}" if not ep["ok"] else "")
            + (f", first_fail={ep['first_failing_unit']}" if ep.get("first_failing_unit") else "")
        )
        rows.append([ep["label"], ep_badge, f"{ep['seconds']:.2f}s", ep_detail])

        print(format_table(["Target", "Status", "Time", "Details"], rows, align_right={2}))
        print()

    # 4. Modern Engine Extensions
    if "ext" in suites:
        ext = suites["ext"]
        print(f"{col.badge(ext['status'])} {col.bold('4. Modern Engine Extensions (src/engine_ext/)')} ({ext['seconds']:.2f}s)")
        if ext["unit_count"] == 0:
            print(f"  {col.dim(ext.get('detail', 'No extension units discovered.'))}")
        else:
            rows = []
            for u in ext["units"]:
                s64 = col.green("PASS") if u["win64"]["ok"] else col.red("FAIL")
                s32 = col.green("PASS") if u["win32"]["ok"] else col.red("FAIL")
                notes: list[str] = []
                if not u["win64"]["ok"] and u["win64"].get("error"):
                    notes.append(f"w64: {u['win64']['error']}")
                if not u["win32"]["ok"] and u["win32"].get("error"):
                    notes.append(f"w32: {u['win32']['error']}")
                note_str = "; ".join(notes) if notes else "dual-target OK"
                if len(note_str) > 60:
                    note_str = note_str[:57] + "..."
                rows.append([
                    u["unit"],
                    f"{s64} ({u['win64']['seconds']:.2f}s)",
                    f"{s32} ({u['win32']['seconds']:.2f}s)",
                    note_str,
                ])
            print(format_table(["Unit", "Win64 (ppcx64)", "Win32 (DCC32)", "Notes"], rows))
        print()

    # Final Summary Table
    summary_rows: list[list[str]] = []
    for key in report["selected_suites"]:
        s = suites[key]
        status_str = (
            col.green(s["status"])
            if s["status"] == "PASS"
            else (col.cyan(s["status"]) if s["status"] == "SKIP" else col.red(s["status"]))
        )
        if key == "static":
            info = (
                f"{s['asm_check']['files_scanned']} units, "
                f"{s['asm_check']['regression_count']} asm regressions, "
                f"{sum(1 for r in s['res_check']['files'] if r['ok'])}/{len(s['res_check']['files'])} RES ok"
            )
        elif key == "win32":
            info = f"exit={s['exit_code']}, PE {s['pe_passed']}/{s['pe_total']}"
        elif key == "win64":
            ep = s["engine_probe"]
            info = (
                f"matrix {s['matrix_passed']}/{s['matrix_total']}, "
                f"engine.dpr exit={ep['exit_code']} ({ep['units_touched']} units)"
            )
        elif key == "ext":
            if s["unit_count"] == 0:
                info = "0 units discovered"
            else:
                info = f"Win64 {s['win64_passed']}/{s['unit_count']}, Win32 {s['win32_passed']}/{s['unit_count']}"
        else:
            info = ""
        summary_rows.append([s["title"], status_str, f"{s['seconds']:.2f}s", info])

    overall_badge = col.green("ALL PASS") if report["ok"] else col.red("FAILED")
    summary_rows.append([
        col.bold("TOTAL"),
        col.bold(overall_badge),
        col.bold(f"{report['total_seconds']:.2f}s"),
        f"exit={report['exit_code']}",
    ])

    print(col.bold("Summary:"))
    print(format_table(["Suite", "Status", "Time", "Summary"], summary_rows, align_right={2}))


# ---------------------------------------------------------------------------
# Cleanup & CLI Entrypoint
# ---------------------------------------------------------------------------


def cleanup_temp_dirs(dirs: list[Path]) -> list[str]:
    """Remove temporary .local/test_suite_* directories created by this run."""
    removed: list[str] = []
    for entry in dirs:
        if entry.is_dir():
            shutil.rmtree(entry, ignore_errors=True)
            removed.append(relpath_str(entry))
    return removed


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Automated Act 2 engine test suite (static Win64 hygiene, Win32 PE, Win64 matrix, engine_ext)."
    )
    parser.add_argument("--all", action="store_true", help="Run all test suites (default if no selector is given).")
    parser.add_argument("--static", action="store_true", help="Run Static Win64 Hygiene & RES checks.")
    parser.add_argument("--win32", action="store_true", help="Run Win32 standalone build & 11/11 PE checks.")
    parser.add_argument("--win64", action="store_true", help="Run Win64 core/compat compile matrix & engine.dpr probe.")
    parser.add_argument("--ext", action="store_true", help="Compile all src/engine_ext/*.pas under Win64 and Win32.")
    parser.add_argument("--json", action="store_true", help="Emit structured JSON report to stdout.")
    parser.add_argument("--no-color", action="store_true", help="Disable ANSI colors in terminal output.")
    parser.add_argument(
        "--strict-win64-engine",
        action="store_true",
        help="Require src/engine.dpr Win64 probe to exit 0 for --win64 to pass.",
    )
    parser.add_argument(
        "--keep-temp",
        action="store_true",
        help="Preserve .local/test_suite_* temporary build directories after run.",
    )
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(argv)

    selected: list[str] = []
    explicit = any((args.all, args.static, args.win32, args.win64, args.ext))
    if args.all or not explicit:
        selected = ["static", "win32", "win64", "ext"]
    else:
        if args.static:
            selected.append("static")
        if args.win32:
            selected.append("win32")
        if args.win64:
            selected.append("win64")
        if args.ext:
            selected.append("ext")

    t_start = time.perf_counter()
    suites: dict[str, Any] = {}
    cleaned_dirs: list[str] = []
    temp_dirs_used: list[Path] = []
    if "win64" in selected:
        temp_dirs_used.extend([TEMP_DIR_WIN64, TEMP_DIR_WIN64_ENGINE])
    if "ext" in selected:
        temp_dirs_used.append(TEMP_DIR_EXT)

    try:
        if "static" in selected:
            suites["static"] = run_static_check()
        if "win32" in selected:
            suites["win32"] = run_win32_check()
        if "win64" in selected:
            suites["win64"] = run_win64_check(strict_engine=args.strict_win64_engine)
        if "ext" in selected:
            suites["ext"] = run_ext_check()
    finally:
        if not args.keep_temp and temp_dirs_used:
            cleaned_dirs = cleanup_temp_dirs(temp_dirs_used)

    total_seconds = time.perf_counter() - t_start
    overall_ok = all(suites[k]["ok"] for k in selected)
    exit_code = 0 if overall_ok else 1

    report: dict[str, Any] = {
        "ok": overall_ok,
        "exit_code": exit_code,
        "total_seconds": round(total_seconds, 3),
        "selected_suites": selected,
        "cleaned_temp_dirs": cleaned_dirs,
        "suites": suites,
    }

    if args.json:
        print(json.dumps(report, indent=2))
    else:
        col = Colorizer(detect_color_support(args.no_color, args.json))
        print_human_report(report, col)

    return exit_code


if __name__ == "__main__":
    raise SystemExit(main())
